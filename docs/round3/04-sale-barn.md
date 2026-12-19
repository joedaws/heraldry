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
