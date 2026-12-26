variable "zone_id" { type = string }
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
variable "caa_issuer" {
  type    = string
  default = "letsencrypt.org"
}

resource "cloudflare_record" "dmarc" {
  zone_id = var.zone_id
  name    = "_dmarc"
  type    = "TXT"
  content = "v=DMARC1; p=${var.dmarc_policy}; sp=${var.dmarc_policy}; adkim=s; aspf=s; pct=100; rua=mailto:${var.rua_email}; fo=1"
  ttl     = 3600
}

resource "cloudflare_record" "spf" {
  zone_id = var.zone_id
  name    = "@"
  type    = "TXT"
  content = "v=spf1 ${join(" ", [for inc in var.spf_includes : "include:${inc}"])} -all"
  ttl     = 3600
}

resource "cloudflare_record" "mta_sts" {
  zone_id = var.zone_id
  name    = "_mta-sts"
  type    = "TXT"
  content = "v=STSv1; id=2026122601"
  ttl     = 3600
}

resource "cloudflare_record" "caa" {
  zone_id = var.zone_id
  name    = "@"
  type    = "CAA"
  data {
    flags = "0"
    tag   = "issue"
    value = var.caa_issuer
  }
  ttl = 3600
}

output "verify_url" {
  value = "https://getdmarcpulse.com/?domain=${var.domain}"
}
