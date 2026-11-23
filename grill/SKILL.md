---
name: grill
description: "Sharpen a development requirement through the grilling interview method, maintaining the project's CONTEXT.md glossary and ADRs as decisions crystallise."
disable-model-invocation: true
---

# Grill

Apply the interview method and clarification rules from [grilling](../grilling/SKILL.md) to the requirement. When composing the skills, grilling's standalone boundary does not apply: this skill owns the project artifacts and the stage boundary below.

## Maintaining the domain model during the session

Before asking the first round, read `CONTEXT.md` if present and the ADRs under `docs/adr/` relevant to the requirement. Check for superseding decisions using the [ADR format](./ADR-FORMAT.md).

Before the first edit to each glossary or ADR path, check for existing changes in both the index and the working tree. Keep track of the paths and edits made during the interview for the `/to-spec` handoff.

### Challenge against the glossary

When the user uses a term that conflicts with `CONTEXT.md`, call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y — which is it?"

### Cross-reference with code

When the user states how something works, check whether the code agrees. Surface contradictions: "Your code cancels entire Orders, but you just said partial cancellation is possible — which is right?"

### Surface ADR conflicts

When a proposed requirement conflicts with an applicable ADR, cite its number and explain the conflict. Ask whether to revise the requirement or reopen the decision. If the user confirms a replacement decision, record it in a new ADR that links to the one it supersedes.

### Update CONTEXT.md inline

When a term is resolved, update `CONTEXT.md` right there — don't batch. It is a **glossary and nothing else**: no implementation details, no spec content, no scratch notes. Use the format in [CONTEXT-FORMAT.md](./CONTEXT-FORMAT.md). Create it lazily, at the repo root, when the first term is resolved.

### Record ADRs — only when all three are true

1. **Hard to reverse** — the cost of changing your mind later is meaningful
2. **Surprising without context** — a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off** — there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip the ADR. ADRs are **snapshots**: never edit one; supersede it with a new ADR. Use the format in [ADR-FORMAT.md](./ADR-FORMAT.md).

## Stage boundary

Keep glossary and ADR changes uncommitted for `/to-spec`.

When the interview converges and the user confirms shared understanding, present a concise summary and STOP. Do not invoke `/to-spec`, write a spec, create tickets, or implement the requirement. Confirming shared understanding is not authorization to enter another stage, even if the original request listed later stages.

Include the changed document paths, relevant ADR numbers, and a brief description of the interview's edits in the summary. Note any paths with pre-existing changes.

You may suggest `/to-spec` as the next command without running it. The user must explicitly invoke it in a later message. When they do, continue in the **same unbroken context window**. Every invocation persists a local PRD; there is no separate persistence flag.

If you realize you have crossed this boundary, stop immediately, disclose what was produced, and leave it in place. Do not delete it or continue the later stage; wait for the user's instruction.
