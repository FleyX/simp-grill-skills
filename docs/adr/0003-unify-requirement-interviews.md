# Unify requirement interviews before choosing an execution path

**Supersedes:** [ADR-0001](./0001-separate-generic-interviewing.md)

Even a small task can establish domain language, settle a lasting decision or require a UI sketch. We merged the two interview entry points into `/grilling` so users can choose direct execution or a PRD after clarifying scope. This retires the separate development command and allows relevant files to be written during project interviews, while discussion-only requests remain read-only and execution still requires explicit authorization.
