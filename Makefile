SHELLCHECK ?= shellcheck

.PHONY: check help lint test

help:
	@echo "make check  Run all read-only health checks"
	@echo "make test   Run the smoke test"
	@echo "make lint   Validate Bash syntax (and run shellcheck when installed)"

check:
	./bin/ai-rig-check

lint:
	bash -n bin/ai-rig-check checks/*.sh tests/smoke.sh tests/fixtures/bin/*
	@if command -v "$(SHELLCHECK)" >/dev/null 2>&1; then \
		"$(SHELLCHECK)" bin/ai-rig-check checks/*.sh tests/smoke.sh tests/fixtures/bin/*; \
	else \
		echo "shellcheck not installed; skipped"; \
	fi

test:
	./tests/smoke.sh
