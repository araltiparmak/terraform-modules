mock_provider "aws" {
  mock_data "aws_caller_identity" {
    defaults = { account_id = "123456789012" }
  }
}

variables {
  name_prefix          = "app-prod"
  google_client_id     = "id"
  google_client_secret = "secret"
  callback_urls        = ["https://example.cloudfront.net/"]
  logout_urls          = ["https://example.cloudfront.net/"]
}

run "google_only_code_flow" {
  command = plan

  assert {
    condition     = aws_cognito_user_pool_client.spa.supported_identity_providers == toset(["Google"])
    error_message = "Only Google sign-in is allowed."
  }

  assert {
    condition     = aws_cognito_user_pool_client.spa.generate_secret == false
    error_message = "A browser client cannot keep a secret."
  }

  assert {
    condition     = aws_cognito_user_pool_domain.this.domain == "app-prod-123456789012"
    error_message = "Domain must be unique per account."
  }
}

run "sign_up_and_token_defaults" {
  command = plan

  assert {
    condition     = aws_cognito_user_pool.this.admin_create_user_config[0].allow_admin_create_user_only
    error_message = "Password sign-up must stay off."
  }

  assert {
    condition     = aws_cognito_user_pool_client.spa.allowed_oauth_flows == toset(["code"])
    error_message = "Only the code flow is allowed."
  }

  assert {
    condition = (
      aws_cognito_user_pool_client.spa.id_token_validity == 1 &&
      aws_cognito_user_pool_client.spa.access_token_validity == 1 &&
      aws_cognito_user_pool_client.spa.refresh_token_validity == 30
    )
    error_message = "Default token lifetimes changed."
  }

  assert {
    condition = (
      aws_cognito_user_pool_client.spa.token_validity_units[0].id_token == "hours" &&
      aws_cognito_user_pool_client.spa.token_validity_units[0].access_token == "hours" &&
      aws_cognito_user_pool_client.spa.token_validity_units[0].refresh_token == "days"
    )
    error_message = "Token lifetime units changed."
  }
}
