output "srt_ingest_primary_flow" {
  description = "ARN do Fluxo Primário MediaConnect (Porta 5000)"
  value       = module.media_ingest.flow_a_arn
}

output "srt_ingest_secondary_flow" {
  description = "ARN do Fluxo Secundário MediaConnect (Porta 5001)"
  value       = module.media_ingest.flow_b_arn
}

output "cloudfront_global_playback_url" {
  description = "URL HLS Global Protegida por DRM e Multi-Region Failover"
  value       = "https://${module.cdn.cdn_domain_name}/out/v1/hls-4k-drm-scte35/index.m3u8"
}