# 1. Security Group para Ingestão de Vídeo (MediaConnect)
resource "aws_security_group" "sg_ingest_4k" {
  name        = "broadcast-4k-ingest-sg"
  description = "Security Group para ingestao de fluxo 4K SRT/RTMP"
  vpc_id      = var.vpc_id

  ingress {
    description = "Entrada SRT/UDP"
    from_port   = 5000
    to_port     = 5020
    protocol    = "udp"
    cidr_blocks = var.allowed_obvan_ips
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    var.default_tags,
    {
      Name = "broadcast-4k-ingest-sg"
    }
  )
}

# 2. IAM Role para o SPEKE (DRM do MediaPackage)
resource "aws_iam_role" "role_speke_drm" {
  name = "broadcast-4k-speke-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "mediapackage.amazonaws.com"
        }
      }
    ]
  })

  tags = var.default_tags
}

# 3. IAM Role para Lambda AIOps
resource "aws_iam_role" "role_aiops_lambda" {
  name = "broadcast-4k-aiops-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })

  tags = var.default_tags
}

# Anexo da política básica de execução para o Lambda AIOps
resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  role       = aws_iam_role.role_aiops_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# modules/security/main.tf
resource "aws_iam_role" "role_medialive" {
  name = "broadcast-4k-medialive-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "medialive.amazonaws.com"
        }
      }
    ]
  })

  tags = var.default_tags
}