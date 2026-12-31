#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-help}"
DEST="${2:-/workspace/models}"
export HF_HUB_ENABLE_HF_TRANSFER=1

pull_repo() {
  local repo="$1"
  local sub="$2"
  mkdir -p "${DEST}/${sub}"
  echo "[open-gen-5090] Downloading ${repo} -> ${DEST}/${sub}"
  python - <<PY
from huggingface_hub import snapshot_download
snapshot_download(repo_id="${repo}", local_dir="${DEST}/${sub}")
PY
}

case "${TARGET}" in
  flux2-klein)      pull_repo "black-forest-labs/FLUX.2-klein-4B" "flux2-klein-4b" ;;
  flux2-dev)        pull_repo "black-forest-labs/FLUX.2-dev" "flux2-dev" ;;
  qwen-image)       pull_repo "Comfy-Org/Qwen-Image_ComfyUI" "qwen-image" ;;
  qwen-image-edit)  pull_repo "Qwen/Qwen-Image-Edit-2509" "qwen-image-edit" ;;
  z-image-turbo)    pull_repo "Comfy-Org/z_image_turbo" "z-image-turbo" ;;
  hidream)          pull_repo "HiDream-ai/HiDream-I1-Full" "hidream-i1-full" ;;
  wan22)            pull_repo "Comfy-Org/Wan_2.2_ComfyUI_Repackaged" "wan22" ;;
  ltx2)             pull_repo "Lightricks/LTX-2" "ltx2" ;;
  trellis2)         pull_repo "microsoft/TRELLIS.2-4B" "trellis2-4b" ;;
  hunyuan3d)        pull_repo "tencent/Hunyuan3D-2.1" "hunyuan3d-2.1" ;;
  *)
    cat <<'EOF'
Usage: pull-5090-model <preset> [dest_dir]

Open-Weight Models Verified for RTX 5090 (32 GB VRAM, Blackwell sm_120):
  [Image Generation & Editing — open alternatives to closed Seedream 5.5]
    qwen-image       Comfy-Org/Qwen-Image_ComfyUI       (best Chinese text & prompt adherence)
    qwen-image-edit  Qwen/Qwen-Image-Edit-2509          (multi-image semantic editing & RGBA)
    z-image-turbo    Comfy-Org/z_image_turbo            (4-8 step near-realtime image gen)
    flux2-klein      black-forest-labs/FLUX.2-klein-4B  (ungated fast photorealistic FLUX.2)
    flux2-dev        black-forest-labs/FLUX.2-dev       (flagship FLUX.2; set HF_TOKEN first)
    hidream          HiDream-ai/HiDream-I1-Full         (stylized / cinematic illustration)

  [Video & Audio-Video Generation]
    wan22            Comfy-Org/Wan_2.2_ComfyUI_Repackaged (top open MoE T2V/I2V video)
    ltx2             Lightricks/LTX-2                     (synchronized audio + video gen)

  [Image-to-3D with Full PBR Materials -> Blender / UE5 / Houdini]
    trellis2         microsoft/TRELLIS.2-4B             (4B O-Voxel arbitrary topology + PBR)
    hunyuan3d        tencent/Hunyuan3D-2.1              (HD mesh + multi-view PBR textures)

Start ComfyUI:
  python /opt/comfyui/main.py --listen 0.0.0.0 --port 8188 --extra-model-paths-config /opt/comfyui/extra_model_paths.yaml
EOF
    ;;
esac
