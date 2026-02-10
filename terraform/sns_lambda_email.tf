
### SNS Topic

resource "aws_sns_topic" "sns_topic" {
  name = "sns_topic"
}


### Email Subscription

resource "aws_sns_topic_subscription" "email_subscription" {
  topic_arn = aws_sns_topic.sns_topic.arn
  protocol  = "email"
  endpoint  = var.endpoint  # set in variables.tf
}


### Lambda IAM Role

resource "aws_iam_role" "lambda_role" {
  name = "lambda_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}


### IAM Policy for Lambda

resource "aws_iam_role_policy" "lambda_iam_policy" {
  name = "lambda_iam_policy"
  role = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "sns:Publish"
      Resource = aws_sns_topic.sns_topic.arn
    }]
  })
}


### Lambda Function

resource "aws_lambda_function" "alert_lambda" {
  function_name = "eks-alert-email"
  role          = aws_iam_role.lambda_role.arn
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.10"

source_code_hash = filebase64sha256("C:/Users/Sidan/Desktop/devops-project-1/lambda/lambda.zip")
filename         = "C:/Users/Sidan/Desktop/devops-project-1/lambda/lambda.zip"

  environment {
    variables = {
      SNS_TOPIC_ARN = aws_sns_topic.sns_topic.arn
    }
  }

  depends_on = [
    aws_iam_role_policy.lambda_iam_policy
  ]
}


### Output SNS Topic ARN

output "sns_topic_arn" {
  value = aws_sns_topic.sns_topic.arn
}
