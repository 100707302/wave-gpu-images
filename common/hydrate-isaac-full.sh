#!/usr/bin/env bash
set -euo pipefail
export OMNI_KIT_ACCEPT_EULA=YES
echo "[omni-expand] Expanding Isaac Sim 6.3 full extensions [all,extscache] into /opt/venvs/isaac..."
echo "[omni-expand] Note: requires ~18 GB free disk space on the host container NVMe."
df -h /
uv pip install --python /opt/venvs/isaac/bin/python --no-cache "isaacsim[all,extscache]==6.3.0.0" \
  --extra-index-url https://pypi.nvidia.com
echo "[omni-expand] Done. Isaac Lab repo is ready at /opt/IsaacLab."
