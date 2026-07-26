output "ingest_security_group_id" {
  description = "ID do Security Group para ingestão"
  value       = aws_security_group.sg_ingest_4k.id
}

output "speke_role_arn" {
  description = "ARN da Role do SPEKE DRM"
  value       = aws_iam_role.role_speke_drm.arn
}

output "lambda_role_arn" {
  description = "ARN da Role do Lambda AIOps"
  value       = aws_iam_role.role_aiops_lambda.arn
}

output "medialive_role_arn" {
  description = "ARN da Role IAM do MediaLive"
  value       = aws_iam_role.role_medialive.arn
}