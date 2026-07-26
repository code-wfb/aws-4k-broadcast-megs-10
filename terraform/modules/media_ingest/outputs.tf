output "dual_srt_input_id" {
  description = "ID da Ingestao Dupla MediaLive (MediaConnect)"
  value       = aws_medialive_input.dual_srt_input.id
}

output "mediaconnect_flow_arn" {
  description = "ARN do Fluxo Primario do MediaConnect"
  value       = awscc_mediaconnect_flow.flow_a.flow_arn
}

output "flow_a_arn" {
  description = "ARN do Fluxo A"
  value       = awscc_mediaconnect_flow.flow_a.flow_arn
}

output "flow_b_arn" {
  description = "ARN do Fluxo B"
  value       = awscc_mediaconnect_flow.flow_b.flow_arn
}