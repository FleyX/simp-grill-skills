---
name: implement-tdd
description: "Implement one ticket test-first, or all tickets in a feature with --all: primary writes dev docs, secondary tester/implementer pairs build red→green, primary reviews, then tickets are closed. TDD variant of implement."
disable-model-invocation: true
---

# Implement TDD

Implement tickets via a **primary → secondary pair → primary** pipeline. The primary model (you) does the two quality-sensitive ends — planning and review. The secondary models do the token-heavy middle — reading code, writing tests, implementing, running tests.

Tests come first. A **tester** secondary writes failing tests at the seams declared in the dev doc; an **implementer** secondary makes them green without ever touching the test files. The two roles never share an agent, so no model grades its own work.

Tickets live at `.scratch/<feature-slug>/issues/<NN>-<slug>.md` (from `/to-tickets`). Work the frontier: any ticket whose blockers are all resolved.

## Arguments and ticket selection

- **No `--all`** → implement one eligible ticket, then stop.
- **`--all`** → explicit authorization to implement every ticket in the starting ticket's feature. Do not cross into another feature or invoke another skill.
- Start with the user's specified ticket, or the lowest-numbered eligible ticket when none is specified. A specified ticket must be eligible; otherwise stop and report its blockers.
- Execute tickets sequentially. After each commit, choose the lowest-numbered eligible unresolved ticket; never implement tickets in parallel.
- Any failure, unresolved review finding, commit problem, or question requiring user judgement stops the entire batch. Do not skip the problem and continue with another ticket.

## Codex CLI prerequisites

On Codex CLI, before writing the dev doc, confirm native subagent tools are available and resolve an explicitly configured secondary model from the user's request or the effective `agents.default_subagent_model` setting. Do not treat the primary `model` setting or implicit inheritance as secondary configuration. If the model cannot be determined, tools are unavailable, or dispatch fails, STOP and explain the missing configuration or capability; do not implement in the primary or launch a nested `codex exec` as a fallback. Do not modify the user's configuration automatically.

A minimal user-managed configuration in `~/.codex/config.toml` (or trusted project `.codex/config.toml`) is:

```toml
[agents]
enabled = true
default_subagent_model = "<available-secondary-model-id>"
```

Replace the placeholder with a model available to the user. This skill does not prescribe a model. An explicitly requested secondary model takes precedence over the default. Use a general-purpose subagent without a custom agent configuration that overrides the selected model. Start it with a fresh context and explicitly pass the resolved model using the host's supported spawn interface; do not copy the primary conversation into it. If the host cannot select that model, STOP rather than silently inheriting another model. See [Codex subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents) for configuration and model precedence.

## Process

### 1. Write the dev doc (primary)

Read the ticket and the PRD it references in full, then explore only what you need to write a precise dev doc. The PRD records this requirement's intent; code and tests describe current behaviour. Do not consult historical PRDs to judge current behaviour.

Save the dev doc to `.scratch/<feature-slug>/dev-docs/<NN>-<slug>.md`:

<dev-doc-template>

# <NN> — <Ticket title>

**PRD:** the PRD path copied from the ticket.

## Goal

The end-to-end behaviour this ticket makes work, copied from the ticket.

## Acceptance criteria

The ticket's acceptance criteria, verbatim.

## Where to work

The modules, seams, and domain vocabulary involved (use `CONTEXT.md` terms). Name modules and seams, not exhaustive file lists.

## Seams under test

The public boundaries where behaviour is observed — one line per seam: the interface and which acceptance criteria it covers. "None" only for pure plumbing with no observable behaviour. Tests live at these seams and nowhere else.

## Slices

Vertical slices, one per red → green cycle. Each slice: the seam under test, the exact behaviour the test asserts (with concrete expected values from an independent source — the ticket, a worked example, a known-good literal), and a note on the minimal implementation. Include interface shapes (signatures, schema, type shapes) where prose would be ambiguous.

## Verification

Which slice's test covers each acceptance criterion, which existing tests must stay green, and the full-suite run after the final slice.

## Out of scope

What the developer must NOT touch — adjacent refactors, speculative abstractions, unrelated cleanup.

</dev-doc-template>

Keep it decision-rich and short. This doc is the entire context pack for both secondaries — if it forces them to re-explore the whole repo, it has failed.

If the seams aren't obvious from the ticket, confirm them with the user before dispatching — no test gets written at an unconfirmed seam.

### 2. Implement (secondary pair)

Both roles — tester and implementer — ALWAYS run as subagents on the secondary model. The primary never writes tests or implementation code itself; apart from the dev doc (step 1) and the review (step 3), all code reading/writing happens inside these subagents.

Work the dev doc's slices in order, two dispatches per slice, using the syntax supported by the host:

- **Kimi Code**: spawn `Agent` calls with `subagent_type="coder"` and **omit the `model` parameter** so the host's secondary-model default applies. NEVER pass `model="primary"` — the primary model does only the dev doc and the review.
- **OpenCode**: spawn `Task` calls with `subagent_type="secondary"`. 
- **Codex CLI**: use the native subagent spawn tool (for example, `spawn_agent`) with the explicitly resolved secondary model and a fresh context (`fork_turns="none"` where supported). Tester and implementer must have distinct agent identifiers, even when they use the same model. Wait for the tester and verify its red result before dispatching the implementer; wait for green before advancing to the next slice. Never fork the implementer or primary conversation into the tester. Release/close completed agents when the host supports it; if a thread limit requires replacement, start a fresh agent for the same role with only its permitted context.

Across slices you may resume each role's previous agent — the tester never reads implementation code, so resuming keeps the isolation intact. Within a slice, never let one agent do both jobs.

**Tester prompt** must include:

- The dev doc path and the ticket path — tell it to read both in full before writing anything.
- The brief: "Write exactly ONE failing test for the current slice, at the seam named in the dev doc. Test behaviour through the public interface, not internals. Expected values come only from the dev doc or ticket — never recompute them the way an implementation would. Do not read the feature's implementation files; work from the dev doc and the seam's public surface. Run the test and confirm it fails for the right reason. If the seam is untestable or the slice spec is wrong, STOP and report why instead of improvising."
- The report format: "Report under 150 words: the test file path, what the test asserts, and the failure output proving red."

**Implementer prompt** must include:

- The dev doc path, the ticket path, and the test file path from the tester.
- The brief: "Make the failing test green with the minimal implementation. Do NOT modify the test file — if the test cannot pass without changing it, STOP and report why. Stay out of the out-of-scope list. Run this slice's test and typechecking as you go; fix what you break. If the plan turns out to be wrong or unimplementable, STOP and report why instead of improvising a different design."
- The report format: "Report under 300 words: what you changed (modules, not line counts), verification results (typecheck, tests — with failures quoted), and any deviations from the plan with reasons."

After the final slice, the implementer runs the full test suite once and includes the result in its report.

### 3. Review (primary)

Review the result yourself — lightweight and per-ticket. The heavy two-axis review (`/code-review`) is a separate, manually-invoked skill.

1. `git diff` the ticket's changes and read the diff in full.
2. Check each acceptance criterion against the diff — every one must be demonstrably satisfied.
3. Check for scope creep: anything in the diff the dev doc didn't ask for — including tests written outside the declared seams.
4. **TDD discipline**: every acceptance criterion is covered by a behaviour test at a declared seam, and it passes. Tests are not implementation-coupled (mocking internal collaborators, testing privates) and not tautological (expected values recomputed the way the code does). Test files are untouched since the tester produced them — verify with the diff.
5. **PRD fidelity**: if the diff contradicts the PRD referenced by the current ticket, flag it to the user before committing. Historical PRDs do not describe current behaviour. Never edit the PRD.
6. Rerun the tests yourself if either secondary's verification claims look off.

Then:

- **All good** → commit the work to the current branch, then close the ticket (step 4).
- **Small issues** (style, a missed edge case) → fix them yourself, commit, then close the ticket (step 4).
- **Plan was wrong, test is wrong, or implementation is broken** → revise the dev doc, spawn FRESH secondary agents (do not resume the old ones — their context is polluted with the wrong approach) and repeat from step 2. The ticket stays open.

### 4. Close the ticket

Only after the commit lands:

- In the ticket file, check every acceptance-criterion checkbox and change the `Status:` line to `resolved`.
- Never delete the ticket file during the feature. Tickets and dev docs are disposable once the feature is done; keep the PRD.

### 5. Advance or stop

- **Without `--all`** → report the committed ticket and STOP. Remaining unblocked tickets are not authorization to continue.
- **With `--all`** → recompute the current feature's frontier after closing the ticket:
  1. If an eligible unresolved ticket exists, select the lowest-numbered one and return to step 1 with FRESH tester and implementer agents. Agent reuse is allowed only across slices within one ticket, never across tickets.
  2. If unresolved tickets remain but none are eligible, STOP and report the blocking dependency or status problem.
  3. If every ticket in the feature is resolved, report each completed ticket and its commit, then STOP.

Never invoke `/code-review` or any other skill. `--all` authorizes only sequential implementation within the current feature.

If you realize you have crossed this boundary, stop immediately, disclose what was produced, and leave it in place. Do not delete it or continue the later work; wait for the user's instruction.

### Escalation

If a ticket bounces back from either secondary role twice, or the dev doc itself needs design-level rethinking, stop and tell the user — this ticket is beyond the secondary models and should be implemented by the primary directly. Don't let secondaries retry-loop indefinitely.
