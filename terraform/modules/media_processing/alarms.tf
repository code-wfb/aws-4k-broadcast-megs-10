resource "aws_cloudwatch_metric_alarm" "medialive_input_loss" {
  alarm_name          = "alert-medialive-input-loss"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "InputLoss"
  namespace           = "AWS/MediaLive"
  period              = 60
  statistic           = "Sum"
  threshold           = 1
  alarm_description   = "Alarme disparado se houver perda de sinal na ingestão SRT do MediaLive."

  dimensions = {
    ChannelId = aws_medialive_channel.live_cluster_4k.id
  }
}