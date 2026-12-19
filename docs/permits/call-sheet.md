# Permit leads: call sheet

One page for the phone. Call list: [call-list.csv](call-list.csv) (31
local businesses in four trades, with tracking columns). Data:
[data-access.md](data-access.md).

## Goal

**5 paid at a $49/mo founding price** (regular $79) within 14 days of
sending samples. Kill it if fewer than 8 of about 25 conversations even
want the free sample.

## The offer, in one line

> "Every Monday, the new houses in [your area] that passed final inspection
> last week (people about to move in), plus new pool permits, with the
> builder's name."

Adjust it per trade:

| Trade | What they get | Why they care |
|---|---|---|
| Fence | Final inspections on new houses, plus **pool permits** | New yards need fences; pools usually need a barrier fence by code (confirm the local rule) |
| Blinds / shutters | Final inspections on new houses | Every new house has bare windows on move-in day |
| Landscape / irrigation | New houses at final, plus pool permits; filter by value | Builder-grade yards; pool landscaping |
| Pools | New houses at final **above a value cutoff** | High-value new homeowners are pool buyers in year 1–2 |

## Before you dial

- [ ] A one-page sample for that trade and area (needs the hrld
      environment; see data-access.md).
- [ ] A Stripe Payment Link: "Knox new-home leads, founding $49/mo, cancel
      anytime."
- [ ] Call the A rows first. Best times: 7:30–9am, when owners are in the
      truck before jobs, and 4–6pm.
- [ ] Dial by hand, no cold texts. If anyone says stop, set
      `status=DNC`.

## Script (about 2 minutes)

> **Open:** "Hi, is this the owner? This is Joe, I'm local in Knoxville.
> I'm building a weekly list of new houses that just passed final
> inspection, so people about to move in, for [fence/blinds/landscape]
> companies. Not selling anything yet. Got two minutes for how you find
> jobs now?"

Ask about what they do, not what they think of the idea:

1. "Where did your last 10 jobs come from?"
2. "What do you spend a month on leads: Angi, HomeAdvisor, Google, Thumbtack,
   mailers?" (**Write the number down.** Angi/HomeAdvisor leads typically
   run $15–100 each, and contractors report the real cost per booked job
   can be far higher.)
3. "Do you work with builders, homeowners, or both?"
4. "Do you ever look at permits or the city's inspection list yourself?"
   (The rent-seeking check. If they already do it, ask what it costs them
   in time.)
5. "If you knew which new houses in [Hardin Valley / Powell / South Knox]
   passed final this week, what would you do with that?" (Door hangers,
   mailers, a call to the builder?)

**Offer (if 2, 4 and 5 showed real interest):**

> "Can I send you next Monday's list for your area, free, two weeks
> running? You tell me if it got you a job. Best email?"

**Voicemail:**

> "Hi, Joe in Knoxville. I've got a weekly list of new houses that just
> passed final inspection, people about to move in. Happy to send your
> area free for two weeks. [number]."

## Follow-up (after the second free list)

> "Did either list turn into a quote? I'm opening 10 founding spots at $49
> a month, locked, cancel anytime. Here's the link."

If they hesitate: "What would make it worth $49? Other areas? The
builder's phone? Daily instead of weekly?" Log the answer. That's the
roadmap.

## Objections

| They say | You say |
|---|---|
| "I get enough work." | "Good spot to be in. Do you have slow months?" Note the season. |
| "I already use Angi / HomeAdvisor." | "What does a booked job cost you there? These aren't shared quote requests; nobody else is calling these folks off Angi." |
| "Permits are public; I can look them up." | "You can. It's a daily PDF of every inspection in the city. I pull out just the new houses at final, for your area, every Monday." |
| "Is it exclusive?" | "Not yet. Would you pay more to be the only fence company getting it in your area?" Log the answer. |
| "Send me info." | "I'll send the actual list instead. What email?" |

## Log and score

Log every call in `call-list.csv`, including `current_lead_sources`,
`monthly_lead_spend` and `checks_permits_now`.

| | Target | Actual |
|---|---|---|
| Dials | 60–80 | |
| Real conversations | 20–25 | |
| Want free samples | ≥8 | |
| **Paid after 2 samples** | **≥5 = go** | |
| Asked about exclusivity or more areas | ≥2 = strong go | |

## Sample list format

| Week | Address | Area / ZIP | Stage (final / permit issued) | Permit type | Est. value | Builder / contractor | Source |
|---|---|---|---|---|---|---|---|

Keep real lists out of the repo; store them in a private spreadsheet.

## Three-week plan

| When | Do |
|---|---|
| Week 1 | In a session on the hrld environment, verify the daily inspections PDF, county reports and contractor field. Send the three records requests (data-access.md). Build one sample per trade. Fill in phones for B/C rows. |
| Week 2 | 20–25 conversations, A rows first. Send the first free list. |
| Week 3 | Second free list, then the payment link. Tally the scoreboard. Go or kill. |
