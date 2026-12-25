output "user_pool_id" {
  description = "Id of the user pool"
  value       = aws_cognito_user_pool.this.id
}

output "client_id" {
  description = "Id of the browser client; the audience of a JWT authorizer"
  value       = aws_cognito_user_pool_client.spa.id
}

output "authority" {
  description = "OIDC issuer URL, for an API Gateway JWT authorizer and the frontend"
  value       = "https://cognito-idp.${data.aws_region.current.region}.amazonaws.com/${aws_cognito_user_pool.this.id}"
}

output "hosted_ui_domain" {
  description = "URL of the Cognito hosted sign-in pages"
  value       = "https://${aws_cognito_user_pool_domain.this.domain}.auth.${data.aws_region.current.region}.amazoncognito.com"
}
