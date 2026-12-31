#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-help}"
DEST_ROOT="${2:-/opt/comfyui/models}"
export HF_HUB_ENABLE_HF_TRANSFER=1

case "${TARGET}" in
  seedvr2-3b)
    echo "[video-sr] Pulling SeedVR2 3B Int8 + VAE from Comfy-Org/SeedVR2 -> ${DEST_ROOT}/seedvr2"
    mkdir -p "${DEST_ROOT}/seedvr2"
    python - <<PY
from huggingface_hub import snapshot_download
snapshot_download(
    repo_id="Comfy-Org/SeedVR2",
    local_dir="${DEST_ROOT}/seedvr2",
    allow_patterns=["*3b*", "*3B*", "*vae*", "*VAE*", "*.json", "*.md"],
)
PY
    ;;
  seedvr2-7b)
    echo "[video-sr] Pulling SeedVR2 7B Int8 + VAE from Comfy-Org/SeedVR2 -> ${DEST_ROOT}/seedvr2"
    mkdir -p "${DEST_ROOT}/seedvr2"
    python - <<PY
from huggingface_hub import snapshot_download
snapshot_download(
    repo_id="Comfy-Org/SeedVR2",
    local_dir="${DEST_ROOT}/seedvr2",
    allow_patterns=["*7b*", "*7B*", "*vae*", "*VAE*", "*.json", "*.md"],
)
PY
    ;;
  flashvsr-plus)
    OUT="/workspace/models/FlashVSR_plus"
    echo "[video-sr] Pulling FlashVSR+ (ICLR 2027 4K streaming diffusion VSR) -> ${OUT}"
    mkdir -p "${OUT}"
    python - <<PY
from huggingface_hub import snapshot_download
snapshot_download(repo_id="ruchangyao/FlashVSR_plus", local_dir="${OUT}")
PY
    ;;
  ultrasharp)
    echo "[video-sr] Pulling 4x-UltraSharp & RealESRGAN_x4plus -> ${DEST_ROOT}/upscale_models"
    mkdir -p "${DEST_ROOT}/upscale_models"
    curl -fsSL -o "${DEST_ROOT}/upscale_models/RealESRGAN_x4plus.pth" \
      "https://github.com/xinntao/Real-ESRGAN/releases/download/v0.1.0/RealESRGAN_x4plus.pth"
    curl -fsSL -o "${DEST_ROOT}/upscale_models/4x-UltraSharp.pth" \
      "https://huggingface.co/Kim2091/UltraSharp/resolve/main/4x-UltraSharp.pth"
    ;;
  *)
    cat <<'EOF'
Usage: pull-vsr-models <target> [dest_root]

Targets (downloaded on demand via hf_transfer, zero weights baked into image):
  seedvr2-3b     ByteDance SeedVR2 3B (Comfy-Org/SeedVR2, native ComfyUI Starlight-class VSR)
  seedvr2-7b     ByteDance SeedVR2 7B (highest detail fidelity, ideal for RTX 5090 32G)
  flashvsr-plus  FlashVSR+ (ICLR 2027, untiled 4K real-time diffusion VSR on 5090)
  ultrasharp     RealESRGAN_x4plus + 4x-UltraSharp fast image/video upscalers

Start ComfyUI web UI:
  python /opt/comfyui/main.py --listen 0.0.0.0 --port 8188
EOF
    ;;
esac
