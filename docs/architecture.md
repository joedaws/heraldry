# Architecture: a generic alert engine

Every vertical (tailwaters, permits, bids, and so on) breaks into the same
three parts. The engine holds the shared logic, so adding a vertical means
adding a source plus a few lines of config.

```
 sources (one process each)       engine                   notifiers
 ┌──────────────────────┐   ┌─────────────────────┐   ┌──────────────────┐
 │ hrld_src_usgs        │   │ history per          │   │ hrld_notify_log  │
 │ hrld_src_tva   (next)├──►│  subject+metric      ├──►│ email     (next) │
 │ hrld_src_permits(?)  │obs│ rules (pure fns)     │alert push     (next) │
 └──────────────────────┘   │ dedupe on event key  │   │ sms       (later)│
   fetch → hash → parse     └─────────────────────┘   └──────────────────┘
```

## Concepts

| Concept | What it is | Code |
|---|---|---|
| **Source** | Turns an external system into observations. It has three callbacks: `init/1`, `fetch/1` (raw bytes), `parse/2` (bytes → observations). Fetch and parse are separate so raw payloads can be hashed, stored and replayed. | `hrld_source`, `hrld_src_usgs` |
| **Observation** | `#{source, subject, metric, value, observed_at, meta}`. A subject is the thing watched (a gauge, a dam, a permit office). A metric is what was measured (`discharge_cfs`, `schedule`, `new_item`). | `hrld_source:observation()` |
| **Poller** | One `gen_server` per source. It runs on a timer, skips unchanged payloads (SHA-256), backs off on errors, and logs at error level after 3 failures in a row. That log is the hook for paging you. | `hrld_poller` |
| **Rule** | `#{subject, metric, op, threshold, confirm, channels}`. Rules are pure functions over a newest-first history. | `hrld_rules` |
| **Engine** | Keeps recent history, runs the rules that match each *new* observation, and dispatches each alert once, keyed by `{rule_id, event_time}`. | `hrld_engine` |
| **Notifier** | Has one callback, `deliver(Alert, Opts)`. There is one module per channel. | `hrld_notify`, `hrld_notify_log` |

### Rule kinds

| op | Status | Used for |
|---|---|---|
| `above` / `below` | done | Flow, temperature or lake level crossing a number. Edge-triggered: the newest `confirm` readings (default 2) must be past the threshold and the reading before them must not be. A river that is already high doesn't alert, and a single spike doesn't either. |
| `changed` | done | A TVA/Corps schedule was posted or revised (the value is the schedule document). |
| `new_item` | done | A new permit, bid or inspection stage. The source emits one observation per record; the rule has no subject, matches on `metric` (and optional `source`) plus a `where` filter on `meta` values, and fires the first time a subject appears. Dedupe key is `{rule_id, subject}`. Used by `hrld_src_knox_inspections` (subject = permit + inspection code). |
| `days_before` | later | Deadline reminders (TWRA quota hunts, bid due dates). Fired by a clock, not by an observation. |
| digest | next | Not a rule. It is a per-user schedule that bundles a day's or week's alerts into one email. B2B verticals will mostly want this. |

## Why it's built this way

- **Fetch and parse are split.** Page-format changes are the main risk, so
  the raw bytes are kept and a parser fix can be replayed over them. Parser
  tests run against saved fixtures, never against the live site.
- **Rules are pure functions.** They are easy to test exhaustively and easy
  to move into SQL later.
- **Dedupe on the event time.** A restart or a re-poll never double-sends.
  In Postgres this becomes a `UNIQUE` column on `alerts.dedupe_key`.
- **One process per source.** A broken TVA parser can't stop USGS alerts.
  OTP supervision restarts crashed sources.

## Current state (skeleton) vs the planned build

| Area | Now | Next |
|---|---|---|
| State | In memory (engine process) | Postgres, using the schema in `apps/hrld/priv/sql/001_init.sql` |
| Rules | `config/sys.config` | `rules` table, edited from the web app |
| Delivery | Called inline from the engine | `deliveries` queue; workers claim rows with `FOR UPDATE SKIP LOCKED`, with retries |
| Sources | USGS (OGC API) | TVA, Corps (Nashville); then whichever vertical passes validation |
| HTTP | OTP `httpc` | Fine at this request rate; switch to `gun`/`hackney` only if needed |
| JSON | OTP 27 `json`, with a built-in fallback for older OTP | Remove the fallback once OTP 27 is the minimum |
| Apps | One OTP app (`hrld`) | Split into ingest / alerts / notify / web apps once there are enough modules to justify it; module boundaries already match |

## Stack: keep the plan's stack, but change the order

The plan's stack is Erlang/OTP, Cowboy behind Caddy, Postgres, Elm, Stripe,
Twilio, and Postmark/SES. It holds up. Validation changes **when** each
piece gets built, not which pieces are used:

- **Erlang/OTP for the engine: keep.** Long-running pollers with supervision
  are exactly what OTP is good at, and you know it.
  - Trade-off: the SaaS plumbing (auth, background jobs, admin pages) is
    thinner than in Elixir/Phoenix. If plumbing starts eating your hours,
    Phoenix + Oban on the same BEAM can call these modules directly. That
    move is cheap, not a rewrite.
- **Elm: defer.** All three validation tests run on a static page, a Stripe
  Payment Link and email. Build the Elm app after a test passes. If a B2B
  digest wins, a few server-rendered pages may be all the UI it needs.
- **Twilio SMS: defer.** Toll-free verification costs weeks. Email and web
  push cover the tests, and B2B buyers expect email anyway.
- **Postgres, Stripe, Postmark/SES: keep.** These are the next pieces to
  wire up.
- **Zero third-party dependencies** for now. That keeps the skeleton
  buildable anywhere, including this sandbox, which can't reach hex.pm.
  Add `pgo`/`epgsql` when Postgres goes in.

## Adding a vertical (checklist)

1. Save 2–3 real payloads to `apps/hrld/test/fixtures/`.
2. Write `hrld_src_<name>.erl` implementing `hrld_source`, plus parser
   tests against those fixtures.
3. Choose metric names. Add a rule op only if none of
   `above`/`below`/`changed`/`new_item` fits.
4. Add the source to `config/sys.config` (later, the `sources` table).
5. Add a `label/1` clause in `hrld_notify` so messages read well.
