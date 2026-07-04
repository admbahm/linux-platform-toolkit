# AI-RIG Maintenance

Read-only Bash health checks for an Ubuntu AI workstation. The checks report
local state; they do not invoke `sudo`, update packages, restart services, or
delete data.

## Checks

| Check | Coverage |
| --- | --- |
| `apt` | Package database consistency and upgrades in the local APT cache |
| `brew` | Homebrew version and outdated packages, with auto-update disabled |
| `disk` | Filesystem usage with a configurable warning threshold |
| `docker` | Daemon access, versions, and Docker disk accounting |
| `gpu` | NVIDIA driver, utilization, memory, temperature, and power |
| `journal` | systemd journal disk usage |
| `ollama` | Ollama version, service availability, and model inventory |
| `systemd` | Overall system state and failed units |
| `temperatures` | lm-sensors output or kernel thermal-zone fallback |

## Requirements

- Ubuntu or another Linux distribution with Bash 4.2 or newer
- Standard GNU userland tools
- Optional component CLIs for their respective checks: `brew`, `docker`,
  `nvidia-smi`, `ollama`, `journalctl`, `systemctl`, and `sensors`

Run the toolkit as a normal user. Do not run the complete runner with `sudo`.

## Usage

```bash
make check
```

Run selected checks by name:

```bash
./bin/ai-rig-check disk gpu
```

The disk check warns at 85 percent by default:

```bash
DISK_WARN_PERCENT=90 ./bin/ai-rig-check disk
```

The runner returns `0` when all selected checks pass or skip, `1` when any
check reports a warning or error, and `2` for invalid runner arguments.
Individual checks use `0` for pass, `1` for warning, `2` for invalid
configuration, and `3` when an optional dependency is unavailable.

Output can contain mount points, service names, model names, and other local
details. Sanitize captured output before sharing it.

## Repository layout

```text
bin/ai-rig-check             Check discovery and result aggregation
checks/*.sh                  Independent read-only checks
tests/smoke.sh               Runner status and aggregation test
tests/fixtures/bin/          Deterministic command fixtures
docs/maintenance-runbook.md  Operational interpretation and guardrails
Makefile                     Check, test, and lint entry points
```

## Validation

```bash
make test
make lint
```

`make lint` always validates Bash syntax and runs ShellCheck when available.
See [CONTRIBUTING.md](CONTRIBUTING.md), [SECURITY.md](SECURITY.md), and the
[maintenance runbook](docs/maintenance-runbook.md) for project policies.

## License

Licensed under the [MIT License](LICENSE).
