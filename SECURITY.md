# Security Policy

## Supported versions

Only the current version on the default branch is supported.

## Reporting a vulnerability

Do not open a public issue for a suspected vulnerability or include secrets in
repository content. Use GitHub private vulnerability reporting, which must be
enabled before this repository is published.

Include the affected script, impact, reproduction steps, and a suggested fix
when possible. Sanitize command output because health checks can reveal local
mounts, installed models, service names, or other workstation details.

## Scope

The toolkit is designed to be read-only. Any behavior that unexpectedly
modifies system state, invokes privilege elevation, or exposes credentials is
considered a security defect.
