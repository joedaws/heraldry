# Knox-area permit data: what's public, and how fresh

_First researched 2026-12-19 by web search. **Verified 2026-12-19** from a
session on the "hrld" environment by downloading the files and calling the
city's record-search endpoints. Details are below the table._

## Sources

| Source | Covers | How often | Fields | Contractor? | Status |
|---|---|---|---|---|---|
| **City of Knoxville Daily Inspections List** (PDF, permits.knoxvilletn.gov → Inspections → "Check Today's Inspections") | City of Knoxville | Meant to be daily | Record number, permit type, address, inspection code and name, inspector, status | **No** | **Stale.** The copy served on 2026-12-19 is for **9/25/2026**. One day only, no archive. Parses cleanly. |
| **City Record Search** (knoxvilleworksearch.knoxvilletn.gov) | City | **Live** | Permit type, description ("New single-family dwelling"), status ("CO Issued"), status date, opened date, job value, parcel; per-inspection results and dates | **Yes**: business name, license number and type, phone (on each inspection) | Works without a browser (JSON endpoints). Lookup by record number, address or parcel only: **no date search**. |
| **City Project Status Inquiry** (Accela Citizen Access, aca-prod.accela.com) | City | Live | Same Accela data | Probably | **Blocked** from this environment. Not needed: Record Search exposes the same records. |
| **City Development Services Reports** | City | Quarterly | Counts and dollar values only | No | Not rechecked. For market sizing. Q2 2025: 397 building permits. |
| **Knox County Codes weekly Construction Building Permit Report** (knoxcounty.org/codes → Construction Reports) | Unincorporated Knox County | **Weekly** (Sun–Sat), since 2026-03-28 | Permit ID, permit class, issued date, address, contractor, est. construction value; sections Residential / Commercial / Other | **Yes** | **Fresh.** Latest: week ending **2026-12-12** (posted by 12/19). Issued permits only, no inspections. |
| **Knox County monthly reports** (`ResidentialBuildingPermitReport-MM-YYYY.pdf`, Commercial) | Unincorporated Knox County | Monthly | Same as weekly | Yes | Replaced by the weekly report. Last monthly: Residential/Commercial **02-2026**, combined Construction **03-2026**. The old URL pattern works only through **05-2025**; later ones live under `permit_reports/2026/`. |
| **Town of Farragut** Building & Fire Codes (865-966-7057) | Farragut | ? | MyGovernmentOnline portal | ? | Not checked. Ask. |
| **Knoxville-Knox County Planning** Development Activity Report | All three | Annual | Totals | No | 2025 report: 5,822 residential units. |

### City Daily Inspections List (verified)

- **URL:** the Inspections page links
  `https://permits.knoxvilletn.gov/files/assets/building/v/180/daily-inspections/daily-inspections-list.pdf`.
  The `v/NNN` number doesn't matter: v/194, any other number, and the path
  without `v/NNN` all return the same file.
- **Freshness:** header says `Scheduled Date = 9/25/2026`. The site still
  labels it "Check Today's Inspections". It hasn't been regenerated in about
  12 weeks. Ask the city (bldginspections@knoxvilletn.gov, 865-215-3669)
  whether it's discontinued.
- **Size:** 3 pages, **125 rows** (one day, whole city, building section).
- **Columns:** record number, permit type, address (with ZIP), inspection
  (`NNN-Name`), inspector (login, e.g. `NELLIOT`), status. Statuses seen:
  Scheduled 110, Cancelled 14, Passed 1. It's a **schedule**, not results.
- **No contractor or builder field.**
- **Extraction:** `pdftotext -raw` (poppler 24.02) gives a clean stream.
  Join it on whitespace and one regex captures all 125 rows with no
  leftovers. `-layout` wraps record numbers and permit types across lines;
  don't use it.
- **Record prefixes** (`<code>-<kind>-<yy>-<nnnn>`):

  | Prefix | Means | Rows |
  |---|---|---|
  | IRC-NEW | IRC New Construction Permit (1–2 family and townhouses; also detached garages) | 19 |
  | IRC-ALT / IRC-ADD | Residential alteration / addition | 6 / 3 |
  | IRC-ELE / IRC-PLU / IRC-MEC | Residential electrical / plumbing / mechanical trade permits | 27 / 19 / 11 |
  | IBC-NEW / IBC-ALT / IBC-ADD | Commercial (IBC) new / alteration / addition | 5 / 11 / 3 |
  | IBC-ELE / IBC-PLU / IBC-MEC | Commercial trade permits | 9 / 10 / 2 |

  IRC = International Residential Code, IBC = International Building Code.

- **Inspection codes** seen on 9/25/2026: 120 Underground Electrical, 140
  Sewer Connection, 141 Water Service, 200 Footing, 215 Underslab Plumbing,
  220 Slab, 230 Rough-In Mechanical, 235 Wall Rough-In Electrical, 236
  Ceiling Rough-In, 240 Rough-In Plumbing, 242 Shower Pan, 245 Rough
  Framing, 250 Insulation, 255 Sound Attenuation, 265 Fire Separation, 330
  Mechanical Equipment-Electrical Wiring, 440 Pool Bonding, 500 Gas
  Rough-In, 700 Permanent Gas Service, 710 Permanent Electrical Service
  Early On, 800 Building On-Site, 820 Landscape On-Site, 840 Plumbing
  On-Site, 900 Mechanical/Gas Final, 905 Electrical Final, 910
  Plumbing/Gas Final, 935 Landscape Final, 940 Commercial Fire Final
  (required), 960 Building or Sign Final (required).
- **"Final inspection on a new single-family house"** = record prefix
  **IRC-NEW** + inspection **960-Building or Sign Final Inspection
  (required)**, and the permit description (from Record Search) says
  single-family. IRC-NEW alone isn't enough: on 9/25 it also covered a
  detached garage and a unit in a two-family dwelling. 905/910/900 on the
  matching IRC-ELE/PLU/MEC permits are the trade finals that come just
  before. 440 Pool Bonding marks a pool under construction.
- **Scheduled ≠ passed.** Of five 960s on new houses that day, one was
  cancelled and rescheduled, one failed first. The **certificate of
  occupancy** (Record Search status "CO Issued" plus its status date) is
  the reliable "move-in" signal; it came 3–19 days after the 9/25 slot.

### City Record Search (verified)

The public page `knoxvilleworksearch.knoxvilletn.gov/advsearch.html` is a
static page backed by JSON endpoints on the same host:

- `POST /api/search/records` with `{"customId": "IRC-NEW-25-1002"}` (or
  `address` / `parcel`) → type, description, status, status date, opened
  date, parcel. It refuses date-only queries ("Provide exactly one search:
  customId, shortNotes, address, or parcel").
- `GET /api/accela/get?url=<Accela v4 URL>` is a whitelisted proxy:
  `records?customId=…` adds **jobValue** and fees;
  `records/{id}/inspections` lists every inspection with result and date,
  and each carries **professionals**: contractor business name, license
  number and type, and phone. `customForms` and date-range record queries
  are refused.
- Checked on IRC-NEW-25-1002, -25-1006, -24-0679, -26-0269, -26-0352 and
  IRC-ALT-26-0537: all had a contractor. **Job value is unreliable**: 3 of
  6 were $0.
- The record "name" field includes the **owner's name**. Don't put it in
  customer lists.
- Permit numbers run in sequence (IRC-NEW-26-0700 opened 2026-11-02; -0800
  doesn't exist yet). Discovery without the daily PDF would mean stepping
  through record numbers. That's a crawl of a city system, so **ask the city
  first** (see requests below); it hasn't been done.

### Knox County weekly report (verified)

- Index: `knoxcounty.org/codes/construction_reports.php`, which loads
  `/codes/js/data/construction_reports.json` (117 entries: monthly through
  2026-03, weekly from 2026-03-28 to 2026-12-12).
- File: `/codes/pdfs/permit_reports/2026/Construction Report_YYYY-MM-DD.pdf`
  (date = the Saturday ending the week).
- Columns: Permit ID (`26-B4370`), Permit Class, Issued Date, Address (no
  city/ZIP), Contractor, Est. Const. Value. Sections Residential /
  Commercial / Other with totals.
- Week 11/29–12/5: 113 rows; 12/6–12/12: 104 rows. Over the two weeks:
  54 single-family dwellings, 16 duplex and 16 townhouse units, 4
  residential pools. Only one house was valued at $600k or more ($696k).
- `pdftotext -layout` extracts cleanly; a long address can touch the
  contractor with a single space, and a long contractor name can push the
  value onto the next line. Both are easy to handle.
- Permit classes seen: Single Family Dwelling, Town House, Duplex,
  Residential Pool, Residential Addition, Residential Accessory Structure,
  Home Improvement, Residential Gas, Manufactured Home, Factory Built
  Dwelling, Retaining Wall, Home Occupation, Commercial New Construction /
  Addition / Pool / Gas / Demolition, Level 1–3 Alteration.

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
- **Coverage plan (revised after verifying):** the county weekly report
  is v0. It's fresh and has builder and value, but it's the *permit
  issued* stage: a new house is 4–10 months from move-in. The city
  "passed final / CO issued" stage needs either the daily PDF back or the
  city's OK to look up permits by number. Farragut after that.
- **Pitch change:** until the city stage works, sell "new houses permitted
  this week, with the builder" (prospect the builder now, the homeowner
  later), not "passed final this week".

## Requests to make (week 1)

1. **City Open Data contact** (listed on knoxvilletn.gov/opendata): ask
   for a standing export of issued building permits (number, type, date,
   address, contractor, value), daily or weekly.
2. **City Building Inspections** (bldginspections@knoxvilletn.gov,
   865-215-3669): is the Daily Inspections List discontinued (stuck on
   9/25/2026)? Is there a replacement, or a daily export of completed
   inspections and COs issued? May we look up permits by number in Record
   Search on a schedule?
3. **Knox County Codes** (865-215-2325, City-County Building, Suite 547):
   the weekly report is published. Can you get it as CSV, and is there a
   matching list of COs or final inspections?
4. **Farragut Codes** (865-966-7057): same question.

Mention that you're a Tennessee resident; the state's Public Records Act
covers TN citizens.

## Next step

- Built: `hrld_src_knox_inspections` (parses the daily PDF) and the
  `new_item` rule. It only becomes useful if the city resumes the PDF.
- Next: a source for the **county weekly report** (fresh, has contractor
  and value). It gives the "permit issued" stage, not finals.
- Blocked on the city's answer: "new house got its CO this week" for the
  city.

## Sources

- [Daily inspections list (indexed copy)](https://permits.knoxvilletn.gov/files/assets/building/v/194/daily-inspections/daily-inspections-list.pdf)
- [City permits and inspections](https://permits.knoxvilletn.gov/Permits-and-Inspection-Information), [Inspections](https://permits.knoxvilletn.gov/Inspections)
- [Project Status Inquiry](https://permits.knoxvilletn.gov/Permit-and-Services-Catalog/Additional-Services/Records/Project-Inquiry)
- [Plans Review & Inspections](https://www.knoxvilletn.gov/government/city_departments_offices/plans_review_inspections)
- [Development Services Reports (quarterly)](https://knoxvilletn.gov/government/city_departments_offices/plans_review_inspections/development_services_reports)
- [City Open Data](https://www.knoxvilletn.gov/government/opendata)
- [Knox County Construction Reports index](https://knoxcounty.org/codes/construction_reports.php) and its [JSON list](https://knoxcounty.org/codes/js/data/construction_reports.json)
- [Knox County weekly report, week ending 2026-12-12](https://knoxcounty.org/codes/pdfs/permit_reports/2026/Construction%20Report_2026-12-12.pdf)
- [City Record Search](https://knoxvilleworksearch.knoxvilletn.gov/advsearch.html)
- [Knox County residential permit report, Dec 2024](https://knoxcounty.org/codes/pdfs/permit_reports/ResidentialBuildingPermitReport-12-2024.pdf)
- [Knox County commercial permit report, Dec 2024](https://knoxcounty.org/codes/pdfs/permit_reports/CommercialBuildingPermitReport-12-2024.pdf)
- [Knoxville-Knox County Planning: 2025 Development Activity Report](https://knoxplanning.org/news/2026/0609/855/2025-development-activity-report-available)
- [FRED: Knox County new private housing units authorized](https://alfred.stlouisfed.org/series?seid=BPPRIV047093)
- [Third-party Knox County permit guide (Jaspector)](https://www.jaspector.com/permits/tennessee/knox/unincorporated)
