# Validation: what will people pay to be alerted about?

_Researched 2026-12-18. Prices are what the sources said at the time. Check
them again before you rely on one._

> **Update 2026-12-19:** for the "what's most lucrative?" question, see
> [top3-deep-dive.md](top3-deep-dive.md). It ranks probate seller leads,
> permit leads and regional bids above tailwaters, with cold-call tests.

## The short answer

1. **Keep TVA tailwaters as the main bet, but test it as a manual service
   (concierge) first.** It fits you best and has no paid competitor. It also
   has the weakest proof that people pay. No one sells generation-change
   alerts, and the nearby tools are free: USGS WaterAlert, Alabama Power's
   Shorelines app, and a free SMS tool on Ozark Anglers. The thing to sell is
   **TVA/Corps schedule-change alerts**. Plain gauge thresholds are already
   free from USGS.
2. **Test building-permit lead alerts for Knoxville-area contractors at the
   same time.** People clearly pay for this: PermitGrab charges $149/mo,
   Construction Monitor ~$96/mo, DataSignal from $99/mo. The national players
   focus on big metros. It also changes the math: **20 contractors at $49/mo
   (~$980 MRR) beats 100 anglers at $45/yr (~$375 MRR).**
3. **Backup B2B test: public bid/RFP alerts across East TN agencies**
   (cities, counties, utilities, school districts). Use it if the permit data
   turns out to be hard to get.

Everything else either has a strong free incumbent (campsites, wildfire,
aurora), runs on data that fights scrapers (government appointments, award
flights), or has no sign that anyone pays (lake levels, whitewater).
Whitewater and lake levels still make sense as **free funnels**, since they
reuse TVA data you will already ingest.

The engine fits all three tests. Tailwaters use `above`/`below`/`changed`
rules. Permits and bids add one rule kind, `new_item` with a keyword or area
filter, plus a weekly email digest. See [architecture.md](architecture.md).

## How the candidates were scored

Each is scored 1–5 on five things (5 is best). **Pay evidence counts
double**, because it is the question this research is for.

- **Pay**: someone already pays for this today
- **Open**: room left by competitors (5 = no paid competitor)
- **Data**: public, stable and legal to use (5 = an official API)
- **Fit**: your edge (East TN, public data, reuses the engine)
- **Test**: how cheap demand is to test (5 = a few hours plus one post)

| # | Candidate | Pay ×2 | Open | Data | Fit | Test | **Total** |
|---|---|---|---|---|---|---|---|
| B | Building-permit lead alerts, Knox area | 10 | 3 | 3 | 4 | 4 | **24** |
| A | **TVA/Corps tailwater alerts (baseline)** | 4 | 4 | 4 | 5 | 5 | **22** |
| C | Local public bid/RFP alerts, East TN | 8 | 3 | 3 | 4 | 4 | **22** |
| G | Tax-sale / foreclosure lists, TN counties | 8 | 3 | 3 | 3 | 4 | 21 |
| J | TVA lake levels (lake homes, boaters, duck hunters) | 2 | 3 | 5 | 5 | 5 | 20 |
| D | Campsite / wilderness-permit cancellations | 10 | 1 | 2 | 2 | 4 | 19 |
| K | TWRA quota-hunt and season reminders | 6 | 2 | 3 | 4 | 4 | 19 |
| I | Whitewater release alerts (Ocoee, Pigeon, Nantahala) | 2 | 2 | 4 | 5 | 5 | 18 |
| H | Court docket alerts (TN state courts) | 8 | 2 | 2 | 2 | 3 | 17 |
| L | Consumer weather: snow, aurora, wildfire | 8 | 1 | 4 | 1 | 3 | 17 |
| E | Government appointment slots (Global Entry, visas) | 10 | 1 | 1 | 1 | 3 | 16 |
| F | Award-flight availability | 10 | 1 | 1 | 1 | 2 | 15 |

These scores are judgment calls. Treat a gap of 1–2 points as a tie. What
matters is the pattern: proof of payment is strongest where you have the
least edge, so the best bets are **local + B2B** or **local + no paid
incumbent**.

## The candidates

### A. TVA / Army Corps tailwater alerts (baseline)

- **Who pays:** East TN trout anglers and guides. Guides have the most money
  at stake.
- **Proof they pay:** Indirect only. I found no paid generation-schedule
  alert product. TVA's free Lake Info app shows schedules, but an App Store
  review asks for alerts when generation changes on a favorite river. That
  is exactly the gap. Anglers do pay for fishing apps: Current: Fishing Pro
  costs $3.99/mo or $34.99/yr.
- **Free substitutes (the main risk):** USGS NextGen WaterAlert gives free
  gauge-threshold emails. Alabama Power's Shorelines app has free generation
  alerts, which shows a utility can add them at no charge, and TVA could do
  the same. A free SMS generation tool for Corps/USGS sites was posted on
  Ozark Anglers in 2021.
- **Data:** TVA lake/release pages (scraped; format-change risk), Corps
  district pages, and the USGS OGC API (official). All public. TVA warns that
  schedules can change without notice, so the product must never promise
  safety.
- **Competition:** No paid product in the niche. TVA itself is the threat.
- **Cheapest test:** See [Test 1](#test-1-tailwater-concierge-2-weeks-start-now).
  It is seasonal: run it in January and February so you have an answer
  before spring.

### B. Building-permit lead alerts for local contractors

- **Who pays:** Trades that sell to people who just pulled a permit or just
  bought new construction: roofers, solar, pools, fencing, gutters, HVAC,
  security, landscaping, insurance agents.
- **Proof they pay:** Strong. PermitGrab charges $149/mo flat (800+ cities,
  daily digest). DataSignal charges $99–$499/mo (Florida). Construction
  Monitor was quoted at $96/mo. Enterprise tools (Shovels, Dodge,
  ConstructConnect) run about $599/mo to $7–12k/yr. The JLC trade magazine
  covers pulled permits as a lead source.
- **Data:** Public records. **First unknown:** does the City of Knoxville /
  Knox County permit system offer search or export, and how fresh is it?
  Spend 1 hour finding out before anything else. Fallback: Tennessee's Public
  Records Act lets TN citizens request records, so a recurring records
  request could work if there is no portal. Check the statute and the
  county's process first.
- **Competition:** National aggregators. Their Knoxville coverage and data
  freshness are unknown; check PermitGrab's city list. Local advantage: you
  can add context they lack, such as builder names, subdivision, and lot
  size.
- **Cheapest test:** See [Test 2](#test-2-permit-leads-2-3-weeks-in-parallel).

### C. Local public bid / RFP alerts

- **Who pays:** Small vendors such as paving, janitorial, IT, printing,
  landscaping, and engineering firms.
- **Proof they pay:** BidNet Direct sells paid vendor tiers, and the
  category has many paid players. But the City of Knoxville tells vendors
  the free "Limited" BidNet package is enough, and Tennessee runs a free
  state portal. So the paid value is in the **long tail**: smaller counties,
  utility districts, school systems and housing authorities that post only
  on their own websites.
- **Data:** Dozens of different pages. Each is a small scraper or a
  page-change watcher. Public and legal, but more parsers to maintain.
- **Cheapest test:** List 25 East TN agencies' bid pages (2 hours). Email 10
  small vendors a free weekly digest for 3 weeks, then ask for $29–49/mo.

### G. Tax-sale and foreclosure lists

PropertyRadar/ForeclosureRadar lists $49/mo, and Tax Sale Resources sells
nationwide lists. Tennessee tax sales run county by county through the Clerk
& Master, often as PDFs. The demand is real but seasonal and lumpy, and
investors already use the national tools. Worth a look later; same
`new_item` engine.

### J. TVA lake levels, and I. whitewater releases

These reuse data you will already ingest, at almost no extra cost. I found
no sign that anyone pays for either. TVA's winter drawdown is predictable
(lakes reach winter levels by Jan 1, and Norris drops about 29 ft).
American Whitewater already offers free reach alerts, and paddlers are
price-sensitive. **Use both as free tiers or SEO pages that feed the paid
tailwater product.** Don't build them as separate products.

### D. Campsite and wilderness-permit cancellations

People clearly pay: Campnab charges $10–20 per scan or memberships from
$10/mo, and Campsite Sniper Pro is $24.99/yr. But Campflare is free and
partnered with Hipcamp, and Recreation.gov added its own availability
alerts. Recreation.gov also says it has "multiple defenses" against bots,
and its official data feed (RIDB) is not a real-time availability API. The
local idea, LeConte Lodge, books by lottery and phone, not a scrapeable
site. **Skip.**

### K. TWRA hunting reminders

goHUNT Insider is $169/yr, and onX Elite bundles "HuntReminder" deadline
alerts. Hunters pay for bundles, not for reminders alone. This is already in
the plan as a later extension. Keep it there, gated on the 10 hunter
interviews the plan describes.

### H. Court dockets

Federal dockets are covered: CourtListener gives free and paid docket and
search alerts, and law firms pay for PacerPro and Docket Alarm. Tennessee
state courts use county systems that differ from each other, some behind
paywalls. Buyers would pay, but the data work is heavy and the buyers
(lawyers) are slow to sell to. **Skip.**

### L, E, F. Consumer weather, appointment slots, award flights

The willingness to pay is proven, and each space has a dominant player:

- Weather: OpenSnow ($49.99/yr), aurora apps ($1–5/mo), Watch Duty ($25/yr,
  core alerts free).
- Appointments: Appointment Scanner ($29 per month of alerts), Global Entry
  Spotter ($25).
- Award flights: seats.aero ($109.99/yr).

Appointment and airline data sources actively block bots. **Skip all
three.**

### A note on generic tools

Visualping (free, ~$10/mo Personal, $100+/mo Business) and similar tools
already let anyone watch any web page. So the product can't be "we watch a
page." It has to be **curation**: the right sources already wired up,
parsed into meaning ("generation starts at 2 p.m.", "new pool permit in
Farragut"), with sensible defaults.

## The tests

Budget: about 6–8 hours a week total, fitting around the job search.

### Test 1: tailwater concierge (2 weeks, start now)

1. A one-page site (no app) with three things:
   - an email waitlist with a river picker (Clinch, South Holston, Watauga,
     Holston, Hiwassee, Caney Fork)
   - a **$45/yr "founding angler" Stripe Payment Link** (refundable)
   - one line: "Get a text/email when TVA changes tomorrow's schedule."
2. Post 3–4 times: East TN fly-fishing Facebook groups, r/flyfishing and
   r/Tennessee where allowed, and a local TU chapter. Make each post useful
   ("here's how to read the Norris schedule"), not an ad.
3. Concierge delivery: for the people who sign up, send the alerts by email
   or push yourself, or with a 50-line cron script. **Skip Twilio for now:**
   toll-free verification takes weeks and costs money before you know
   anyone wants this.
4. Message 3 fly shops or guides on the Clinch and South Holston: "Would
   your clients use this? Would you put a link on your report page?"

**Go** if, within 2 weeks of the first post, you get ≥10 paid founding
preorders **or** ≥75 waitlist signups plus ≥1 shop/guide partner. **Kill or
shrink to a free funnel** if you get <3 preorders and <30 signups.

### Test 2: permit leads (2–3 weeks, in parallel)

1. Find out whether Knoxville/Knox County permit data is accessible and how
   fresh it is (1 hour). If not, switch this slot to Test 3 (bids).
2. Pull last week's residential permits by hand into a spreadsheet: type,
   address, valuation, contractor of record.
3. Call or email 15 local businesses in 3 trades (e.g. pools, fencing,
   solar). Offer a free weekly list for 3 weeks, then $49/mo.

**Go** if ≥3 of 15 agree to pay after the trial. **Kill** if fewer than 5
even want the free trial.

### Test 3 (backup): East TN bids

The same shape as Test 2. List the bid pages of 25 agencies, send a free
weekly digest to 10 vendors, then ask for $29–49/mo. **Go** at ≥3 paying.

## What this means for the build

- **Don't build the Elm app or Twilio integration until a test passes.**
  Tests 1–3 need only an email list, a Stripe Payment Link, and the engine
  running a source on a timer. That is roughly what this repo's skeleton
  already does.
- If a B2B test wins, the product becomes a **weekly or daily email digest
  with a filter UI**. SMS stops mattering, and a few server-rendered pages
  may be enough before you need Elm.
- The architecture doesn't change. `new_item` and `digest` are the two
  pieces to add, and they work for every vertical above.

## Sources

**Tailwater baseline**
- [TVA Lake Info, App Store listing (reviews ask for generation alerts)](https://apps.apple.com/us/app/tva-lake-info/id440331543)
- [TVA Lake Info app page](https://tva.com/environment/lake-levels/tva-lake-info-app)
- [TVA Lake Info news (Nov 2025 system upgrade)](https://www.tva.com/newsroom/lake-info-news)
- [Alabama Power Shorelines app (free generation alerts)](https://apps.apple.com/us/app/smart-lakes/id895832822)
- [Ozark Anglers: free SMS generation/cfs utility](https://forums.ozarkanglers.com/topic/73473-river-guage-app)
- [Current: Fishing, App Store (Pro pricing)](https://apps.apple.com/app/id6760433517)
- [USGS NextGen WaterAlert rollout](https://waterdata.usgs.gov/blog/wateralert-post-rollout)
- [USGS WaterServices decommission](https://waterdata.usgs.gov/blog/api-waterservices-decom)
- [Southwestern Power Administration schedules](https://www.energy.gov/swpa)

**Permits, bids, tax sales**
- [JLC: pulled permits as a source of leads](https://www.jlconline.com/business/sales-marketing/pulled-permits-as-a-source-of-leads/)
- [PermitGrab on SaaSHub](https://www.saashub.com/permitgrab)
- [DataSignal AI, contractor plans](https://datasignalai.pages.dev/contractors)
- [BidNet Direct vendor solutions](https://bidnetdirect.com/vendor-solutions)
- [City of Knoxville bids page](https://www.knoxvilletn.gov/bids)
- [Tennessee GO-BID resources](https://www.tn.gov/generalservices/procurement/central-procurement-office--cpo-/go-bid/go-bid_resources.html)
- [Civic IQ: BidNet Direct pricing comparison](https://civiciq.com/blog/civic-iq-bidnet-direct-pricing)
- [ForeclosureRadar / PropertyRadar](https://propertyradar.com/foreclosureradar)
- [Tax Sale Resources FAQ](https://taxsaleresources.com/faqs.aspx)

**Campsites and permits**
- [Campnab pricing](https://campnab.com/pricing) and [plan guide](https://campnab.com/blog/which-campnab-plan-is-right-for-you)
- [Campflare FAQ (free alerts)](https://campflare.com/faq)
- [Hipcamp alerts (Campflare partnership)](https://support.hipcamp.com/hc/en-us/articles/18625879387412-What-are-Hipcamp-Alerts)
- [Mental Floss: national parks add reservation alerts](https://www.mentalfloss.com/posts/national-park-availability-alerts)
- [Recreation.gov FAQ (bot defenses)](https://recreation.gov/faq)
- [Recreation.gov: use our data (RIDB)](https://recreation.gov/use-our-data)
- [LeConte Lodge reservations](https://www.lecontelodge.com/reservations/)

**Hunting, whitewater, lakes**
- [goHUNT Insider](https://www.gohunt.com/learn/join-gohunt)
- [onX HuntReminder (Elite)](https://www.onxmaps.com/hunt/app/elite/benefits/huntreminder)
- [American Whitewater, Southeast](https://www.americanwhitewater.org/content/Regional/view/region/SE)
- [Carolina Canoe Club release links](https://www.carolinacanoeclub.org/links/releases/)
- [TVA: understanding the drawdown](https://tva.com/environment/managing-the-river/flood-management/understanding-the-drawdown)

**Courts, weather, travel, generic monitors**
- [CourtListener alerts help](https://courtlistener.com/help/alerts/)
- [Free Law Project: RECAP search alerts](https://free.law/2025/06/18/recap-search-alerts-for-pacer/)
- [OpenSnow 2025–26 plan update](https://support.opensnow.com/subscription/updates-to-our-subscription-plans-for-2025-2026)
- [Watch Duty: is it free?](https://support.watchduty.org/hc/en-us/articles/17546150392333-Is-Watch-Duty-Free)
- [Northern Light Aurora Forecast, App Store](https://apps.apple.com/app/id1092949787)
- [Thrifty Traveler: Appointment Scanner](https://thriftytraveler.com/reviews/travel/appointment-scanner-global-entry-interview/)
- [Upgraded Points: seats.aero price increase](https://upgradedpoints.com/news/seats-aero-price-increase)
- [Visualping pricing explained](https://visualping.io/blog/visualping-pricing-explained)

## Not verified here

- Whether Knoxville/Knox County permit data has a usable portal or export.
- Current TVA page and feed format. The sandbox could not reach TVA or USGS.
- Exact current prices. Several sources disagreed; the figures above use the
  most recent one.
- No live community posts were read (Reddit/Facebook search returned
  nothing useful), so the angler demand signal rests on the App Store review
  and the free tools people built. Test 1 is what fills this gap.
