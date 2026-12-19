# 03. Webhook safety net for no-code automation agencies

## Pitch (2 sentences)
A relay that sits in front of an agency's client automations (Stripe, Shopify, Calendly → Zapier, Make, n8n, Bubble): it receives and stores every inbound webhook, forwards it, and replays anything the automation drops. When a client's revenue flow breaks or goes quiet, the on-call person gets an SMS or a phone call, plus a one-click replay of the missed events.

## Who pays and how much
Small automation agencies and freelance "Make/Zapier experts" who keep 10–50 client workflows running on retainer. A dropped order webhook is their reputational problem. Price: $99/mo up to 15 client endpoints, $199/mo up to 50. Reaching $2k/mo takes about 12–20 agencies.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| [Hookdeck](https://hookdeck.com/pricing) | Free 10k events; paid tiers reported at ~$25–49/mo ([makerstack](https://makerstack.co/reviews/hookdeck-review/), [gappsy](https://www.gappsy.com/tools/hookdeck/pricing/)) | Does buffering and retry well, but it is built for developers. No per-client view for agencies, no voice escalation. |
| [Svix](https://www.svix.com/pricing) | ~$20/mo, Pro $490/mo ([G2](https://www.g2.com/products/svix)) | Covers outbound sending for SaaS vendors, not receiving for no-code users. |
| [PolarSentry](https://www.producthunt.com/products/polarsentry) | ~$19/mo founding price | Built for agencies, but only monitors and alerts in Slack. It can't recover the lost payload. |
| [EasyCron](https://easycron.com/pricing) / [cron-job.org](https://www.cron-job.org/) | Free to ~$24–240/yr | Scheduling only. Effectively free, so there's no business in competing here. |
| [Inngest / Trigger.dev / QStash](https://upstash.com/blog/serverless-background-jobs-and-message-queues-every-major-option-in-2026) | ~$3–75/mo | Code-first (JS/TS SDKs), so no-code builders can't use them. |

## The gap we'd own
Monitors detect failures but can't recover the data. Zapier itself says that replaying a past run "does not replace a missing inbound webhook" ([Zapier status](https://status.zapier.com//incidents/01KTWTRB0F3M0TMTP020ZZMWZW)). Make can't alert when a scenario never triggers ([Make community](https://community.make.com/t/detecting-a-scenario-that-silently-stopped-running/114484)). Bubble users report scheduled workflows that silently skip runs or cap at 30 concurrent ([Bubble forum](https://forum.bubble.io/t/why-does-only-30-scheduled-workflows-on-a-list-run-at-a-time/374174)). Shopify merchants lose 3–5 orders a day to Zapier ([Shopify community](https://community.shopify.com/c/Shopify-APIs-SDKs/Shopify-Webhooks-to-Zapier-Not-firing-consistently/td-p/808606)). Our pitch is capture, replay and a phone call, organised per client for agencies. We would not compete on scheduling, which is commoditised and free.

## Why this stack/founder fits
- Erlang/OTP suits a high-uptime ingest-and-retry service: one supervised process per endpoint, with backoff and isolation.
- Postgres holds the event log for replay.
- Twilio voice handles escalation, which none of the competitors offer.
- ML can learn each flow's normal volume ("no Stripe events in 3 hours on a Tuesday") to catch silent stops.

## Customer-first test
- **Who:** 30 agencies listed in the [Make partner directory](https://www.make.com/en/partners-directory) and Zapier Experts, plus Upwork "Make expert" freelancers.
- **Offer:** We put a capture URL in front of one critical client flow for free for 14 days, then $99/mo.
- **Paid yes:** 3 agencies enter a card in Stripe for the first month before any agency dashboard exists. A simple capture relay and SMS alerts are enough for the pilot.

## Biggest risks
- **Weak gap.** Hookdeck already does roughly 80% of this and could add an agency view cheaply. Monitors are already priced at $19/mo, which anchors expectations low.
- **Reliability promise.** We would be selling uptime, so our own outage is fatal. That conflicts with a few hours a week of on-call.
- **Platform risk.** Zapier, Make or Bubble could fix silent drops natively.
- **Hard to find buyers.** Agencies are scattered and online-only, so cold calling won't work well and outreach is mostly DMs and email.
