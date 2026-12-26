# SlateRule Docker Compliance Runner

[![SlateRule Grade](https://slaterule.com/badge/slaterule.com.svg)](https://slaterule.com/cert/slaterule.com)

A minimal Alpine Linux container (`<15 MB`), `Makefile`, `justfile`, and `docker-compose.yml` to run **SlateRule** 10-pillar domain compliance checks anywhere Docker runs — locally, in GitHub Actions, GitLab CI, or Jenkins.

## Quick Start
```bash
docker build -t slaterule-runner .
docker run --rm slaterule-runner stripe.com
```

Or with `make` / `just`:
```bash
make audit DOMAIN=stripe.com
just audit stripe.com
```

- Full Web Suite: https://slaterule.com
- Live Certificate: `https://slaterule.com/cert/<domain>`
- Uptime & Incident Monitor: https://downverify.com

## License
MIT · Maintained by SlateRule Ops (`ops@slaterule.com`).
