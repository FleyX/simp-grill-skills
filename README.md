# simp-grill

[中文文档](./README.zh.md)

Local-first skills for feature development, adapted from [mattpocock/skills](https://github.com/mattpocock/skills). Requirements and tickets stay local. No issue tracker is required.

## Choosing a workflow

Use `/grilling` for a standalone interview in any domain. It groups questions about material choices, suggests answers and asks for confirmation. It keeps the agreement in the conversation and stops. For small tasks, explicitly request execution after seeing the summary to proceed directly.

For feature development, invoke each stage explicitly after seeing the previous result. Approving a result, saying “continue” or listing later stages in advance does not authorize a transition. On a boundary violation, stop, disclose and preserve the work. You can start at a later stage with sufficient input. Missing information prompts a request for that input.

| Skill | Result |
|---|---|
| `/grill` | Reuses the interview method, updates stable glossary terms together each round and records significant decisions. |
| `/to-spec` | Writes a local PRD and commits only verified glossary and ADR edits for this requirement. Chooses routine test seams independently. |
| `/to-tickets` | Proposes a plan, explains necessary splits and writes tickets after approval. A fresh session requires an explicit PRD path. |
| `/implement` | Delegates eligible tickets in parallel and reviews and commits each separately. |
| `/code-review` | Optional, manual review of committed changes from a specified reference. |

Invoke `/grill` and then `/to-spec` in the **same unbroken context window**. The spec can also start independently from a conversation with sufficient requirements. Testing questions are reserved for decisions affecting acceptance, coverage gaps, external systems, additional costs or requested user involvement.

## Local records

- `CONTEXT.md` is the versioned project glossary. ADRs under `docs/adr/` record decisions only when hard to reverse, surprising without context and based on real trade-offs. Supersede decisions with new ADRs. Leave mixed or uncertain document edits uncommitted.
- `.scratch/.gitignore` contains `*`. Initialize it during workspace creation or migration, preserving custom rules. Existing tracked files require separate attention. Routine work reuses the local setup without checking the root ignore file.
- `.scratch/<feature>/prd.md` is an immutable snapshot of intent. Use a new feature directory for a new requirement, even when names collide. Code and tests describe current behaviour.
- `.scratch/<feature>/issues/NN-slug.md` holds one temporary ticket and its PRD reference. Preserve existing plans and completion records on reruns. Keep PRDs when cleaning up tickets. Never commit either artifact.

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

To symlink the skill directories instead:

```sh
for skill_dir in "$PWD"/*/; do
  [ -f "$skill_dir/SKILL.md" ] && ln -s "${skill_dir%/}" ~/.agents/skills/
done
```
