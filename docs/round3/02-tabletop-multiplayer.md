# 02. Real-time multiplayer backend for tabletop and indie game publishers

## Pitch (2 sentences)
A hosted, fault-tolerant game-session service that small tabletop publishers and indie developers plug into instead of running their own servers. Narrowed niche: the **hybrid companion app**, where each player's phone holds the hidden information for a physical board game, joined by QR code with no app install.

## Who pays and how much
- Small crowdfunded publishers who want a companion-app mechanic as a stretch goal, and indie developers making turn-based or party games.
- Indie infrastructure is priced near zero: [Colyseus Cloud](https://colyseus.io/pricing) starts at $15/mo, and the framework is free to self-host.
- Publishers pay per project, not per month. [Stonemaier](https://stonemaiergames.com/the-current-state-of-digital-versions-of-tabletop-games-2024) puts the upfront cost of a digital version at $0 to $20k.
- Realistic model: a $3k to $8k build fee plus $50 to $150/mo hosting. That gets to $2k/mo only in months when a project is billed.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| [Board Game Arena](https://en.boardgamearena.com/gamepublishers) | Free to publishers, with revenue share | Only for full digital adaptations, and it picks the games. No companion apps for physical play. |
| [Photon](https://blog.photonengine.com/multiplayer-pricing-made-simple/) | Priced by concurrent players (CCU) | Built for real-time play; a [forum user](https://forum.photonengine.com/discussion/20882/looking-into-photon-for-turn-based-multiplayer) says it is a poor fit for async turn-based games. |
| [Nakama / Heroic Labs](https://heroiclabs.com/comparison/photon/) | Open source; enterprise license | Turn validation and hidden state are left to the developer ([DEV](https://dev.to/turnkit-dev/turn-based-game-server-options-in-2026-an-honest-comparison-for-indie-developers-4ona)). |
| [Colyseus](https://colyseus.io/pricing) | Free, or $15/mo and up | Same: it is a framework, not a finished game. |
| [TurnKit](https://www.producthunt.com/products/turnkit) | not checked | Already sells a hidden-information turn-based relay for Unity. |
| [asobi](https://forum.defold.com/t/asobi-open-source-multiplayer-game-backend-for-defold/82612) | Free (Apache-2) | **A free Erlang/OTP game backend already exists**, so the stack is no edge. |

## The gap we'd own
**For a backend product: no gap.** It is commoditized, open source, and priced near zero, and the stack advantage is taken. The only opening found is that companion apps are rebuilt one game at a time by each publisher (for example [XCOM](https://www.fantasyflightgames.com/en/news/2014/9/19/alien-intelligence/), [Massive Darkness](https://apps.apple.com/us/app/id1385153254), and fan-made apps). A reusable "phone as secret hand" toolkit for browser sessions could serve small publishers. That makes this a **development-services business**, not infrastructure, and demand is unproven.

## Why this stack/founder fits
OTP processes model game rooms cleanly, survive crashes, and push live state; Elm suits a small, reliable browser client. But the hard part publishers pay for is game design and UX, not concurrency.

## Customer-first test
Email 25 publishers with live or upcoming Kickstarter campaigns of $20k to $150k. Offer a working browser prototype of one hidden-information mechanic in two weeks for a $500 deposit, credited toward a $4k build. **Paid yes:** 2 deposits paid by Stripe.

## Biggest risks
- Project income, not recurring revenue: $2k/mo is lumpy, and it means client work on deadlines while job hunting.
- Publishers have thin margins and are wary of digital work (BGA is free to them).
- Hosting revenue fades once a campaign ends, and the founder still owes support for years.
- An Erlang/OTP competitor (asobi) and TurnKit are already in place.
