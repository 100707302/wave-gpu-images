#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-help}"
DATA_DIR="${2:-/workspace/dataset}"
OUT_DIR="${3:-/workspace/out_pro6000}"

case "${MODE}" in
  gsplat-96g)
    echo "[PRO 6000 96G] Full-resolution FP32 gsplat MCMC (up to 6M splats, Bilateral Grid + anti-aliasing)..."
    exec python /opt/gsplat/examples/simple_trainer.py mcmc \
      --data_dir "${DATA_DIR}" \
      --result_dir "${OUT_DIR}" \
      --data_factor 1 \
      --strategy.cap_max 6000000 \
      --max_steps 45000 \
      --use_bilateral_grid \
      --antialiased \
      --save_ply
    ;;
  gsplat-ultra)
    echo "[PRO 6000 96G] Ultra-high density gsplat MCMC (up to 12M splats, full-res, 60k steps)..."
    exec python /opt/gsplat/examples/simple_trainer.py mcmc \
      --data_dir "${DATA_DIR}" \
      --result_dir "${OUT_DIR}" \
      --data_factor 1 \
      --strategy.cap_max 12000000 \
      --max_steps 60000 \
      --use_bilateral_grid \
      --antialiased \
      --save_ply
    ;;
  citygs)
    echo "[PRO 6000 96G] CityGaussianV2 (Gaussian Lightning) single-command training..."
    cd /opt/citygaussian
    exec python main.py fit --data.path "${DATA_DIR}" --output "${OUT_DIR}"
    ;;
  *)
    cat <<'EOF'
Usage: train-3dgs-pro6000 <mode> [data_dir] [out_dir]

Modes tuned for RTX PRO 6000 (96 GB VRAM, Blackwell sm_120):
  gsplat-96g    Full-res MCMC 3DGS up to 6M Gaussians + Bilateral Grid + Anti-Aliasing (45k steps)
  gsplat-ultra  Ultra-dense MCMC 3DGS up to 12M Gaussians (60k steps, needs >48 GB VRAM)
  citygs        CityGaussianV2 / Gaussian Lightning large-scale / block-partition training

Additional pre-staged 96GB frameworks in this image:
  /opt/citygaussian        CityGaussianV2 (ICLR 2025) + 2DGS mesh + VGGT-X pose-GS joint opt
  /opt/hierarchical-3dgs   INRIA Hierarchical 3DGS (SIGGRAPH 2024, multi-chunk LoD scenes)
  /opt/4dgaussians         4D Gaussian Splatting (dynamic multi-view video reconstruction)
  /opt/gsplat              gsplat 1.5.3 + fused-ssim + fused-bilagrid + ppisp + pycolmap
EOF
    ;;
esac
