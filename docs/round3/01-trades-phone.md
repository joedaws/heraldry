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
