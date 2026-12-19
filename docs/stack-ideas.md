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
