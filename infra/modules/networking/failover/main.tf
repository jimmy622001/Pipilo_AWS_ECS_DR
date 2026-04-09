resource "aws_cloudwatch_event_rule" "monthly_dr_test" {
  name                = "${var.environment}-monthly-dr-test"
  description         = "Monthly synthetic DR failover test"
  schedule_expression = var.schedule_expression

  tags = merge(var.tags, {
    Name = "${var.environment}-monthly-dr-test"
  })
}

resource "aws_cloudwatch_event_target" "monthly_dr_test" {
  rule      = aws_cloudwatch_event_rule.monthly_dr_test.name
  target_id = "${var.environment}-dr-test-lambda"
  arn       = var.lambda_function_arn
}

resource "aws_lambda_permission" "allow_events" {
  statement_id  = "${var.environment}-allow-eventbridge"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.monthly_dr_test.arn
}