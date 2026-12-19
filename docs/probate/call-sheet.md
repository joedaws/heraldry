# Probate leads: call sheet

One page for the phone. Call list: [call-list.csv](call-list.csv) (32 rows,
with tracking columns). How to get the data:
[records-access.md](records-access.md).

## Goal

Get **5 paid founding customers at $99/mo** within 14 days of sending
samples. Paying counts as proof. "Sounds great" doesn't.

## Before you dial

- [ ] Have a sample list for the last 2 weeks of Knox County estates (see
      the template at the bottom).
- [ ] Have a Stripe Payment Link ready: "Knox County probate list, founding
      price $99/mo, cancel anytime."
- [ ] Open `call-list.csv`. Call the A rows first.
- [ ] Best times: Tue–Thu, 9–11:30am and 1–4pm. Investors are often out at
      properties late in the day.
- [ ] Dial by hand. Don't cold-text. If anyone says stop, mark `status=DNC`.

## Script (about 2 minutes)

> **Open:** "Hi, is this [name / the owner]? This is Joe, I'm in
> Knoxville. I put together a weekly list of new probate estates in Knox
> County, matched to the houses they own. I'm not selling anything right
> now. I'm trying to learn how investors find probate deals. Do you have
> two minutes?"

Then ask about what they do, not what they think of your idea:

1. "Do you work probate or inherited houses at all?"
   (If no: "What lists do work for you?" Write it down and wrap up.)
2. "How do you find them today?" Then: "When did you last pull one?"
3. "Do you buy a list now? From who, and what does it run you a month?"
   (**Write the number down. This is the most important answer.**)
4. "What's wrong with it? Late, missing addresses, shared with everybody,
   too pricey?"
5. "How many deals did probate bring you last year?"

**Offer (only if 2–5 showed real use):**

> "Can I send you this week's actual Knox County list, free? You tell me if
> it's useful. What's the best email?"

**Voicemail:**

> "Hi, it's Joe in Knoxville. I've got this week's list of new Knox County
> probate estates matched to the properties. Happy to send it free if you
> work probate. [number]."

## Follow-up (2–3 days after the sample)

> "Did anything on the list look worth a mailer? I'm opening 10 founding
> spots at $99 a month, locked for life, cancel anytime. You'd get it every
> Monday. Here's the link."

If they hesitate, ask: "What would make it worth $99 to you?" Typical
answers are more counties, phone numbers, faster delivery, or exclusivity.
Log it. That's the roadmap.

## Objections

| They say | You say |
|---|---|
| "I already buy probate leads." | "Who from? How fresh are they? Let me send this week's and you compare." |
| "I pull it myself at the courthouse." | "How many hours a month does that take? This is the same list, every Monday, for $99." |
| "Probate doesn't work for me." | "Got it. What does work?" Log it and thank them. |
| "Just send me info." | "I'll send the actual list instead; it's more useful. What email?" |
| "Where's the data from?" | "Public court filings and the legal notices, matched to county property records." |
| "Is it exclusive?" | "Not yet. If enough people want that, I'll cap it per county. Would you pay more for that?" Log the answer. |

## Rules

- Log every call in `call-list.csv`: `reached`, `current_source`,
  `monthly_spend`, `pain_1to5`, `sample_sent`, `paid`, `objection`.
- Be honest that you're early. Don't claim customers you don't have.
- Ethics: these are grieving families. Every list goes out with a one-line
  code: "Mail first; no calls or door-knocks in the first 3 weeks." Drop
  buyers who abuse it.

## Scoreboard

| | Target | Actual |
|---|---|---|
| Dials | 60–80 | |
| Real conversations | 20–25 | |
| Said they work probate | 10+ | |
| Samples sent | 10+ | |
| **Paid** | **≥5 = go** · <2 after 25 conversations = kill | |
| Asked about exclusivity | ≥2 = strong go | |

## Sample list format (one row per estate)

| Letters issued | Docket # | Decedent | Personal rep (name, mailing address) | Attorney | Property address (parcel) | Assessed value | Source |
|---|---|---|---|---|---|---|---|

- Fill it from the weekly *Knoxville Focus* probate notices plus the Knox
  County parcel search (see [records-access.md](records-access.md)).
- Only include estates where the decedent owned Knox County real property.
  That match is the value you add.
- Keep real lists out of this repo. They hold personal data. Store them in
  a private spreadsheet.

## Three-week plan

| When | Do |
|---|---|
| Week 1 | Email the Probate Records Coordinator (template in records-access.md). Build the 2-week sample from the Focus notices. Set up the Stripe link. Find phone numbers for the B/C rows. |
| Week 2 | 20–25 conversations (A rows first). Go to a Knox REIA or GRID meetup. Send samples. |
| Week 3 | Follow-ups with the payment link. Tally the scoreboard. Go or kill. |
