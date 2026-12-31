#!/usr/bin/env bash
set -euo pipefail

# 1. Optional runtime rclone config injection (ZERO secrets baked in image)
if [[ -n "${RCLONE_CONF_B64:-}" ]]; then
  mkdir -p "${HOME}/.config/rclone"
  printf '%s' "${RCLONE_CONF_B64}" | base64 -d > "${HOME}/.config/rclone/rclone.conf"
  chmod 600 "${HOME}/.config/rclone/rclone.conf"
  echo "[wave-entrypoint] rclone.conf injected."
fi

# 2. Optional Octane Prime headless server bootstrap + graceful seat release
cleanup_octane() {
  if pgrep -x OctaneServer >/dev/null 2>&1; then
    echo "[wave-entrypoint] Gracefully stopping OctaneServer to release Prime license seat..."
    pkill -TERM -x OctaneServer || true
    sleep 3
  fi
}
trap cleanup_octane EXIT INT TERM

if [[ "${OCTANE_AUTOSTART:-0}" == "1" ]]; then
  if [[ ! -x /usr/local/bin/OctaneServer && -n "${R2_OCTANE_TAR:-}" ]] && command -v rclone >/dev/null 2>&1; then
    echo "[wave-entrypoint] Pulling Octane Prime bundle from ${R2_OCTANE_TAR}..."
    mkdir -p /opt/octane
    rclone copyto "${R2_OCTANE_TAR}" /tmp/octane_bundle.tar.zst --transfers 4
    tar --zstd -xf /tmp/octane_bundle.tar.zst -C /opt/octane
    rm -f /tmp/octane_bundle.tar.zst
  fi
  if command -v OctaneServer >/dev/null 2>&1; then
    echo "[wave-entrypoint] Starting headless OctaneServer via Xvfb..."
    xvfb-run -a OctaneServer >/var/log/octaneserver.log 2>&1 &
    sleep 3
  fi
fi

if [[ $# -gt 0 ]]; then
  exec "$@"
else
  exec /bin/bash
fi
