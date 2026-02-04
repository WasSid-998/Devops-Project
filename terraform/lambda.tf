resource "aws_lambda_function" "lambda_function" {
  filename      = "learing-lamda-alert"
  function_name = "example_lambda_function"
  role          = aws_iam_role.lambda_role.arn
  handler       = "send_email.handler"
  runtime =  "python3.9"
  code_sha256   = data.archive_file.example.output_base64sha256

  filename = "C:\Users\Sidan\Desktop\devops-project-1\lambda\lambda.zip" 
  source_code_hash = filebase64sha256("C:\Users\Sidan\Desktop\devops-project-1\lambda\lambda.zip")
 

  tags = {
    Environment = "production"
    Application = "example"
  }
}