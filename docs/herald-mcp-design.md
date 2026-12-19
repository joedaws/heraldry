# Herald: a reliable pager for AI agents (MCP server design)

_Draft, 2026-12-19. An open-source portfolio project, not a business. Most
agent-to-human MCP servers are thin message pipes. Herald is the reliable
delivery layer in between: dedupe, escalation, quiet hours, digests, async
questions, and watches that Herald runs itself._

## The idea in one paragraph

Agents do the thinking, and Herald does the reliable delivery and the cheap
24/7 watching. An agent, such as a Claude scheduled task, connects to Herald
over MCP and either:
1. **sends**: a message now, deduplicated, routed by priority, escalated if
   unacknowledged; or
2. **asks**: a question with options. It gets a ticket back immediately and
   reads the answer on a later run; or
3. **registers a watch**: a rule on a data source, for example "USGS
   03533000 flow above 3000 cfs" or "the TVA Norris schedule changed". Herald's
   existing pollers and rules check it continuously without spending
   tokens, and alert the person when it fires.

The first use: **East TN tailwater alerts for Joe**. A scheduled Claude task
reads TVA and USGS, decides what's worth watching, and keeps Herald's watches
up to date. Herald texts or pushes when something trips. Every message says
"not a safety device."

## How it differs from what exists

| Existing | What it does | What Herald adds |
|---|---|---|
| [Nofax](https://mcpservers.org/servers/akzar1el/nofax), [Beep Me](https://glama.ai/mcp/servers/yannelli/beep-me), [Twilio SMS MCP](https://mcpservers.org/servers/mustafa-boorenie/twilio_sms_mcp) | One-way notify over one or more channels | Dedupe keys, escalation, quiet hours, digests, a durable queue with retries |
| [Blipr](https://images.glama.ai/mcp/servers/applogico/blipr-mcp), [Pushary](https://pushary.com/human-in-the-loop-mcp), [WhatsApp approval](https://mcp.so/ja/servers/claude-code-whatsapp-approval) | Ask and **block** until a human answers | Non-blocking tickets that survive the agent's run ending; answers wait in Herald |
| All of the above | The agent has to poll the world itself, spending tokens every run | **Watches**: the agent registers criteria once, and Erlang pollers check them for free |

## MCP tools (v1)

Every call returns quickly. Nothing blocks waiting for a human.

| Tool | Arguments | Returns | Notes |
|---|---|---|---|
| `notify` | `to`, `text`, `priority` (low / normal / high / urgent), `dedupe_key?`, `channels?`, `link?` | `{message_id, status}` | Same `dedupe_key` within its window means no resend; status `duplicate`. Low priority goes into the digest. |
| `ask` | `to`, `question`, `options` (e.g. `["yes","no"]`), `expires_in`, `dedupe_key?` | `{ticket_id}` | The person replies by SMS, a push action button, a Telegram button or an email link. |
| `get_answer` | `ticket_id` | `{status: pending/answered/expired, answer?, answered_at?}` | |
| `list_answers` | `since?` | answered tickets | For "what did Joe decide since my last run?" |
| `ack_status` | `message_id` | delivered / acknowledged / escalated / failed | |
| `watch_create` | `name`, `source` (usgs/tva/…), `subject`, `metric`, `op` (above/below/changed/new_item), `threshold?`, `confirm?`, `to`, `priority`, `message_template?` | `{watch_id}` | Maps directly onto the existing `hrld_rules` rule map. |
| `watch_list` / `watch_delete` | — / `watch_id` | | Lets the agent clean up after itself. |
| `recipients_list` | | names, channels, consent status | The agent never sees raw phone numbers. It addresses people by name (`"joe"`). |

Human-side commands (by reply text or button) don't go through MCP:
`ACK`, an answer option, `SNOOZE 2h`, `STOP` / `START`, `HELP`.

## Delivery semantics (where Erlang earns its place)

- **Durable queue:** every message is written to Postgres before any send.
  Workers claim jobs (`FOR UPDATE SKIP LOCKED`) and retry with backoff. A
  crash or restart never loses or double-sends a message.
- **Dedupe:** a unique `(recipient, dedupe_key)` within a window (default
  24h). This is what makes stateless cron agents safe.
- **Escalation:** per-recipient policy. For example, for `urgent`: push,
  then SMS if no ACK within 10 minutes, then a voice call if still none
  after 20 more. One supervised process per open escalation, using
  `gen_statem` timers.
- **Quiet hours:** per recipient. Below `urgent`, messages are held until
  morning.
- **Digest:** `low` priority is batched into one message at a set time.
- **Rate limits:** per recipient and per agent token, so a runaway agent
  can't spam anyone.
- **Audit log:** every request, send, delivery receipt, ACK and answer is
  stored and can be queried.

## Channels, in order of build

1. **ntfy** (self-hosted or ntfy.sh): free push, no carrier registration.
   It supports action buttons, which POST back to Herald, so it handles
   ACK and answers.
2. **Email** (Postmark, SES or SMTP). Answers come back by signed link.
3. **Telegram bot**: free, two-way, inline buttons.
4. **Twilio SMS and voice**, last. US texting needs toll-free
   verification or 10DLC registration, even to your own number, plus
   STOP/HELP handling. Voice is for the last step of escalation.

## Consent and safety

- Recipients are added by the operator. A new phone number gets one
  message asking it to reply YES, and nothing else is sent until it does.
  STOP is honored immediately on every channel.
- Agents address recipients by name only. They can't add recipients or see
  contact details.
- Every watch or alert built on public safety data (river flow) carries "Not
  a safety device. Schedules can change without notice." plus a link to the
  source.
- Each agent's token is limited to its own watches, tickets and message
  quota.

## Architecture

```
 Claude agent (scheduled task)          Human
        │  MCP (Streamable HTTP, bearer token)  ▲ push / email / SMS / voice
        ▼                                         │  replies, ACK, buttons
 ┌──────────────── hrld (one OTP release) ────────┴──────┐
 │ hrld_mcp     JSON-RPC 2.0: initialize, tools/list,    │
 │              tools/call   (Cowboy handler)            │
 │ hrld_inbox   inbound webhooks: ntfy actions, Twilio,  │
 │              Telegram, email links → answers/ACKs     │
 │ hrld_queue   durable outbox + delivery workers        │
 │ hrld_escal   gen_statem per open escalation           │
 │ hrld_engine  watches = existing sources/rules/pollers │
 │ hrld_notify_* channel modules (ntfy, email, tg, sms)  │
 │ Postgres     recipients, consent, messages, tickets,  │
 │              watches, deliveries, audit               │
 └───────────────────────────────────────────────────────┘
```

**Reused from the current skeleton:** `hrld_source` and the pollers, the
USGS source, `hrld_rules` (`above`, `below`, `changed`, `new_item`), the
engine's dedupe, the notifier behaviour, the saved-fixture tests and the
Postgres schema. A watch is just a rule row whose `channels` route through
the new queue.

**New:**
- the MCP handler (MCP is plain JSON-RPC, so a small module, with no SDK
  needed)
- the durable queue
- escalation, quiet hours and digests
- inbound reply handling
- the ntfy, email and Telegram channels
- a TVA schedule source

**MCP transport:** start with **stdio** for local Claude Code use (an
escript wrapper talking to the running node). Add **Streamable HTTP** behind
Caddy, with a bearer token per agent, so cloud scheduled tasks can reach it.

## Build plan (a few hours a week)

| Phase | Deliverable | Done when |
|---|---|---|
| 0 | Wire Postgres. Add a `messages` outbox and a `recipients` table with consent | A notify request survives a restart and sends exactly once |
| 1 | `hrld_mcp` over stdio: `notify` and `ack_status`; ntfy channel | Claude Code pushes to Joe's phone, and a duplicate `dedupe_key` is suppressed |
| 2 | `ask`, `get_answer`, `list_answers`; ntfy action buttons and inbound webhook | Joe taps "yes" on his phone, and the next agent run reads it |
| 3 | `watch_create`, `watch_list`, `watch_delete` onto the existing engine; TVA schedule source | A scheduled Claude task registers Norris and South Holston watches, and Herald alerts on a change |
| 4 | Escalation, quiet hours, digest; email channel | An unacknowledged `urgent` message escalates; `low` messages arrive as a morning digest |
| 5 | Streamable HTTP and tokens; deployed to a small VPS; README with a demo GIF | A cloud scheduled task uses it; ready to show as a portfolio piece |
| 6 (optional) | Telegram, then Twilio SMS and voice once toll-free verification is done | SMS and voice escalation work end to end |
| 7 (later) | Agent inboxes: recipients of kind `agent`, `inbox_list`, `inbox_ack`, `answer`, escalation from agent to human | One agent asks another; if there is no answer, Joe gets paged |

The first demo that's worth showing comes at the end of phase 2 or 3.

## Later phase: agent inboxes (agent-to-agent)

**Goal:** a durable mailbox for agents that don't run at the same time,
such as two cron jobs. It escalates to a human if an agent doesn't respond.
It does **not** replace live task delegation: A2A covers that, and MCP
covers agent-to-tool calls.

**Design now so this is cheap later:** a recipient has a `kind` of
`person` or `agent`, and `agent_inbox` is just another channel. Nothing in
v1's `notify`/`ask` signatures changes.

**New pieces**
- Recipients of kind `agent`, named like `tailwater-bot`, each with its own
  token and inbox. Only the operator can create them.
- `notify(to: "agent:tailwater-bot", ...)` and `ask(...)` deliver into that
  inbox instead of a phone.
- New MCP tools for the receiving agent:

  | Tool | Arguments | Returns |
  |---|---|---|
  | `inbox_list` | `since?`, `unread_only?` | messages and open questions addressed to this agent |
  | `inbox_ack` | `message_id` | marks it handled (counts as the ACK for escalation) |
  | `answer` | `ticket_id`, `answer` | answers an `ask` from another agent |

- **Escalation across kinds:** a policy like "if `agent:reviewer-bot`
  doesn't ACK or answer within 1h, notify `joe` with the original message."
  It reuses the `gen_statem` escalation machinery.
- **Permissions:**
  - Each agent token can only read its own inbox.
  - The operator sets an allowlist of which agents may message which.
- **Loop protection:** per-pair rate limits and a hop count on forwarded
  messages, so two agents can't ping-pong forever.

**Example:** a daily "tailwater-bot" finds the TVA source format changed
and can't parse it. It calls `ask(to: "agent:maintainer-bot", question:
"TVA format changed, propose a parser fix?")`. If `maintainer-bot` hasn't
answered by the next morning, Herald escalates to Joe by push.

**Placement:** phase 7, after the human-facing phases 0–5 are solid.

## Open questions

- **Hosting:** run it on a small VPS so cloud agents can reach it, or keep
  it local over stdio only at first?
- **TVA source:** the data.gov dataset, or the Lake Info feed? Check which
  updates fastest.
- **License:** Apache-2.0, or MIT?
- **Name:** keep `hrld` as the app name and call it "Herald" in the README?
