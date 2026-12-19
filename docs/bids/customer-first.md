# East TN Grounds Bid Watch: line up a customer first

> **DROPPED (2026-12-19).** Aggregators already carry most of these bids,
> and the volume is tiny. See [red-team.md](red-team.md). What survives is
> award history from records requests: [../records-requests.md](../records-requests.md).

_Draft, 2026-12-19. No code. The goal is one paying customer before
building anything._

## What we deliver, and why they can't easily get it themselves

> "Every Monday from January through April: every public **mowing, grounds,
> landscape-maintenance and tree** bid from about 25 East TN agencies
> (counties, cities, school systems, utilities, UT). Each comes with the
> due date, the **pre-bid meeting date** (often mandatory: miss it and you
> can't bid), the size of the job, and a link to the documents. Where it's
> public, we add who won last time and at what price."

**Why this isn't rent-seeking:** each agency posts in its own place, with
its own sign-up:

| Where agencies post | Examples | Free alerts? |
|---|---|---|
| BidNet Direct | City of Knoxville, KUB | Yes, after registering |
| IonWave | Blount County (+ Blount schools) | Yes, after registering |
| City website with "notify me" | Alcoa | Yes |
| ESM sourcing board | UT | Yes, after registering |
| KnoxBuys | Knox County government | Registration required; county page was being updated |
| **Own web page or PDF, no alerts found** | Maryville, Sevierville, Sevier County Schools, Loudon County (e.g. bids 2026-489/490), Anderson County, utility districts (West Knox, Hallsdale-Powell, …) | **No** |

A lawn company would have to register in 4–5 systems **and** check about 10
pages every week. Missing one mandatory pre-bid meeting loses the job.

**Mowing season fits the calendar:**
- Loudon County posted its school and county mowing bids on Jan 14, 2026,
  with a mandatory pre-bid Jan 27 and opening Feb 10.
- Etowah's bid was due Mar 23; Knoxville's Chilhowee Park mowing (about 50
  acres) Apr 16; ETSU's mowing request for quotes Mar 4.
- So **January is when this is worth the most**, and when we test.

**The honest risk:** ConstructConnect (a paid construction-bid service)
already lists many of these mowing bids. Construction bids are well covered
by paid services, which is why we avoid construction. Lawn companies may not
pay for ConstructConnect, but we don't know. **Ask every call.**

## Who to contact

Use [call-list.csv](call-list.csv): 18 lawn and grounds companies plus 2
channels.

1. **Proven public bidders first.** Example: Harris Lawn Care Services,
   which won Oak Ridge's city mowing contract.
2. **Get the real bidder lists (best list source).** Ask for last season's
   bid tabulations (the record of who bid and at what price):
   - Loudon County Purchasing, (865) 458-4663, bids 2026-489/490
   - City of Knoxville, Chilhowee Park mowing #106635
   - Anderson County, mowing bid #2529

   Every company on those sheets bids public mowing work.
3. **Tennessee APEX Accelerator, Knoxville** (free state help with
   government contracting, 412 N Cedar Bluff Rd; APEX@tennessee.edu). Ask
   what local service firms struggle with, and whether counselors would
   mention a regional bid digest.

## Script (about 2 minutes)

> "Hi, this is Joe. I'm in Knoxville. I track public mowing and grounds
> contracts across East Tennessee: counties, cities, school systems,
> utilities. A lot of them are only a PDF on a county website. Not selling
> anything today. Do you bid any public work?"

1. "How do you find out about those bids now?"
2. "Do you use BidNet, ConstructConnect, or the Builders Exchange? What does
   it cost?" (**Write it down.**)
3. "Ever missed one, or found out after the pre-bid meeting?"
4. "Which agencies do you bid? Any you'd like to but never see?"

If they bid public work and checking is a hassle:

> "Can I send you the January list when it's out? It's free for the first
> one."

**After the free issue:**

> "The full season, January through April, every Monday, is $149 for founding
> customers. Here's the link."

## Price and what counts as a yes

- **Price:** a $149 season pass (Jan–Apr), paid up front. One local
  contract is worth thousands, so this is an easy yes if the data is real.
  Later: $49/mo year-round, to add snow removal, janitorial and tree work.
- **Yes:** they **paid** the $149.
- **Not a yes:** "send it to me", "sounds useful", or accepting the free
  issue.
- **Go:** 3 paid by Jan 23 (before late-January pre-bid meetings).
- **Kill:** under 2 paid after 15 real conversations, **or** most say "I
  already get these from X". If so, write down what X is.

## Concierge work for Joe (no code)

| Task | Time |
|---|---|
| One-time: list the ~25 agency bid pages with links, and note which have alerts | 2 hrs |
| One-time: build a sample: "what you'd have gotten last January" from the 2026 bids above | 1 hr |
| One-time: send the 3 tabulation requests | 20 min |
| Weekly (Jan–Apr): check the pages, write a one-page email | 1–1.5 hrs |

Build code only after 3 people have paid. Then the engine adds one source
per agency page and a `new_item` rule.

## Timeline (job search first; off Dec 25–26)

| When | Do |
|---|---|
| Dec 22–23 | Agency list + sample. Send tabulation requests. Make the Stripe link. |
| Dec 29–31 | Email APEX. First 5 calls (lawn owners have more time in winter). |
| Jan 5 | First live Monday digest (free) to everyone who said yes. |
| Jan 5–16 | 15+ conversations. Send the payment link after the free issue. |
| Jan 23 | Go / kill. |

## Sources

- [City of Knoxville bids (BidNet)](https://www.knoxvilletn.gov/bids)
- [KUB: doing business](https://www.kub.org/about/procurement/doing-business-with-kub-1/)
- [Knox County procurement (KnoxBuys)](https://knoxcounty.org/purchasing/buyspeed.php)
- [Blount County purchasing (IonWave)](https://blounttn.gov/165/Purchasing)
- [Alcoa bidding procedures](https://cityofalcoa-tn.gov/388/Bidding-Procedures)
- [Maryville bid opportunities](https://maryvillegov.com/bid-opportunities.html)
- [Sevier County Schools bids](https://sevier.org/bids)
- [Sevierville bids](https://seviervilletn.org/index.php/public-information/bids.html)
- [Anderson County purchasing](https://andersoncountytn.gov/?p=354)
- [Loudon County: school lawn bid 2026-489](https://loudoncounty-tn.gov/wp-content/uploads/2026/01/2026-489-School-Lawn-and-Grounds-Maintenance-Services.pdf), [county lawn bid 2026-490](https://loudoncounty-tn.gov/wp-content/uploads/2026/01/2026-490-County-Lawn-and-Grounds-Maintenance.pdf)
- [West Knox UD bid example](https://westknoxud.specialdistrict.org/sludge-dewatering-system-improvements)
- [UT Knoxville bids](https://tennessee.edu/about/divisions/finance-admin/capital-projects/construction-opportunities/utk-bids/)
- [Knoxville Chilhowee Park mowing RFP](https://samsearch.co/gov-explore/sled/request-for-proposals-mowing-grounds-maintenance-for-chilhowee-park/8602635013)
- [ETSU mowing request for quotes](https://www.etsu.edu/bf/documents/rfq26010-mowingservices_final.pdf)
- [Harris Lawn Care wins Oak Ridge contract](https://news.yahoo.com/harris-lawn-care-gets-city-010015057.html)
- [ConstructConnect example: Knoxville zone mowing](https://projects.constructconnect.com/details/5632686-zone-a-mowing-and-grounds-maintenance-services&find_loc=tennessee-37902)
- [Tennessee APEX Accelerator](https://cis.tennessee.edu/government-contracting)
- [U.S. Lawns of Knoxville](https://uslawns.com/locations/tn/knoxville)
