---
name: to-spec
description: "Synthesise the current conversation into a local snapshot PRD under .scratch/ and commit the glossary and ADR changes from the current requirement."
disable-model-invocation: true
---

# To Spec

Take the current conversation context and codebase understanding and produce a spec (aka PRD). Do NOT interview the user — just synthesise what you already know.

When following `/grilling`, run this in the **same unbroken context window** — the spec builds on that thinking. Independent invocation is also allowed when the conversation already contains enough requirement context. If the input is insufficient, stop and ask for the missing input; do not interview the user or invoke `/grilling` to fill the gap.

## 1. Ground yourself

Explore the repo to understand the current state of the code, if you haven't already. Read `CONTEXT.md` (if it exists) and use its vocabulary throughout the spec. Respect any ADRs in `docs/adr/` in the area you're touching. Code and tests describe current behaviour; existing PRDs are historical records of intent, not a description of current behaviour.

For UI changes, apply [UI design confirmation](../grilling/UI-DESIGN.md) even on independent entry. Check that each screen requiring confirmation has a readable approved design or an explicit waiver. If required input is missing, report it and stop before writing the affected spec.

## 2. Choose test seams

Prefer existing test seams that reliably cover observable behaviour at reasonable maintenance cost. Ask only when the choice changes acceptance, requires a real external system or extra cost, leaves important behaviour unverifiable, or the user requested involvement.

## 3. Resolve related ADRs

List filenames in `docs/adr/` and read the [applicable ADRs](../grilling/ADR-FORMAT.md), including those cited in the `/grilling` handoff. Distinguish removed paths from active references. If code or requirements still conflict with an ADR, cite its filename and ask for the missing decision before proceeding.

Reuse an existing ADR for the same decision. Record a new decision only if it is hard to reverse, surprising without context and the result of a real trade-off. Check the index and working tree for pre-existing changes before editing. Apply clarifications in place and follow the ADR guide for user-confirmed replacements and retirements.

## 4. Write the spec

Use the template below. Keep it at the requirement and behaviour level. Leave ordinary module and interface design to implementation. Reference ADRs for decisions that meet the ADR threshold. Omit file paths except for local design references. Include a minimal snippet only if it expresses observable behaviour more precisely than prose can, such as a state machine, schema or type shape.

<spec-template>

## Problem Statement

The problem the user is facing, from the user's perspective.

## Solution

The solution to the problem, from the user's perspective.

## User Stories and Acceptance Criteria

A numbered list covering all aspects of the feature, with observable acceptance criteria for each story:

1. As an <actor>, I want a <feature>, so that <benefit>
   - Acceptance: <observable result>

## UI Design (omit when inapplicable)

Map each covered screen or module to its confirmed design relative to this PRD (e.g. `design/user-list.html`) and binding requirements. Record explicit waivers with their scope. Include observable design constraints in acceptance criteria.

## Testing Decisions

- What makes a good test (external behaviour only, not implementation details)
- The selected testing seams and the behaviour each covers
- Prior art for the tests (similar tests in the codebase)

## Out of Scope

What is explicitly not part of this spec.

## Related ADRs

List the current ADR filenames from step 3 (e.g. `use-redis-for-session-storage.md`), or "None".

</spec-template>

## 5. Persist the PRD

- During workspace creation or migration, initialize `.scratch/.gitignore` with a single `*` line if missing, including for an older workspace. Preserve custom rules. On first setup or migration, check for tracked artifacts or ineffective ignores. Stop and report conflicts before writing any artifacts. Do not edit the root ignore file or repeat setup checks on normal reuse.
- Reuse the feature directory explicitly identified for this requirement by the interview if it contains only its design work and no PRD or ticket plan. Otherwise choose an unused slug. Never infer ownership from a matching name. Copy any independently supplied or reused designs and assets into this workspace as needed. Verify all references there.
- Write `.scratch/<feature-slug>/prd.md` once. Freeze the PRD and its referenced designs together. Never overwrite, commit or delete these snapshots, including during ticket cleanup.

## 6. Commit the glossary and ADR changes

- Use the same-session `/grilling` handoff or the conversation to identify this requirement's changes to `CONTEXT.md` and individual ADRs under `docs/adr/`. Include additions, edits and deletions from this invocation.
- Compare staged and unstaged changes on each candidate path with the edits from the conversation. Treat both paths of a rename or replacement as one change. If any part is mixed or uncertain, leave the whole change untouched and report it. Only commit explicitly verified document paths. Exclude all scratch artifacts and unrelated edits.
- If any eligible changes remain, use `git add -N -- <new-document-paths>` for eligible untracked documents, then `git commit --only -m "<message>" -- <document-paths>` to make one local commit. This preserves unrelated staged changes. If everything eligible is already committed or there are no eligible changes, skip the commit.
- Report the commit SHA and paths, or why no commit was made, alongside the local PRD path. If Git fails, report the error and the documents still pending.

Present the spec and stop. Only a later explicit `/to-tickets` request authorizes ticket creation. If you cross the boundary, stop, disclose and preserve the work.
