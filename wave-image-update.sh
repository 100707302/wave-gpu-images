#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-all}"
REPO="100707302/wave-gpu-images"

case "$TARGET" in
  all|new-5|physics-mpm|octane-render|rust-blood|limen-train|3dgs-5090|3dgs-pro6000|video-sr|omni-expand|open-gen-5090) ;;
  *)
    echo "Usage: $0 [all|new-5|physics-mpm|octane-render|rust-blood|limen-train|3dgs-5090|3dgs-pro6000|video-sr|omni-expand|open-gen-5090]"
    exit 1
    ;;
esac

echo "Triggering free GitHub Actions build for target: ${TARGET}..."
gh workflow run build.yml --repo "${REPO}" -f target="${TARGET}"
sleep 3
gh run list --repo "${REPO}" --workflow build.yml --limit 3
echo ""
echo "Watch live: gh run watch --repo ${REPO}"
