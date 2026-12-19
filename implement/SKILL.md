---
name: implement
description: "Delegate a feature's remaining tickets in parallel by default, or one specified ticket. Review, commit, close and clean up each ticket separately."
disable-model-invocation: true
---

# Implement

The primary schedules tickets, reviews changes, integrates commits, closes tickets and cleans up. Development and fixes belong to the secondary.

## 1. Select work

- Identify one feature under `.scratch/<feature-slug>/issues/` from the request or context. Ask if ambiguous. Default to all remaining tickets in that feature. An explicit ticket path or number selects only that ticket. If it is ineligible, report why and stop without expanding scope to its prerequisites.
- A ticket is eligible when pending, inactive and all listed blockers are resolved. Treat legacy `ready-for-agent` as pending. Track active, failed and blocked tickets in the batch so none are dispatched twice.
- Reuse the full read-only PRD in the primary's context across the batch. Read it once if absent and recover it if context is lost. Review each ticket against that snapshot and the current code.
- If a prior commit may have landed without closure, inspect the reported SHA or recent history and verify the diff and acceptance criteria before dispatch. Confirm the commit is integrated in the current branch before completing closure for verified work. Block the ticket on ambiguous ownership or completion.

## 2. Schedule and dispatch

Resolve the host's native development agent and model once per batch. Honor explicit user choices, otherwise use the configured development role or secondary defaults. Check visible effective settings and trust preconfigured host settings when opaque. Stop the batch on known configuration gaps, conflicting settings or unavailable delegation. Keep the selected model fixed. Never edit configuration, launch a nested CLI or take over development.

Before dispatching each ticket, the primary selects reasoning effort independently. Honor any effort the user explicitly requested for that ticket or batch throughout development and rework. If the host cannot honor it, stop the batch and explain.

Otherwise, assess the ticket and its acceptance criteria against the PRD and current code. Prefer the higher level when uncertain.

| Difficulty | Target effort | Typical work |
|---|---|---|
| Simple | `low` | Copy edits, straightforward configuration, mechanical changes |
| Routine | `medium` | Well-defined features and ordinary bug fixes |
| Complex | `high` | Cross-module changes or intricate business rules |
| Exceptional | `xhigh` | Architectural changes, concurrent state consistency or hard-to-diagnose failures |

Set automatic effort through the host's per-dispatch control, overriding the configured default. If the target level is unsupported, use the next higher supported level or the highest available if none is higher. If the host cannot set effort per ticket or supported levels are unknown, keep the host default and explain the fallback.

Fill available slots in ticket order up to the host and user concurrency limits. Refill as slots open and dependencies resolve, without waiting for a whole wave. When no work can start, wait for active tickets. Once none remain active or eligible, report any remaining blockers, including missing dependencies and cycles.

Record the original checkout, target branch, HEAD and existing staged, unstaged and untracked changes. Preserve the user's work and index throughout. For each ticket:

- Create a separate worktree from the latest target commit containing its resolved dependencies. Record its path, baseline SHA and any temporary branch created for this ticket. Never share a checkout between concurrent agents.
- If parallel execution or worktree isolation is unavailable, explain and run sequentially. Drain active work before using the original checkout. Record the checkout baseline before each dispatch and identify pre-existing edits on overlapping paths. Stop before any edit that cannot be safely isolated.

Launch a **fresh, isolated context per ticket** without inherited conversation. Pass absolute ticket and PRD paths from the original checkout, user constraints and the assigned checkout. Ask the secondary to:

- Read the ticket and its PRD in full. Follow project rules, applicable glossary and ADRs. Explore relevant code and tests, choose the approach, implement the scope and run appropriate checks. Work only in the assigned checkout. Leave commits and ticket edits to the primary.
- Resolve routine technical choices. Escalate unresolved conflicts or ambiguities affecting behaviour, compatibility or acceptance to the primary for user judgement before proceeding.
- Return a short summary of changes, checks run and results, uncovered criteria and blockers. Include only actionable failure excerpts. Omit full diffs, passing logs and repeated requirements.

## 3. Review and integrate

The primary handles one ticket at a time while independent development continues. Keep the secondary available through review and closure where supported. Inspect the full ticket diff against its baseline, including new files. Check each criterion, scope, regressions and tests. Rerun checks when evidence is insufficient.

Return concrete findings, including small issues, to the same secondary for fixes and verification. If resumption is unavailable, start a fresh replacement with the original instructions, current work and findings. Carry forward the ticket's effort. For automatic selections only, raise it when the findings warrant deeper reasoning and the host supports the change. Allow at most two rework rounds per ticket. Fail the ticket if findings remain.

Reconcile approved changes with the latest target commit in the assigned worktree before integration. Return conflicts to the secondary for resolution there. Recheck the final diff and rerun checks affected by integration. Commit only verified ticket edits, excluding unrelated staged changes and local artifacts. Never stage or commit whole mixed files. For a separate worktree, fast-forward the target branch to the reviewed commit from the original checkout. If the target moved, reconcile and verify again. Verify the commit landed on the target branch. Preserve the work if isolation or conflict resolution is uncertain.

## 4. Close and clean up

After the separate commit lands, capture its full SHA. In one ticket update, check all acceptance boxes, add `**Commit:** <SHA>` and set `**Status:** resolved`. Verify the update before unblocking dependents. If closure fails, preserve the work and report the SHA and pending update so a retry can recover without another commit.

Release the agent after closure where supported. Immediately remove only the worktree created for this ticket, then its temporary branch if any. First verify ownership, agent inactivity, integration of all work and absence of unrelated or unsaved changes. Never remove the original checkout, reuse cleanup targets from another run or force deletion. If cleanup is unsafe or fails, keep the remaining resources and report why. Cleanup failure alone leaves the ticket resolved.

## 5. Handle failures and report

- On an isolated failure, blocker or need for user judgement, stop that ticket for this run and block its dependents. Preserve unfinished worktrees and branches. Continue independent tickets only while the target checkout and index remain safe for integration.
- On a batch-wide risk, such as an unisolated conflict or loss of delegation, stop dispatching and stop active agents where supported. Preserve unfinished work on interruption. Never invoke another skill. If a boundary is crossed, stop and disclose what was produced.
- At completion or interruption, report resolved tickets with their commit SHAs, failed and blocked tickets with reasons, any pending closure with its SHA, and retained worktree paths and branches.
