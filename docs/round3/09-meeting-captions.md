# 09. Phone-first captions and archives for meetings that have no AV budget

## Pitch (2 sentences)
Small Tennessee utility districts, county commissions and school boards dial one phone number (or plug in one USB mic) and get live captions on a web page, a dial-in listening line for residents, and a corrected, searchable archive the next day. No cameras, no AV vendor, no $20k/yr contract.

## Who pays and how much
The clerk or general manager of a body with fewer than 50,000 residents (or a special district) that streams nothing today, or posts raw audio or Facebook video. Price: $250–$400/mo for up to 4 meetings a month. Eight customers at $250 is $2k/mo.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| Swagit ([how to buy](https://swagit.com/how-to-buy)) | $1,855/mo for 75 meetings a year with auto captions, in one Texas city's contract ([contract](https://mccmeetingspublic.blob.core.usgovcloudapi.net/prospertx-meet-66f79404bd074ff7abe2712224a27377/ITEM-Attachment-001-07dfc363c3c349cdb2fea84b5e7d7137.pdf)) | About 10x too expensive for a utility district; it assumes a broadcast setup |
| Granicus ([captioning sheet](https://granicus.com/wp-content/uploads/application/pdf/Resource-product-sheet-granicus-video-captioning.pdf)) | Quote only. It puts human captioners at about $150/hr ([blog](https://granicus.com/blog/a-quick-guide-to-accessible-public-meeting-streaming/)) | Granicus itself says live auto captions run 85–95% accurate. The bundles are enterprise-sized |
| Cablecast / MediaScribe ([blog](https://cablecast.tv/cablecast-blog/mediascribe-captioning-service-from-tightrope-boosts-accessibility-and-cuts-costs-for-tv-operations)) | Blocks of hours (price not public) | Requires a Cablecast playout server, which is for government TV channels |
| Human CART (3Play, Simply Captions) | $120–$150/hr ([MN](https://mn.gov/admin/assets/Cost%20Data%203Play%20Media_tcm36-569448.pdf), [ME](https://www.maine.gov/dafs/bbm/procurementservices/sites/maine.gov.dafs.bbm.procurementservices/files/inline-files/Simply%20Captions%20Price%20Sheet.pdf)) | $250+ per meeting, and someone has to book it |
| Wordly, Verbit ([Wordly](https://www.wordly.ai/city-council-translation)) | Hour packs | Live captions only. They don't produce an archive, a dial-in line or a corrected transcript |
| HeyGov, Civic Sunlight, LocalLens ([GovTech](https://www.govtech.com/artificial-intelligence/ai-takes-the-drudgery-out-of-compiling-meeting-minutes)) | Varies | They draft minutes and send summaries, not accessible live captions |
| YouTube / Zoom auto captions | Free | Not accurate enough to count as ADA-compliant on their own ([CSULB](https://www.csulb.edu/information-technology/accessible-technology/article/ada-title-ii-and-you-january-2026)) |

## The gap we'd own
Every vendor assumes video and an AV vendor. Many tiny bodies have only a speakerphone. A **phone-native** service fills that gap: a Twilio number brings audio in and serves a listen-only line out, and captions go to a WCAG-conformant page. It suits rural residents with poor broadband and is priced below the clerk's purchasing threshold.

## Why this stack/founder fits
Telephony and Erlang are a natural match: many concurrent call legs and caption streams, with supervisors restarting a dropped feed mid-meeting. Joe's ML skills cover tuning speech recognition to local vocabulary (road names, board members). Elm handles the caption and search UI, and Stripe handles billing.

## Customer-first test
Contact 20 East Tennessee utility districts, school boards and county commissions, warmed through [CTAS](https://www.ctas.tennessee.edu/news/doj-extends-wcag-21-aa-compliance-deadlines-local-governments) and MTAS in Knoxville. Offer one meeting captioned free, then $250/mo. A paid yes is a signed PO or Stripe subscription for 3 months, from at least 3 entities.

## Biggest risks
- **The deadline slipped.** Entities under 50k and special districts now have until **April 26, 2028**, and DOJ is reconsidering costs for small governments ([UNC SOG](https://www.sog.unc.edu/blogs/coates-canons/deadlines-comply-ada-web-accessibility-requirements-extended-one-year)). That means little urgency in 2027.
- **Accuracy vs. hours.** Corrected archives need human review. Eight customers produce about 60 hours of audio a month, which won't fit in a few hours a week, and outsourcing the review eats the margin.
- **Older archived video may be exempt** ([NACo](https://www.naco.org/resource/naco-analysis-us-department-justice-final-rule-web-accessibility-state-and-local)), which shrinks the archive pitch.
- Free Zoom and YouTube captions are good enough for many boards until someone complains.

**Gap verdict:** a real but narrow price and format gap. The demand driver is weak until 2028.

## Red team
**Verdict:** DROP. The target buyer (a body that streams nothing) has no legal duty this product satisfies, so the product creates compliance work instead of removing it.

**Fatal flaws**
1. **No obligation means no buyer.** The Title II rule covers web content the body *publishes*. Tennessee's Open Meetings Act requires in-person openness, not streaming ([Comptroller OMA FAQ](https://comptroller.tn.gov/office-functions/open-records-counsel/open-meetings/frequently-asked-questions/tennessee-open-meetings-act-faqs.html)). A body that streams nothing has nothing to caption. Worse, live **audio-only** captioning is WCAG SC 1.2.9, which is **Level AAA**, outside the AA standard the rule adopts ([W3C](https://www.w3.org/WAI/WCAG21/Understanding/audio-only-live.html)). The phone-native wedge is the one format the law doesn't require captions for. Cheap disproof: ask CTAS or MTAS whether any small TN body has been told to stream.
2. **The deadline is soft and may be withdrawn.** Small bodies and special districts now have until Apr 26, 2028 ([Fed. Reg.](https://www.federalregister.gov/documents/2026/04/20/2026-07663/extension-of-compliance-dates-for-nondiscrimination-on-the-basis-of-disability-accessibility-of-web)). DOJ asked for comment on making the rule cheaper for small governments, and SBA Advocacy urged withdrawing it for them ([SBA](https://advocacy.sba.gov/2026/06/23/advocacy-recommends-that-doj-withdraw-ada-accessibility-rule-for-small-governments/)). No clerk will spend in 2027 on a rule that may not exist in 2028.
3. **Free tools are good enough for the bodies that do stream.** Zoom auto-captions are free on every account ([Zoom](https://www.zoom.com/en/blog/zoom-auto-generated-captions)). YouTube Live has ASR captions. Citizen Portal already transcribes local meetings for $15/mo or free ([Citizen Portal](https://citizenportal.ai/memberships)). PublicInput bundles live captions ([PublicInput](https://publicinput.com/wp/plans/meetings)). Sources say ASR isn't a valid *accommodation* on request ([UW](https://www.washington.edu/accesstech/guide/captions-live/)), but neither is this product's ASR. A Deaf resident's request triggers a $150/hr human CART booking, not a subscription.
4. **The hours don't fit.** The proposal admits it: "corrected" archives at about 60 audio-hours a month blow past a few hours a week. Without correction, it's Otter ($8–20/mo, [Sonix](https://sonix.ai/resources/otter-ai-pricing/)) with a phone number attached.
5. **Liability.** Selling "ADA compliance" with 85–95% ASR ([Granicus](https://granicus.com/wp-content/uploads/application/pdf/Resource-product-sheet-granicus-video-captioning.pdf)) invites blame when a complaint lands. Missed or garbled votes in a "searchable archive" create records disputes. _Inference._

**Unsupported claims in the proposal**
- "Many tiny bodies have only a speakerphone": not counted.
- "Priced below the purchasing threshold": $3–4.8k/yr, but no TN threshold is cited.
- "Rural residents with poor broadband want a listen line": no evidence of demand. Free conference lines already exist (_inference_).
- No count of TN bodies under 50k that stream at all.
- CivicClerk: no public price found. It advertises captioned video ([TrustRadius](https://trustradius.com/products/civicclerk/reviews)) and wasn't analyzed.

**2-hour kill test**
Pull 30 East TN utility districts, school boards and county commissions. Tally which ones stream, on what platform, and with what captions. Email 10 clerks: "Has anyone requested captions or a transcript in the last 2 years?" **Kill if** fewer than 2 report a request, or most already use Zoom or YouTube.

**Salvage**
Narrow it to **on-request human-quality transcripts**: when a resident files an accommodation request, deliver a corrected transcript within 48 hours at a per-meeting fee. Test with 3 clerks. It's episodic revenue and likely below $2k/mo. Otherwise, none.
