#!/usr/bin/env bash
command -v nvidia-smi >/dev/null && nvidia-smi || echo "nvidia-smi not found"
