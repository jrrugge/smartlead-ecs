# One alarm per target group. Whichever version is taking traffic, we are watching it.
resource "aws_cloudwatch_metric_alarm" "blue_5xx" {
  alarm_name          = "${var.name}-blue-5xx"
  alarm_description   = "Server errors from the blue target group. During a release, this triggers a rollback."
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HTTPCode_Target_5XX_Count"
  statistic           = "Sum"
  period              = 60
  evaluation_periods  = 1
  threshold           = 5
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.blue_target_group_arn_suffix
  }
}

resource "aws_cloudwatch_metric_alarm" "green_5xx" {
  alarm_name          = "${var.name}-green-5xx"
  alarm_description   = "Server errors from the green target group. During a release, this triggers a rollback."
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HTTPCode_Target_5XX_Count"
  statistic           = "Sum"
  period              = 60
  evaluation_periods  = 1
  threshold           = 5
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.green_target_group_arn_suffix
  }
}