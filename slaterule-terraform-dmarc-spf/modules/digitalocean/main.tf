variable "domain" { type = string }
variable "dmarc_policy" {
  type    = string
  default = "reject"
}
variable "rua_email" { type = string }
variable "spf_includes" {
  type    = list(string)
  default = ["_spf.google.com"]
}

resource "digitalocean_record" "dmarc" {
  domain = var.domain
  type   = "TXT"
  name   = "_dmarc"
  value  = "v=DMARC1; p=${var.dmarc_policy}; sp=${var.dmarc_policy}; adkim=s; aspf=s; pct=100; rua=mailto:${var.rua_email}; fo=1"
  ttl    = 3600
}

resource "digitalocean_record" "spf" {
  domain = var.domain
  type   = "TXT"
  name   = "@"
  value  = "v=spf1 ${join(" ", [for inc in var.spf_includes : "include:${inc}"])} -all"
  ttl    = 3600
}

output "verify_url" {
  value = "https://getdmarcpulse.com/?domain=${var.domain}"
}
