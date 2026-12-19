# Beyond alerts: two businesses this stack could support

_2026-12-19. The stack: Erlang/OTP (many long-running, supervised pollers
and workers), Postgres, Elm, Stripe, Twilio/email, plus Joe's ML skills.
What it's good at: running thousands of small, fault-tolerant jobs that
fetch messy outside data, normalize it, and act on it in real time._

Each idea is red-teamed below.

---

## A. Booking and operations software for river outfitters and guides

Vertical SaaS for fly-fishing guides, rafting companies, and kayak and
tube rentals on dam-controlled rivers. Ocoee, Pigeon, Nantahala, Clinch,
South Holston and Hiwassee in the Southeast first, then other tailwater
regions. It would handle:
- online booking with Stripe deposits
- guide and boat scheduling
- client texts
- **flow-aware operations:** pulling TVA/Duke/USACE release schedules
  and USGS gauges into the calendar, then auto-texting clients to
  reschedule or bring different gear when releases change

**Why the stack fits:** real-time schedule and flow ingestion (the existing
engine), Stripe, Twilio, and an Elm booking UI.

- **Buyer:** small outfitters, roughly 2–50 staff.
- **Price idea:** $49–199/mo, or 1–3% of bookings.
- **Moat claim:** generic tools (FareHarbor, Peek, Checkfront) don't
  understand dam releases.

## B. Wholesale long-tail public-records data, sold to the aggregators

Rounds 1–2 kept losing to national aggregators (ConstructConnect,
Citizen Portal, Shovels, GovSpend). Instead of competing with them,
**supply them**:
- run fault-tolerant scrapers and ML extraction for **small jurisdictions
  they don't cover well**: rural counties, utility districts, small towns
- cover permits, inspections, bid results, meeting agendas and minutes
- sell normalized feeds or API access by jurisdiction, or do contract
  extraction work

**Why the stack fits:** thousands of supervised pollers, per-source
parsers with saved fixtures (already the engine's design), and ML
extraction from PDFs.

- **Buyer:** permit-data, construction-lead, gov-intel and proptech
  companies, plus AI/LLM firms that need clean local-government data.
- **Price idea:** $X per jurisdiction per month, or per-record licensing,
  or contract work.
- **Moat claim:** long-tail coverage is painful and unglamorous, and the
  aggregators' gaps (like Loudon's bids, which none of them had) are the
  product.

---

## Red team results

_(added as each review finishes)_

### A. Outfitter booking SaaS: **DROP**

- **Purpose-built tools exist, often free to the operator.**
  - FareHarbor charges $0/mo; customers pay its ~6% fee
    ([captainbook](https://www.captainbook.io/blog/fareharbor-pricing-fees-explained)).
  - Peek, Xola and Arctic Reservations all target rafting
    ([Peek](https://www.peekpro.com/rafting), [Xola](https://www.xola.com/rafting/)).
  - Guides use FishingBooker and Guidesly.
  - Switching is rare (one outfitter switched "after 30 years").
- **"Flow-aware" is just a calendar.** TVA publishes the May–Oct
  recreation release schedule
  ([TVA](https://tva.com/environment/recreation/recreation-release-schedules)).
  FareHarbor already texts a whole departure and sends rebooking links
  ([FareHarbor](https://help.fareharbor.com/dashboard/communication)).
- **The market is tiny and concentrated.**
  - About 8–23 Ocoee permit holders and ~11 Pigeon outfitters, with the
    same multi-river companies (NOC, Wildwater) across rivers.
  - _Inference:_ 25–40 Southeast buyers, and they only switch off-season.
- **The build is far too big for a few hours a week.**
  - It needs POS, travel-site sales (Expedia), waivers and gift cards.
  - Under Stripe Connect, refunds come out of the platform's balance
    ([Stripe](https://docs.stripe.com/connect/risk-management)).
  - Support peaks in summer.
- **Salvage:** at most, a thin add-on on top of FareHarbor or Peek that
  texts the day's manifest when a release deviates from the calendar. API
  access is unverified, and it's worth a few hundred dollars a month at
  most.

### B. Wholesale long-tail records data: **DROP as a business; it's a job lead**

- **The buyers build it themselves or buy it.**
  - ConstructConnect has a 430-person content acquisition group
    ([exec page](https://www.constructconnect.com/executive-team)).
  - GovSpend files tens of thousands of public records requests a month
    itself ([support](https://support.govspend.com/data-overview-spending-pos)).
  - Shovels scrapes in-house and acquired ReZone, a meeting-data company
    ([CB Insights](https://www.cbinsights.com/company/shovels/financials)).
  - None of them has a supplier program.
- **Prices are at commodity level.**
  - Apify scrapers cost $0.50–5 per 1,000 results
    ([Apify](https://apify.com/publicdata/us-building-permits-scraper.md)).
  - ScrapeHero charges $550 per site
    ([pricing](https://scrapehero.com/pricing)).
  - Offshore labor runs $6–15/hr, and PDF extraction is $10–20 per 1,000
    pages ([Reducto](https://reducto.ai/blog/reducto-simple-transparent-document-processing-pricing)).
- **The long tail is mostly covered already.**
  - Quorum covers every city and county of 3,000+ people
    ([Quorum](https://www.quorum.us/products/local-government/)).
  - Hamlet covers 3,000+ governing bodies, and Shovels about 85% of the
    US population.
  - What's left is worth close to nothing.
- **Few buyers, enterprise procurement.** MyTownView already sells local
  government data for AI training
  ([MyTownView](https://mytownview.com/data-licensing)).
- **Salvage: the skill set is in demand, so treat this as a job lead.**
  - Raydar, legal-records pipelines, $180–220k remote
    ([posting](https://apply.workable.com/raydar/jobs/view/40AB4598D1.md))
  - Sayari
    ([posting](https://remotejobs.org/remote-jobs/data-engineer-remote-us-sayari))
  - Hank ([posting](https://wellfound.com/jobs/5314849-data-engineer))
  - CivicMarketplace
    ([posting](https://remotive.com/remote/jobs/data/data-engineer-6123455))
  - Shovels
    ([posting](https://broadleaf-leech-f9b.notion.site/Data-Engineer-8c88bef8282d4d0ebdf74178c5e737d4))

  Pitch the hrld engine (per-source pollers plus saved-fixture parser tests)
  as a portfolio piece.

## Bottom line

Neither stack idea is a business for a few hours a week. The strongest
signal from all of this is that **the work itself is hirable**. Use hrld as
a portfolio project (for example the free tailwater tool) in the job
search.
