---
name: grilling
description: "Clarify requirements in any domain through focused interview rounds. Maintain project terms, decisions and UI sketches when relevant. Stop for confirmation before execution or a spec."
disable-model-invocation: true
---

# Grilling

## Interview in rounds

Map the requirement as a decision tree. Ask only about unresolved choices that materially affect the outcome, scope, user preferences, compatibility or hard-to-reverse commitments. Surface contradictions and real trade-offs. Reuse prior answers. Choose sensible defaults for low-impact details.

Look up discoverable facts yourself. Before the first round of development work, read the project glossary (`CONTEXT.md` if present), list filenames in `docs/adr/` and read the [applicable ADRs](./ADR-FORMAT.md). Verify claims about existing behaviour against the code. Delegate longer investigations when useful and supported. Ask independent questions while facts are pending. Verify relevant facts before asking dependent questions.

Ask all material questions whose prerequisites are settled together. Give each a stable number and a recommendation a “yes” can accept. Wait for answers, then recompute what remains. Defer dependent questions until their prerequisites are settled.

- Sharpen vague terms by proposing a canonical meaning. Flag conflicts with the glossary or code and use concrete edge cases to clarify boundaries.
- If the requirement or code conflicts with an ADR, cite its filename and ask whether to uphold, revise or retire the decision.
- Keep questions at the requirement and domain level. Ask about implementation details only when they affect observable behaviour, external contracts, data compatibility or a hard-to-reverse decision.
- For new pages, substantial UI changes, complex interactions or requested sketches, apply [UI design confirmation](./UI-DESIGN.md) **during each relevant round**. Show the current module as soon as its structure is clear. Use feedback to refine the next questions.

## Keep relevant records

For discussion-only requests, create or change no files, including sketches. Show any necessary sketches inline. Keep general discussions free of project documentation.

For project work, check for pre-existing changes before the first edit to each document, including the index and working tree when using Git. Preserve those edits and track this requirement's changes separately. Write settled knowledge during the interview without a separate approval for each file. Create files only when needed.

- At each round's end, batch stable new or revised domain terms into the root [glossary](./CONTEXT-FORMAT.md). Defer unsettled terms. Keep requirements, decisions and implementation notes out of it.
- Follow the [ADR format](./ADR-FORMAT.md). Record a settled decision promptly only when **all three** hold. It is hard to reverse, surprising without context and the result of a real trade-off. Clarify existing ADRs in place. Remove a decision only after the user confirms its replacement or retirement.

Leave changes uncommitted. Do not write a PRD, create tickets, implement the task or invoke another skill during the interview.

## Confirm and stop

Once material choices are settled and relevant facts verified, check consistency across affected screens. Summarize scope, agreed behaviour, decisions, consequential assumptions, confirmed designs with paths and explicit waivers. Cite relevant ADRs by filename. List document paths added, edited or removed, briefly explaining the changes and any pre-existing edits. Ask for confirmation and wait. Stop once confirmed. Approval of a sketch, the summary or a request to “continue” alone does not authorize work.

After seeing the summary, the user can explicitly authorize either route:

- **Direct execution.** The current agent implements and verifies the agreement, including [UI checks](./UI-DESIGN.md) where applicable. No PRD, tickets or delegation required. Include verified glossary and ADR edits only when the user requests a commit. Never commit scratch files.
- **Feature workflow.** Only a later explicit `/to-spec` request in the same unbroken context window authorizes the handoff. Pass the summary, edits and any existing feature directory. Leave document commits to that stage.

If a boundary is crossed, stop, disclose and preserve the work.
