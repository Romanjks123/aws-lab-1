provider "aws" {
  region = "eu-central-1"
}

# DynamoDB Tables

resource "aws_dynamodb_table" "courses" {
  name         = "courses"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

resource "aws_dynamodb_table" "authors" {
  name         = "authors"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

# IAM Role

resource "aws_iam_role" "lambda_role" {
  name = "lambda-dynamodb-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

# IAM Policies

resource "aws_iam_role_policy_attachment" "lambda_policy" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess"
}

resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# ZIP FILES

data "archive_file" "get_all_authors_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/get-all-authors.js"
  output_path = "${path.module}/lambda/get-all-authors.zip"
}

data "archive_file" "get_all_courses_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/get-all-courses.js"
  output_path = "${path.module}/lambda/get-all-courses.zip"
}

data "archive_file" "get_course_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/get-course.js"
  output_path = "${path.module}/lambda/get-course.zip"
}

data "archive_file" "save_course_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/save-course.js"
  output_path = "${path.module}/lambda/save-course.zip"
}

data "archive_file" "update_course_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/update-course.js"
  output_path = "${path.module}/lambda/update-course.zip"
}

data "archive_file" "delete_course_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/delete-course.js"
  output_path = "${path.module}/lambda/delete-course.zip"
}

# Lambda Functions

resource "aws_lambda_function" "get_all_authors" {
  function_name = "get-all-authors"
  role          = aws_iam_role.lambda_role.arn
  runtime       = "nodejs22.x"
  handler       = "get-all-authors.handler"

  filename         = data.archive_file.get_all_authors_zip.output_path
  source_code_hash = data.archive_file.get_all_authors_zip.output_base64sha256
}

resource "aws_lambda_function" "get_all_courses" {
  function_name = "get-all-courses"
  role          = aws_iam_role.lambda_role.arn
  runtime       = "nodejs22.x"
  handler       = "get-all-courses.handler"

  filename         = data.archive_file.get_all_courses_zip.output_path
  source_code_hash = data.archive_file.get_all_courses_zip.output_base64sha256
}

resource "aws_lambda_function" "get_course" {
  function_name = "get-course"
  role          = aws_iam_role.lambda_role.arn
  runtime       = "nodejs22.x"
  handler       = "get-course.handler"

  filename         = data.archive_file.get_course_zip.output_path
  source_code_hash = data.archive_file.get_course_zip.output_base64sha256
}

resource "aws_lambda_function" "save_course" {
  function_name = "save-course"
  role          = aws_iam_role.lambda_role.arn
  runtime       = "nodejs22.x"
  handler       = "save-course.handler"

  filename         = data.archive_file.save_course_zip.output_path
  source_code_hash = data.archive_file.save_course_zip.output_base64sha256
}

resource "aws_lambda_function" "update_course" {
  function_name = "update-course"
  role          = aws_iam_role.lambda_role.arn
  runtime       = "nodejs22.x"
  handler       = "update-course.handler"

  filename         = data.archive_file.update_course_zip.output_path
  source_code_hash = data.archive_file.update_course_zip.output_base64sha256
}

resource "aws_lambda_function" "delete_course" {
  function_name = "delete-course"
  role          = aws_iam_role.lambda_role.arn
  runtime       = "nodejs22.x"
  handler       = "delete-course.handler"

  filename         = data.archive_file.delete_course_zip.output_path
  source_code_hash = data.archive_file.delete_course_zip.output_base64sha256
}