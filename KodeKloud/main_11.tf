resource "aws_cloudwatch_metric_alarm" "devops-alarm" {
  alarm_name = "devops-alarm"
  comparison_operator = "GreaterThanThreshold"
  metric_name = "CPUUtilization"
  evaluation_periods = 1
  namespace = "AWS/EC2"
  period = 300
  threshold = 80
  statistic = "Average"
}