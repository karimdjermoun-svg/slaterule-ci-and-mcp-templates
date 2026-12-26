# SlateRule Terraform & OpenTofu DMARC / SPF / MTA-STS Modules

[![SlateRule Grade](https://slaterule.com/badge/getdmarcpulse.com.svg)](https://slaterule.com/cert/getdmarcpulse.com)

Infrastructure-as-Code DNS modules for **Cloudflare**, **AWS Route53**, and **DigitalOcean** that enforce **DMARC (`p=reject`)**, **SPF (`-all`)**, **MTA-STS**, and **CAA** records out of the box.

After `terraform apply`, verify your live DNS records and monitor spoofing attempts at **[DMARCPulse](https://getdmarcpulse.com)** or **[SlateRule](https://slaterule.com)**.

## Modules Included
- `modules/cloudflare/` — Cloudflare DNS records (`cloudflare_record`)
- `modules/route53/` — AWS Route53 records (`aws_route53_record`)
- `modules/digitalocean/` — DigitalOcean DNS records (`digitalocean_record`)

## Quick Start (Cloudflare)
```hcl
module "email_auth" {
  source      = "github.com/karimdjermoun-svg/slaterule-terraform-dmarc-spf//modules/cloudflare"
  zone_id     = var.cloudflare_zone_id
  domain      = "example.com"
  dmarc_policy = "reject"
  rua_email   = "dmarc@example.com"
  spf_includes = ["_spf.google.com"]
}
```

## Live Verification
```bash
curl -s "https://slaterule.com/api/master-check?domain=example.com" | jq .
```
- Free DMARC/SPF/DKIM Analyzer: https://getdmarcpulse.com
- DMARC Migration Atlas: https://slaterule.com/atlas

## License
MIT · Maintained by SlateRule Ops (`ops@slaterule.com`).
