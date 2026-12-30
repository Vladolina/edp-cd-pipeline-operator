#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

# The repository's Dockerfile expects dist/manager-amd64.
HOST_OS=linux HOST_ARCH=amd64 make build
