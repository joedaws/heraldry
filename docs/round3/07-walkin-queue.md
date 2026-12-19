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
