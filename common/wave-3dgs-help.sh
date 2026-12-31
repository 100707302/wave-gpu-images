#!/usr/bin/env bash
cat <<'EOF'
==========================================================================
 Wave 3DGS Cloud Training Quick Reference (RTX 5090 32G / PRO 6000 96G)
==========================================================================

[A] NVIDIA 3DGRUT (Ray-Traced 3DGRT + Hybrid 3DGUT + PPISP + USDZ)
    Location : /opt/3dgrut  (active venv: /opt/3dgrut/.venv)
    3DGUT    : cd /opt/3dgrut && python train.py --config-name apps/colmap_3dgut_mcmc.yaml \
               path=/workspace/dataset out_dir=/workspace/runs experiment_name=scene_3dgut
    3DGRT    : cd /opt/3dgrut && python train.py --config-name apps/colmap_3dgrt.yaml \
               path=/workspace/dataset out_dir=/workspace/runs experiment_name=scene_3dgrt
    Note     : Exports native .usdz for Isaac Sim / Omniverse / Blender / UE5.

[B] gsplat 1.5.3 (MCMC + 2DGS + 3DGUT + Bilateral Grid + PPISP)
    Location : /opt/gsplat/examples/simple_trainer.py
    MCMC     : python /opt/gsplat/examples/simple_trainer.py mcmc \
               --data_dir /workspace/dataset --result_dir /workspace/out_mcmc \
               --use_bilateral_grid --data_factor 1
    2DGS     : python /opt/gsplat/examples/simple_trainer_2dgs.py \
               --data_dir /workspace/dataset --result_dir /workspace/out_2dgs

[C] PlayCanvas Splat Optimization (.ply -> .sog / .compressed.ply for WebGPU)
    splat-transform input.ply output.sog
    splat-transform input.ply output.compressed.ply

[D] COLMAP Pose Estimation + FFmpeg Frame Extraction
    ffmpeg -i /workspace/video.mp4 -vf fps=2 -qscale:v 2 /workspace/dataset/images/%04d.jpg
    colmap automatic_reconstructor --workspace_path /workspace/dataset --image_path /workspace/dataset/images
==========================================================================
EOF
