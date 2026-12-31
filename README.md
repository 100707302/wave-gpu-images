# Wave Modular Cloud GPU Images

Four lean, specialized Linux CUDA container images built automatically for **free** via GitHub Actions and published to GitHub Container Registry (`ghcr.io/100707302/wave-*`) for fast 30–60s boot on **Vast.ai**, **Lium**, and **CompShare** RTX 5090 / PRO 6000 96G instances.

> **Security Rule**: Zero secrets, keys, OTOY credentials, or proprietary installers are ever baked into these images. All credentials (`RCLONE_CONF_B64`, `R2_OCTANE_TAR`, `OCTANE_AUTOSTART=1`) are injected at container runtime via `/opt/wave-entrypoint.sh`.

## Image Catalog

| Image | Pull URI | Core Stack |
| :--- | :--- | :--- |
| **Dynamics & 3DGS** | `ghcr.io/100707302/wave-physics-mpm:latest` | PyTorch CUDA 13.0, Genesis 1.7, NVIDIA Warp 1.20, Newton 1.9, MuJoCo Warp 4.2, Taichi 1.7 (`/opt/venvs/taichi`), SlangPy 0.43, gsplat 1.5, Mitsuba 3.10, OpenUSD 26.11, Manifold3D 4.0, Open3D, SplashSurf 0.15 |
| **Octane Prime & GPU Fire** | `ghcr.io/100707302/wave-octane-render:latest` | Blender 5.2.2 LTS (default, Octane 2026 Prime match), Blender 5.3.1, ZOZO Contact Solver, OpenBillow (Warp GPU Fire), Continuum Flow (CUDA Fire), Xvfb + graceful OctaneServer seat-release entrypoint |
| **Rust & Blood** | `ghcr.io/100707302/wave-rust-blood:latest` | Rust `stable` + `wasm32` + `wasm-pack` + `wasm-opt`, `CubeCL 0.11.4`, `Burn 0.22.1`, `wgpu 31.0.1` + `naga-cli`, `Fidget 0.6.0`, `Rapier3D 0.36.1`, `SplashSurf 0.15.0`, `Blood 0.0.28`, `clang`/`lld` |
| **LIMEN & AI Training** | `ghcr.io/100707302/wave-limen-train:latest` | PyTorch CUDA 13.0, Transformers 5+, PEFT, TRL, Accelerate, bitsandbytes, ONNX Runtime GPU, NVIDIA PhysicsNeMo 2.3, `jaredpalmer/kev` (`/opt/kev`), ComfyUI (`/opt/comfyui`) |

## One-Line Update Anytime

```bash
./wave-image-update.sh all          # rebuild all 4 images in parallel on GitHub Actions
./wave-image-update.sh physics-mpm  # rebuild only one image
```
