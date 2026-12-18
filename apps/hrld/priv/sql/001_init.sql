-- hrld core schema (not wired up yet; the skeleton keeps state in memory).
-- Vertical-agnostic: every source writes observations, every rule is a row,
-- alerts dedupe on a unique key, deliveries are a worker queue.
-- Times are UTC.

CREATE TABLE sources (
  id            text PRIMARY KEY,            -- 'usgs', 'tva', 'knox_permits'
  module        text NOT NULL,               -- Erlang module implementing hrld_source
  config        jsonb NOT NULL DEFAULT '{}',
  interval_ms   integer NOT NULL,
  enabled       boolean NOT NULL DEFAULT true
);

CREATE TABLE subjects (                      -- a gauge, a dam, a permit office...
  id            text PRIMARY KEY,            -- 'USGS-03497300'
  source_id     text NOT NULL REFERENCES sources(id),
  name          text NOT NULL,
  timezone      text NOT NULL DEFAULT 'America/New_York',
  meta          jsonb NOT NULL DEFAULT '{}'  -- e.g. which metrics this gauge reports
);

CREATE TABLE source_fetches (                -- raw payloads, kept ~30 days for replay
  id            bigserial PRIMARY KEY,
  source_id     text NOT NULL REFERENCES sources(id),
  fetched_at    timestamptz NOT NULL DEFAULT now(),
  payload_hash  bytea NOT NULL,
  raw           bytea NOT NULL
);

CREATE TABLE observations (                  -- kept ~90 days
  subject_id    text NOT NULL REFERENCES subjects(id),
  metric        text NOT NULL,               -- 'discharge_cfs', 'schedule', 'new_item'
  observed_at   timestamptz NOT NULL,
  value_num     double precision,            -- numeric metrics
  value_doc     jsonb,                       -- schedules, records, anything else
  meta          jsonb NOT NULL DEFAULT '{}',
  PRIMARY KEY (subject_id, metric, observed_at)
);

CREATE TABLE users (
  id            uuid PRIMARY KEY,
  email         text UNIQUE NOT NULL,
  phone         text,
  plan          text NOT NULL DEFAULT 'free',  -- mirrored from Stripe
  created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE rules (
  id            uuid PRIMARY KEY,
  user_id       uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  subject_id    text NOT NULL REFERENCES subjects(id),
  metric        text NOT NULL,
  op            text NOT NULL CHECK (op IN ('above','below','changed','new_item','days_before')),
  threshold     double precision,
  confirm       smallint NOT NULL DEFAULT 2,
  filter        jsonb,                       -- new_item keyword/area filters
  channels      text[] NOT NULL DEFAULT '{email}',
  enabled       boolean NOT NULL DEFAULT true
);
CREATE INDEX rules_subject_metric ON rules (subject_id, metric) WHERE enabled;

CREATE TABLE alerts (
  id            bigserial PRIMARY KEY,
  rule_id       uuid NOT NULL REFERENCES rules(id) ON DELETE CASCADE,
  kind          text NOT NULL,
  body          text NOT NULL,
  dedupe_key    text UNIQUE NOT NULL,        -- rule id + event time: never double-send
  created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE deliveries (                    -- workers claim with FOR UPDATE SKIP LOCKED
  id            bigserial PRIMARY KEY,
  alert_id      bigint NOT NULL REFERENCES alerts(id) ON DELETE CASCADE,
  channel       text NOT NULL,
  status        text NOT NULL DEFAULT 'pending',
  attempts      smallint NOT NULL DEFAULT 0,
  next_try_at   timestamptz NOT NULL DEFAULT now(),
  provider_id   text
);
CREATE INDEX deliveries_pending ON deliveries (next_try_at) WHERE status = 'pending';
