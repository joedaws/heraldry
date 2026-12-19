# 05. Tennessee records-request redaction desk

## Pitch (2 sentences)
A small Tennessee agency uploads the records that answer a public-records request and gets back a redacted PDF set, a log of every redaction with the Tennessee exception it relies on, and a labor estimate for the fee schedule, all for the clerk to review and approve. It's built for the many cities, utility districts and school systems that handle requests with email and a Sharpie because a $6k–$14k/yr portal is out of their budget.

## Who pays and how much
City recorders and clerks, utility district managers, county records officers and school-system attorneys. Two price points: **$150–$300/mo** for a light subscription (portal, deadline tracker and N redacted pages), or **$75–$150 per request** with no contract. To reach $2k/mo takes about 8–12 subscribers, or roughly 20 requests a month.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| JustFOIA (MCCi) | ~$5.7k–$14.5k/yr plus onboarding ([Tyrone GA](https://mccmeetingspublic.blob.core.usgovcloudapi.net/tyronega-meet-5100a0184b584bdfaa9f2b585912d319/ITEM-Attachment-001-8aa15137a94c4d85bf258cbdbebec42e.pdf), [Cooper City FL](https://mccmeetingspublic.blob.core.usgovcloudapi.net/coopercity-meet-7d5c5087890d4ef5a7995f70e656a625/ITEM-Attachment-001-00de879674a847308408c919f62d5295.pdf)) | Annual contract sized for cities; generic, not state-exception-aware |
| GovQA (Granicus) | Custom quote ([FitGap](https://us.fitgap.com/products/024222/govqa)) | FitGap notes the price is hard for small, low-volume towns |
| CivicPlus NextRequest | Quote only ([Capterra](https://capterra.com/p/177602/NextRequest/)) | Sold as a suite; has RapidReview redaction, but no published entry price |
| Veritone Redact / FastRedaction | ~$100/hr of video; $19/min ([Police Mag](https://www.policemag.com/technology/article/15311091/artificial-intelligence-and-faster-digital-evidence-redaction), [SourceForge](https://sourceforge.net/software/video-redaction)) | Video/bodycam focus, not mixed documents and emails |
| Adobe Acrobat Pro + a Sharpie | ~$20/mo | Manual; no exception log; nothing tracks deadlines |

## The gap we'd own
**Tennessee-specific, pay-as-you-go, with a citation log.** The Comptroller's Office of Open Records Counsel counted [538 statutory exceptions](https://comptroller.tn.gov/news/2018/1/30/office-of-open-records-counsel-finds-538-statutory-exceptions-to-the-tennessee-public-records-act.html) in 2018 and has added dozens since, all kept in a [searchable database](https://comptroller.tn.gov/office-functions/open-records-counsel/open-meetings/exceptions-to-the-tennessee-public-records-act/public-records-exception-database.html). The national tools redact generic PII. None that I found tags each redaction with the specific TCA exception, which is the piece a clerk needs when a denial gets challenged, since [the burden is on the agency](https://www.mtas.tennessee.edu/reference/redaction-process). Their contract model also shuts out the agencies that get 2–10 requests a month. One assumption to verify: the [MTAS/OORC fee schedule](https://redbanktn.gov/DocumentCenter/View/549/MTAS-Open-Records-Fee-Schedule) appears to let agencies charge for labor beyond the first hour, so part of our fee could be recoverable.

## Why this stack/founder fits
- The core is ML: OCR, named-entity recognition and an exception classifier trained on the OORC database and advisory opinions.
- Erlang handles the document-processing queue and the statutory deadline timers. Twilio sends SMS alerts to clerks when a deadline is near.
- Elm runs a review UI where the clerk accepts or rejects each box. Stripe handles per-request billing, which avoids procurement for small amounts.
- Joe is in Knoxville, and MTAS and CTAS (the UT agencies that train these clerks) are based there.

## Customer-first test
- **Who:** 30 East Tennessee city recorders and utility district managers, taken from the MTAS and TAUD directories.
- **Offer:** "Send me your next ugly request. I'll return it redacted, with an exception log, within 48 hours for $99. Pay only if you use it." The first ones are done by hand plus a prototype.
- **Paid yes:** 3 agencies pay a Stripe invoice for a real request, and one agrees to a $150+/mo plan.

## Biggest risks
- **Liability:** a missed SSN or juvenile name. This is why the clerk always gives final approval, and why the log never claims the release is safe.
- **Volume:** small agencies may get too few requests to justify paying anything.
- **Incumbents:** NextRequest and GovQA could add AI redaction and cheaper tiers.
- **Sensitive records:** police records involve CJIS rules and video, so stay out of law enforcement at first.
- **Sales speed:** government buying is slow, even under purchasing thresholds.

## Red team
**Verdict:** DROP: the "gap" is cheaper and more crowded than claimed, and the one piece that's actually new (picking a TCA exception automatically) is unpaid legal judgment that Joe would carry the liability for.

**Fatal flaws** (ranked)
1. **The price gap isn't real.** CivicRecordsOnline sells a portal with redaction at $99–$299/mo, with no contract and a free trial ([G2](https://www.g2.com/products/civicrecordsonline/pricing)). GovQA lists a starting price of about $2k/yr ([Capterra](https://www.capterra.com/p/127701/WebQA/)). That sits at or under the proposed $150–$300/mo. TN towns such as Portland already use NextRequest ([Portland TN](https://cityofportlandtn.gov/309/Open-Records-Request)). *Cheap disproof:* ask 5 clerks what they pay now; most will say $0 or a cheap portal.
2. **The citation log already exists.** JustFOIA has the user pick an exemption reason for each redaction and logs it ([JustFOIA](https://www.justfoia.com/product-features/redaction/)). Casepoint and Logikcull support custom, jurisdiction-specific exemption codes ([Casepoint](https://guide.casepoint.com/resource-center/docs/redaction-codes-1), [Logikcull](https://www.logikcull.com/blog/how-public-records-teams-automate-redaction-from-intake-to-release)). What's left is having ML *suggest* which TN exception applies. *Disproof:* load 20 TN codes into a trial account in an afternoon.
3. **Suggesting exceptions is legal judgment.** Choosing which of 538+ exceptions justifies withholding is what the city attorney and OORC do, and the agency carries the burden ([MTAS](https://www.mtas.tennessee.edu/reference/redaction-process)). A non-lawyer vendor's tool that gets it wrong creates unauthorized-practice and negligence exposure (*inference*). Vendors stress human-in-the-loop review for this reason ([CivicPlus](https://www.civicplus.com/blog/rr/avoiding-redaction-mistakes-with-ai/)). "The clerk approves" doesn't protect against a leaked SSN.
4. **Recovering the fee is mostly fiction.** The first hour of labor is free, and redaction time is included in that hour ([MTAS](https://www.mtas.tennessee.edu/reference/schedule-charges-copies-public-records)). Requests at a 2–10/mo agency mostly run under an hour (*inference*). A $99 fee per request is more than the clerk's own wage cost.
5. **Volume and data handling.** Nobody publishes per-agency request counts. The OORC annual reports don't break them out ([OORC](https://comptroller.tn.gov/office-functions/open-records-counsel/office-of-open-records-counsel/annual-report.html)). Each request also means taking custody of unredacted SSNs, juvenile and medical records. That brings breach liability, insurance, and data-retention terms in every contract (*inference*).
6. **It won't fit a few hours a week.** "Done by hand within 48 hours" is service labor on deadlines. A 7-business-day statutory clock doesn't wait for a job interview.

**Unsupported claims in the proposal**
- "$6k–$14k is out of their budget": it ignores the $99–$299/mo options.
- "None tags each redaction with the TCA exception": false. The feature exists, and only automatic suggestion is missing.
- 2–10 requests/mo per agency: no source given.
- Our fee as "partly recoverable": undercut by the free first hour.
- 30 prospects from MTAS/TAUD will answer cold: untested.

**2-hour kill test**
Call or email 10 East TN city recorders. Ask three things: how many requests last month, how many took more than an hour of redaction, and what they pay for tools. Kill the idea if fewer than 3 had a request over an hour, or if any already use a portal.

**Salvage**
The narrowest version is a **free** TN exception lookup or cheat-sheet, offered as a lead magnet. Alternatively, a one-off paid job for a utility district with a big pending request, at $500+, handled with the district's own attorney. Neither reaches $2k/mo.
