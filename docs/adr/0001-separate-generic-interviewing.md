# Separate generic interviewing from the development workflow

Interviewing is useful outside the development pipeline, but the existing skill coupled the interview method with project documentation and development stage gates. We decided to provide `grilling` as a standalone pure-interview skill and let `grill` reuse its method while retaining development-specific artifacts and exit control. This avoids duplicating interview rules without imposing the development workflow on general discussions.
