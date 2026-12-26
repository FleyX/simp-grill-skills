# ADR Format

Keep only accepted, current decisions in `docs/adr/`. Create the directory with the first ADR. Each file records one decision that can change independently. Use Git for history.

## Find applicable decisions

List filenames first. Treat every ADR in the directory as current and read only relevant files. Include explicitly cited files and plausible matches when scope is unclear. If an old PRD cites a missing file, check the current decisions for that scope and report any unresolved conflict by filename.

For an unmigrated numbered collection, keep its existing conventions. Check later accepted decisions for replacement links and ignore proposals. Migrate only on explicit request.

## Maintain decisions

Only `/grilling` and `/to-spec` maintain ADRs. Check for existing edits before touching any affected path. Preserve unrelated changes.

- Name a new file in unnumbered kebab-case. Express the action, subject and relevant scope, e.g. `use-redis-for-session-storage.md`. Reuse an existing ADR for the same decision.
- Edit clarifications, rationale and corrections in place. Keep the filename accurate.
- If a relevant ADR appears obsolete or conflicts with code or requirements, cite the filename and evidence. Ask the user whether to keep, replace or retire the decision. Code alone cannot retire a decision.
- For a confirmed replacement, remove the old file and write the new decision in a new file. For a confirmed retirement without a replacement, delete the file. Preserve any still-applicable decisions if an older file combined several.
- Track both paths of a rename or replacement together. Update live references and leave frozen PRDs untouched.

## Template

```md
# {Short title of the decision}

{1-3 sentences: what's the context, what did we decide, and why.}
```

That's it. An ADR can be a single paragraph. The value is in recording *that* a decision was made and *why* — not in filling out sections.

## Optional sections

Only when they add genuine value — most ADRs won't need them:

- **Considered Options** — when the rejected alternatives are worth remembering
- **Consequences** — when non-obvious downstream effects need calling out

## When to write one

All three must be true:

1. **Hard to reverse** — the cost of changing your mind later is meaningful
2. **Surprising without context** — a future reader will wonder "why on earth did they do it this way?"
3. **The result of a real trade-off** — genuine alternatives existed and you picked one for specific reasons

### What qualifies

- **Architectural shape.** "The write model is event-sourced, the read model is projected into Postgres."
- **Technology choices that carry lock-in.** Database, message bus, auth provider — the ones that would take a quarter to swap out.
- **Boundary and scope decisions.** "Customer data is owned by the Customer module; others reference it by ID only." The explicit no-s are as valuable as the yes-s.
- **Deliberate deviations from the obvious path.** Anything where a reasonable reader would assume the opposite.
- **Constraints not visible in the code.** "We can't use AWS because of compliance requirements."
- **Rejected alternatives when the rejection is non-obvious** — otherwise someone will suggest them again in six months.
