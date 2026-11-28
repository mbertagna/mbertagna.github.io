variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare account id. Set TF_VAR_cloudflare_account_id. Do not commit it if it is paired with a token in a tfvars file."
}

variable "gemini_api_key" {
  type        = string
  sensitive   = true
  description = "Gemini API key for the free tier. Set TF_VAR_gemini_api_key at apply time. A billed key needs a low daily quota and a budget alert first."
}

variable "gemini_model" {
  type        = string
  description = "Cheapest current Flash-Lite model id. Confirm before apply."
  default     = "gemini-3.5-flash-lite"
}
