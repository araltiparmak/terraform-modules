variable "name" {
  description = "Name of the API"
  type        = string
}

variable "routes" {
  description = "Route keys, e.g. \"GET /posts/{id}\". All go to the Lambda behind the JWT authorizer."
  type        = list(string)
}

variable "lambda_invoke_arn" {
  description = "Invoke ARN of the Lambda behind every route"
  type        = string
}

variable "lambda_function_name" {
  description = "Name of the same Lambda, for the invoke permission"
  type        = string
}

variable "jwt_issuer" {
  description = "OIDC issuer URL, e.g. the Cognito user pool authority."
  type        = string
}

variable "jwt_audience" {
  description = "Accepted token audiences, e.g. the Cognito client id"
  type        = list(string)
}

variable "cors_allow_origins" {
  description = "Origins that browsers may call the API from"
  type        = list(string)
}

variable "cors_allow_methods" {
  description = "Methods that browsers may use"
  type        = list(string)
  default     = ["GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"]
}

variable "cors_allow_headers" {
  description = "Request headers that browsers may send"
  type        = list(string)
  default     = ["authorization", "content-type"]
}

variable "throttling_burst_limit" {
  description = "Requests allowed in a burst, for the whole API"
  type        = number
  default     = 50
}

variable "throttling_rate_limit" {
  description = "Steady requests per second, for the whole API"
  type        = number
  default     = 100
}

variable "tags" {
  description = "Tags applied to the resources"
  type        = map(string)
  default     = {}
}
