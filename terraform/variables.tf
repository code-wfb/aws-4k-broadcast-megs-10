variable "aws_region" {
  type        = string
  description = "Região principal do deploy AWS"
  default     = "us-east-1"
}

variable "dr_aws_region" {
  type        = string
  description = "Região secundária para Disaster Recovery"
  default     = "us-west-2"
}

variable "allowed_obvan_ips" {
  type        = list(string)
  description = "Lista de IPs/CIDRs permitidos para ingestão (ex: carros de transmissão OB-VAN)"
  default     = ["0.0.0.0/0"] # Altere para o IP específico da sua transmissão se necessário
}

variable "drm_key_server_url" {
  type        = string
  description = "Endpoint do servidor de chaves SPEKE v2 DRM"
  default     = "https://drm.keyprovider.example.com/speke/v2"
}

variable "dr_mediapackage_endpoint_domain" {
  type        = string
  description = "Domain name do endpoint de DR na região secundária"
  default     = "dr-mediapackage.us-west-2.amazonaws.com"
}

variable "default_tags" {
  type        = map(string)
  description = "Tags de governança, compliance e FinOps"
  default = {
    Environment   = "Production"
    Project       = "Tier1-Live-Video-4K-MEGS-10"
    Owner         = "Wallace-Engineering"
    ManagedBy     = "GitOps-Terraform"
    CostCenter    = "Broadcast-Ops"
    BusinessUnit  = "Media-Entertainment"
    Compliance    = "FCC-CC-WebVTT / ST-2022-7 / SPEKEv2"
    Resolution    = "4K-UHD-HEVC-HDR"
  }
}

variable "security_group_ids" {
  type        = list(string)
  description = "Lista de Security Group IDs"
  default     = []
}

variable "mediapackage_speke_role_arn" {
  type        = string
  description = "ARN da Role IAM para SPEKE / DRM"
  default     = "arn:aws:iam::123456789012:role/MediaPackageSpekeRole"
}

variable "vpc_cidr" {
  type        = string
  description = "Bloco CIDR da VPC principal"
  default     = "10.0.0.0/16"
}