# 08. Rainout call and make-up rescheduling for parks departments

## Pitch (2 sentences)
By early afternoon, the parks athletic supervisor gets a text giving each field's rain total and a recommendation to close or keep open. Replying "CLOSE 3,4" updates the status line, notifies coaches, umpires and the assignor by text or call, and offers conflict-free make-up slots on shared fields that coaches accept by text.

## Who pays and how much
The parks and rec department, or a multi-league tournament complex, pays a seasonal subscription: $150–250/mo for spring and fall, or about $1,800/yr per department. $2k/mo needs 10–13 departments. A tournament complex losing a weekend of team fees might pay $300–500/mo during its season.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| Rainout Line / Statusfy ([about](https://statusfy.com/about), [app](https://apps.apple.com/us/app/rainoutline/id6448003606)) | Cheap; a testimonial cites $399 | Just a status board a person updates by hand. An App Store review complains it showed "It's a Go!" during severe storms with a 4-day-old update. Widely used ([Leesburg](https://leesburgva.gov/departments/parks-recreation/town-parks/athletic-fields-rainout-line), [Rockville](https://www.rockvillemd.gov/2499/Rainout-Line-Athletic-Field-Operating-St), [Kenton Co.](https://kentoncounty.org/254/Field-Availability-Rainout-Information)) |
| Perry Weather ([pricing](https://perryweather.com/pricing/), [parks](https://perryweather.com/use-cases/cities-parks/)) | Quote only, plus on-site stations and sirens | Covers lightning and safety; doesn't decide field wetness or reschedule anything |
| League schedulers: LeagueLobster ([field status](https://scheduler.leaguelobster.com/o/1839337/dfw-mid-cities-softball-interlock/field-status/)), QuickScores ([benefits](https://www.quickscores.com/benefits.php)), Demosphere | ~$19/mo up to per-player fees ([Jersey Watch comparison](https://www.jerseywatch.com/compare/youth-sports-software-pricing)) | Serve one league. They don't handle a parks department sharing fields across many leagues. |

Make-ups are handled ad hoc. Coaches reschedule themselves, leagues cap them at one per season ([NFL Flag](https://nfl-flag-league-operator-resources.helpscoutdocs.com/article/619-managing-inclement-weather)), and umpires still charge fees for same-day cancellations ([umpire guidelines](https://tshq.bluesombrero.com/portals/26129/docs/8%20guidelines%20for%20rainout-%20umpires.pdf)).

## The gap we'd own
Nobody combines the **decision** and the **aftermath**:
- **The decision:** radar rainfall per field, plus a drainage model learned from that department's own past closures, replacing the drive to look at the fields.
- **The aftermath:** a field-and-umpire-aware make-up proposal across leagues, confirmed by text.

Honest caveat: the status-line half is a cheap commodity. The value, and the risk, is entirely in the automatic rescheduling.

## Why this stack/founder fits
- **Erlang:** fans the 3pm closure out to hundreds of texts and calls at once, without dropping any.
- **Joe's ML:** the per-field closure model.
- **Postgres and Elm:** handle the scheduling constraints and the supervisor screen.
- **Local market:** Knoxville has many nearby buyers, including [KPRD](https://www.knoxvilletn.gov/government/city_departments_offices/parks_and_recreation/sports/baseball/youth_baseball___softball), Knox County Parks, Farragut, Maryville, Oak Ridge and [Sevierville tournaments](https://www.seviervilletn.org:443/index.php/rentals/athletic-fields/341-tournament-information.html).

## Customer-first test
Call the athletic supervisors at 8 East TN parks departments and 2 tournament complexes. Ask how many hours their last rainy week cost them. Offer a done-for-you spring 2027 pilot at $500 for the season. A paid yes is a check or PO before March, and a closure log they'll share for training.

## Biggest risks
- **Rainout Line is cheap and good enough** for many departments.
- **Seasonal revenue,** with churn in the off-season.
- **Messy schedule data:** every league exports differently.
- **Field closure is a judgment call** that supervisors may not hand to a model.
- **Peak support load** lands on rainy spring weekday afternoons, while Joe is interviewing.
- **Weakest of the two ideas:** reaching $2k/mo is a stretch.
