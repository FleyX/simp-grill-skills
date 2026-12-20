---
name: to-tickets
description: "Turn a persisted PRD into one or more locally tracked, independently verifiable tickets with explicit dependencies."
disable-model-invocation: true
---

# To Tickets

## 1. Establish scope

Read the full PRD from the conversation's `/to-spec` handoff or an explicit path. A fresh context requires an explicit path. If missing, ask for it and stop. Reuse existing knowledge of the code and tests. Explore selectively where size, risk or dependencies are unclear. Follow applicable ADRs and `CONTEXT.md` vocabulary.

Use the PRD's feature directory under `.scratch/`. For an external PRD, reuse the plan referencing that exact path if present. Otherwise choose an unused local feature directory and keep the original PRD reference. If `issues/` already contains work, show the existing plan and statuses. Stop before replanning unless the user explicitly requests a revision. On revision preserve completed work, IDs, commit records and valid dependencies. Append new IDs after the highest existing number. Never silently overwrite or mix plans.

## 2. Start with one ticket

Aim for the fewest tickets that a fresh development agent per ticket can reliably implement and verify. Multiple stories and acceptance criteria can belong together. Each ticket should deliver a complete, reviewable outcome across the relevant layers.

- Budget context for the full PRD, project rules, code exploration, changes, tests and their output. Leave room for debugging and review fixes without relying on context compression.
- Split only for a concrete reason such as excessive context or review load, independent rollback risk, unrelated domains or a prerequisite that must land separately. Separate stories, files, layers or opportunities for parallelism alone do not justify splitting.
- Include local preparatory refactors with the behaviour they enable. Separate a broad or risky prerequisite when it needs independent verification.
- For wide migrations that cannot land safely together, expand first, migrate in independently green batches, then remove the old form after every batch lands.
- Before presenting, merge adjacent work that would repeat the same exploration, setup or checks unless a split reason still applies. Verify complete PRD coverage and an acyclic graph of real prerequisites.

For example, keep list, search, pagination and routine edits together when they share the same model and tests. A separate import workflow with retries and its own test environment may warrant a second ticket.

## 3. Get approval

Recommend reasoning effort for each ticket based on its scope and acceptance criteria, the PRD and the code. Prefer the higher level when uncertain. Leave model compatibility to `/implement`.

| Difficulty | Recommended effort | Typical work |
|---|---|---|
| Simple | `low` | Copy edits, straightforward configuration, mechanical changes |
| Routine | `medium` | Well-defined features and ordinary bug fixes |
| Complex | `high` | Cross-module changes or intricate business rules |
| Exceptional | `xhigh` | Architectural changes, concurrent state consistency or hard-to-diagnose failures |

Show a numbered plan with each title, delivered behaviour, blockers, recommended effort and a brief reason for that level. Explain any splits. On revision, preserve previously approved levels for unchanged tickets.

Invite the user to adjust individual levels by ticket number along with any plan changes. Wait for approval before writing. Record the final approved level in each ticket, keeping the rationale in the plan.

## 4. Publish locally

Reuse the workspace initialized by `/to-spec` without a separate ignore check. For external or legacy workspaces, initialize a missing `.scratch/.gitignore` with `*` during directory creation. Preserve custom rules. At first setup or migration stop on tracked artifacts or ineffective ignores.

Write one local file per ticket at `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, numbering new plans from 01 in dependency order. Use the actual PRD path. Avoid implementation paths and snippets unless a snippet is essential to express an agreed decision.

<ticket-template>

# <NN> — <Ticket title>

**PRD:** <path>

**What to build:** <user-visible outcome and scope>

**Blocked by:** <ticket numbers or None>

**Reasoning effort:** <low | medium | high | xhigh>

**Status:** pending

- [ ] <observable acceptance criterion>
- [ ] <another criterion as needed>

</ticket-template>

Eligibility requires a pending ticket with all blockers resolved. Keep tickets out of Git and preserve the PRD when cleaning up. Present the paths and stop. Only a later explicit `/implement` request authorizes development. If you cross this boundary, stop, disclose and preserve the work.
