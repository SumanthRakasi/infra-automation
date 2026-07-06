resource "aws_sns_topic" "alarms" {
  name = "${var.project_name}-alarms"
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.alarms.arn
  protocol  = "email"
  endpoint  = var.alarm_email
  # AWS emails a confirmation link to alarm_email after apply — you must
  # click it once before this subscription actually delivers notifications.
}

# Built-in EC2 metric, no agent required.
resource "aws_cloudwatch_metric_alarm" "cpu" {
  count = length(var.instance_ids)

  alarm_name          = "${var.project_name}-cpu-high-${count.index + 1}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = var.cpu_alarm_threshold
  alarm_description   = "CPU utilization above ${var.cpu_alarm_threshold}% for instance ${count.index + 1}"
  alarm_actions       = [aws_sns_topic.alarms.arn]
  ok_actions          = [aws_sns_topic.alarms.arn]

  dimensions = {
    InstanceId = var.instance_ids[count.index]
  }
}

# Custom metric published by the CloudWatch agent (installed via Ansible).
# Requires the agent's config to use aggregation_dimensions = [["InstanceId"]]
# so the metric exists with just the InstanceId dimension.
resource "aws_cloudwatch_metric_alarm" "disk" {
  count = length(var.instance_ids)

  alarm_name          = "${var.project_name}-disk-high-${count.index + 1}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "disk_used_percent"
  namespace           = "CWAgent"
  period              = 300
  statistic           = "Average"
  threshold           = var.disk_alarm_threshold
  alarm_description   = "Disk usage above ${var.disk_alarm_threshold}% for instance ${count.index + 1}"
  alarm_actions       = [aws_sns_topic.alarms.arn]
  ok_actions          = [aws_sns_topic.alarms.arn]
  treat_missing_data  = "notBreaching" # avoids false alarms before the agent is installed

  dimensions = {
    InstanceId = var.instance_ids[count.index]
  }
}
