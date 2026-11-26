#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/verification-output/v1.2.0/tool-versions.txt}"
mkdir -p "$(dirname "$OUT")"
SYSROOT="$(lean --print-prefix)"

resolve_binary() {
  local candidate
  for candidate in "$@"; do
    if command -v "$candidate" >/dev/null 2>&1; then
      command -v "$candidate"
      return 0
    fi
    if [ -x "$SYSROOT/bin/$candidate" ]; then
      printf '%s\n' "$SYSROOT/bin/$candidate"
      return 0
    fi
  done
  return 1
}

record_checker() {
  local key="$1"
  shift
  local path
  if path="$(resolve_binary "$@")"; then
    printf '%s_path=%s\n' "$key" "$path"
    printf '%s_sha256=%s\n' "$key" "$(sha256sum "$path" | awk '{print $1}')"
    local version
    version="$("$path" --version 2>&1 | head -n 1 || true)"
    printf '%s_version=%s\n' "$key" "${version:-UNREPORTED}"
    printf '%s_bundle=%s\n' "$key" 'leanprover/lean4:v4.36.0'
  else
    printf '%s_path=MISSING\n' "$key"
    printf '%s_sha256=MISSING\n' "$key"
    printf '%s_version=MISSING\n' "$key"
    printf '%s_bundle=MISSING\n' "$key"
  fi
}

{
  printf 'recorded_utc='
  date -u +%Y-%m-%dT%H:%M:%SZ
  printf 'git_commit='
  git -C "$ROOT" rev-parse HEAD
  printf 'os_release='
  if [ -f /etc/os-release ]; then
    tr '\n' ';' < /etc/os-release
    printf '\n'
  else
    printf 'UNREPORTED\n'
  fi
  uname -a | sed 's/^/kernel=/'
  python3 --version 2>&1 | sed 's/^/python_version=/'
  git --version | sed 's/^/git_version=/'
  bwrap --version 2>&1 | head -n 1 | sed 's/^/bubblewrap_version=/'
  printf 'lean_toolchain='
  cat "$ROOT/lean-toolchain"
  printf 'lean_sysroot=%s\n' "$SYSROOT"
  lean --version | head -n 1 | sed 's/^/lean_version=/'
  lake --version | sed 's/^/lake_version=/'
  lean_path="$(readlink -f "$(command -v lean)" || command -v lean)"
  lake_path="$(readlink -f "$(command -v lake)" || command -v lake)"
  printf 'lean_path=%s\n' "$lean_path"
  printf 'lake_path=%s\n' "$lake_path"
  printf 'lean_sha256=%s\n' "$(sha256sum "$lean_path" | awk '{print $1}')"
  printf 'lake_sha256=%s\n' "$(sha256sum "$lake_path" | awk '{print $1}')"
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
  record_checker lean_paranoid leanchecker-paranoid leanchecker
  record_checker nanoda nanoda nanoda_bin
  record_checker con_leche con-leche
  record_checker con_ron con-ron
  record_checker lean4lean lean4lean
} > "$OUT"
