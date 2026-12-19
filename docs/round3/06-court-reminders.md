# 06. Court-date reminders and missed-date recovery for Tennessee city courts

## Pitch (2 sentences)
Tennessee city courts and small general sessions courts upload their docket, and defendants get two-way SMS and **voice** reminders in English or Spanish. When someone does miss a date, an automated "you missed court, here's how to reset before a warrant" call and text goes out. The court pays a flat monthly fee, and it costs less than one officer serving one FTA warrant.

## Who pays and how much
Municipal court clerks and city judges (traffic and ordinance cases), plus general sessions clerks not covered by state texting. A secondary buyer is bail bond agencies. Price: **$200–$400/mo per court**, so $2k/mo takes 6–10 courts. That ceiling is set by competitors (eCourtDate Lite is ~$5k/yr).

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| eCourtDate | ~$5k/yr Lite, $9.5k Standard ([TrustRadius](https://www.trustradius.com/compare-products/ecourtdate)); credit-based ([pricing](https://ecourtdate.com/pricing/)) | Little: two-way, escalation before warrant ([site](https://ecourtdate.com/use-cases/appearance-management/)). Free statewide in Texas ([TX OCA](https://txcourts.gov/programs-services/court-reminder-program/faq/)) |
| Uptrust | Unpublished; 150+ PD offices, often grant or donated ([Legal Aid NYC](https://legalaidnyc.org/wp-content/uploads/2020/08/08-05-20-Uptrust-PR.pdf), [Hennepin](https://rss.globenewswire.com/news-release/2020/12/23/2149840/0/en/LEADING-CRIMINAL-JUSTICE-COMMUNICATION-SERVICE-UPTRUST-DONATES-A-YEAR-OF-SERVICE-TO-HENNEPIN-COUNTY-PUBLIC-DEFENDER-S-OFFICE-TO-SUPPORT-REFORM.html)) | Sold to defenders, not courts |
| Captira (bail) | $99/mo base, 5¢/reminder ([Captira](https://captira.com/pages/probation-court-reminder-software)) | Bail market already served cheaply |
| TN AOC / TnCIS texting | Free to clerks ([TN Courts outreach](https://tncourts.gov/sites/default/files/private-files/OutReach.pdf)) | Criminal cases only, 7-day and 1-day texts, one-way; covers only TnCIS courts |

## The gap we'd own
**The honest answer: it's thin.** This category is well served, and the incumbents already offer two-way messaging and warrant escalation. The only openings I found are specific to Tennessee:
1. TnCIS texting is one-way, criminal-only and limited to TnCIS courts. Tennessee has 400+ courts on 14 case systems ([ThinkTennessee](https://www.thinktennessee.org/wp-content/uploads/2026/08/connecting-tennessees-courts_report_thinktn-august-2026.pdf)), and **city courts handling traffic and ordinance dockets** are often outside it.
2. **Voice calls** for people with no texting or changing numbers, and a post-miss recovery call, at a price below eCourtDate's.
3. A statewide mandate failed in 2026 ([SB 2099](https://legilist.com/states/tennessee/bill/114/sb-2099); [Reason](https://reason.org/backgrounder/tennessees-senate-bill-2099-would-reduce-costly-failures-to-appear-and-improve-efficiency)), so there's a window before the state builds or buys one.

## Why this stack/founder fits
This is Erlang's home turf: millions of scheduled timers, Twilio voice and SMS, retries and delivery receipts, and a phone tree for "press 1 to reset." ML helps parse messy docket PDFs and exports and predict who needs an extra call. Elm handles the clerk dashboard, and Stripe handles billing.

## Customer-first test
- **Who:** 25 Tennessee municipal court clerks (MTAS court clerk directory), starting with Knox, Blount and Sevier county cities.
- **Offer:** a 60-day pilot at $199/mo. The clerk emails a weekly docket CSV, and we report FTA rate before and after.
- **Paid yes:** 2 courts sign a purchase order or pay by card. A "sounds nice, send info" does not count.

## Biggest risks
- **The state:** the $75M statewide case-management system ([TN AOC](https://tncourts.gov/docs/aoc-deliverable-21-current-state-assessment)), or a revived SB 2099, makes reminders free.
- **eCourtDate:** it already sells to small municipalities and can undercut us.
- **Data access:** docket exports from 14 systems; clerks may not export.
- **Liability and compliance:** a wrong date sent means a wrongful-warrant story. Robocall rules (TCPA) and a CJIS review also apply.
- **Verdict going in:** weak gap. Low priority unless the first clerk calls show city courts get nothing today.
