# Red team: the case against permit leads

_An adversarial review, 2026-12-19. It argues against the idea on
purpose. Items marked "inference" are the reviewer's own estimates, not
evidence._

## Verdict

The city-only "passed final this week" feed carries about **2 new
single-family houses a week**, too few to sell. The trigger also fires on a
house that often has no named owner (the builder still owns it) and whose
buyer has often already chosen blinds, sod and fence options from the
builder.

## Top 5 weaknesses (most likely to kill it first)

1. **Volume: the v0 feed is nearly empty.**
   - The City of Knoxville permitted **27 single-family units in Q2 2025**,
     out of 104 dwelling units
     ([city](https://www.knoxvilletn.gov/government/city_departments_offices/communications/city_matters/archives/read_more_items/development_services_smooth_path_for_progress)).
   - The whole county permitted **1,625 single-family units in 2025**, the
     lowest since 2018
     ([Knox Planning](https://knoxplanning.org/news/2026/0609/855/2025-development-activity-report-available)).
   - _Inference:_ about 2 finals a week in the city and about 31 countywide,
     so roughly 85–90% fall outside the city feed.
2. **Wrong moment, wrong person.**
   - Buyers pick upgrades at a design center soon after signing
     ([Opendoor](https://www.opendoor.com/articles/splurge-or-save-what-new-construction-buyers-value-in-todays-market)).
   - Ball Homes (Knoxville) includes sod and a landscaping package
     ([Ball Homes](https://ballhomes.com/Locations/Roefield/Features)).
   - Some builders include blinds
     ([example spec sheet](https://irp.cdn-website.com/6d17228a/files/uploaded/Elite+Standard+Features-58cb6a84.pdf)).
   - Blinds are ordered 6–8 weeks before closing
     ([guide](https://www.blindsgalore.com/blog/?p=27884)).
   - Many houses at final are unsold specs
     ([Redfin](https://www.redfin.com/city/10200/TN/Knoxville/new-homes)).
   - HOAs often restrict fences
     ([FindLaw](https://www.findlaw.com/realestate/owning-a-home/appearance-maintenance-and-fence-restrictions.html)).
3. **Free or cheap substitutes beat it.**
   - The Knox Register of Deeds sells a weekly transfer report that names
     buyers ([ROD](https://rod.knoxcounty.org/week-in-review/)).
   - New-mover lists cost about $44.95/mo for 5 ZIPs
     ([Chief Marketer](https://www.chiefmarketer.com/welcome-neighbors/),
     [Plumgrove](https://plumgroveinc.com/products/direct-mail-marketing/new-movers-mailing-lists/)).
   - Experian sells weekly new-mover lists
     ([Experian](https://www.experian.com/small-business/marketing-services-products)).
   - Certificate-of-occupancy scrapers cost about $6 per 1,000 records
     ([Apify](https://apify.com/finaldynamics/new-homeowner-leads)).
4. **Too small and churny for ~$4k MRR.**
   - The plan needs 50 subscribers; the call list has 31 businesses.
   - Fence, pool and landscaping work slows from November to February.
   - _Inference:_ 10–15 paid in 6 months, about $500–1,000 MRR.
5. **Fragile, unverified data.**
   - The only indexed inspections PDF is from 2024.
   - The list may show *scheduled* inspections, not passed ones.
   - No county reports were found after Dec 2024.
   - The contractor field is unknown.

## Assumptions in our docs that don't hold up

- **Market size:** we used 5,822 and 5,013 "units", but most are
  multifamily. Single-family is 1,625 countywide, and the city's share is
  small.
- **"Bare windows on move-in day":** some builders include blinds, and
  buyers order before closing.
- **"Stage beats permit":** unproven. At that stage the owner is usually the
  builder.
- **"Pool permit means a fence job":** the pool contractor usually already
  has a fence partner (inference).
- **The 3-week plan:** it runs through the holidays and the off-season. A
  "no" then may be a false negative, and a cancel-anytime $49 "yes" may be
  politeness.
- **The "8 of 25 want a free sample" gate:** this measures nothing; free is
  always yes.

## Cheapest kill test (about 2 hours, no calls)

1. Pull 10 weekdays of Daily Inspection PDFs.
2. Count new single-family houses at a passed final.
3. Look up each owner of record (KGIS / Register of Deeds).

**The city v0 is dead** if there are fewer than about 15 a week, or if more
than half are still builder-owned.

## Rescue options (same data, different product)

1. **Builder intelligence for subs (B2B):** which builders pulled the most
   new-home and pool permits this month, countywide, with contacts. The
   value holds at a monthly cadence and doesn't depend on reaching
   homeowners.
2. **Owner-pulled remodel permits:** additions, decks or pools with no
   contractor listed mean a homeowner who hasn't hired yet
   ([JLC](https://www.jlconline.com/business/sales-marketing/pulled-permits-as-a-source-of-leads/)).
   Join them to deeds for names. Aim at HVAC, roofing and electrical.
3. **Regional long tail:** Knox, Blount, Loudon, Sevier, Anderson,
   Farragut and Oak Ridge in one feed. National vendors skip these, and the
   parsing work is a real edge rather than reselling one public list.
