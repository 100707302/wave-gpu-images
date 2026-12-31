#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-all}"
REPO="100707302/wave-gpu-images"

case "$TARGET" in
  all|physics-mpm|octane-render|rust-blood|limen-train) ;;
  *)
    echo "Usage: $0 [all|physics-mpm|octane-render|rust-blood|limen-train]"
    exit 1
    ;;
esac

echo "Triggering free GitHub Actions build for target: ${TARGET}..."
gh workflow run build.yml --repo "${REPO}" -f target="${TARGET}"
sleep 3
gh run list --repo "${REPO}" --workflow build.yml --limit 3
echo ""
echo "Watch live: gh run watch --repo ${REPO}"
