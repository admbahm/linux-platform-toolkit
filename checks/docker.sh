#!/usr/bin/env bash
command -v docker >/dev/null && docker system df || echo "docker not found"
