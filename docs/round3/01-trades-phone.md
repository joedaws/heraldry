# 01. AI after-hours phone answering for 24/7 trades

## Pitch (2 sentences)
An AI voice agent answers a tow, lockout or water-damage line at 2 a.m., qualifies the job, quotes the posted rate, and pages the on-call driver until someone accepts. Narrowed niche: the **impound-release line** for small tow yards that hold police and private-property tows, a high-volume, low-value call that eats owners' nights.

## Who pays and how much
Owner-operators of tow companies with 3 to 15 trucks, locksmiths, and independent restoration shops. Market price is $49 to $199/mo for AI and $135 to $800/mo for human services ([Housecall Pro](https://www.housecallpro.com/resources/how-much-does-an-answering-service-cost/)). Realistic price: about $150/mo, so **$2k/mo needs about 14 customers**.

## Existing businesses
| Name | Price | What they miss |
|---|---|---|
| [AgentZap](https://agentzap.ai/integrations/towbook) | $109/mo flat | Already does Towbook sync, motor-club calls and impound. Little is left uncovered. |
| [NextPhone](https://www.getnextphone.com/integrations/towbook) | not checked | Creates Towbook jobs during the call. |
| [Carly](https://www.usecarly.com/blog/best-ai-automation-tools-towbook/) | not checked | Says it handles impound-release calls. No sign of live lookup of a vehicle's status. |
| [SkipCalls](https://skipcalls.com/guides/towing) | $199/yr | Price floor near zero. |
| [Trillet](https://trillet.ai/blogs/ai-answering-service-for-locksmiths), [Rosie](https://heyrosie.com/industries/emergency-restoration) | from $49/mo | Generic setup; the owner does the configuration. |
| [Smith.ai](https://smith.ai/industries/locksmith-answering-service) | ~$95 to $292/mo | Reviews mention failed transfers and callers not understanding the AI ([Trustpilot](https://www.trustpilot.com/review/smith.ai?page=7)). |
| [Simpro Pulse](https://www.simprogroup.com/blog/plumbing-answering-service-ai-vs-call-centers) | bundled | Hazard escalation and on-call rotation are already built. |

Owners on the [tow411 forum](https://www.tapatalk.com/groups/tow411/night-and-weekend-dispatching-t137253.html) say no answering service has suited them, but those posts are about human services.

## The gap we'd own
**Honest answer: no durable gap.** Towbook integration, on-call escalation and hazard triage are already sold at $49 to $109/mo by several funded vendors, and Towbook is building its own AI, [Towbi](https://future.towbook.com/). The only thin opening found is an impound line that answers "where's my car, what do I owe, what do I bring" from **live yard records**. [Lilach Bullock](https://www.lilachbullock.com/best-towing-software/) says these repeat calls take hours out of a small office, and no vendor shows documented live lookup. Even that is unverified, and a competitor could copy it in weeks.

## Why this stack/founder fits
Erlang's telephony roots suit call state machines and retry-until-acknowledged paging, and Twilio handles voice and SMS. But competitors sit on Retell and ElevenLabs, so the stack is **not a differentiator** in this market.

## Customer-first test
Call 20 Knoxville-area tow yards on the KPD/KCSO rotation lists after 9 p.m. and count who answers. Offer a $99/mo impound-and-dispatch line, set up by hand in 48 hours, with the first month at $1. **Paid yes:** 3 yards put a card on file for month 2 and forward their after-hours number.

## Biggest risks
- A crowded, falling-price market: getting to 14 customers takes a real sales effort, not a few hours a week.
- Liability: if the AI misquotes a release fee or a hazard is missed, the founder gets the angry 3 a.m. call.
- Towbook could bundle this feature for free.
- Pager and support load at night clashes with job hunting.

## Red team
**Verdict:** DROP. The proposal admits there's no gap, and the one "thin opening" (impound-release questions) is already advertised by at least four vendors.

**Fatal flaws** (ranked)
1. **The impound niche is already sold.** AgentZap's Towbook page says it answers impound calls, explains lien timelines, gives release requirements and logs them in Towbook, at $109/mo ([AgentZap](https://agentzap.ai/integrations/towbook)). Retell lists "impound and release questions" ([Retell](https://www.retellai.com/use-cases/towing-answering-service)), and Carly says it handles release calls from $35/mo ([Carly](https://www.usecarly.com/blog/best-ai-automation-tools-towbook/)). Towbook is shipping its own AI, Towbi ([Towbook](https://future.towbook.com/)). *Cheap disproof:* ask 5 Towbook yards whether AgentZap's lookup fails on "what do I owe." Nobody will pay $150 for a $109 feature.
2. **Price floor near zero.** SkipCalls is $199/yr, and Goodcall is $49/mo plus per-minute ([SkipCalls](https://skipcalls.com/towing/skipcalls-pricing-for-towing-company-worth-it-vs-losing-one-tow-call-a-night-set), [Goodcall](https://www.goodcall.com/answering-service/towing-company)). The $150 assumption needs a reason to charge 3× the floor, and there isn't one.
3. **The Knoxville test targets the wrong buyer.** Knoxville runs a city impound lot that wreckers deliver to around the clock, with release hours of 8 a.m. to 11 p.m. on weekdays ([KnoxvilleTN.gov](https://www.knoxvilletn.gov/services/impound_lot), [Aug 2026 hours](https://www.knoxvilletn.gov/news/2026/new_hours_at_city_impoundment_lot_begin_aug_8)). *Inference:* many KPD tows sit at the city lot, not at small yards, so the "police-tow impound line" volume is smaller than claimed. *Disproof:* one call to the Wrecker Services Commission.
4. **Legal exposure on quoted fees.** TN bars storage fees on days a vehicle isn't available for release, restricts gate fees, and creates civil liability for wrongful non-release ([TCA 55-23-103](https://law.justia.com/codes/tennessee/2021/title-55/chapter-23/section-55-23-103/), [TN Revenue](https://www.tn.gov/revenue/title-and-registration/vehicle-titling/abandoned/abandoned-vehicles-procedure-.html)). An AI that misquotes a fee creates a dispute with the yard's name on it.
5. **Doesn't fit a few hours a week.** Getting 14 tow owners means night calls, cold sales and on-call support for a live phone line (inference). That's a sales job, not a side project.

**Unsupported claims in the proposal**
- "No vendor shows documented live lookup." AgentZap's Towbook sync plus its release-requirements answers imply it already exists.
- The "$150/mo realistic" price has no evidence above the $49–109 competitors.
- The Lilach Bullock citation is a software-roundup blog, not evidence of willingness to pay.

**2-hour kill test**
1. Sign up for AgentZap or Carly trials, or watch their demos, and ask one: "my car was towed, what do I owe and what do I bring?"
2. Call 10 Knoxville yards after 9 p.m. and record who answers and whether it's already an AI.

**Kill if:** a competitor answers the question correctly, or 5 or more yards already have an answering service.

**Salvage:** None as a product. At most, a one-off $500 setup gig configuring AgentZap or Retell for a local yard. That's consulting, and it doesn't reach $2k/mo.
