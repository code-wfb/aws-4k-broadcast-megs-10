variable "medialive_chan_id" { type = string }
variable "mediaconnect_arn" { type = string }
variable "aiops_lambda_arn" { type = string }

resource "aws_cloudwatch_metric_alarm" "medialive_input_loss" {
  alarm_name          = "alarm-medialive-4k-input-loss"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "InputLoss"
  namespace           = "AWS/MediaLive"
  period              = 10
  statistic           = "Sum"
  threshold           = 0
  alarm_description   = "Perda de sinal de entrada detectada no MediaLive 4K"
  alarm_actions       = [aws_sns_topic.broadcast_alerts.arn]

  dimensions = { ChannelId = var.medialive_chan_id }
}

resource "aws_sns_topic" "broadcast_alerts" {
  name = "topic-broadcast-4k-alerts"
}

resource "aws_sns_topic_subscription" "aiops_lambda_sub" {
  topic_arn = aws_sns_topic.broadcast_alerts.arn
  protocol  = "lambda"
  endpoint  = var.aiops_lambda_arn
}