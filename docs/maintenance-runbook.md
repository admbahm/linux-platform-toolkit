# AI-RIG Maintenance Runbook

## Safety model

`bin/ai-rig-check` and every script under `checks/` are read-only. They do not
use `sudo`, install packages, refresh indexes, delete data, or restart services.
Run checks as the normal workstation user. Review every proposed remediation
before entering it manually; this repository intentionally does not automate
privileged or destructive maintenance.

Check output can contain mount points, service names, installed model names,
and other workstation details. Sanitize saved output before sharing it.

## Routine health check

```bash
make check
./bin/ai-rig-check apt gpu disk
```

An unavailable optional component is `SKIP` and does not fail the aggregate
run. A detected problem or inaccessible installed service is `WARN` and makes
the aggregate run exit nonzero. Preserve output before remediation so changes
can be reviewed.

## Check interpretation

| Check | What it reads | Follow-up to review |
| --- | --- | --- |
| `apt` | `dpkg --audit`; upgrades known to the local APT cache | Refresh/install only after reviewing package and repository state. |
| `brew` | Version and outdated packages, with auto-update disabled | Review output before upgrades. |
| `disk` | Filesystem capacity; warns at 85% by default | Locate growth with read-only tools before deletion. |
| `docker` | Daemon access, versions, and disk accounting | Inspect containers, images, volumes, and cache before pruning. |
| `gpu` | NVIDIA driver, temperature, load, memory, and power | Check logs, airflow, and workloads when values are abnormal. |
| `ollama` | Version, service reachability, and model inventory | Check service logs before restart or model removal. |
| `systemd` | Overall state and failed units | Inspect with `systemctl status UNIT` and `journalctl -u UNIT`. |
| `journal` | Aggregate journal size | Identify noisy units before retention changes. |
| `temperatures` | `sensors`, or kernel thermal zones | Check fans, dust, airflow, and workload first. |

## Manual maintenance guardrails

APT upgrades, Homebrew cleanup, Docker prune, model removal, journal vacuuming,
service changes, and driver installation are deliberately not scripts or Make
targets. Before performing one manually:

1. Capture the relevant health-check output.
2. Read command help and preview or dry-run output where supported.
3. Confirm backups and explicitly identify any deletion scope.
4. Invoke `sudo` manually only for the specific reviewed command.
5. Run the relevant check again and record the result.

Do not work around Docker or journal access warnings by running the entire
toolkit with `sudo`. Review access policy and grant only the minimum needed.
