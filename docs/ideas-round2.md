# Round 2: three alert ideas further afield

_2026-12-19. Each idea is built on what killed rounds 1–2: data that's
public online gets collected by someone else (probate notices, permits,
bids). So each moat below is one of: **data we generate**, **data that
takes a records request or court filing to get**, or **a hard
transformation** (reading messy documents with ML)._

Each idea is red-teamed in sequence below.

---

## A. Smokies cabin guardian: sensor alerts for short-term rental (STR) managers

**Alert:** a text or call to the cabin manager when a Gatlinburg, Pigeon
Forge or Sevier County cabin has:
- a pipe-freeze risk (inside temp under 45°F)
- a water leak
- a power or internet outage
- a hot tub out of temperature range
- a noise or occupancy breach (party detection)

**The moat is the data:** it comes from sensors **we install and own**.
Nobody else has it.

- **Buyer:** STR management companies managing dozens to hundreds of
  cabins, and owners of a few cabins.
- **Why they pay:** frozen pipes or a hot tub failure mean refunds, bad
  reviews and damage claims, and cabins sit vacant between stays in winter.
- **Price idea:** $15–25 per cabin per month, plus hardware at cost.
- **Concierge test:** install off-the-shelf sensors in 5 cabins for one
  manager. Joe watches the alerts and calls the manager himself.
- **Context:**
  - Unincorporated Sevier County has required STR permits since 2024.
  - Pigeon Forge processed 1,200+ new STR applications in 2025.

## B. Tennessee tax-sale surplus funds alerts

**Alert:** when a Tennessee county tax sale produces **excess proceeds**
(money left over after the tax debt), notify the buyer with the parcel,
the former owner, the amount, and the claim deadline and process.

- **Buyer:** surplus-recovery firms, probate and real estate attorneys,
  and heir-search firms.
- **Why they pay:** each claim can be worth thousands. Former owners and
  heirs often don't know the money exists.
- **The moat:** the data sits in Chancery Court tax-suit files and Clerk &
  Master records, county by county (95 counties). It takes records requests
  and court-file reading.
- **Legal backdrop:** *Tyler v. Hennepin* (2023) made surplus a protected
  property right. T.C.A. § 67-5-2702 sets the claim procedure, and Tennessee
  courts are actively deciding these claims.
- **Price idea:** $99–299 per county per month, or per-lead pricing.
- **Concierge test:** one records request each to Knox, Blount and Sevier
  Clerk & Masters for 2025–26 tax-sale excess proceeds. Then call 10
  surplus-recovery firms with the real list.

## C. Land-use agenda alerts: rezonings and variances near what you care about

**Alert:** an ML pipeline reads planning commission, Board of Zoning
Appeals and city council agendas, staff reports and minutes for ~15 East
TN jurisdictions. It alerts when a rezoning, variance, subdivision plat or
annexation touches a parcel, road or area the customer watches. The alert
includes a summary, the hearing date and a link.

- **Buyer:** commercial real estate brokers, developers and builders,
  land-use attorneys, and businesses watching competitors' sites.
  Neighborhood groups are a free-tier funnel.
- **The moat:** the transformation. Agendas are scanned PDFs with parcel
  IDs buried in staff reports. Matching them to a customer's watch area
  takes parsing, geocoding and summarizing, which fits Joe's ML skills.
- **Price idea:** $99–299/mo per firm.
- **Concierge test:** Joe reads the next month of Knox Planning, Knoxville
  BZA and Farragut agendas by hand. He sends 10 brokers or developers a
  "what's coming near your listings" brief, then asks for a paid pilot.

---

## Red team results

_(filled in below as each review finishes)_

### A. Cabin guardian: **DROP**

- **The "data we generate" moat isn't one.** A YoLink leak-and-freeze
  sensor costs $23.99 plus a $59.99 hub
  ([Walmart](https://www.walmart.com/ip/10285609357)). Ting's frozen-pipe
  alerts are free to State Farm customers
  ([Whisker Labs](https://www.whiskerlabs.com/introducing-frozen-pipe-alerts-and-early-prevention-with-ting)).
  Hot tub makers ship remote alerts
  ([Jacuzzi SmartTub](https://www.jacuzzi.com/smarttub.html)).
- **Incumbents are cheaper:** Minut $5–10 per home
  ([Minut](https://minut.com/pricing)), NoiseAware $15
  ([NoiseAware](https://noiseaware.com/?p=9569)). Vacasa bundles noise
  monitoring and a smart lock free
  ([Vacasa](https://www.vacasa.com/property-management/smart-home-package-for-homeowners)).
- **The market is shrinking.** Pigeon Forge active supply fell 27% in a
  year ([AirDNA](https://www.airdna.co/vacation-rental-data/app/us/tennessee/pigeon-forge/supply)),
  and operators report revenue down 22%
  ([BiggerPockets](https://www.biggerpockets.com/forums/530/topics/1261896-sevier-county-revenue-down-22-this-year)).
- **It's an installer business, not a data one.** It means truck rolls,
  batteries, weak mountain connectivity, liability for a missed freeze, and
  no ML.
- **Kill test, if wanted:** call 5 local managers. It's dead if 3 or more
  already use a system, or none will sign a paid 20-cabin pilot.

### B. Tax-sale surplus alerts: **DROP**

- **The data is public by law.** The clerk must file a report of sale with
  each winning bid within 5 business days (T.C.A. § 67-5-2501,
  [FindLaw](https://codes.findlaw.com/tn/title-67-taxes-and-licenses/tn-code-sect-67-5-2501/)).
  Minimum bids are posted before the sale, so surplus is simple
  subtraction. Blount hands out its excess-proceeds list on request
  ([Blount](https://blounttn.gov/2175/Excess-Proceeds)). Excess Elite
  already sells overage lists at $97–300/mo
  ([Excess Elite](https://excesselite.com); TN coverage unverified).
- **It preys on distressed people, the same red line as probate.**
  - Owners can claim with a $25 motion; finders charge 20–75%.
  - NJ Consumer Affairs warns about this
    ([NJ](https://www.gloucestercountynj.gov/DocumentCenter/View/14910/NJ-Consumer-Affairs-Surplus-Funds-Scam-Sheet)),
    and Indiana caps finder fees at 10%
    ([HousingWire](https://www.housingwire.com/articles/36826-indiana-ag-warns-residents-of-homeowner-tax-sale-scam/)).
  - State law already requires notifying the parties about any remainder
    (§ 67-5-2502).
- **The volume is thin.**
  - There's a 1-year redemption period, and lienholders come first.
  - Metro Nashville often buys unbid parcels, leaving no surplus
    ([Davidson](https://chanceryclerkandmaster.nashville.gov/fees/delinquent-tax-sales/)).
  - Knox Tax Sale 25 had 342 parcels in total.
- **The buyers are course-buyers who churn**
  ([BiggerPockets](https://www.biggerpockets.com/forums/56/topics/429755-bob-diamond-overage-business),
  [Trustpilot](https://ca.trustpilot.com/review/surplusfund.com?page=5)).
- **Tyler v. Hennepin changed nothing in TN.** Tennessee already returned
  surplus
  ([Kiplinger](https://www.kiplinger.com/taxes/tyler-home-equity-supreme-court-case)).

### C. Land-use agenda alerts: **DROP**

- **Crowded, including East TN.**
  - Citizen Portal sells topic alerts for $15/mo
    ([pricing](https://citizenportal.ai/memberships)) and already writes up
    Knox County rezonings
    ([example](https://citizenportal.ai/articles/7445564/Tennessee/Knox-County/Knox-County-approves-several-rezoning-requests-one-item-deferred))
    and Blount plats.
  - GatherGov has development-pipeline pages for Knoxville, Farragut and
    Oak Ridge
    ([Knoxville](https://www.gathergov.com/municipalities/knoxville-tn/development-pipeline)).
  - Hamlet covers 3,000+ government bodies
    ([PublicCEO](https://www.publicceo.com/2026/02/hamlet-launches-nationwide-public-meeting-coverage-over-3000-local-governments-videos-now-discoverable/)),
    and Prophetic CouncilAI covers 3,500+ with parcel matching
    ([CRE Daily](https://www.credaily.com/?p=224653)).
- **Knox Planning gives it away.** It has agenda email subscriptions
  ([agenda](https://www.knoxplanning.org/agenda)), a KGIS case map with
  ~20,000 cases
  ([KGIS](https://www.kgis.org/portal/Home/TabId/88/ArtMID/468/ArticleID/4872/MPC-launches-a-new-Case-Mapping-Viewer.aspx)),
  and per-case pages. Owners within 300 ft get postcards, and signs and
  newspaper notices are required by law
  ([keep-up](https://knoxplanning.org/keep-up)).
- **Tiny volume:** 141 rezoning approvals in Knox in all of 2025, about 12
  a month
  ([2025 report](https://knoxplanning.org/news/2026/0609/855/2025-development-activity-report-available)).
- **The buyers are the applicants.** Attorneys and engineers run these
  cases. The "scanned PDF / buried parcel ID" moat is false for Knox.

---

## What 8 killed ideas teach us

Tailwaters (weak payer), probate (rent-seeking), permits, bids, cabins, tax
surplus and land use all died for the same reasons:

1. **Public online data gets collected by someone else.** National
   AI-powered players now reach even small East TN towns, often free or
   about $15/mo.
2. **Local volume is tiny.** One region yields a few events a month per
   buyer.
3. **The buyers are already in the loop** through postcards, networks, or
   being the applicant themselves.

The only data that no review found collected anywhere needs a **records
request or a relationship**: probate filings from the clerk, and bid
results showing current contract holders. Those requests are drafted in
[records-requests.md](records-requests.md).

---

## D. Opt-in text alerts for dumbphones: **DROP as a consumer product**

_Idea: people text a keyword to subscribe to public feeds (weather, air
quality, rivers, TVA) as SMS, for $3–5/mo._

- **Every feed already has a free or cheaper text channel:**
  - iAlert's daily forecast by text is $2.25/mo
    ([iAlert](https://ialert.com/services/daily-forecast-alerts.php)).
  - WeatherUSA sends county alerts free
    ([WeatherUSA](https://weatherusa.net/alerts)).
  - USGS WaterAlert texts free, about 5M texts in FY25
    ([USGS](https://accounts.waterdata.usgs.gov/wateralert/service)).
  - EnviroFlash sends air-quality texts free.
  - Knox County Everbridge alerts are free
    ([WBIR](https://wbir.com/article/news/local/emergency-alerts-signup-in-east-tennessee/51-c1b21cf8-ce5b-42f2-84b6-ba370a251e36)).
  - The government's emergency alerts (WEA) reach every phone
    ([NWS](https://weather.gov/wrn/wea)).
- **The phones are absorbing the need.**
  - The Mudita Kompakt has a weather app.
  - The Light Phone III has a Tool Library of 40+ tools, open to outside
    developers
    ([Android Authority](https://androidauthority.com/light-phone-app-store-tool-library-3743798)).
- **The market is small, and the headline number is weak.**
  - The 148% figure comes from an unverifiable source.
  - North America bought 1.7M feature phones in 2025
    ([Counterpoint](https://counterpointresearch.com/jp/insights/Dumbphones%20are%20getting%20smarter%20and%20more%20premium.%20Are%20they%20the%20solution%20for%20disillusioned%20phone%20addicts)).
  - r/dumbphones had ~50k members in 2024.
  - Paid SMS assistants (NoSurfSMS, ai2006) already target this crowd.
- **The math is a hobby.**
  - Texts cost about $0.40–0.80 per user per month
    ([Twilio pricing](https://www.twilio.com/en-us/sms/pricing/us)), on top
    of card fees.
  - A sole-proprietor carrier registration is capped at 1 number
    ([Twilio](https://www.twilio.com/docs/messaging/compliance/a2p-10dlc/direct-sole-proprietor-registration-overview-new%20experience)).
  - Reaching $2k/mo would take about 800–1,000 subscribers.
- **Salvage the red team points to:** TVA/USACE release plus gauge texts for
  specific tailwaters, sold B2B to 3–5 fly shops or outfitters at
  $25–50/mo to forward to guides and clients. That's the original
  tailwater "Guide plan". It likely stays under $2k/mo, so treat it as a
  portfolio piece for the engine, not a business.
