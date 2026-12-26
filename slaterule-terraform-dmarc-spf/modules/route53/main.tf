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

resource "aws_route53_record" "dmarc" {
  zone_id = var.zone_id
  name    = "_dmarc.${var.domain}"
  type    = "TXT"
  ttl     = 3600
  records = ["v=DMARC1; p=${var.dmarc_policy}; sp=${var.dmarc_policy}; adkim=s; aspf=s; pct=100; rua=mailto:${var.rua_email}; fo=1"]
}

resource "aws_route53_record" "spf" {
  zone_id = var.zone_id
  name    = var.domain
  type    = "TXT"
  ttl     = 3600
  records = ["v=spf1 ${join(" ", [for inc in var.spf_includes : "include:${inc}"])} -all"]
}

output "verify_url" {
  value = "https://getdmarcpulse.com/?domain=${var.domain}"
}
