# simp-grill

[中文文档](./README.zh.md)

Local-first skills for feature development, adapted from [mattpocock/skills](https://github.com/mattpocock/skills). Requirements and tickets stay local. No issue tracker is required.

## Choosing a workflow

Start with `/grilling` in any domain. It groups material questions into rounds, recommends answers and maintains relevant project terms, decisions and UI sketches. Ask for discussion only to keep all files untouched.

The interview stops at confirmation. After seeing the summary, choose how to proceed:

- **Direct execution.** Explicitly ask the current agent to implement and verify the agreement. No PRD or tickets are required. Verified glossary and ADR edits follow the task's commit policy and stay uncommitted unless you request a commit.
- **Feature workflow.** Invoke `/to-spec` in the **same unbroken context window** to reuse interview decisions, document changes and the design directory. Invoke each later stage explicitly after seeing the previous result.

| Skill | Result |
|---|---|
| `/grilling` | Summarizes the agreement, relevant glossary and ADR edits, confirmed sketches and waived scope. |
| `/to-spec` | Saves a local PRD with design references and commits only verified glossary and ADR edits for this requirement. |
| `/to-tickets` | Proposes a plan, explains necessary splits and writes tickets with applicable design references after approval. A fresh session requires an explicit PRD path. |
| `/implement` | Delegates eligible tickets in parallel and reviews and commits each separately. |
| `/code-review` | Optional, manual review of committed changes from a specified reference, including design consistency. |

Approving a sketch or stage result, saying “continue” or listing later steps in advance does not authorize execution or a transition. On a boundary violation, stop, disclose and preserve the work. Start at any stage with sufficient input. For instance, `/to-spec` can work independently from a conversation with sufficient requirements. Testing questions are reserved for decisions affecting acceptance, coverage gaps, external systems, additional costs or requested user involvement.

## UI design confirmation

Follow the [design guide](./grilling/UI-DESIGN.md) for new pages, major layout or hierarchy changes, complex dialogs, forms and workflows. Simple fields, local styling or copy edits and fixes restoring existing behaviour usually need no sketch. You can request one, reuse an approved design or explicitly waive confirmation for a given scope.

For example, confirm the user list and filters before moving to the creation form. Sketch just the modules under discussion, usually as one previewable medium-fidelity HTML proposal. Reconfirm only affected screens when later decisions change them.

Both routes verify the result against confirmed designs. In the feature workflow the PRD records design constraints and waivers, tickets reference the relevant screens and the primary passes absolute paths from the original checkout to each developer. Check key states, interactions and responsive layouts in a browser when possible. Report verification gaps. Pause affected work for user judgement on material design changes. Missing required designs or approval block only affected work without automatically invoking earlier skills.

## Local records

- `CONTEXT.md` is the versioned project glossary. Update settled terms together after each round. Keep interview edits uncommitted.
- `docs/adr/` holds one [ADR](./grilling/ADR-FORMAT.md) per current decision. Record only decisions that are hard to reverse, surprising without context and based on real trade-offs.
- Initialize a missing `.scratch/.gitignore` with `*` during workspace creation or migration. Preserve custom rules. Existing tracked files require separate attention.
- Create `.scratch/<feature>/design/` at the first sketch, including for direct execution. Keep the latest version of each design during the interview.
- `.scratch/<feature>/prd.md` shares this requirement's interview directory. The PRD and referenced designs form an immutable snapshot of intent. Use a fresh directory for a new requirement, even when names collide. Code and tests describe current behaviour.
- `.scratch/<feature>/issues/NN-slug.md` holds a ticket and its PRD and design references. Preserve existing plans and completion records on reruns. Keep PRDs and designs when cleaning up tickets. Never commit scratch artifacts.

### Working with ADRs

List filenames first and read only relevant decisions. Use descriptive kebab-case names such as `use-redis-for-session-storage.md`. Interview summaries and PRDs cite these filenames. Git preserves committed history, so old PRD references may point to files that have since changed or disappeared.

`/grilling` and `/to-spec` can add ADRs and clarify them in place. If code or requirements conflict with a decision, ask the user to resolve it. Once the user confirms a replacement, remove the old file and create the new one. For a confirmed retirement, just remove the file. The other skills report conflicts and suspected stale decisions without editing ADRs.

### One-time migration of numbered ADRs

Migrate only on explicit request. Until then, use the project's existing rules for numbered ADRs.

1. Check for uncommitted edits and preserve them. Review the old collection once. Follow `Supersedes` links from accepted decisions only. A proposal cannot retire a decision. Ask the user about uncertain status, partial replacements or suspected obsolete decisions.
2. Keep each current decision in its own descriptive, unnumbered file. Preserve the rationale and any still-applicable constraints. Remove obsolete status fields and replacement links. Remove superseded files and confirmed retirements. Keep pending proposals outside `docs/adr/`.
3. Update live references, leave frozen PRDs intact and verify the resulting filenames and diff. Git can recover only committed versions.

## Ticket size and execution

Start with one ticket for the whole feature. Group related behaviours that share code and checks, including local preparatory refactors. Split when context, review, dependency or rollback risks warrant it. Allow room for debugging and rework. Recheck whether adjacent tickets can merge before presenting the plan.

`/to-tickets` starts each ticket at `medium` and explains its recommendation based on the reasoning still needed after accounting for prior decisions and existing implementations. Mechanical edits use `low`, routine work `medium`, and complex logic or design trade-offs `high`. Only exceptional cases where interacting constraints defeat standard approaches warrant `xhigh`. Each such recommendation must explain why `high` would be insufficient.

Uncertainty, workload, file count, module boundaries, business importance and cost of failure alone never justify raising effort. There are no quotas. You can adjust individual tickets when approving the plan, for example, “Set 03 to `high` and approve the rest.” Each ticket records its approved level under **Reasoning effort**.

Run `/implement` for the feature in context or pass a feature directory to process all remaining tickets. Pass a ticket path or number to select only that ticket. A pending ticket becomes eligible once all blockers are resolved. Legacy `ready-for-agent` means pending. Eligible tickets run in parallel in separate worktrees. Slots refill in ticket order as dependencies resolve. Execution falls back to one ticket at a time when parallelism or isolation is unavailable.

The primary reuses the full PRD across the batch and protects pre-existing changes. Each ticket gets a fresh development agent that reads the full ticket and PRD, implements and verifies the work, and reports concise evidence. The primary reviews and integrates one ticket at a time, returning findings to the same agent where possible for up to two rounds. After each commit, it records the SHA, verifies closure and immediately removes the ticket's worktree and temporary branch when safe.

A local failure blocks only that ticket and its dependents. A risk to the whole batch stops execution. Unfinished work is preserved on failure or interruption. On resume, verify existing commits before redoing work. The final report lists completed tickets and SHAs, failures, blockers and any retained worktrees or branches.

Run `/code-review <ref>` separately when needed. Two independent reviewers use the same pinned commits. One checks correctness, regressions and tests, the other checks scope and standards. The primary verifies, merges and prioritizes findings. Missing requirements limit the scope check.

## Configure native subagents once

Set a development role or secondary defaults in your host. Replace placeholders and choose a supported effort level. Explicit user choices take priority. The skills check visible settings, trust opaque host settings and report known conflicts or unavailable dispatch. Development never silently falls back to the primary. Use read-only roles for review.

`/implement` selects the model once per batch and reads each ticket's approved effort. You can override it for this run without editing the ticket. A ticket-specific override takes precedence over a batch override. The resolved effort stays fixed through development, rework and agent replacement.

If the target is unsupported or neither an override nor a recorded level exists, `/implement` tries the secondary's configured default, then the primary's current effort, then leaves the setting to the host. An unsupported override skips the recorded level. The agent explains the fallback and continues.

### [Codex CLI](https://learn.chatgpt.com/docs/agent-configuration/subagents)

Merge the following defaults into `~/.codex/config.toml` or a trusted project's `.codex/config.toml`. Check custom roles for overrides.

```toml
[agents]
default_subagent_model = "<model-id>"
default_subagent_reasoning_effort = "high"
```

### [Kimi Code](https://moonshotai.github.io/kimi-code/en/configuration/config-files)

Use a configured model alias and set the default reasoning effort in the CLI configuration. Configure a single default model to keep the model fixed.

```toml
[secondary_model]
default_model = "<model-alias>"
default_effort = "high"
```

### [OpenCode](https://opencode.ai/docs/agents/)

Define a named development agent in `.opencode/agents/secondary.md` or `~/.config/opencode/agents/secondary.md`. Select a provider-supported model variant. Name the role in your request if several development agents are available.

```markdown
---
description: Implements assigned tickets and verifies the changes.
mode: subagent
model: "<provider>/<model>#high"
---

Read the ticket, full PRD and applicable project rules. Implement and verify the scope. Leave commits and ticket status to the primary.
```

## Installation

Run the installer with an optional target directory:

```sh
./install.sh [target-directory]
```

On Windows:

```bat
install.bat [target-directory]
```

The default target is `~/.agents/skills` on Linux/macOS and `%USERPROFILE%\.agents\skills` on Windows. Both scripts copy every skill directory and overwrite same-named files when run again.

Use `/grilling` after upgrading. The installers use Git to recognize the previous release's `grill/SKILL.md` and rename it to `SKILL.md.disabled`, preserving its contents. If verification fails or a backup already exists, review the warning and move any obsolete entry aside. For symlink installations, remove the old link separately.

You can also install with symlinks.

```sh
for skill_dir in "$PWD"/*/; do
  [ -f "$skill_dir/SKILL.md" ] && ln -s "${skill_dir%/}" ~/.agents/skills/
done
```
