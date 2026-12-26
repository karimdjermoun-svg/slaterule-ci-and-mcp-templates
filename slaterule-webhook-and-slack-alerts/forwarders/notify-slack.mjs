#!/usr/bin/env node
const domain = process.argv[2] || "example.com";
const webhook = process.env.SLACK_WEBHOOK_URL;
const res = await fetch(`https://slaterule.com/api/master-check?domain=${encodeURIComponent(domain)}`);
const data = await res.json();
const payload = {
  text: `SlateRule audit for ${domain}: https://slaterule.com/cert/${domain}`,
  blocks: [
    { type: "header", text: { type: "plain_text", text: `SlateRule Audit: ${domain}` } },
    { type: "section", text: { type: "mrkdwn", text: `Live certificate: <https://slaterule.com/cert/${domain}|View Report> | <https://slaterule.com/compare?a=${domain}&b=stripe.com|Compare>` } }
  ]
};
if (!webhook) {
  console.log(JSON.stringify({ domain, data, payload }, null, 2));
} else {
  const r = await fetch(webhook, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(payload) });
  console.log("Slack HTTP:", r.status);
}
