# 04. Dial-in phone bidding for small sale barns

## Pitch (2 sentences)
Small weekly sale barns get a phone number that remote buyers call to hear the auctioneer live and bid by keypress. A clerk-side screen shows the ring man each remote bid instantly, and buyers can also bid by SMS or a lightweight web page. It works for the cattle buyer on a bad rural connection, where video webcasts stall.

## Who pays and how much
Independent weekly barns with $5–30M/yr throughput, selling cattle, goats, sheep and small consignment equipment, that don't run online bidding today. Tennessee alone licenses dozens of them ([TDA market list](https://www.tn.gov/agriculture/animals/market---news-statistics/market-contact-information.html)). Price: $250 per sale day, or $750/mo for a weekly sale. Three barns reach $2k/mo.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| [LMA Auctions](https://lmaweb.com/Membership/Services/lma-auctions) | Not public; LMA members only | Requires association membership, and it's video-first, so it fails on weak broadband. |
| [Superior Livestock](https://bid.superiorlivestock.com/rates) | $3,000 flat for 3 hrs, $550/hr after, plus travel ([purebred rates](https://purebred.superiorlivestock.com/rates)) | Built for big special and video sales, too costly for a weekly goat sale. |
| [DVAuctions](https://www.farmprogress.com/story-internet-becomes-stronger-player-merchandising-livestock-equipment-9-140468) | Not public | Needs a broadband video setup. |
| [CattleUSA](https://apps.apple.com/app/id1673147759) | Not public | App and video only, mostly cattle. |
| [Proxibid](https://discover.proxibid.com/bidding-buying) | Buyer's premium plus internet fees ([forum](https://tractorbynet.com/forums/threads/online-auctions.645827)) | Aimed at equipment auctioneers, not livestock ring speed. |

## The gap we'd own
Every incumbent assumes video over broadband. Reporting shows video lagging behind audio or dropping entirely on rural links ([HPPR/KCUR](https://www.kcur.org/2019-04-08/how-slow-internet-hurts-rural-areas-starting-with-cattle-sales)), with broadband named as the main barrier to adoption ([Beef Central](https://www.beefcentral.com/?p=112537)). Barns already improvise conference lines where buyers "just verbally bid" ([KCUR 2023](https://www.kcur.org/2023-05-11/auctions-online-rural-social-bidding-bid)). We'd turn that hack into a product: ordinary phone audio plus keypress bids, timestamped and shown to the clerk, priced per sale day with no membership. The niche is small barns, and small-animal sales in particular (goats and sheep), which the cattle-focused incumbents underserve.

## Why this stack/founder fits
This is Erlang's home turf. It means hundreds of concurrent voice legs, sub-second bid fan-out to the clerk screen, and a dropped caller who can't take down the sale. Twilio covers the calls and SMS, Elm runs a simple clerk console, Postgres keeps an auditable bid log, and Stripe collects buyer deposits. Joe is local to East Tennessee barns.

## Customer-first test
- **Who:** 10 Tennessee and Kentucky barns from the TDA list without online bidding, starting with goat and sheep sales such as Columbia and Manchester. Call the owner on a non-sale day.
- **Offer:** We run the phone line at one sale for free, then $250 per sale.
- **Paid yes:** A barn agrees in advance to pay $250 for its second sale, or prepays a month at $750. A Twilio conference line with a human clerk relaying bids is enough to deliver the pilot.

## Biggest risks
- **Joe's hours.** Sales run on weekdays during the day, but Joe can't attend while job hunting. The system has to run with no one on hand after setup.
- **Disputed bids.** A contested bid between a remote caller and the ring is a legal and trust problem, so we need clear terms and buyer credit or deposits.
- **Slow adoption.** Barns are conservative and the market is small. Some may already be bundled with LMA.
- **Incumbents add phone bidding.** An existing player could add phone bidding cheaply.
- **Pricing is a guess.** Incumbent prices are mostly unpublished, so our price point is unvalidated.

## Red team
**Verdict:** WEAK. Phone bidding is already a free, decades-old practice at barns. Owners can run it on a $0 conference line, and remote buyers who want more already use LiveAuctions.tv or DVAuctions, so $750/mo buys only marginal polish.

**Fatal flaws** (ranked)
1. **The "gap" is the incumbent practice.** Virginia's Tel-O-Auction and North Carolina's tele-auctions already run phone bidding through a conference number and passcode ([VDACS](https://www.vdacs.virginia.gov/inspection-and-grading-livestock-marketing-tel-o-auction-sales.shtml), [NCDA](https://www.ncagr.gov/marketing/tele-auction-livestock-0/download)). Sale terms list "online via LiveAuctions.tv, or by phone" side by side ([sale form](https://form.jotform.com/252737376656066)). The proposal's own KCUR source shows barns doing it already. Keypress bids beat a free line only if the clerk is actually overwhelmed. *Disproof:* ask 5 barns whether verbal phone bids cause disputes or missed bids.
2. **Low-bandwidth modes exist.** Proxibid documents an audio-only low setting, BidSpotter has audio-only media, and AuctionWorx advertises an audio-only mode ([Proxibid PDF](https://discover.proxibid.com/wp-content/uploads/2021/03/Proxibid-AV-Setup-Best-Practices.pdf), [BidSpotter](https://support.bidspotter.com/hc/en-gb/articles/115000158754-How-do-I-bid-in-a-live-webcast-auction-), [Systenics](https://www.systenics.com/live-auctions/index.md)). That undercuts "every incumbent assumes video."
3. **Remote goat buyers are speculative.** No TN goat sale with online bidding turned up, but cattle barns in Newport and Lafayette already run video/internet sales ([USDA](https://esmis.nal.usda.gov/publication/wilson-livestock-market-videointernet-auction-newport-tn)). *Inference:* goat buyers mostly attend in person, and lots are too cheap for remote buyers to commit to.
4. **There's legal and financial exposure.** The P&S Act covers online/electronic sales above $250k/yr on a fee basis ([7 USC 201](https://www.govinfo.gov/link/uscode/7/201)), so a fee-based bidding service may need to register or bond (inference: likely the barn's responsibility, but unconfirmed). Disputed remote bids raise payment-default risk, and the "Stripe buyer deposits" claim is untested.
5. **The hours don't fit.** Sales run live on weekday daytimes. When a call drops, someone has to answer immediately, and the pilot needs a human relaying bids.

**Unsupported claims in the proposal**
- $250/sale and $750/mo: invented, with no comparable.
- "Dozens" of TN barns without online bidding: not counted.
- That goats and sheep are underserved *and* have remote demand: no data.

**2-hour kill test**
1. Call 8 TN barns from the TDA list and ask: "Do you take phone bids now? How? Would you pay $250 a sale for keypress bidding with a log?"
2. Kill the idea if fewer than 2 say there's a pain point and fewer than 1 would prepay.

**Salvage:** a "phone-bid log" add-on for barns that already run a conference line. It captures caller ID, timestamps and the bid audio for dispute resolution, at $100–150/mo. Test it with 2 barns first, before writing any code.
