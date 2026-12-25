mock_provider "aws" {}

variables {
  name                 = "app-prod-api"
  routes               = ["GET /me", "POST /posts", "GET /posts/{id}"]
  lambda_invoke_arn    = "arn:aws:apigateway:eu-central-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-central-1:123456789012:function:app/invocations"
  lambda_function_name = "app"
  jwt_issuer           = "https://cognito-idp.eu-central-1.amazonaws.com/pool"
  jwt_audience         = ["client"]
  cors_allow_origins   = ["https://example.cloudfront.net"]
}

run "routes_behind_jwt" {
  command = plan

  assert {
    condition     = length(aws_apigatewayv2_route.this) == 3
    error_message = "One route per key."
  }

  assert {
    condition     = alltrue([for r in aws_apigatewayv2_route.this : r.authorization_type == "JWT"])
    error_message = "Every route must require a JWT."
  }

  assert {
    condition     = aws_apigatewayv2_api.this.cors_configuration[0].allow_origins == toset(["https://example.cloudfront.net"])
    error_message = "CORS origins not applied."
  }
}

run "authorizer_throttling_and_cors_defaults" {
  command = plan

  assert {
    condition = (
      aws_apigatewayv2_authorizer.jwt.jwt_configuration[0].issuer == var.jwt_issuer &&
      aws_apigatewayv2_authorizer.jwt.jwt_configuration[0].audience == toset(["client"])
    )
    error_message = "The authorizer must check the given issuer and audience."
  }

  assert {
    condition = (
      aws_apigatewayv2_stage.default.default_route_settings[0].throttling_burst_limit == 50 &&
      aws_apigatewayv2_stage.default.default_route_settings[0].throttling_rate_limit == 100
    )
    error_message = "Default throttling limits changed."
  }

  assert {
    condition     = aws_apigatewayv2_api.this.cors_configuration[0].allow_headers == toset(["authorization", "content-type"])
    error_message = "Default CORS headers changed."
  }
}

run "lambda_accepts_calls_from_api_gateway_only" {
  command = plan

  assert {
    condition = (
      aws_lambda_permission.api.principal == "apigateway.amazonaws.com" &&
      aws_lambda_permission.api.function_name == "app"
    )
    error_message = "Only API Gateway may invoke the function."
  }
}
