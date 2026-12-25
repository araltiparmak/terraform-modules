output "api_id" {
  description = "Id of the API"
  value       = aws_apigatewayv2_api.this.id
}

output "api_endpoint" {
  description = "URL of the API"
  value       = aws_apigatewayv2_api.this.api_endpoint
}

output "execution_arn" {
  description = "Execution ARN, for Lambda permissions"
  value       = aws_apigatewayv2_api.this.execution_arn
}
