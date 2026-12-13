---
name: grilling
description: "Clarify any requirement through a focused, round-based interview until shared understanding, without imposing a development workflow or executing the resulting task."
disable-model-invocation: true
---

# Grilling

Map the requirement as a decision tree in any domain. Ask only about unresolved choices that materially affect the outcome, scope, user preferences, compatibility or hard-to-reverse commitments. Surface contradictions and real trade-offs. Reuse prior answers. For low-impact details, choose sensible defaults and mention consequential assumptions in the summary.

Work in **rounds**. Ask all material questions whose prerequisites are settled together. Give each a stable number and a recommendation a “yes” can accept. Wait for answers, then recompute what remains. Defer dependent questions until their prerequisites are settled.

Look up discoverable facts yourself. Check straightforward facts directly. Delegate longer investigations when useful and supported. While facts are pending, ask independent questions. Verify relevant facts before asking dependent questions.

Keep questions at the requirement and domain level. Do not proactively ask for implementation details such as field names, index names, file paths, class names, function names, or routine technology choices. Ask about an implementation detail only when it changes externally observable behaviour, an external contract, data compatibility, or a hard-to-reverse decision.

Once material decisions are settled and no relevant fact is pending, summarize the shared understanding and wait for confirmation. Leave routine choices to execution.

## Clarification techniques

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account' — do you mean the Customer or the User? Those are different things."

### Discuss concrete scenarios

Use concrete edge cases to clarify consequential boundaries between concepts.

## Standalone boundary

When invoked on its own, keep the shared understanding in the conversation only. Do not create or update project documents such as `CONTEXT.md`, ADRs, or PRDs, and do not invoke a development workflow.

After confirmation, stop. Only an explicit request to execute after seeing the summary authorizes direct work in this conversation. No development skill is required.

## Reuse by other skills

When another skill references this file for its interview method, apply only the interview and clarification rules above. The referencing skill owns domain artifacts and exit behaviour; this standalone boundary does not apply.
