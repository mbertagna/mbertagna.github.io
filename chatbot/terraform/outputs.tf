output "turnstile_site_key" {
  value       = cloudflare_turnstile_widget.chat.id
  description = "Public site key. Put this in hugo.toml params.chat.turnstileSiteKey when the test Worker is ready."
}

output "worker_name" {
  value       = cloudflare_workers_script.chat.name
  description = "Worker script name. The test URL is https://mbertagna-chat.<account-subdomain>.workers.dev after workers.dev is enabled for the script."
}
