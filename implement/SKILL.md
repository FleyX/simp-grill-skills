---
name: implement
description: "Delegate one ticket or a feature's tickets (--all) to fresh development agents. Review, commit and close each ticket separately."
disable-model-invocation: true
---

# Implement

The primary selects tickets, delegates development, reviews changes, commits and closes tickets. Development and fixes belong to the secondary.

## 1. Select work

- Identify one feature under `.scratch/<feature-slug>/issues/` from the request or context. Ask if ambiguous. Default to one ticket. `--all` authorizes only that feature's remaining tickets.
- A ticket is eligible when pending, inactive and all listed blockers are resolved. Treat legacy `ready-for-agent` as pending. Start with the specified ticket or the lowest-numbered eligible one. Stop and report an ineligible selection, missing dependencies or a stalled graph.
- Reuse the full read-only PRD in the primary's context across the batch. Read it once if absent and recover it if context is lost. Review each ticket against that snapshot and the current code.
- If a prior commit may have landed without closure, inspect the reported SHA or recent history and verify the diff and acceptance criteria before dispatch. Confirm the commit is integrated in the current branch before completing closure for verified work. Stop on ambiguous ownership or completion.

## 2. Dispatch

Resolve the host's native development agent, model and reasoning effort once per batch. Honor explicit user choices, otherwise use the configured development role or secondary defaults. Check visible effective settings and trust preconfigured host settings when opaque. Stop on known missing configuration, conflicting settings, unavailable tools or dispatch failure. Never silently change model or effort, edit configuration, launch a nested CLI or take over development.

Before each ticket, record the checkout's HEAD and existing staged, unstaged and untracked changes. Identify pre-existing edits on overlapping paths. Preserve the user's work and index throughout. Stop before any edit that cannot be safely isolated.

Launch a **fresh, isolated context per ticket** without inherited conversation. Pass the ticket path, user constraints and relevant worktree boundaries. Ask the secondary to:

- Read the ticket and its PRD in full. Follow project rules, applicable glossary and ADRs. Explore relevant code and tests, choose the approach, implement the scope and run appropriate checks. Leave commits and ticket edits to the primary.
- Resolve routine technical choices. Escalate unresolved conflicts or ambiguities affecting behaviour, compatibility or acceptance to the primary for user judgement before proceeding.
- Return a short summary of changes, checks run and results, uncovered criteria and blockers. Include only actionable failure excerpts. Omit full diffs, passing logs and repeated requirements.

Default to sequential execution. Only parallelize eligible tickets on explicit request with `--all`, respecting the concurrency limit. Use a separate checkout per concurrent ticket based on the branch with resolved dependencies integrated. Pass absolute ticket and PRD paths from the original checkout. If isolation is unavailable, explain and run sequentially.

## 3. Review and integrate

Keep the secondary available through review and closure where supported. Inspect the full ticket diff against the baseline, including new files. Check each criterion, scope, regressions and tests. Rerun checks when evidence is insufficient.

Return concrete findings, including small issues, to the same secondary for fixes and verification. If resumption is unavailable, start a fresh replacement with the original instructions, current work and findings. Allow at most two rework rounds per ticket. Stop with unresolved findings if review still fails.

Integrate approved changes into the current branch one ticket at a time. Recheck the final diff and rerun checks affected by integration. Reconcile against the baseline and any concurrent changes. Commit only verified ticket edits, excluding unrelated staged changes and local artifacts. Never stage or commit whole mixed files. If isolation or conflict resolution is uncertain, preserve the work and stop.

## 4. Close and advance

After the separate commit lands, capture its full SHA. In one ticket update, check all acceptance boxes, add `**Commit:** <SHA>` and set `**Status:** resolved`. Verify the update before unblocking dependents. If closure fails, stop and report the SHA and pending update so a retry can recover without another commit. Release the agent after closure where supported.

Without `--all`, report the ticket and SHA and stop. With `--all`, refill available slots in ticket order as dependencies resolve. Wait for active tickets when no slot or work is available. Stop and report if unresolved work remains with no eligible or active tickets. When complete, report each ticket and commit.

On any blocker, failed commit or need for user judgement, stop dispatching, stop active agents where supported, preserve work and report affected tickets. Never invoke another skill. If a boundary is crossed, stop and disclose what was produced.
