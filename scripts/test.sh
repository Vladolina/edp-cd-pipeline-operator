#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

# Run formatting, vetting, envtest setup, and the Go test suite.
HOST_OS=linux HOST_ARCH=amd64 make test
