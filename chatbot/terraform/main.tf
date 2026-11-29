provider "cloudflare" {}

resource "cloudflare_turnstile_widget" "chat" {
  account_id = var.cloudflare_account_id
  name       = "mbertagna-chat"
  domains    = ["mbertagna.github.io", "localhost"]
  mode       = "managed"
}

resource "cloudflare_workers_kv_namespace" "limits" {
  account_id = var.cloudflare_account_id
  title      = "mbertagna-chat-limits"
}

resource "cloudflare_workers_kv_namespace" "context" {
  account_id = var.cloudflare_account_id
  title      = "mbertagna-chat-context"
}

resource "cloudflare_workers_kv" "career_context" {
  account_id   = var.cloudflare_account_id
  namespace_id = cloudflare_workers_kv_namespace.context.id
  key_name     = "career"
  value        = file("${path.module}/../context.md")
}

resource "cloudflare_workers_script" "chat" {
  account_id = var.cloudflare_account_id
  name               = "mbertagna-chat"
  content            = file("${path.module}/../worker.js")
  module             = true
  compatibility_date = "2024-11-01"

  plain_text_binding {
    name = "GEMINI_MODEL"
    text = var.gemini_model
  }

  secret_text_binding {
    name = "GEMINI_API_KEY"
    text = var.gemini_api_key
  }

  secret_text_binding {
    name = "TURNSTILE_SECRET"
    text = cloudflare_turnstile_widget.chat.secret
  }

  kv_namespace_binding {
    name         = "LIMITS"
    namespace_id = cloudflare_workers_kv_namespace.limits.id
  }

  kv_namespace_binding {
    name         = "CONTEXT"
    namespace_id = cloudflare_workers_kv_namespace.context.id
  }

  depends_on = [cloudflare_workers_kv.career_context]
}
