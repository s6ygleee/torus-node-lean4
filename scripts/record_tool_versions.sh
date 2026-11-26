#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/verification-output/v1.2.0/tool-versions.txt}"
mkdir -p "$(dirname "$OUT")"

{
  printf 'recorded_utc='
  date -u +%Y-%m-%dT%H:%M:%SZ
  printf 'git_commit='
  git -C "$ROOT" rev-parse HEAD
  printf 'lean_toolchain='
  cat "$ROOT/lean-toolchain"
  lean --version | head -n 1
  lake --version
  printf 'mathlib_requested_revision='
  python3 - "$ROOT/lakefile.toml" <<'PY'
import re, sys
text = open(sys.argv[1], encoding='utf-8').read()
m = re.search(r'\[\[require\]\]\s*name\s*=\s*"mathlib".*?rev\s*=\s*"([^"]+)"', text, re.S)
print(m.group(1) if m else 'MISSING')
PY
  printf 'mathlib_manifest_revision='
  python3 - "$ROOT/lake-manifest.json" <<'PY'
import json, sys
p = json.load(open(sys.argv[1], encoding='utf-8'))
for package in p.get('packages', []):
    if package.get('name') == 'mathlib':
        print(package.get('rev', 'MISSING'))
        break
else:
    print('MISSING')
PY
  for tool in leanchecker-paranoid nanoda_bin con-leche con-ron lean4lean; do
    if command -v "$tool" >/dev/null 2>&1; then
      printf '%s_path=%s\n' "$tool" "$(command -v "$tool")"
      printf '%s_sha256=%s\n' "$tool" "$(sha256sum "$(command -v "$tool")" | awk '{print $1}')"
      "$tool" --version 2>&1 | head -n 1 | sed "s/^/${tool}_version=/" || true
    else
      printf '%s_path=MISSING\n' "$tool"
    fi
  done
} > "$OUT"
