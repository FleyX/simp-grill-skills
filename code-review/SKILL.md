---
name: code-review
description: "Manually review committed changes since a fixed point with two independent agents covering correctness, requirements and standards. Report verified findings in priority order."
disable-model-invocation: true
---

# Code Review

Run only on explicit request. Review committed changes through HEAD. Leave the working tree, index and tickets untouched.

## 1. Freeze the comparison

Ask for the starting commit, branch or tag if missing. Resolve both endpoints once before dispatch. Capture the full SHAs from the following commands, with the supplied reference in the shell variable `ref`:

```sh
tip=$(git rev-parse --verify 'HEAD^{commit}')
start=$(git rev-parse --verify --end-of-options "${ref}^{commit}")
base=$(git merge-base "$start" "$tip")
git diff --stat "$base" "$tip"
git log --oneline "$start..$tip"
```

Stop immediately on a failed command, missing merge base or empty diff. Give both agents the same **literal SHAs**, `git diff <base-sha> <tip-sha>` and commit list. Inspect surrounding code, tests and tracked guidance at the pinned tip with `git show <tip-sha>:<path>`. Never re-resolve moving refs during review.

## 2. Identify sources

- Use the user-supplied requirements first, otherwise follow matching tickets under `.scratch/*/issues/` to their PRD. Ask if the source is ambiguous or missing. If none exists, mark spec coverage unavailable and still review standards. Avoid inferring intent from unrelated historical PRDs.
- For UI changes, resolve relevant approved designs and scoped waivers from these sources using [UI design confirmation](../grilling/UI-DESIGN.md). Pass absolute read-only design paths from the original checkout. Local design evidence is separate from the pinned Git diff. If confirmation or files are missing, report a coverage gap and continue reviewing what can be verified.
- Locate applicable project instructions, coding standards, contribution guides and lint rationale. Documented project rules take precedence over generic preferences.
- List ADR filenames at the pinned tip with `git ls-tree --name-only <tip-sha> -- docs/adr/`. Read [applicable ADRs](../grilling/ADR-FORMAT.md) at that same tip. Report conflicts or suspected stale decisions by filename. Leave ADRs untouched.

## 3. Dispatch two independent reviews

Use two fresh, parallel, read-only contexts via the host's native subagent mechanism. Honor configured review roles, models and reasoning effort, including explicit user overrides. Trust opaque host settings. Report unavailable dispatch or known conflicts instead of silently changing settings or claiming full coverage.

Give each agent the frozen comparison and relevant sources. Ask for concise findings with file and line, a concrete triggering scenario, evidence and impact. Include verification gaps. Omit tool-enforced style issues and speculative refactors.

**A — Correctness and regressions.** Trace changed behaviour through callers and failure paths. Prioritize data loss, incorrect results, broken existing behaviour, boundary cases, concurrency, consistency and resource cleanup. Check whether tests exercise the important risks and would detect failures.

**B — Requirements and standards.** Check the agreed scope for missing, partial, incorrect or unrequested behaviour. Cite the requirement or documented rule for each violation. Check for omitted screens or states, changes to layout, hierarchy, primary actions, responsive behaviour and flows, and material deviations without approval. Distinguish binding rules from judgement calls. Consider naming, duplication, coupling, misplaced responsibilities, scattered changes and unnecessary abstraction only where they cause concrete maintenance problems.

## 4. Verify and report

Check significant claims against the pinned code, tests and requirements. Resolve disagreements using evidence. Separate uncertain risks from verified defects. Merge duplicates by root cause, retaining the contributing axes and relevant references.

Lead with actionable findings ordered by impact. Use P0 for critical breakage or data loss, P1 for reproducible errors, regressions or missing requirements, and P2 for concrete maintenance issues. Keep optional suggestions separate. Include the pinned range, coverage gaps and any unavailable review. If no defects are verified, say so.

Stop after reporting. Do not fix findings or invoke another skill. If you cross this boundary, stop, disclose and preserve the work.
