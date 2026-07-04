# AI-RIG Maintenance

Safe, reviewable maintenance tooling for AI-RIG.

Rules:
- Default commands must be read-only.
- Destructive actions require explicit script names.
- No automatic sudo in general health checks.
- Scripts should print what they are doing.
- Prefer dry-run behavior where possible.
