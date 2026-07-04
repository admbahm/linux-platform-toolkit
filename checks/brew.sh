#!/usr/bin/env bash
command -v brew >/dev/null && brew outdated || echo "brew not found"
