# Wave Modular Cloud GPU Images

Nine lean, specialized Linux CUDA container images built automatically for **free** via GitHub Actions and published to GitHub Container Registry (`ghcr.io/100707302/wave-*`) for fast boot on **Vast.ai**, **Lium**, and **CompShare** RTX 5090 (32G) / RTX PRO 6000 (96G) instances.

> **Security Rule**: Zero secrets, keys, OTOY credentials, or proprietary installers are ever baked into these images. All credentials (`RCLONE_CONF_B64`, `R2_OCTANE_TAR`, `OCTANE_AUTOSTART=1`, `HF_TOKEN`) are injected at container runtime via `/opt/wave-entrypoint.sh`.

## Image Catalog

| Image | Pull URI | Target GPU | Core Stack |
| :--- | :--- | :--- | :--- |
| **Dynamics & 3DGS** | `ghcr.io/100707302/wave-physics-mpm:latest` | 5090 / PRO 6000 | PyTorch CUDA 13.0, Genesis 1.7, NVIDIA Warp 1.20, Newton 1.9, MuJoCo Warp 4.2, Taichi 1.7, SlangPy 0.43, gsplat 1.5, Mitsuba 3.10, OpenUSD 26.11, Manifold3D 4.0, Open3D, SplashSurf 0.15 |
| **Octane Prime & GPU Fire** | `ghcr.io/100707302/wave-octane-render:latest` | 5090 / PRO 6000 | Blender 5.2.2 LTS (Octane 2026 Prime match), Blender 5.3.1, ZOZO Contact Solver, OpenBillow (Warp GPU Fire), Continuum Flow, Xvfb + graceful OctaneServer seat-release entrypoint |
| **Rust & Blood** | `ghcr.io/100707302/wave-rust-blood:latest` | 5090 / PRO 6000 | Rust `stable` + `wasm32` + `wasm-pack` + `wasm-opt`, `CubeCL 0.11.4`, `Burn 0.22.1`, `wgpu 31.0.1` + `naga-cli`, `Fidget 0.6.0`, `Rapier3D 0.36.1`, `SplashSurf 0.15.0`, `Blood 0.0.28` |
| **LIMEN & AI Training** | `ghcr.io/100707302/wave-limen-train:latest` | 5090 / PRO 6000 | PyTorch CUDA 13.0, Transformers 5+, PEFT, TRL, Accelerate, bitsandbytes, ONNX Runtime GPU, NVIDIA PhysicsNeMo 2.3, `jaredpalmer/kev`, ComfyUI |
| **3DGS Flagship (5090)** | `ghcr.io/100707302/wave-3dgs-5090:latest` | **RTX 5090 32G** | CUDA 12.8 `sm_120`, **NVIDIA 3DGRUT** (3DGRT ray-traced + 3DGUT hybrid + Kaolin + tiny-cuda-nn + PPISP + USDZ), **gsplat 1.5.3** (MCMC + 2DGS + Bilateral Grid), COLMAP / pycolmap, PlayCanvas `splat-transform` (`.sog`), FFmpeg |
| **3DGS Ultra / 4D (PRO 6000)** | `ghcr.io/100707302/wave-3dgs-pro6000:latest` | **RTX PRO 6000 96G** | CUDA 12.8 `sm_120`, **CityGaussianV2** (Gaussian Lightning + 2DGS mesh), **INRIA Hierarchical 3DGS** (LoD), **4DGaussians**, **gsplat 1.5.3** 6M–12M splat full-res FP32 presets (`train-3dgs-pro6000`), OpenUSD, Open3D, COLMAP, `splat-transform`, FFmpeg |
| **Video & Image SR (Starlight-Class)** | `ghcr.io/100707302/wave-video-sr:latest` | 5090 / PRO 6000 | ComfyUI (native **SeedVR2** 3B/7B Int8/FP16), **FlashVSR+** (ICLR 2027 untiled 4K real-time diffusion VSR), **NJU-PCALab/STAR** (ICCV 2025 academic root of Starlight), Spandrel / 4x-UltraSharp / Real-ESRGAN, `pull-vsr-models`, FFmpeg |
| **All-in-One Expansion Pack** | `ghcr.io/100707302/wave-omni-expand:latest` | 5090 / PRO 6000 | **ai-toolkit** + **musubi-tuner** + SageAttention + LyCORIS + Prodigy LoRA stack, **gsplat 1.5.3** + **Mitsuba 3.10** + **Warp 1.20** + **Newton 1.9** + **PhysicsNeMo 2.3** + **OpenUSD 26.11**, **Isaac Sim 6.3** core + **Isaac Lab** + `hydrate-isaac-full`, FFmpeg |
| **Open Image / Video / 3D Studio** | `ghcr.io/100707302/wave-open-gen-5090:latest` | **RTX 5090 32G** | ComfyUI + GGUF + KJNodes + VideoHelperSuite + WanVideo + LTXVideo, **TRELLIS.2** + **Hunyuan3D-2**, `pull-5090-model` one-liner for **FLUX.2 / Qwen-Image / Qwen-Image-Edit / Z-Image-Turbo / HiDream / Wan 2.2 / LTX-2 / TRELLIS.2 / Hunyuan3D**, FFmpeg |

## One-Line Update Anytime

```bash
./wave-image-update.sh new-5          # rebuild the 5 new images in parallel on GitHub Actions
./wave-image-update.sh all            # rebuild all 9 images in parallel
./wave-image-update.sh 3dgs-5090      # rebuild a single image
```
