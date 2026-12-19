# 07. Text-or-call line for small county offices

## Pitch (2 sentences)
A virtual line for county clerk, trustee and health-department counters: residents text a number, call it from a landline, or get added by staff, then wait in their truck until we text or call them back. It's sold the way a county buys things (invoice, PO, a monthly report for the commission), not as a $39 app built for barbershops.

## Who pays and how much
The county office pays from its operating budget. $199/mo per office (or $1,990/yr), with phone and SMS usage included. Ten offices gets to about $2k/mo. One county with satellite offices, like the Knox County Clerk, could be three to five of those.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| Waitwhile ([pricing](https://waitwhile.com/pricing/), [Capterra](https://www.capterra.com/p/152494/Waitwhile/pricing/)) | Free to ~$69/mo; Enterprise custom | Built for retail and self-serve. A reviewer said monthly plans don't fit occasional use. No voice joining. |
| NextMe ([Capterra](https://www.capterra.com/p/165482/NextMe/pricing/)) | $50–80/mo, SMS capped | SMS caps; only a sales call for government |
| eWAIT ([AlternativeTo](https://alternativeto.net/software/ewait/about)) | ~$9/mo | Phone joining for barbershops; no government packaging |
| QLess ([DMV/gov](https://qless.com/dmv)), Qtrac ([Hidalgo Co.](https://prnewswire.com/news-releases/qtrac-and-strategic-communications-announce-partnership-with-hidalgo-county-vital-records-department-301961731.html)), Qmatic ([court notice](https://sonoma.courts.ca.gov/sites/all/assets/pdfs/family-law/ClerksNoticeQmatic.pdf)) | Quote/RFP; kiosks | Too heavy and slow for a 3-window rural office |

Text-to-join county lines exist ([Lee Co. FL](https://www.floridabar.org/the-florida-bar-news/lee-county-clerk-now-offers-virtual-lines-for-court-services/), [Missoula](https://www.kpax.com/news/missoula-county/missoula-county-clerk-and-treasurer-adopt-new-online-wait-line-system)). I found none at TN county clerks. Those offices push online renewal ([Sevier](https://seviercountytn.gov/government/county_officials/sevier_county_clerk/vehicle_registration_renewal.php), [Knox](https://knoxcounty.org/clerk/motorvehicle)) or kiosks ([Morgan Co.](https://www.kioskmarketplace.com/news/morgan-county-tennessee-license-tag-renewal-kiosk-reduces-wait-time)), but titles and many other transactions still need the counter. Long tag/title waits have made the news ([Chattanooga](https://www.pressreader.com/usa/chattanooga-times-free-press/20200519/282016149520376)).

## The gap we'd own
Small public counters between those two price points:
- **Voice first:** older rural residents can join and get called back on a landline or flip phone.
- **Built for how counties buy:** under the small-purchase limit, invoiced, no RFP.
- **Routing by transaction type** (title vs. renewal vs. marriage license).
- **Wait-time estimates** that learn the month-end tag rush.
- **A monthly "minutes saved" report** the clerk can show the commission.

Honest caveat: the gap is in packaging and sales, not technology. Waitwhile could add a government plan.

## Why this stack/founder fits
- Erlang/OTP plus Twilio voice is telephony-grade, so the IVR, callbacks and a pile-up of simultaneous joins on the 1st of the month are a natural fit.
- Joe's ML covers the per-transaction wait estimates.
- Joe is in Knoxville, which is in reach of 30+ East TN counties.
- Little to build: one queue, an IVR and a staff screen in Elm.

## Customer-first test
Call the clerks in 10 East TN counties (Blount, Loudon, Anderson, Sevier, Roane, Jefferson…) and the Knox County Clerk's satellite-office manager. Offer a free 60-day pilot at one window, then $199/mo. A paid yes is a signed PO or a letter of intent for month 3 billing, before any code is written.

## Biggest risks
- **Slow government sales:** budget cycles, and commission approval for anything new.
- **The state already buys queuing:** [TN RFP 34901-01627](https://www.tn.gov/content/dam/tn/generalservices/documents/cpo/rfp-updates/34901-01627/34901-01627_Queuing_Amendment_2_Questions_and_Updates.pdf). So avoid driver services and target county offices only.
- **Fewer people waiting in line** as online renewal spreads.
- **Low price per office,** so it takes ~10 offices to reach $2k.
- **Support calls during office hours,** while Joe is job hunting.

## Red team

_Adversarial review, 2026-12-19. "Inference" marks reviewer estimates._

**Verdict:** WEAK. The "gap" is a sales pitch competing against vendors that already sell to clerks and are set up in a day. It gives a part-timer ten slow government sales cycles to get to $2k/mo.

**Fatal flaws** (ranked)
1. **Competitors already serve county clerks, cheaply and quickly.** Qtrac's Bullitt County (KY) Clerk case study shows text-to-join, live within a week, ~300 joins/day ([Qtrac](https://qtrac.com/case_studies/bullitt-county-clerks-office/)). Qminder lists the Okaloosa County Clerk and publishes $389/mo pricing with US SMS included ([Qminder gov](https://www.qminder.com/government), [pricing](https://qminder.com/pricing)). Qtrac's Starter tier claims setup in 24 hours ([Qtrac pricing](https://qtrac.com/?p=144)). Waitwhile has a government product page ([Waitwhile](https://waitwhile.com/government-waitlist)). "Too heavy and slow" is false. _Cheap disproof:_ ask 3 clerks whether Qtrac or Qminder has already pitched them.
2. **"None at TN county clerks" is contradicted by the proposal's own source.** That Chattanooga article says the clerk's office "used an app that alerts those in line" about their status and expected wait ([Times Free Press](https://www.pressreader.com/usa/chattanooga-times-free-press/20200519/282016149520376)). Knox's motor-vehicle page pushes "Why Wait in Line," steering people to online channels ([Knox Clerk](https://knoxcounty.org/clerk/motorvehicle)). The clerks' own strategy is to get rid of lines, not manage them.
3. **The math needs ~10 independently elected buyers.** Purchases under $25k (up to $50k with centralized purchasing) avoid sealed bids, but CTAS still advises three quotes "whenever possible" ([CTAS threshold](https://www.ctas.tennessee.edu/eli/dollar-threshold-chart), [CTAS 1983 law](https://www.ctas.tennessee.edu/eli/county-purchasing-law-1983)). _Inference:_ every office means a separate elected official, budget year and 3-quote file, and it's 6–12 months per logo. That makes month 3 billing a fantasy.
4. **Support isn't part-time.** A queue that breaks at 8:05am on the 1st of the month, with residents in a parking lot, needs a same-hour fix. _Inference:_ that collides directly with interviews.
5. **Voice-first is the only real feature, and it's thin.** The proposal itself cites eWAIT offering phone joins at ~$9/mo. _Inference:_ a vendor that cares can add it in a sprint.

**Unsupported claims in the proposal**
- "Too heavy and slow for a 3-window office": refuted by Qtrac's 24-hour Starter tier and Qminder's self-serve pricing.
- "No RFP": true only below the threshold, and the 3-quote guidance still applies.
- That rural residents prefer landline callback: no evidence of demand.
- "Minutes saved" reports: no buyer quote saying a commission wants these.
- Knox as "3–5 offices": Knox's own pages say both six and seven locations, and no one has validated the buyer.

**2-hour kill test**
Call 6 East TN clerks with three questions:
1. Is a line a top-3 problem?
2. Have you been quoted for a queue system, and by whom?
3. Would you put $199/mo in the FY2027 budget?

Fewer than 2 clerks saying "yes, line problem, no vendor" kills it.

**Salvage**
Narrowest version: a **month-end overflow** line for a single office that's already in the news for waits. Voice and SMS only, sold as a $500 one-season pilot. Treat it as a reference-building experiment, not the $2k/mo business.
