#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ "$(cat lean-toolchain)" != "leanprover/lean4:v4.36.0" ]; then
  echo "unexpected Lean toolchain" >&2
  exit 1
fi

python3 scripts/sync_paper_lean_map.py
lake update
python3 scripts/make_release_manifest.py

echo "Freeze preparation complete. Commit the regenerated mapping snapshots,"
echo "lake-manifest.json and SHA256SUMS.txt, then run scripts/strict_verify.sh"
echo "in a clean clone."
