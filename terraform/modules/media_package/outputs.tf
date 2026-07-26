output "ingest_endpoint_url" {
  description = "URL do Endpoint de Ingestao do MediaPackage"
  value       = awscc_mediapackagev2_channel.channel_4k.ingest_endpoints[0].url # Ajuste 'channel_4k' para o recurso do MediaPackage v2
}