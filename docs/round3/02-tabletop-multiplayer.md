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

## Red team
**Verdict:** DROP. The proposal concedes the backend is commoditized, and what's left is deadline-driven client dev work for an audience that is actively hostile to required apps.

**Fatal flaws** (ranked)
1. **The buyers are app-averse.** Stonemaier says it would rarely make an app-dependent game, and warns that software overruns can bankrupt a campaign ([Stonemaier](https://stonemaiergames.com/?p=13226)). In a Noble Knight poll, about 30% dislike apps in board games, and most prefer *optional* apps ([Noble Knight](https://play.nobleknight.com/?p=9324)). Backers fear unmaintained apps killing the game ([BackerKit](https://www.backerkit.com/c/restoration-games/return-to-dark-tower/discussions/489/comments/2841)). *Cheap disproof:* count the hybrid "phone as hidden hand" games among the top 50 Kickstarter tabletop projects of 2026. Inference: very few.
2. **Long-tail support liability.** A backer's game dies when the founder's server dies, and the founder owes uptime for years after a $4k fee (inference, consistent with the BackerKit thread). That's the opposite of a few hours a week.
3. **Platforms already exist.** AirConsole pays developers from a subscription pool for browser and phone-controller games ([AirConsole](https://developers.airconsole.com/revenue-page)). Gaming Couch is browser-based, uses phones as controllers and is opening to third-party games ([HN](https://hn.svelte.dev/item/46344573)). Cluesheet-style secret-sheet controller apps already exist ([App Store](https://apps.apple.com/gb/app/id1202159803)). Colyseus is $15/mo ([Colyseus](https://colyseus.io/pricing)), and asobi is free on Erlang ([Defold forum](https://forum.defold.com/t/asobi-open-source-multiplayer-game-backend-for-defold/82612)).
4. **The revenue math fails the $2k/mo rule.** Two $4k builds a year is about $667/mo (inference). Hitting $2k/mo needs about 6 builds a year, each with a Kickstarter deadline, while job hunting.
5. **Small, thin-margin buyers.** Publishers at $20k–150k spend 25–35% on manufacturing ([Pledgebox](https://www.pledgebox.com/post/crowdfunding-board-games)). Inference: a $4k app is a big chunk of a $20k campaign's margin.

**Unsupported claims in the proposal**
- "Companion apps are rebuilt one game at a time" is offered as demand. It's equally evidence that publishers rarely do this.
- The $3k–8k build fee has no comparable quotes. Search found no reliable app-cost benchmark.
- The QR, no-install angle is presented as novel. Jackbox, AirConsole and Gaming Couch already normalized it.

**2-hour kill test**
1. Pull 25 live or upcoming $20k–150k tabletop campaigns, and count how many have any digital or app stretch goal.
2. DM the 5 most likely publishers: "Would you pay $500 now for a hidden-hand browser prototype?"

**Kill if:** under 3 of 25 campaigns touch digital, or none of the 5 replies with a price.

**Salvage:** None as a business. At most, publish a free open-source Elm/OTP "secret hand" demo as a portfolio piece for the job hunt. That's its real value.
