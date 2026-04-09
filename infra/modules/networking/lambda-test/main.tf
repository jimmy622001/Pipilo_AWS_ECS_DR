resource "aws_iam_role" "this" {
  name = "${var.environment}-dr-test-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = merge(var.tags, {
    Name = "${var.environment}-dr-test-lambda-role"
  })
}

resource "aws_iam_role_policy_attachment" "basic_execution" {
  role       = aws_iam_role.this.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_lambda_function" "this" {
  function_name = "${var.environment}-dr-test-lambda"
  role          = aws_iam_role.this.arn
  handler       = var.handler
  runtime       = var.runtime
  filename      = var.filename
  timeout       = var.timeout
  memory_size   = var.memory_size

  source_code_hash = filebase64sha256(var.filename)

  environment {
    variables = {
      PRIMARY_URL           = var.primary_url
      DR_URL                = var.dr_url
      HEALTH_CHECK_PATH     = var.health_check_path
      HEALTH_CHECK_PROTOCOL = var.health_check_protocol
      WAIT_SECONDS          = tostring(var.wait_seconds)
    }
  }

  tags = merge(var.tags, {
    Name = "${var.environment}-dr-test-lambda"
  })
}