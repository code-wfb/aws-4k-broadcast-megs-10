variable "security_group_ids" { type = list(string) }

# Recurso AWSCC para Flow A do MediaConnect
resource "awscc_mediaconnect_flow" "flow_a" {
  name              = "srt-flow-4k-primary"
  availability_zone = "us-east-1a"

  source = {
    name        = "srt-source-a"
    protocol    = "srt-listener"
    ingest_port = 5000
  }
}

# Recurso AWSCC para Flow B do MediaConnect
resource "awscc_mediaconnect_flow" "flow_b" {
  name              = "srt-flow-4k-secondary"
  availability_zone = "us-east-1b"

  source = {
    name        = "srt-source-b"
    protocol    = "srt-listener"
    ingest_port = 5001
  }
}

# Entrada do MediaLive conectada aos Flows do MediaConnect
resource "aws_medialive_input" "dual_srt_input" {
  name = "input-dual-srt-st2022-7"
  type = "MEDIACONNECT"

  media_connect_flows {
    flow_arn = awscc_mediaconnect_flow.flow_a.flow_arn
  }
  media_connect_flows {
    flow_arn = awscc_mediaconnect_flow.flow_b.flow_arn
  }
}
