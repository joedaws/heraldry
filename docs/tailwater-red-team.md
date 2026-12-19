# Red team: Tailwater Alerts (the original idea)

_Aggressive adversarial review, 2026-12-19. "Inference" marks the
reviewer's estimates. App features come from search snippets only._

## Verdict

**Drop it as a business. Keep it as a free portfolio project.** It charges
$5/mo for a 30-second check that TVA, USGS and the dam horns already cover
for free, in a market of a few hundred serious anglers.

## Top 4 fatal flaws

1. **Utilities give these alerts away, and TVA is one release from doing
   the same.**
   - Dominion texts, emails or calls on Saluda releases
     ([Dominion](https://www.dominionenergy.com/en/about/lakes-and-recreation/lower-saluda-river-sc/lower-saluda-river-alerts)).
   - Alabama Power's Shorelines app sends alerts.
   - TVA just rebuilt Lake Info (v5.0, forced update before Nov 2025,
     [TVA news](https://www.tva.com/newsroom/lake-info-news)). No alerts
     were found in it yet.
   - USGS gauges sit right below Norris (03533000) and South Holston
     (03476500). A free WaterAlert threshold on either one gives a
     "generation started" text.
2. **Nobody has measured how often schedules change.**
   - South Holston's turbine is "typically pulsed twice daily"
     ([TWRA plan](https://www.tn.gov/content/dam/tn/twra/documents/fishing/trout/South-Holston-Tailwater-Trout-Fishery-Management-Plan.pdf)).
   - The evidence for changes is anecdotal and mixed.
3. **The market can't reach 420 subscribers.**
   - The Norris tailwater sees 13,000–17,000 trips a year
     ([TWRA](https://www.tn.gov/content/dam/tn/twra/documents/fishing/norris-tailwater-management-plan.pdf)).
   - _Inference:_ about 1,500 anglers on Norris, and 5–10k across all rivers,
     mostly occasional. A realistic ceiling is 50–150 paid, or $200–600/mo.
4. **The guide and fly-shop tiers pay too little, and charging adds
   liability.**
   - 5 shops × $50 = $250/mo.
   - A shop's conditions report is its own marketing.
   - TVA says water can be released "without warning at any time"
     ([TVA](https://tva.com/environment/recreation/trout-fishing-the-tva-tailwaters)).
     There have been drownings below Norris and Center Hill.
   - A paid alert invites reliance.
   - SMS cost is **not** the problem: sole-proprietor carrier registration
     is about $20 to set up plus $2/mo.

## Unsupported claims in our docs

- **"No paid competitor":** Rivr ($9.99) and Current: Fishing ($3.99/mo)
  cover these rivers. Whether they alert on changes is unverified.
- **"Guides have the most money at stake":** no evidence.
- **TVA "scraped":** data.gov lists a TVA daily release-schedule dataset
  ([catalog](https://catalog.data.gov/organization/tva)). Easier data also
  means easier free clones.
- **Test 1's go bar counted signups, not payments.**
- **The core premise (schedule changes matter) is unmeasured.**

## 2-hour kill test

1. Point the engine at the TVA schedules plus USGS 03533000/03476500. Log
   the changes for 14 days.
2. Install Lake Info, Rivr and Current: Fishing, and look for change
   alerts.
3. Call 6 shops or guides: "Will you pay $30/mo from Feb 1?"
4. Make one useful post with a $45/yr Stripe link.

**Kill if:** any app already sends change alerts, fewer than 2 of 6 commit
money, there are fewer than 5 preorders in 14 days, or the log shows less
than 1 material change per week per river.

## Salvage

Build it **free and open**:
- a TVA source, the `changed` rule and an email digest
- "not a safety device" on every message

It shows off the Erlang engine on real data during the job hunt, and
nothing is lost if TVA ships its own alerts. **Don't charge for it**,
because charging is what creates the reliance and the liability.
