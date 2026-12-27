#!/usr/bin/env bash
# Push aset siap tayang ke repo publik korokids-assets.
# Jalankan sendiri di terminal bila kredensial GitHub belum punya izin Contents: Read and write untuk agent.
set -euo pipefail
cd "$(dirname "$0")"
git add .
if ! git diff --cached --quiet; then
  git commit -m "Update publish-ready assets and manifest"
fi
git push -u https://github.com/jumblengholic22/korokids-assets.git main
