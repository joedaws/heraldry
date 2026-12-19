# Knox-area permit data: what's public, and how fresh

_Researched 2026-12-19, through web search only. This session couldn't
open the city or county sites. A session on the "hrld" environment can, and
should confirm the items marked **verify**._

## Sources

| Source | Covers | How often | Fields | Contractor? | Notes |
|---|---|---|---|---|---|
| **City of Knoxville Daily Inspections List** (PDF, permits.knoxvilletn.gov → Inspections) | City of Knoxville | **Daily** | Address, inspection type code and name (e.g. "260-Drywall", "905-Electrical Final", "800-Building On-Site"), status, inspector initials, record numbers (`INSP-24-…`, permit `IRC-ELE-24-…`) | Not seen in snippets (**verify**) | **The freshest public feed.** Stage triggers come from here. Indexed copies are from 2024; confirm the current PDF. |
| **City Project Status Inquiry** | City | Live | Search by permit number, address or parcel; newest first; max 200 per address | Probably on the permit record (**verify**) | No date search, so use it to *enrich* permits found in the daily list, not to discover them. |
| **City Record Search** (knoxvilleworksearch) | City | Live | Service requests, work orders, "certain permits", mostly 2016+ | ? | The city says it is not comprehensive. |
| **City Development Services Reports** | City | Quarterly | Counts and dollar values only | No | For market sizing. Q2 2025: 397 building permits. |
| **Knox County Codes monthly reports** (`knoxcounty.org/codes/pdfs/permit_reports/ResidentialBuildingPermitReport-MM-YYYY.pdf`, plus Commercial) | Unincorporated Knox County | Monthly | Permit ID, class (single-family, addition, accessory, **pool**, gas), issue date, address, contractor, est. value | **Yes** | The newest indexed report is **Dec 2024** (**verify** whether 2025–26 exist). Monthly is slow for alerts but fine for a builder list. |
| **Town of Farragut** Building & Fire Codes (865-966-7057) | Farragut | ? | MyGovernmentOnline portal | ? | No published report found. Ask. |
| **Knoxville-Knox County Planning** Development Activity Report | All three | Annual | Totals | No | 2025 report: 5,822 residential units. Census reports 5,013 new private units authorized in Knox County in 2025. |

## What this means for the product

- **The most valuable trigger is a stage, not the permit:**
  - A new house passing **final inspection** means a homeowner moves in
    soon. Blinds, fence, landscaping, irrigation and security want this.
  - A **pool** permit means a likely barrier-fence job (codes usually require one; confirm Knoxville's rule) and landscaping work.
  - A **new single-family** permit gives every sub a builder to prospect.
- **The rent-seeking check:** nobody reads a long daily inspections PDF,
  decodes the inspection codes, drops repairs and trade-only inspections,
  dedupes across days and matches the contractor. That's real work, unlike
  reselling one newspaper page. Still ask on every call: "Do you ever look
  at the city's permits or inspection list yourself?"
- **Coverage plan:** the city daily feed is v0. The county comes next via
  monthly reports or a records request; Farragut after that.

## Requests to make (week 1)

1. **City Open Data contact** (listed on knoxvilletn.gov/opendata): ask
   for a standing export of issued building permits (number, type, date,
   address, contractor, value), daily or weekly.
2. **Knox County Codes** (865-215-2325, City-County Building, Suite 547):
   are the monthly reports still published after Dec 2024? Can you get a
   weekly export?
3. **Farragut Codes** (865-966-7057): same question.

Mention that you're a Tennessee resident; the state's Public Records Act
covers TN citizens.

## Next step needing the hrld environment

In a session on the "hrld" environment:

1. Download today's Daily Inspections List and look at its columns.
2. Check whether county reports exist for 2025–26.
3. Check whether a permit record shows the contractor.

If all three look good, build a `hrld_src_knox_inspections` source with a
`new_item` rule ("final inspection on a new house") and a weekly digest.

## Sources

- [Daily inspections list (indexed copy)](https://permits.knoxvilletn.gov/files/assets/building/v/194/daily-inspections/daily-inspections-list.pdf)
- [City permits and inspections](https://permits.knoxvilletn.gov/Permits-and-Inspection-Information), [Inspections](https://permits.knoxvilletn.gov/Inspections)
- [Project Status Inquiry](https://permits.knoxvilletn.gov/Permit-and-Services-Catalog/Additional-Services/Records/Project-Inquiry)
- [Plans Review & Inspections](https://www.knoxvilletn.gov/government/city_departments_offices/plans_review_inspections)
- [Development Services Reports (quarterly)](https://knoxvilletn.gov/government/city_departments_offices/plans_review_inspections/development_services_reports)
- [City Open Data](https://www.knoxvilletn.gov/government/opendata)
- [Knox County residential permit report, Dec 2024](https://knoxcounty.org/codes/pdfs/permit_reports/ResidentialBuildingPermitReport-12-2024.pdf)
- [Knox County commercial permit report, Dec 2024](https://knoxcounty.org/codes/pdfs/permit_reports/CommercialBuildingPermitReport-12-2024.pdf)
- [Knoxville-Knox County Planning: 2025 Development Activity Report](https://knoxplanning.org/news/2026/0609/855/2025-development-activity-report-available)
- [FRED: Knox County new private housing units authorized](https://alfred.stlouisfed.org/series?seid=BPPRIV047093)
- [Third-party Knox County permit guide (Jaspector)](https://www.jaspector.com/permits/tennessee/knox/unincorporated)
