# UI design confirmation

## Decide what needs confirmation

Require confirmation for a new page, a redesign, a substantial change to layout or information hierarchy, or a complex dialog, form or workflow. Normally skip isolated buttons or fields, local styling or copy changes and fixes restoring existing behaviour. Honour explicit requests for a sketch or a waiver for a specified scope. Reuse an existing design the user has accepted.

For each affected screen, distinguish an approved design, an explicit waiver and a pending decision. A file's existence alone proves no approval.

## Sketch during the interview

1. Clarify choices that determine the current module's structure. As soon as those are settled, show a preview alongside questions about the remaining choices. Work in batches following the discussion. Avoid generating all pages up front or forcing one sketch per round.
2. Present **one proposal** unless the user requests alternatives. Prefer a previewable HTML prototype with representative business data, basic interactions and responsive layout. Use ASCII for simple layout discussions. Reuse supplied images and prototypes where applicable.
3. Default to medium fidelity, following existing components, visual style and interaction patterns. Use high fidelity for a new visual direction. Show layout, hierarchy, primary actions, flows and meaningful content.
4. Show the normal state and results of core interactions. Include empty, error and permission states when they materially change the layout. Show desktop and mobile separately when layouts differ. Prefer interactive states in one prototype. Follow existing conventions for routine loading, validation and errors.
5. Revise with feedback until the user confirms the design. If later decisions change it materially, reopen only the affected screens and obtain confirmation again. Check consistency and coverage across modules before the final summary.

## Keep a local copy

- At the first sketch, choose an unused `.scratch/<feature-slug>/` for this requirement, including for direct execution. Reuse it across rounds. Create no empty workspace. For discussion-only requests keep previews inline and make no file changes.
- On workspace creation or migration, initialize a missing `.scratch/.gitignore` with a single `*` line. Preserve custom rules. In Git projects stop and report tracked scratch artifacts or ineffective ignores before saving. Leave the root ignore file alone.
- Save previews under `design/` with descriptive names, e.g. `design/user-list.html`. Include required local assets. Preserve supplied originals. Store an accepted external design as a readable local copy when available. Keep the latest version per design without a revision archive.
- Record confirmed paths, covered screens, binding details and explicit waivers in the handoff. Once a PRD is written, its designs are immutable alongside it. Keep both through ticket cleanup. Never commit scratch artifacts.

## Use the agreement

For spec, planning and implementation, including independent entry, check each in-scope screen against the trigger rules above. Require a readable confirmed design or an explicit waiver where applicable. Report missing or conflicting inputs and pause affected work only. Never launch an earlier skill automatically. Resolve design paths relative to the document that declares them. Pass absolute paths to isolated agents.

Implement and verify the confirmed layout, information hierarchy, action locations, flows and explicit visual requirements. Allow judgement on spacing, components, implementation and unspecified details within project conventions. Pause affected work for user judgement before materially departing from the agreement.

When possible render the implementation in a browser and compare representative states, interactions and relevant viewport sizes with the confirmed design. Report what was checked and any visual coverage gaps. Routine verification needs no extra user sign-off.
