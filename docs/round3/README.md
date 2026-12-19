# Round 3: ten very different businesses for this stack

_Started 2026-12-19 04:45 UTC. Joe checks back in the morning._

**The stack:**
- Erlang/OTP: massive concurrency, soft real time, fault tolerance,
  telephony heritage
- Postgres, Elm, Stripe, Twilio (SMS and voice)
- Joe's ML skills

**Process:**
1. A proposal agent researches existing businesses for each idea, looking
   for a gap they don't cover, and writes `NN-slug.md`.
2. A red-team agent then attacks that proposal and appends a
   `## Red team` section with a verdict.
3. The coordinator writes the ranking below.

**Rules for every idea:**
- Customers get something they can't easily get themselves; no
  rent-seeking.
- Line up a paying customer before building.
- It must be able to reach at least ~$2k/mo.
- It must fit a few hours a week while Joe job-hunts.
- No reading people's email.

| # | Idea | Avenue | Status |
|---|---|---|---|
| 01 | AI after-hours phone answering for 24/7 trades (towing, locksmith, water damage) | Voice/telephony | **DROP** |
| 02 | Real-time multiplayer backend for tabletop and indie game publishers | Game infrastructure | **DROP** |
| 03 | Reliable webhooks and scheduled jobs for no-code builders and small SaaS | Developer tools | **DROP** |
| 04 | Online bidding and webcast for small regional livestock and equipment auctions | Agriculture marketplace | **WEAK** |
| 05 | AI redaction and request tracking for small agencies' public-records requests | Government / ML | **DROP** |
| 06 | Court-date reminders to cut missed court dates (counties, defenders, bail) | Justice tech | **DROP** |
| 07 | Virtual queue and waitlist for walk-in businesses (barbers, clinics, food trucks) | Real-time SMS | **WEAK** |
| 08 | Rainout and field-status lines plus scheduling for youth sports and parks departments | Civic / sports | **DROP** |
| 09 | Live captioning and searchable archives for small-town government meetings (ADA) | Accessibility / ML | **DROP** |
| 10 | Leak and anomaly detection from smart-meter data for small water utilities | Utility analytics / ML | **DROPPED** after kill test |

## Ranking

**No idea passed as a business.** Three are worth a cheap test (WEAK);
the other seven are DROP. Each file has the proposal plus its red team.

1. **10: Water-loss analytics for TN utilities: DROPPED (2026-12-19).**
   The kill test found no smart meters confirmed among open cases, and
   the plans it could read blame leaking pipes
   ([kill test](10-water-loss-kill-test.md)). It was WEAK before the test.
   - **Salvage:** a one-time fixed-fee ($1.5–3k) "apparent-loss
     backtest". It finds stuck and under-reading meters in a utility's own
     smart-meter and billing exports, and produces the AWWA water-audit
     figures the state regulator (TBOUR) requires. Sell it through TAUD
     (the TN utility association) or SWEFC (a federally funded finance
     center).
   - **Why it's #1:** a regulation creates the need, the buyers are
     findable, it uses real ML, and it isn't public data being resold.
   - **Why it's weak:**
     - Distressed utilities mostly lose water in the mains, which meter
       data can't see.
     - Utilities that have smart meters already get leak flags from
       their vendor.
     - The "124 cases" figure counts cases from a 2023 report, not
       utilities with open cases now.
     - Project revenue, not recurring.
2. **04: Phone bidding for small sale barns (WEAK).**
   - **Salvage:** a $100–150/mo phone-bid log for barns that already run
     a conference-call line. Call 8 TN barns first.
   - **Why it's weak:**
     - Phone bidding already exists, free, through those conference
       lines.
     - Online platforms already offer audio-only bidding.
     - Fee-based online livestock sales may fall under federal rules
       (unconfirmed).
3. **07: Text-or-call line for county offices (WEAK).**
   - **Salvage:** a $500 month-end-rush pilot at one county office with
     known long waits.
   - **Why it's weak:** Qtrac and Qminder ($389/mo) already sell this to
     county clerks. And $2k/mo means about 10 separate elected buyers.

**Dropped:**
- **01 Trades phone answering:** AgentZap, Towbook's own AI and others
  already do impound answering, from $199/yr.
- **02 Tabletop multiplayer:** backends are free (Colyseus, the
  Erlang-based asobi), and what's left is project work.
- **03 Webhooks:** Hookdeck already stores and replays webhooks, from
  $15/mo.
- **05 Records redaction:** CivicRecordsOnline sells it for $99–299/mo,
  and choosing which exemption applies is legal judgment.
- **06 Court reminders:** official court texts are flagged as scams, voice
  calls carry robocall-law risk, and eCourtDate exists.
- **08 Rainout line:** Rainout Line, TeamSideline, Playbook and Otto
  already cover both halves.
- **09 Meeting captions:** the target bodies have no legal duty to
  caption, and the deadline moved to 2028.

**What 3 rounds (22 ideas) tell us:**
- Every horizontal or local market Joe can reach has a cheap incumbent.
- The only gaps left come from regulation plus scarce expertise (#10),
  or tiny niches (#04).
- The strongest return on these hours is still the job search:
  - Use hrld as a portfolio piece.
  - Collecting data from public records is a hirable skill (see
    ../stack-ideas.md).
- If Joe wants one more business test, make it #10's one-time backtest:
  call 5 utility general managers and offer a paid backtest.
