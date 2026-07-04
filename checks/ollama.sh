#!/usr/bin/env bash
command -v ollama >/dev/null && ollama list || echo "ollama not found"
