# 10. Water-loss analytics for Tennessee utilities under state water-loss orders

## Pitch (2 sentences)
Each month a small Tennessee water utility sends us its AMI and billing exports. We send back a ranked list of customer leaks, stuck or under-registering meters and unbilled accounts, plus automatic text and voice leak alerts to customers. We aim at the roughly 124 utilities with open state water-loss cases, which must get non-revenue water under 40% or face Board oversight.

## Who pays and how much
The general manager or board of a utility district or city water system with about 1,500–10,000 meters. Price: about $0.20/meter/mo, from a $400 floor to $1,500. Four utilities make $2k/mo. A few recovered under-registering commercial meters often pay for a year.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| Badger Meter BEACON / EyeOnWater ([SaaS](https://badgermeter.com/products/analytics-software/saas)) | Per-endpoint fee, about $0.61–0.89/mo in public contracts ([South Bend](https://docs.southbendin.gov/WebLink/0/doc/289313/Page25.aspx)) | Only covers Badger meters. Customer alerts are opt-in through an app. It doesn't do loss prioritization or audit numbers |
| Itron, Sensus/Xylem portals ([Itron TN](https://www.wateronline.com/doc/itron-to-modernize-water-infrastructure-in-tennessee-0001)) | Bundled into AMI contracts, quote only | Tied to their own meters. The analytics modules are upsells sized for mid and large utilities |
| Xylem Revenue Locator ([case](https://www.xylem.com/en-qa/resources/case-studies/clayton-county-georgia-reduces-apparent-water-loss-identifies-one-million-recoverable-revenue/)) | Enterprise, quote only | Its case studies are utilities with about 100k+ customers, not 3,000-meter districts |
| WaterWorksPro billing ([Capterra](https://www.capterra.com/p/10050613/WaterWorksPro/)) | From $199 | Only flags leaks on bills. No loss analytics |
| TAUD / SW EFC water-loss help ([TAUD](https://ams.taud.org/Training/Flyers/Water%20Loss%20Workshop%2025.pdf), [SWEFC](https://swefc.unm.edu/home/?p=4719)) | $250–500 workshops, grant-funded TA | Training and annual audits, not continuous detection from meter data |

## The gap we'd own
Meter vendors sell analytics only for their own meters, and they price for large utilities. TAUD and the EFCs teach the annual audit. Nobody runs a **vendor-neutral monthly water-loss service** for small utilities with a state water-loss case. That service would combine apparent-loss finding (about 5% of retail water goes unregistered, per [Xylem](https://www.xylem.com/en-qa/resources/case-studies/advanced-analytics-deployed-to-identify-customer-metering-inaccuracies-reduce-apparent-water-loss-and-plug-revenue-loss-of-over-4-million/)) with same-day phone and text leak alerts. Some utilities still mail postcards for this ([Round Rock](https://www.roundrocktexas.gov/water-spot/2016/05/we-want-to-alert-you/)). The service would also produce figures for the AWWA audit that [TBOUR requires](https://comptroller.tn.gov/content/dam/cot/tbour/documents/website/Water%20Loss%20Report%202023.pdf).

## Why this stack/founder fits
ML covers anomaly detection on interval data: continuous-flow leaks, flatlined meters and drift against peer accounts. Erlang and Twilio handle outbound voice calls to elderly rural customers and retry until someone answers. Postgres holds the time series, and Elm builds the operator's worklist. The work is batch-based and monthly, which suits a few hours a week.

## Customer-first test
Use the TBOUR water-loss case list as the lead list. Filter it to utilities with AMI or hourly AMR, then cold-call 15 GMs in East Tennessee. Offer a free backtest on 12 months of exports to show the leaks and dead meters they missed. A paid yes is a board-approved 3-month pilot at $400+/mo from 2 utilities.

## Biggest risks
- **Data access:** head-end exports differ by vendor, and some contracts restrict them.
- **Many small, distressed utilities have no AMI yet.** Their losses are often in the mains (real loss), which meter analytics can't locate.
- **Vendors bundle "good enough" analytics for free** at the next meter replacement.
- **Slow sales:** monthly board approvals, and possibly a TAUD partnership being required.
- **Liability** if a flagged leak is missed.

**Gap verdict:** a real, regulation-backed gap with a public lead list. The main unknown is how many case utilities have usable AMI data.

## Red team
**Verdict:** WEAK. The regulatory lead list is real, but the utilities on it mostly lose water through mains that meter analytics can't see. Those with AMI already get leak flags from their vendor.

**Fatal flaws**
1. **The analytics address the wrong kind of loss.** TBOUR's trigger is ≥40% loss by volume ([TBOUR Water Loss Report](https://comptroller.tn.gov/content/dam/cot/tbour/documents/website/Water%20Loss%20Report%202023.pdf)). Customer-side leaks and under-registration are apparent losses. Xylem itself puts that at about 5%. A 40%+ system is dominated by real (distribution) losses, which customer-meter data can't locate. _Inference_, which the proposal itself concedes. TN's own Duck River proposal blames lack of funding and rate flexibility for under-deployed detection tools ([TDEC](https://www.tn.gov/content/dam/tn/environment/water/duck-river-watershed-planning-partnership/drwpp_meeting-07-13-26_duck_river_water_loss_initiative_proposal.pdf)), not analytics. Cheap disproof: read 5 mitigation plans in a TBOUR packet ([3/12/26](https://www.comptroller.tn.gov/content/dam/cot/tbour/documents/packets/TBOUR_Packet_3.12.2026.pdf)) and count how many cite meters versus mains.
2. **"124 open cases" is unverified.** The figure is from TBOUR's annual report for the period ending Dec 31, 2023 ([annual report](https://comptroller.tn.gov/boards/utilities/board-information/annual-report.html)). It counts cases, not current open utilities, and cases close on release (the 3/12/26 packet shows releases). The addressable count is (open) × (has AMI) × (East TN). _Inference:_ about 5–20 utilities.
3. **The AMI holders are already served.** Badger BEACON flags continuous flow, and EyeOnWater sends customer SMS and email leak alerts ([Badger](https://www.waterworld.com/water-utility-management/smart-water-utility/article/14275344/badger-meter-how-analytics-help-utilities-meet-water-conservation-goals), [Mountain Regional](https://www.mtnregionalwaterutah.gov/eye-on-water-leak-alerts)). Sensus Analytics is used at a 2,800-customer district ([Xylem](https://www.xylem.com/en-in/making-waves/water-utilities-news/montana-water-utility-detects-leaks-faster-with-sensus-smart-utility-network/)). CUSI billing prints leak flags on bills ([Neptune](https://www.neptunetg.com/resources/press-releases/cusi-joins-neptunes-connected-utility-partnership-program/)). WaterSmart and Dropcountr (Kubra) do vendor-neutral alerts ([Kubra](https://www.kubra.com/news/kubra-acquires-dropcountr-adding-water-analytics-to-customer-experience-platform)). "Vendor-neutral" only matters to a utility with mixed fleets.
4. **Few have AMI at all.** About 35% of US utilities had adopted AMI as of 2017, and small systems lag on cost ([West Monroe](https://westmonroe.com/perspectives/signature-research/state-of-advanced-metering-infrastructure-ami)). Distressed systems, which TBOUR also tracks (73 financial-distress cases), can't fund meters.
5. **Data access and procurement are slow.** No standard export exists, and access depends on each contract ([EPRI](https://restservice.epri.com/publicdownload/000000003002013399/0/Product)). Board-approved pilots, vendor negotiations, and calls to elderly customers on a missed-leak complaint (_inference_) don't fit a few hours a week.

**Unsupported claims**
- "A few recovered commercial meters pay for a year": the Clayton County figure is from a 100k+ utility.
- "Badger alerts are opt-in only": irrelevant, since alerts exist.
- The 124 figure is presented as current.
- No count of case utilities with AMI.

**2-hour kill test**
From the latest TBOUR packets, list the currently open water-loss cases. Cross-reference each utility's site or minutes for AMI or vendor. **Kill if** fewer than 8 open cases have AMI or hourly AMR, or the plans cite mains and unmetered use as dominant.

**Salvage**
A **one-time apparent-loss audit**: a $1.5–3k fixed-fee backtest of 12 months of billing data. It flags dead or under-registering commercial meters and produces AWWA audit inputs to submit with the TBOUR plan. Sell through TAUD or SWEFC to 3 utilities. Drop real-time alerts.
