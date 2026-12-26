---
name: to-tickets
description: "Turn a persisted PRD into one or more locally tracked, independently verifiable tickets with explicit dependencies."
disable-model-invocation: true
---

# To Tickets

## 1. Establish scope

Read the full PRD from the conversation's `/to-spec` handoff or an explicit path. A fresh context requires an explicit path. If missing, ask for it and stop. Reuse existing knowledge of the code and tests. Explore selectively where size, risk or dependencies are unclear. Use `CONTEXT.md` vocabulary.

List filenames in `docs/adr/` and follow the [applicable ADRs](../grilling/ADR-FORMAT.md), including any current decisions referenced by the PRD. Report conflicts or suspected stale decisions by filename. Leave ADRs untouched.

Use the PRD's feature directory under `.scratch/`. For an external PRD, reuse the plan referencing that exact path if present. Otherwise choose an unused local feature directory and keep the original PRD reference. If `issues/` already contains work, show the existing plan and statuses. Stop before replanning unless the user explicitly requests a revision. On revision preserve completed work, IDs, commit records and valid dependencies. Append new IDs after the highest existing number. Never silently overwrite or mix plans.

For UI work, apply [UI design confirmation](../grilling/UI-DESIGN.md) to the PRD and any explicit supplemental input, including for external or legacy PRDs. Read the relevant approved designs. Pause affected planning if a screen requires confirmation and has neither a readable approved design nor an explicit waiver. Identify the missing input. Preserve the original PRD. Never auto-invoke a prior stage.

## 2. Start with one ticket

Aim for the fewest tickets that a fresh development agent per ticket can reliably implement and verify. Multiple stories and acceptance criteria can belong together. Each ticket should deliver a complete, reviewable outcome across the relevant layers.

- Budget context for the full PRD, project rules, code exploration, changes, tests and their output. Leave room for debugging and review fixes without relying on context compression.
- Split only for a concrete reason such as excessive context or review load, independent rollback risk, unrelated domains or a prerequisite that must land separately. Separate stories, files, layers or opportunities for parallelism alone do not justify splitting.
- Include local preparatory refactors with the behaviour they enable. Separate a broad or risky prerequisite when it needs independent verification.
- For wide migrations that cannot land safely together, expand first, migrate in independently green batches, then remove the old form after every batch lands.
- Before presenting, merge adjacent work that would repeat the same exploration, setup or checks unless a split reason still applies. Verify complete PRD coverage and an acyclic graph of real prerequisites. Map approved screens to the tickets that deliver them. Include observable design constraints in their acceptance criteria without duplicating the design itself.

For example, keep list, search, pagination and routine edits together when they share the same model and tests. A separate import workflow with retries and its own test environment may warrant a second ticket.

## 3. Get approval

Estimate the reasoning still needed to implement and verify each ticket's acceptance criteria. Account for decisions already settled in the PRD, ADRs and prior discussion, and patterns available in existing code and tests. Leave model compatibility to `/implement`.

Start each ticket at `medium`. Adjust only on concrete evidence. Uncertainty, workload, file count, module boundaries, business importance and cost of failure alone never justify raising effort. Assess tickets independently without quotas.

| Effort | Reasoning required |
|---|---|
| `low` | Mechanical edits with little judgment, such as applying an exact configuration change |
| `medium` | Routine implementation or debugging with clear requirements and established patterns |
| `high` | Design a solution, reconcile multiple constraints or work through intricate logic |
| `xhigh` | Exceptional cases where tightly coupled constraints defeat standard approaches |

For example, applying an existing retry policy across several modules can be `medium`. Designing a retry policy around conflicting requirements may warrant `high`. Consider `xhigh` if migration changes operation IDs, breaking deduplication, and the new protocol must distinguish valid retries from stale writes that could undo concurrent deletes.

Show a numbered plan with each title, delivered behaviour, blockers, recommended effort and a brief reason for that level. For every `xhigh` recommendation, name the interacting constraints and explain why `high` would be insufficient. Explain any splits. On revision, preserve previously approved levels for unchanged tickets.

Invite the user to adjust individual levels by ticket number along with any plan changes. Wait for approval before writing. Record the final approved level in each ticket, keeping the rationale in the plan.

## 4. Publish locally

Reuse the workspace initialized by `/to-spec` without a separate ignore check. For external or legacy workspaces, initialize a missing `.scratch/.gitignore` with `*` during directory creation. Preserve custom rules. At first setup or migration stop on tracked artifacts or ineffective ignores.

Write one local file per ticket at `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, numbering new plans from 01 in dependency order. Use the actual PRD path. Avoid implementation paths and snippets unless a snippet is essential to express an agreed decision.

<ticket-template>

# <NN> — <Ticket title>

**PRD:** <path>

**UI design:** <covered screens and confirmed paths relative to this ticket, e.g. ../design/user-list.html, or explicit waivers by scope. Omit for unrelated work.>

**What to build:** <user-visible outcome and scope>

**Blocked by:** <ticket numbers or None>

**Reasoning effort:** <low | medium | high | xhigh>

**Status:** pending

- [ ] <observable acceptance criterion>
- [ ] <another criterion as needed>

</ticket-template>

Eligibility requires a pending ticket with all blockers resolved. Verify design references resolve to the intended approved files, including for external PRDs. Keep tickets out of Git and preserve the PRD and designs when cleaning up. Present the paths and stop. Only a later explicit `/implement` request authorizes development. If you cross this boundary, stop, disclose and preserve the work.
