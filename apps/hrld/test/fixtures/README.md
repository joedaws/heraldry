# Test fixtures

`usgs_latest_continuous.json` is hand-written to match the documented shape of
`GET /ogcapi/v1/collections/latest-continuous/items?f=json` (GeoJSON features
with `monitoring_location_id`, `parameter_code`, `time`, `value`,
`unit_of_measure`, `approval_status`). The build sandbox could not reach
api.waterdata.usgs.gov, so **replace it with a real capture** before relying
on the parser:

    curl -s 'https://api.waterdata.usgs.gov/ogcapi/v1/collections/latest-continuous/items?f=json&monitoring_location_id=USGS-03497300' \
      > usgs_latest_continuous.json

Then fix any test expectations that change. Each new source should get saved
real payloads here; parser tests run against them, never the live site.

`knox_daily_inspections.txt` is the City of Knoxville Daily Inspections List
for 2026-09-25, extracted with `pdftotext -raw`. Street names, house numbers
and inspector logins were replaced with fake ones (`156 ELM TEST LN`,
`INSP01`); permit numbers, types, ZIPs, codes and statuses are real.
