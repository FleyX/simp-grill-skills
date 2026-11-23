---
name: grilling
description: "Clarify any requirement through a relentless, round-based interview until shared understanding, without imposing a development workflow or executing the resulting task."
disable-model-invocation: true
---

# Grilling

Interview the user relentlessly about every aspect of the requirement until you reach a shared understanding. This method applies to any domain, not only software development. Map the requirement as a decision tree and walk down every branch, resolving dependencies between decisions in order. For each question, provide your recommended answer.

Work through the decision tree in **rounds**. The frontier is every decision whose prerequisites are already settled. Ask the whole current frontier in one round. Give each question a stable number and state your recommendation so a “yes” accepts it. Wait for the user's answers, then recompute the frontier. Questions that depend on an open answer belong in a later round.

Look up discoverable facts yourself. Check straightforward facts directly and delegate longer investigations when the tools and the session allow it. While a fact is pending, ask the questions whose prerequisites are already settled. Bring dependent questions into a later round once you have verified the fact. If no questions are ready, finish the investigation before continuing. Put each decision to the user and wait for their answer.

Keep questions at the requirement and domain level. Do not proactively ask for implementation details such as field names, index names, file paths, class names, function names, or routine technology choices. Ask about an implementation detail only when it changes externally observable behaviour, an external contract, data compatibility, or a hard-to-reverse decision.

Once all decisions have been answered and no relevant fact is pending, summarize the shared understanding for confirmation. Wait for that confirmation before acting on the requirement.

## Clarification techniques

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account' — do you mean the Customer or the User? Those are different things."

### Discuss concrete scenarios

Stress-test domain relationships with specific scenarios that probe edge cases and force the user to be precise about boundaries between concepts.

## Standalone boundary

When invoked on its own, keep the shared understanding in the conversation only. Do not create or update project documents such as `CONTEXT.md`, ADRs, or PRDs, and do not invoke a development workflow.

When the interview converges and the user confirms shared understanding, present a concise summary and STOP. Do not execute the resulting task. Confirming shared understanding is not task execution authorization, even if the original request mentioned later work.

After seeing the summary, the user may explicitly ask you to carry out the agreed work in the same conversation. That later request authorizes direct execution; it does not require `/to-spec` or any other development skill.

## Reuse by other skills

When another skill references this file for its interview method, apply only the interview and clarification rules above. The referencing skill owns domain artifacts and exit behaviour; this standalone boundary does not apply.
