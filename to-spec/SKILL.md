---
name: to-spec
description: "Synthesise the current conversation into a local snapshot PRD under .scratch/ and commit the glossary and ADR changes from the current requirement."
disable-model-invocation: true
---

# To Spec

Take the current conversation context and codebase understanding and produce a spec (aka PRD). Do NOT interview the user — just synthesise what you already know.

When following `/grill`, run this in the **same unbroken context window** — the spec builds on that thinking. Independent invocation is also allowed when the conversation already contains enough requirement context. If the input is insufficient, stop and ask for the missing input; do not interview the user or invoke `/grill` to fill the gap.

Every invocation persists a PRD. There is no persistence flag.

## Process

### 0. Precondition

Ensure `.scratch/` is in the project's `.gitignore`. If it isn't, add it (a one-time setup per project).

### 1. Ground yourself

Explore the repo to understand the current state of the code, if you haven't already. Read `CONTEXT.md` (if it exists) and use its vocabulary throughout the spec. Respect any ADRs in `docs/adr/` in the area you're touching. Code and tests describe current behaviour; existing PRDs are historical records of intent, not a description of current behaviour.

### 2. Agree the test seams

Sketch the seams at which you'll test the feature. Existing seams beat new ones; use the highest seam possible; the fewer the better — the ideal number is one. Check with the user that these seams match their expectations.

### 3. Resolve related ADRs

Read the relevant ADRs, including any listed in the `/grill` handoff. If a conflict with an applicable ADR is still unresolved, ask for the missing decision before proceeding.

Reuse a current ADR that already records the settled decision. For decisions without one, write an ADR only if the decision is hard to reverse, surprising without context, and the result of a real trade-off. Use the [ADR format](../grill/ADR-FORMAT.md), including a `Supersedes` link for a decision being replaced. Collect the relevant ADR numbers before writing the PRD.

### 4. Write the spec

Use the template below. Keep it at the requirement and behaviour level. Leave ordinary module and interface design to tickets and dev docs; reference ADRs for decisions that meet the ADR threshold. Do NOT include specific file paths or code snippets — they go stale fast. Exception: a snippet that encodes externally observable behaviour more precisely than prose can (state machine, schema, type shape) may be inlined, trimmed to the decision-rich parts.

<spec-template>

## Problem Statement

The problem the user is facing, from the user's perspective.

## Solution

The solution to the problem, from the user's perspective.

## User Stories and Acceptance Criteria

A numbered list covering all aspects of the feature, with observable acceptance criteria for each story:

1. As an <actor>, I want a <feature>, so that <benefit>
   - Acceptance: <observable result>

## Testing Decisions

- What makes a good test (external behaviour only, not implementation details)
- The agreed testing seams and the behaviour each covers
- Prior art for the tests (similar tests in the codebase)

## Out of Scope

What is explicitly not part of this spec.

## Related ADRs

References by number to the relevant ADRs identified in step 3, or "None".

</spec-template>

### 5. Persist the PRD

- Write the spec to `.scratch/<feature-slug>/prd.md` and present its path with the spec.
- PRDs are local, long-term snapshots: never commit or edit them. A later requirement gets a new PRD rather than amending an old one.
- Do not create a PRD index or supersede declarations. Each PRD records the intent of one requirement; code and tests remain the authority on current behaviour.
- Keep PRDs when cleaning up tickets and dev docs.

### 6. Commit the glossary and ADR changes

- Use the same-session `/grill` handoff or the earlier edits in the conversation to identify this requirement's changes to `CONTEXT.md` and individual ADRs under `docs/adr/`. Include any ADR created by this invocation. On independent invocation, use the conversation to establish which earlier edits belong to this requirement.
- Compare the staged and unstaged changes on each candidate path with the edits from the conversation. Leave any path with mixed or uncertain changes untouched and report it. Only commit explicitly verified document paths. Exclude the PRD, `.gitignore` setup, and unrelated edits.
- If any eligible changes remain, use `git add -N -- <new-document-paths>` for eligible untracked documents, then `git commit --only -m "<message>" -- <document-paths>` to make one local commit. This preserves unrelated staged changes. If everything eligible is already committed or there are no eligible changes, skip the commit.
- Report the commit SHA and paths, or why no commit was made, alongside the local PRD path. If Git fails, report the error and the documents still pending.

### 7. Stop at the stage boundary

Present the spec and STOP. Do not invoke `/to-tickets`, create tickets, or implement any part of the spec. Agreement on test seams, approval of the spec, or an earlier request listing later stages is not authorization to continue.

You may suggest `/to-tickets` as the next command without running it. The user must explicitly invoke it in a later message. A later invocation may use the PRD path in a fresh context.

If you realize you have crossed this boundary, stop immediately, disclose what was produced, and leave it in place. Do not delete it or continue the later stage; wait for the user's instruction.
