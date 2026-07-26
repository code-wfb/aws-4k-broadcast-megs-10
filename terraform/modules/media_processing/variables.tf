variable "medialive_role_arn" {
  type        = string
  description = "ARN da Role IAM para o MediaLive"
}

variable "mediaconnect_dual_input_id" {
  type        = string
  description = "ID da entrada dupla do MediaLive/MediaConnect"
}

variable "mediapackage_ingest_url" {
  type        = string
  description = "URL/ID de ingestão do canal MediaPackage"
}

variable "default_tags" {
  type        = map(string)
  description = "Tags padrão para os recursos do MediaLive"
  default     = {}
}