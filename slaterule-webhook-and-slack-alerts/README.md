# SlateRule Webhook & ChatOps Alert Templates (Slack, Discord, Teams, PagerDuty)

[![SlateRule Grade](https://slaterule.com/badge/downverify.com.svg)](https://slaterule.com/cert/downverify.com)

Production-ready ChatOps alert payloads and lightweight webhook forwarders for **Slack Block Kit**, **Discord Embeds**, **Microsoft Teams Adaptive Cards**, and **PagerDuty Events API v2** — wired to **SlateRule**, **DownVerify**, **DMARCPulse**, **ScriptVouch**, and **BreachRate**.

## Templates Included
- `templates/slack-block-kit.json` — Rich domain compliance & uptime alert card
- `templates/discord-embed.json` — Color-coded Discord webhook embed
- `templates/teams-adaptive-card.json` — Microsoft Teams Adaptive Card v1.4
- `templates/pagerduty-v2.json` — PagerDuty Events API v2 trigger payload
- `forwarders/notify-slack.mjs` — Zero-dependency Node 20+ script that audits a domain via `slaterule.com/api/master-check` and posts a formatted alert to Slack

## Quick Run
```bash
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/... node forwarders/notify-slack.mjs example.com
```

- Uptime & Incident Checks: https://downverify.com
- Full 10-Pillar Compliance Suite: https://slaterule.com

## License
MIT · Maintained by SlateRule Ops (`ops@slaterule.com`).
