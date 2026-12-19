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

## Red team
**Verdict:** DROP. This is Hookdeck plus a phone call, sold to a scattered buyer who already uses free retries and $19 monitors, and it is an uptime promise that a few hours a week can't keep.

**Fatal flaws** (ranked)
1. **The core gap is already covered.** Hookdeck publishes a guide titled ["receive and replay external webhooks in Zapier"](https://hookdeck.com/webhooks/platforms/how-to-receive-and-replay-external-webhooks-in-zapier-with-hookdeck). Its [pricing page](https://hookdeck.com/pricing) includes Issues alerts on every tier, with a free tier and paid plans estimated at $15–39/mo ([gappsy](https://www.gappsy.com/tools/hookdeck/pricing/), [spotsaas](https://www.spotsaas.com/product/hookdeck/pricing)). The agency layer exists too: PolarSentry and the Watchflow Make app ([Make community](https://community.make.com/t/detecting-a-scenario-that-silently-stopped-running/114484), [Watchflow](https://apps.make.com/watchflow.md)). What remains is a per-client view and a voice call, and the voice call is a feature, not a product. *Cheap disproof:* find 3 agencies that tried Hookdeck and left over the missing per-client view.
2. **Sources already store and retry their events.** Stripe retries for 3 days and allows resends from the dashboard for 15 days ([Stripe docs](https://docs.stripe.com/webhooks/process-undelivered-events)). Shopify retries 8 times over 4 hours ([Shopify changelog](https://shopify.dev/changelog/updates-to-webhook-retry-mechanism)). *Inference:* most agency flows use native Zapier/Make app triggers rather than raw webhook URLs, so a relay can't sit in front of them at all. *Disproof:* audit 5 agencies' flows and count the raw-webhook triggers.
3. **Price anchoring kills $99–199/mo.** Monitoring costs $19 and Hookdeck costs about $39, and EventDock's own blog concedes Hookdeck undercuts its $149 plan ([dev.to](https://dev.to/eventdock/hookdeck-vs-eventdock-pricing-features-real-tests-2026-5cf8)). *Disproof:* 3 agencies prepay $99.
4. **The operations break the time rule.** He'd be selling ingest uptime: one outage drops a client's orders, and he becomes the cause. That isn't compatible with a job hunt (inference).
5. **There's no channel.** Buyers are online-only DM targets, the proposal's own risk section concedes it, and he has no audience.

**Unsupported claims in the proposal**
- "None of the competitors offer voice": not checked against incident tools like PagerDuty or Better Stack (inference: they do).
- "3–5 orders a day lost": the source is a single forum post from about 2020.
- Platforms being slow to fix drops: unverified.
- 12–20 agencies at $99–199: no evidence of willingness to pay.

**2-hour kill test**
1. DM 20 Make/Zapier partner agencies: "Has a client lost data to a dropped webhook in the last 90 days? Would you pay $99/mo to never have it happen again?"
2. Kill the idea if fewer than 3 describe a real incident with a raw webhook URL, or if fewer than 1 says yes to the price.

**Salvage:** none worth his hours. At most, write a Hookdeck + Twilio recipe blog post as a portfolio piece.
