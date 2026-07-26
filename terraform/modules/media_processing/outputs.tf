output "channel_id" {
  description = "ID do Canal do MediaLive"
  value       = aws_medialive_channel.live_cluster_4k.id
}

output "medialive_channel_id" {
  description = "ID do Canal MediaLive para Monitoramento"
  value       = aws_medialive_channel.live_cluster_4k.id
}