# hrld (Herald)

**A reliable pager for AI agents.** Herald is an open-source MCP server.
Agents use it to send messages to people, ask them questions, or register
watches on data sources. Herald handles dedupe, escalation, quiet hours,
digests and replies, and runs the watches itself on Erlang/OTP pollers, so
agents don't spend tokens checking the world.

The first use is East Tennessee tailwater alerts. A scheduled Claude task
keeps Herald's watches on TVA release schedules and USGS gauges up to date,
and Herald pushes when one trips. This is a portfolio project. Every
message says "not a safety device."

- [docs/herald-mcp-design.md](docs/herald-mcp-design.md): **current plan.**
  MCP tools, delivery semantics, architecture and a phased build.

Background (the business validation that led here):

- [docs/validation.md](docs/validation.md): what people already pay to be
  alerted about, a ranked list, and 2–3 cheap demand tests to run first.
- [docs/top3-deep-dive.md](docs/top3-deep-dive.md): the 3 most lucrative
  alert businesses and cold-call plans to prove someone pays.
- [docs/tailwater-red-team.md](docs/tailwater-red-team.md): the original idea,
  red-teamed. Recommendation: build it free, as a portfolio project.
- [docs/records-requests.md](docs/records-requests.md): **current step.**
  Three records requests that test for data no website collects.
- [docs/permits/](docs/permits/): dropped. Permit-lead call sheet,
  a 31-business call list, and what Knox-area permit data is public.
- [docs/architecture.md](docs/architecture.md): engine design, trade-offs,
  and how to add a vertical.

## Status

This is a skeleton. It has:

- One working source: **USGS Water Data OGC API** (latest continuous
  readings).
- Threshold (`above`/`below`, with N-reading confirmation) and `changed`
  rules.
- A once-only alert guarantee per event (dedupe key).
- A log notifier.
- An in-memory engine.
- A Postgres schema, written but not yet wired up.
- 16 EUnit tests. Dialyzer is clean.

## Run it

Requires Erlang/OTP 27+ (CI uses 27; it also runs on 25) and rebar3.

```sh
rebar3 eunit            # tests (no network needed)
rebar3 dialyzer
rebar3 shell            # starts the app; polls USGS every 15 min, logs alerts
```

Sources and dev rules are configured in `config/sys.config`. Set
`USGS_API_KEY` for a higher USGS rate limit (optional).

## Layout

```
apps/hrld/src/
  hrld_source.erl      source behaviour + observation type
  hrld_src_usgs.erl    USGS OGC API source
  hrld_poller.erl      per-source timer, hash-skip, backoff
  hrld_rules.erl       pure rule evaluation
  hrld_engine.erl      history, rule dispatch, dedupe
  hrld_notify*.erl     notifier behaviour, message format, log channel
  hrld_http.erl        httpc wrapper (TLS verify, HTTPS_PROXY)
  hrld_json.erl        JSON decode (OTP 27 json, fallback for older OTP)
apps/hrld/priv/sql/    Postgres schema (next step)
apps/hrld/test/        EUnit tests + saved source payloads
```

## Next steps (in order)

1. Run the validation tests in `docs/validation.md`. These need no new code.
2. Replace the hand-made USGS fixture with a real capture
   (see `apps/hrld/test/fixtures/README.md`).
3. TVA schedule source (`changed` rule) → email notifier → Postgres.
4. `new_item` rule and weekly digest, if a B2B test passes.
