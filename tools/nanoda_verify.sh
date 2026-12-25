#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SHARED_TOOLS="${NANODA_TOOLS_DIR:-$ROOT/tools}"
if [ -n "${NANODA_EXPORTER:-}" ]; then
  EXPORTER="$NANODA_EXPORTER"
elif [ -x "$ROOT/tools/_lean4export-v436/.lake/build/bin/lean4export.exe" ]; then
  EXPORTER="$ROOT/tools/_lean4export-v436/.lake/build/bin/lean4export.exe"
else
  EXPORTER="$SHARED_TOOLS/_lean4export/.lake/build/bin/lean4export.exe"
fi
if [ -n "${NANODA_BINARY:-}" ]; then
  NANODA="$NANODA_BINARY"
elif [ -x "$SHARED_TOOLS/nanoda_bin.exe" ]; then
  NANODA="$SHARED_TOOLS/nanoda_bin.exe"
elif [ -x "$SHARED_TOOLS/_nanoda/target/release/nanoda_bin.exe" ]; then
  NANODA="$SHARED_TOOLS/_nanoda/target/release/nanoda_bin.exe"
else
  echo "nanoda binary is not configured; set NANODA_BINARY or NANODA_TOOLS_DIR" >&2
  exit 2
fi
if [ -n "${NANODA_MODULES:-}" ]; then
  MODULES="$NANODA_MODULES"
else
  # The top-level project module is the authoritative inventory. Export its
  # directly imported modules in bounded batches; nanoda checks each module
  # together with every transitive dependency while avoiding one huge union.
  MODULES="$(sed -n 's/^import //p' "$ROOT"/lean/PaperVerifier.lean | sort -u)"
fi
TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT
BATCH_SIZE="${NANODA_BATCH_SIZE:-4}"

[ -f "$EXPORTER" ] || { echo "lean4export binary is missing" >&2; exit 2; }
[ -f "$NANODA" ] || { echo "nanoda binary is missing" >&2; exit 2; }
EXPECTED_EXPORTER_SHA="${NANODA_EXPORTER_SHA:-33d3aeb3e6eeed222d6c44c4a22c2d63f3f38c199b37b81051513d2ed07b094e}"
EXPECTED_NANODA_SHA="ccafeaf5f200223b66024438dbaba5bc0cc3b98f33f25a62b4b435e82d231a1a"
ACTUAL_EXPORTER_SHA="$(sha256sum "$EXPORTER" | awk '{print $1}')"
ACTUAL_NANODA_SHA="$(sha256sum "$NANODA" | awk '{print $1}')"
[ "$ACTUAL_EXPORTER_SHA" = "$EXPECTED_EXPORTER_SHA" ] || {
  echo "lean4export binary hash mismatch" >&2; exit 2;
}
[ "$ACTUAL_NANODA_SHA" = "$EXPECTED_NANODA_SHA" ] || {
  echo "nanoda binary hash mismatch" >&2; exit 2;
}
echo "lean4export_binary_sha256=$ACTUAL_EXPORTER_SHA"
echo "nanoda_binary_sha256=$ACTUAL_NANODA_SHA"

cd "$ROOT"
if [ "${NANODA_SKIP_BUILD:-0}" != "1" ]; then
  lake build -K jobs=1
fi

# Export and check bounded batches.  A combined audit-root export was
# previously large enough to exhaust memory on the Windows host even though
# the Lean build itself succeeded.  Four direct modules keep the dependency
# union below the observed Windows memory threshold while still amortizing
# the Mathlib export.
MODULE_ARRAY=()
while IFS= read -r module; do
  [ -n "$module" ] && MODULE_ARRAY+=("$module")
done < <(printf '%s\n' $MODULES)
for ((start = 0, batch_no = 1; start < ${#MODULE_ARRAY[@]}; start += BATCH_SIZE, batch_no += 1)); do
  batch=("${MODULE_ARRAY[@]:start:BATCH_SIZE}")
  label="$(printf 'batch_%03d' "$batch_no")"
  EXPORT="$TMP_ROOT/${label}.ndjson"
  CONFIG="$TMP_ROOT/${label}.json"
  lake env "$EXPORTER" "${batch[@]}" > "$EXPORT"
  EXPORT_WIN="$(cygpath -m "$EXPORT")"
  cat > "$CONFIG" <<JSON
{
  "export_file_path": "$EXPORT_WIN",
  "use_stdin": false,
  "permitted_axioms": [
    "propext",
    "Classical.choice",
    "Quot.sound",
    "Lean.trustCompiler",
    "Lean.ofReduceNat"
  ],
  "unpermitted_axiom_hard_error": false,
  "unsafe_permit_all_axioms": false,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": [],
  "pp_to_stdout": false,
  "print_success_message": true
}
JSON

  echo "batch=$label"
  echo "modules=${batch[*]}"
  echo "export_sha256=$(sha256sum "$EXPORT" | awk '{print $1}')"
  echo "nanoda_sha256=$(sha256sum "$NANODA" | awk '{print $1}')"
  "$NANODA" "$(cygpath -m "$CONFIG")"
done
