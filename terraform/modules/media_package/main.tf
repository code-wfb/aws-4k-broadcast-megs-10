variable "mediapackage_speke_role_arn" {
  type        = string
  description = "ARN da Role IAM para SPEKE / DRM"
}

variable "drm_key_server_url" {
  type        = string
  description = "URL do servidor de chaves DRM"
}

variable "default_tags" {
  type        = map(string)
  description = "Tags padrão para os recursos"
}

# 1. Grupo de Canais no MediaPackage v2
resource "awscc_mediapackagev2_channel_group" "group_4k" {
  channel_group_name = "group-4k-broadcast"
  description        = "Grupo de canais para Live Stream 4K"
}

# 2. Canal no MediaPackage v2
resource "awscc_mediapackagev2_channel" "channel_4k" {
  channel_group_name = awscc_mediapackagev2_channel_group.group_4k.channel_group_name
  channel_name       = "channel-4k-hevc-drm"
  description        = "Channel para Live Stream 4K com DRM e SCTE-35"
}

# 3. Origin Endpoint HLS no MediaPackage v2
resource "awscc_mediapackagev2_origin_endpoint" "hls_drm_endpoint" {
  channel_group_name   = awscc_mediapackagev2_channel_group.group_4k.channel_group_name
  channel_name         = awscc_mediapackagev2_channel.channel_4k.channel_name
  origin_endpoint_name = "hls-4k-drm-scte35"
  container_type       = "TS"

  segment = {
    segment_duration_seconds = 2
  }

  hls_manifests = [
    {
      manifest_name = "index"
    }
  ]
}

# Output exposto para o módulo CDN / Root
# Extrai o domínio a partir da URL gerada no hls_manifests
output "hls_endpoint_domain" {
  description = "Domínio do Endpoint HLS do MediaPackage v2"
  value       = try(regex("^https?://([^/]+)", awscc_mediapackagev2_origin_endpoint.hls_drm_endpoint.hls_manifests[0].url)[0], "")
}