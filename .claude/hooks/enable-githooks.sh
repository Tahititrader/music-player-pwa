#!/bin/bash
# Active le contrôle avant commit (.githooks/pre-commit) à chaque session.
set -euo pipefail
git -C "${CLAUDE_PROJECT_DIR:-$(pwd)}" config core.hooksPath .githooks || true
