terraform {
  required_version = ">= 1.8.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.100.0"
    }
    awscc = {
      source  = "hashicorp/awscc"
      version = "~> 1.94.0"
    }
  }
  backend "s3" {
    bucket       = "wallace-tfstate-megs-broadcast-4k-prod"
    key          = "live-4k-broadcast/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = var.default_tags
  }
}

provider "awscc" {
  region = var.aws_region
}

# 1. Redes
module "network" {
  source   = "./modules/network"
  vpc_cidr = var.vpc_cidr
}

# 2. Segurança
module "security" {
  source            = "./modules/security"
  vpc_id            = module.network.vpc_id
  vpc_cidr          = module.network.vpc_cidr
  allowed_obvan_ips  = var.allowed_obvan_ips
  default_tags      = var.default_tags

  depends_on = [module.network]
}

# 3. Ingestão de Mídia
module "media_ingest" {
  source             = "./modules/media_ingest"
  security_group_ids = [module.security.ingest_security_group_id]

  depends_on = [module.network, module.security]
}

# 4. Empacotamento v2 (MediaPackage v2)
module "media_package" {
  source                      = "./modules/media_package"
  mediapackage_speke_role_arn = module.security.speke_role_arn
  drm_key_server_url          = var.drm_key_server_url
  default_tags                = var.default_tags

  depends_on = [module.security]
}

# 5. Processamento de Mídia (MediaLive Encoding) - Usa os dados do MediaPackage
module "media_processing" {
  source                     = "./modules/media_processing"
  medialive_role_arn         = module.security.medialive_role_arn
  mediaconnect_dual_input_id = module.media_ingest.dual_srt_input_id
  mediapackage_ingest_url    = module.media_package.ingest_endpoint_url

  depends_on = [
    module.security,
    module.media_ingest,
    module.media_package
  ]
}

# 6. Distribuição Global (CloudFront CDN com Failover)
module "cdn" {
  source                          = "./modules/cdn"
  primary_mediapackage_domain     = module.media_package.hls_endpoint_domain
  dr_mediapackage_endpoint_domain = module.media_package.hls_endpoint_domain # Se ainda não tiver uma região secundária implantada, aponte para o mesmo endpoint do primário
  default_tags                    = var.default_tags

  depends_on = [module.media_package]
}

# 7. Operações Autônomas (AIOps / Lambda)
module "aiops" {
  source          = "./modules/aiops"
  lambda_role_arn = module.security.lambda_role_arn

  depends_on = [module.security]
}

# 8. Monitoramento e Alertas CloudWatch
module "monitoring" {
  source              = "./modules/monitoring"
  mediaconnect_arn    = module.media_ingest.mediaconnect_flow_arn
  medialive_chan_id   = module.media_processing.medialive_channel_id
  aiops_lambda_arn    = module.aiops.lambda_arn

  depends_on = [
    module.media_ingest,
    module.media_processing,
    module.cdn,
    module.aiops
  ]
}