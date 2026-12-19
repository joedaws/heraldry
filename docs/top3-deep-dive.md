# Top 3 lucrative alert businesses, and how to prove someone will pay

_Researched 2026-12-19. Builds on [validation.md](validation.md), which
answered a different question ("what fits a side project?"). This doc asks
what can **make real money**, and how to prove payment with cold calls
before building._

> **Status (2026-12-19, later): permit leads and bids are dropped (see
> permits/red-team.md, bids/red-team.md). Next step: the records requests
> in [records-requests.md](records-requests.md).** Earlier status:
> working on #2, permit leads. Probate is
> paused: the only easy data source is a free newspaper page, so reselling
> it would feel like rent-seeking. Permit work:
> [permits/call-sheet.md](permits/call-sheet.md),
> [permits/data-access.md](permits/data-access.md).

## Bottom line

| Rank | Idea | Buyer | Proven price today | Your edge |
|---|---|---|---|---|
| **1** | **Probate (plus tax-suit) seller-lead alerts for East TN real-estate investors** | Wholesalers, flippers, "we buy houses" firms, probate-focused realtors | **$49–$300+ per county per month** | Knox County probate records are **on-site or by mail only**. National vendors can't easily get them; you can. |
| **2** | **New-construction and permit lead alerts for Knox-area trades** | Fence, pool, landscaping, gutters, blinds, security, solar, insurance agents | **$96–$149/mo** (PermitGrab, Construction Monitor, DataSignal) | Knoxville publishes permits and a **daily inspections list**, so you can alert on *project stage* ("final inspection passed → owner moving in"). |
| **3** | **Regional public bid / RFP alerts for small contractors and vendors** | Paving, janitorial, IT, printing, engineering, landscaping firms | BidPrime reportedly **$4,600–$9,500/yr**, and small firms complain it's too expensive | Long-tail agencies (utility districts, school systems, small counties) post on their own sites. Your ML skills make messy pages and PDFs parseable. |

**Why these three:** each one is B2B, so buyers expense it. Each already
has proof of payment at $50–$800/mo. Each runs on public records. Each is
**cold-callable**: the buyers are small business owners who answer their
own phones. And each fits the engine as a `new_item` rule plus a weekly
digest.

**Order to test:** #1 first. One courthouse trip and 20 calls answer it.
Test #2 in the same weeks (its data is online). Hold #3 until one of the
first two is paying; it costs the most to build.

**What dropped out:**

- **Tailwaters:** fun, but the ceiling is about $2k/mo at 420 subscribers.
  Not lucrative. Keep it as a hobby or free funnel.
- **Hail alerts for roofers:** proven spend ($999–$1,999/yr at Interactive
  Hail Maps), but a price war (Haildrive $29.99/mo, HailScore $49/mo, free
  LiveHailReports) and little hail in East TN.
- **Grant alerts:** Instrumentl is strong at $299+/mo, and nonprofits buy
  slowly.
- **New-LLC leads:** commoditized, at $1–$4 per 1,000 records on Apify.
- **Pre-foreclosure lists:** LeadCruncher sells *all of Tennessee* for
  $40/mo, and BatchLeads already covers Knoxville. Include them free in #1;
  don't sell them.

## Which signals count as proof

Rank every signal from a call by strength, and **count only the top two**:

1. **They paid.** A Stripe Payment Link charged after you delivered a real
   sample.
2. **A deposit, or a signed letter of intent naming a price.**
3. A scheduled follow-up, plus they told you **what they pay today and to
   whom**. Useful, but not proof.
4. "Sounds great, send me info." This is noise.

Rule of thumb from *The Mom Test*: ask about their past behavior and
current spend, not about whether they like your idea. A paid pre-order is
the only validation that money changed hands.

---

## 1. Probate seller-lead alerts (East TN)

**The product:** a weekly or daily alert with each new estate opened in
Knox County (later Blount, Sevier, Anderson, Loudon). Each record has:

- the decedent
- the personal representative's name and mailing address
- the decedent's real property, joined from the county parcel records:
  address, assessed value, mortgage/lien hints
- the filing date and case number

Add a free bonus feed: pre-foreclosure (trustee-sale) notices and the
annual tax-suit list. Paid add-on later: skip-traced phone numbers.

**Proof people pay:**

- Per-county probate subscriptions run about **$99–$299 per county per
  month**; large counties $300–$1,200+.
- Named vendors:
  - ProbateFeed: from $49/county/mo
  - US Probate Leads: ~$75/mo for small counties
  - EstateLark: $99/mo
  - ProbateData: $147/mo for one county, $347/mo for two counties, $847/mo
    for three
  - One quote: $599/mo for Lee County, FL
- Investors already pay for the wider data stack: PropStream $99 / $199 /
  $699 per month.
- The DIY alternative is **4–8 hours per county per month at the
  courthouse**. That labor is what you are selling.

> **Update (2026-12-19):** the court file is offline, but the *Knoxville
> Focus* posts probate Notice to Creditors entries online every week, with
> the personal representative's name and address. So a sample can be built
> from home, but the moat is weaker than described below: the edge is now
> the property match, speed and completeness. Details:
> [probate/records-access.md](probate/records-access.md). Call sheet:
> [probate/call-sheet.md](probate/call-sheet.md).

**The data, and why it's a moat:**

- **Probate:** Knox County Chancery Court's Probate Division (400 Main St,
  Suite 352; 865-215-2389) gives access **on-site or by mail**. Copies are
  $0.50/page. I found no online docket.
  - First task: ask the clerk whether they keep a new-filings index or
    report you can get regularly, and whether there's a public terminal.
  - Offline access keeps national scrapers out, and it is why local probate
    lists sell well above statewide pre-foreclosure data.
- **Tax suit:** each year (Feb 1 to Apr 1) the delinquent-tax attorney
  files suit in Chancery Court. **Exhibit A lists every delinquent
  property and owner.** The sale runs in June.
- **Pre-foreclosure:** Tennessee is a non-judicial state. Trustee-sale
  notices run in the *Knoxville Focus* and on tnpublicnotice.com and
  foreclosurestn.com. These are easy to automate, which is also why they
  sell cheap.
- **Codes and blight:** Knoxville has a blight dashboard and a Record
  Search. Ask the Open Data contact for a violations extract.

**Competitors and your wedge:** national probate vendors (and BatchLeads
for pre-foreclosure). Win on:

1. Knox County data the national players can't get cheaply
2. Speed: daily, not monthly
3. Records already joined to the property, ready to mail
4. An optional **exclusive tier**: at most N buyers per county, at 2–3× the
   price. Many probate vendors already sell this way.

**Revenue math:**

| Customers | Price | MRR |
|---|---|---|
| 20 | $149/mo, one county | ~$3,000 |
| 5 exclusive | $399/mo | +$2,000 |
| + 3 more counties | (same as above) | toward ~$8–10k |

Costs: your weekly courthouse time (or a paid runner), copies, and email.

**Risks:**

- **Labor:** if the clerk has no index, collection is manual. Price for it,
  or hire a runner at about $20/hr.
- **Reputation:** these are grieving families. Publish a short buyer code
  of conduct (no contact in the first 2–3 weeks, mail before phone), and
  turn away buyers who abuse it.
- **Churn:** investors start and stop. Push annual billing.

**Validation plan (2 weeks, about 8 hours):**

1. **Get the data (2 hrs):** one courthouse visit. Pull the last 2 weeks of
   new estate filings by hand. Join addresses from the parcel search. This
   is your sample list.
2. **Build a call list (1 hr), 30 names from:**
   - Google "we buy houses Knoxville"
   - bandit signs
   - the Knox REIA and GRID Knoxville member/speaker pages (GRID says 300+
     local members)
   - BiggerPockets Knoxville forum posters
3. **Call 20–30 (3 hrs).** Script below. Go to the next Knox REIA or GRID
   meetup and pitch it in person.
4. **Send the real sample** to everyone who says yes. Two days later, send
   a **$99/mo founding price** link (locked for life, cancel anytime).

**Go:** ≥5 paid within 14 days of the samples going out. **Strong go:**
≥2 ask about exclusivity. **Kill:** <2 paid after 25 real conversations.

---

## 2. Permit and new-construction lead alerts (Knox area)

**The product:** a daily or weekly alert, filtered by trade and area.
Triggers:

- new residential permits (new home, pool, addition, demolition)
- **stage triggers** from the daily inspections list ("framing passed",
  "final passed → occupancy soon")
- commercial permits from Knox County's monthly report

Each alert includes the builder or contractor of record, because subs sell
to builders.

**Proof people pay:**

- PermitGrab $149/mo flat (800+ cities)
- Construction Monitor ~$96/mo
- DataSignal $99–$499/mo
- Shovels ~$599/mo (API)
- Enterprise players (Dodge, ConstructConnect) $7–12k/yr
- Trade press treats pulled permits as a standard lead source
- Your buyers already pay per lead on Angi and HomeAdvisor. Ask them what
  they spend; that is your price anchor.

**The data:**

- Knoxville's permits portal (permits.knoxvilletn.gov) has permit search
  and online applications.
- The City Record Search covers "certain permits", mostly 2016–present.
- A **daily inspections list PDF** is published.
- Knox County posts monthly commercial permit reports (PDF). Farragut is
  separate.
- Knoxville-Knox County Planning compiles all three.
- It's all public. The first check (1 hr) is how fresh the data is and how
  complete residential coverage is. Ask the Open Data contact for a
  standing extract.

**Competitors and your wedge:** national aggregators sell generic permit
rows. Win on:

1. **Stage-based timing** (inspections)
2. **Trade-specific filters and wording** ("pool permit in Farragut,
   builder X")
3. A local price ($49–$79)
4. Builder relationship data: which builders pull the most permits, as a
   B2B prospect list

**Revenue math:** 50 subscribers × $79/mo = **~$4k MRR**. Each trade is a
separate market. Ten trades × five buyers each is realistic in a metro of
~900k. Next, expand to Chattanooga, Tri-Cities and Nashville. The engine
work is reused; each new city is one more source.

**Risks:**

- Portal format changes. Mitigate with saved-fixture tests and freshness
  alarms (already in the engine).
- Some trades care only about addresses they can't legally contact
  cold-by-phone. Steer them to mail and door-knocking.

**Validation plan (2–3 weeks, about 8 hours):**

1. **Build a sample (2 hrs):** last week's residential permits plus
   today's inspections, in a clean one-page list for one trade.
2. **Build a call list (1 hr):** 40 businesses from Google Maps across 4
   trades: pools, fencing, landscaping/irrigation, blinds/closets.
3. **Call 25 (3 hrs).** Key questions: "Where did your last 10 jobs come
   from?" "What did you spend on leads last month?" "Do you work with
   builders or homeowners?"
4. **Offer two free weekly lists, then $79/mo** ($49 founding).

**Go:** ≥5 paid. **Kill:** fewer than 8 accept the free sample. That
would mean this isn't how they find work.

---

## 3. Regional bid / RFP alerts

**The product:** for each business, alerts for new solicitations matching
its trade codes and keywords across Tennessee agencies (expand to KY, NC,
VA, GA). Also alert on **addenda and due-date changes** (the engine's
`changed` rule) and on **bid results** (who won, at what price). Deliver a
daily digest plus one alert per hot match.

**Proof people pay:**

- BidPrime is reportedly **$4,600–$9,500/yr** (from a published plan PDF;
  BidPrime itself is quote-only).
- GovSpend and GovWin are annual contracts in the thousands.
- G2 reviewers say BidPrime's "pricing feels high especially for small
  firms."
- That complaint is the wedge: a **$59–$99/mo regional** product for firms
  that bid locally.

**The data:**

- The free TN state portal and BidNet Direct's free tier cover the big
  agencies. Note that BidNet's free tier means the City of Knoxville alone
  isn't worth paying for.
- The value is in the hundreds of **utility districts, school systems,
  housing authorities and small counties** that post PDFs on their own
  sites.
- Each one is a source. This is where an ML engineer shines: LLM-assisted
  field extraction (title, due date, NIGP category, pre-bid meeting) from
  messy pages and PDFs.

**Competitors and your wedge:** national aggregators are expensive and
patchy on the long tail. Win on regional depth, price, and change/result
alerts.

**Revenue math:** 60 × $79/mo = **~$4.7k MRR** in Tennessee alone, with a
clear multi-state ceiling. This has the highest upside of the three, and
the most build: 50–200 sources.

**The best call list of all:** **bid tabulations** are public. They name
every company that bid on past jobs. So you call firms that have
*demonstrably* bid on public work recently, not guesses.

**Validation plan (3 weeks, about 10 hours):**

1. **List 40 East TN agencies' bid pages (2 hrs).** Pick 2–3 trades with
   lots of postings (paving, janitorial, IT).
2. **Pull 10 recent bid tabulations (1 hr)** and extract 40 bidders.
3. **Call 25 (3 hrs).** Ask: "How do you find bids now? Have you ever
   missed one you'd have bid on? What do you pay BidPrime/BidNet/GovSpend,
   or why not?"
4. **Send a hand-built 2-week digest for their trade, then $79/mo.**

**Go:** ≥4 paid, or ≥2 who say they'd drop a $5k/yr tool for it. **Kill:**
most say "the state portal and BidNet free tier are enough."

---

## Cold-call playbook (all three)

**Before you dial:** for each lead, have a one-page **real sample** ready
for their county or trade. A real list beats any description of one.

**Script (about 2 minutes):**

> Hi, is this [name]? This is Joe. I'm in Knoxville putting together a
> [weekly list of new probate filings in Knox County / new pool permits
> and final inspections / new bids for paving in East TN]. I'm not selling
> anything today. I'm trying to learn how folks like you find these now.
> Got two minutes?

1. "How do you find [these] today?" Then: "When did you last get one that
   way?"
2. "What did you spend on lists or leads last month, and with whom?"
3. "What's wrong with it?" (late, incomplete, shared with everyone, too
   pricey)
4. "If I sent you this week's actual list for [area], free, would you look
   at it?" Get their email.

**After the sample (day 2–3):**

> Did anything on it look worth chasing? I'm opening 10 founding spots at
> [$99/mo], locked for life, cancel anytime. Here's the link.

**Log every call** in one sheet:

- name, business, trade, county
- current source, current monthly spend
- pain (1–5)
- sample sent (Y/N), paid (Y/N), objection

What you'll learn most from: the spend column, and the objections from
people who saw a real sample and didn't pay.

**Expectations:** roughly 1 in 4 dials reaches a real conversation. Plan
on 60–100 dials per idea to get 20–25 conversations.

**Rules:**

- Dial by hand, and don't cold-text. The TCPA restricts autodialed and
  prerecorded calls and texts.
- Some small businesses use personal cell numbers. If anyone asks, stop
  and add them to a do-not-call list.
- Be honest that you're early.

## Three-week schedule (fits around the job search)

| Week | Hours | Do |
|---|---|---|
| 1 | ~6 | Courthouse visit: probate sample, plus ask the clerk about an index (#1). Permit and inspection sample (#2). Build both call lists. |
| 2 | ~8 | 20–25 calls each for #1 and #2. One investor meetup. Send samples. |
| 3 | ~5 | Send founding-price links. Follow up. Tally against the go/kill lines. |
| 4 | — | Build only the winner: `new_item` rule + digest email + its source. Start #3's agency list only if #1 or #2 is paying. |

## What this means for the code

All three need the same two engine pieces, in addition to what's on the
branch:

1. **`new_item` rule:** alert once per new record ID matching a filter
   (county, trade keywords, value range).
2. **Digest notifier:** a per-user daily or weekly email that bundles
   matches, with CSV export.

Then each idea is a set of sources: a probate intake (manual CSV upload
works at first), a Knoxville permits/inspections source, and later one
source per agency bid page. Payments are Stripe, and email is
Postmark/SES. These buyers don't need SMS, push or Elm to start.

## Not verified

- Whether the Knox probate clerk has an index or report you can get
  regularly, and its format.
- How fresh and complete Knoxville's residential permit data is, and its
  terms of use.
- BidPrime's price comes from one secondary source. Instrumentl's and
  vendors' ARR figures are third-party estimates.
- Whether national probate vendors already cover Knox County. Ask during
  calls ("who do you buy probate leads from?").

## Sources

**Probate and investor data**
- [Probate lead prices by county size (USLeadList)](https://usleadlist.com/resources/probate-leads-cost)
- [Probate lead companies compared (EstateLark)](https://estatelark.com/blog/probate-lead-companies-compared)
- [ProbateData pricing vs US Probate Leads](https://www.probatedata.com/blog/is-probatedata-com-worth-switching-to-from-us-probate-leads)
- [ProbateFeed](https://probatefeed.com/)
- [Top probate lead companies compared (Probate Mastery)](https://probatemastery.com/the-top-5-probate-lead-companies-and-comparison-chart/)
- [Probate lead providers in Florida (PocketLeads; Lee County quote)](https://pocketleads.ai/blog/best-probate-leads-florida)
- [PropStream 2026 pricing (Goliath Data)](https://goliathdata.com/is-propstream-worth-it-2026/)
- [Knox County Chancery: records access](https://knoxcounty.org/chancery/records_access.php), [record costs](https://knoxcounty.org/chancery/records_cost.php), [court offices](https://knoxcounty.org/chancery/court_offices.php)
- [Knox County Trustee: tax suit](https://knoxcounty.org/trustee/tax_suit.php), [tax sale](https://trustee.knoxcounty.org/services/tax-sale)
- [Knoxville Focus: foreclosure notice example](https://knoxfocus.com/?p=13182)
- [TN Secretary of State: foreclosure listing companies](https://sos.tn.gov/publications/foreclosure-listing-companies)
- [LeadCruncher: Tennessee pre-foreclosure data ($40/mo)](https://leadcruncher.com/foreclosure-data/locations/tennessee)
- [BatchLeads: Knoxville pre-foreclosures](https://batchleads.io/properties/preforeclosure/Knoxville-TN--)
- [Knoxville blight data](https://www.knoxvilletn.gov/government/opendata/blighted)
- [Knox REIA](https://www.meetup.com/knoxreia/events/312240200), [GRID Knoxville](https://www.meetup.com/grid-knoxville/)

**Permits**
- [Knoxville permits portal](https://permits.knoxvilletn.gov/Plans-Review-Permits)
- [Knoxville daily inspections list](https://permits.knoxvilletn.gov/files/assets/building/v/194/daily-inspections/daily-inspections-list.pdf)
- [Knoxville Open Data](https://www.knoxvilletn.gov/government/opendata)
- [Knox County monthly commercial permit report (example)](https://knoxcounty.org/codes/pdfs/permit_reports/CommercialBuildingPermitReport-07-2024.pdf)
- [Knoxville-Knox County Planning 2025 development activity report](https://archive.knoxplanning.org/locldata/devactrep/2025%20Development%20Activity%20Report.pdf)
- [PermitGrab (SaaSHub)](https://www.saashub.com/permitgrab), [DataSignal](https://datasignalai.pages.dev/contractors)
- [JLC: pulled permits as leads](https://www.jlconline.com/business/sales-marketing/pulled-permits-as-a-source-of-leads/)
- [Shovels on AWS Marketplace](https://aws.amazon.com/marketplace/pp/prodview-acu5gjcotmk4c)

**Bids**
- [G2: BidPrime reviews](https://www.g2.com/products/bidprime/reviews), [BidPrime vs GovSpend](https://www.g2.com/compare/bidprime-vs-govspend)
- [GovCon software pricing guide](https://govcontractfinder.com/tools/government-contracting-software-pricing-guide)
- [GovSpend FAQ](https://govspend.com/faq/)
- [Civic IQ: BidNet pricing](https://civiciq.com/blog/civic-iq-bidnet-direct-pricing)
- [City of Knoxville bids](https://www.knoxvilletn.gov/bids)

**Ideas that dropped out**
- [Hail tracking software costs (Hailmate)](https://hailmate.ai/blog/hail-tracking-software-cost)
- [HailTrace pricing (Roofing Software Guide)](https://roofingsoftwareguide.com/reviews/hailtrace-pricing/)
- [Haildrive pricing](https://haildrive.com/pricing)
- [Instrumentl pricing (Grantsights)](https://grantsights.com/blog/instrumentl-pricing), [Instrumentl ARR estimate (Latka)](https://getlatka.com/companies/instrumentl)
- [New business filings feeds (Apify)](https://apify.com/lergassy/us-business-filings)

**Validation method**
- [The Mom Test (Rob Fitzpatrick), PDF](https://theforge.mcmaster.ca/wp-content/uploads/2024/02/The-Mom-Test.pdf)
- [Harvard Innovation Labs: validate demand](https://innovationlabs.harvard.edu/how-to/validate-demand)
