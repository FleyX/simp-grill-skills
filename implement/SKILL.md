---
name: implement
description: "Implement one ticket, or all tickets in a feature with --all. A secondary agent develops and verifies each ticket from its requirements. The primary reviews, commits, and closes the ticket."
disable-model-invocation: true
---

# Implement

Delegate development to a secondary agent. It owns the implementation approach, code changes, tests, and verification. The primary model (you) selects and dispatches tickets, reviews the results, commits approved changes, and closes tickets.

Tickets live at `.scratch/<feature-slug>/issues/<NN>-<slug>.md` (from `/to-tickets`). Work the frontier: any ticket whose blockers are all resolved.

## Arguments and ticket selection

- **No `--all`** → implement one eligible ticket, then stop.
- **`--all`** → explicit authorization to implement every ticket in the starting ticket's feature. Do not cross into another feature or invoke another skill.
- Start with the user's specified ticket, or the lowest-numbered eligible ticket when none is specified. A specified ticket must be eligible; otherwise stop and report its blockers.
- Run `--all` sequentially by default, completing each ticket before starting the next. When the user explicitly requests parallel development, dispatch eligible tickets concurrently within the same feature and honor any concurrency limit they specify.
- Stop the batch if a ticket cannot be completed, a commit fails, or a question requires user judgement. Stop active agents where supported, preserve work in progress, and report the blocker and affected tickets.

## Codex CLI prerequisites

On Codex CLI, before dispatching, confirm native subagent tools are available and resolve an explicitly configured secondary model from the user's request or the effective `agents.default_subagent_model` setting. If the model cannot be determined, tools are unavailable, or dispatch fails, stop and explain the missing configuration or capability. The user manages configuration, and development requires a native secondary agent.

A minimal user-managed configuration in `~/.codex/config.toml` (or trusted project `.codex/config.toml`) is:

```toml
[agents]
enabled = true
default_subagent_model = "<available-secondary-model-id>"
```

Replace the placeholder with a model available to the user. An explicitly requested secondary model takes precedence over the configured default. Use a general-purpose subagent whose configuration honors the selected model. Start it with a fresh context and explicitly pass the resolved model using the host's supported spawn interface. If the host cannot select that model, stop and report the problem. See [Codex subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents).

## Process

### 1. Dispatch development

Start one fresh secondary agent per selected ticket using the host's supported syntax.

- **Kimi Code** uses `Agent(subagent_type="coder")` with the `model` parameter omitted so the host's secondary-model default applies.
- **OpenCode** uses `Task(subagent_type="secondary")` with the model configured on the named agent.
- **Codex CLI** uses native subagent spawn with the resolved model and a fresh context (`fork_turns="none"` where supported). Release the agent when its work on the ticket is complete if the host supports it.

For parallel development, give each concurrent ticket a separate checkout based on the current branch with its resolved dependencies integrated. Pass absolute paths to the ticket and PRD in the original checkout so the agent can read the local `.scratch/` files. If the host cannot isolate concurrent changes, explain the limitation and continue sequentially.

Pass the ticket path and any relevant user-provided constraints. Ask the secondary to read the ticket and its referenced PRD in full, follow the project's rules (including applicable `CONTEXT.md` terms and ADRs), and explore the current code and tests. The PRD is a read-only snapshot. The secondary chooses the approach, implements the acceptance criteria within scope, adds tests where needed, and runs the relevant checks. Ask it to report its changes, verification results, and any blockers. The primary handles commits and ticket status.

The secondary resolves ordinary technical choices itself. If the ticket and PRD conflict or different readings would change user-visible behaviour, compatibility, or acceptance criteria, have it report the specific conflict or decision. Take that question to the user before proceeding with the ticket.

### 2. Review and return findings

Wait for the secondary, read the ticket and its referenced PRD, and review the ticket's full diff against each acceptance criterion and the agreed scope. Use current code and tests to evaluate existing behaviour. Rerun relevant checks when the reported results leave a criterion uncertain. Bring any unresolved requirements conflict to the user before committing.

- If the work passes review, integrate it into the current branch one ticket at a time. Resolve any conflicts and rerun checks affected by integration before committing the ticket separately and closing it.
- Return concrete findings, including small issues, to the secondary. Describe what fails and what outcome is required. The secondary chooses the fix and reruns verification. Use the existing agent if the host supports resuming it, or give a fresh secondary the ticket and findings.
- Allow up to two rounds of rework per ticket. If the result still fails review after the second round, stop and report the unresolved findings. Keep the ticket open until the work passes review and is committed.

### 3. Close the ticket

Only after the commit lands:

- In the ticket file, check every acceptance-criterion checkbox and change the `Status:` line to `resolved`.
- Keep the ticket file during the feature. Keep the PRD when cleaning up completed tickets.

### 4. Advance or stop

- **Without `--all`** → report the committed ticket and STOP. Remaining unblocked tickets are not authorization to continue.
- **With `--all`** → recompute the current feature's frontier after each ticket closes:
  1. If every ticket is resolved, report each completed ticket and its commit, then stop.
  2. Fill available slots in ticket-number order with eligible unresolved tickets that are not already in progress. Use one slot in sequential mode. Return to step 1 for each newly dispatched ticket.
  3. If all slots are occupied or no further tickets are eligible, wait for active tickets. If unresolved tickets remain and there are no eligible or active tickets, stop and report the blocking dependency or status problem.

`--all` scopes implementation to the current feature. Never invoke `/code-review` or any other skill.

If you realize you have crossed this boundary, stop immediately, disclose what was produced, and leave it in place. Do not delete it or continue the later work; wait for the user's instruction.
