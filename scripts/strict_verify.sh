#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/verification-output/v2.0.0"
mkdir -p "$OUT"
# A failed rerun must not leave a stale success marker from an earlier run.
rm -f "$OUT/COMPLETE" "$OUT/verification.tsv"
: > "$OUT/verification.tsv"

record() { printf '%s\t%s\n' "$1" "$2" | tee -a "$OUT/verification.tsv"; }
die() { record FAIL "$1"; exit 1; }

cd "$ROOT"

[ "$(cat lean-toolchain)" = "leanprover/lean4:v4.36.0" ] || die "Lean toolchain is not v4.36.0"
grep -q 'version = "1.2.0"' lakefile.toml || die "Lake package version is not 1.2.0"
grep -q 'rev = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"' lakefile.toml ||
  die "Mathlib v4.36.0 revision is not pinned"
[ -f lake-manifest.json ] || die "lake-manifest.json is missing"
python3 - <<'PY' || exit 1
import json
p = json.load(open('lake-manifest.json', encoding='utf-8'))
want = 'fc4f59e577feb1a4956671bc04ac18aaaf8cd842'
got = next((x.get('rev') for x in p.get('packages', []) if x.get('name') == 'mathlib'), None)
if got != want:
    raise SystemExit(f'mathlib manifest mismatch: expected {want}, got {got}')
PY
record PASS "Pinned Lean 4.36.0 and Mathlib v4.36.0 manifest"

python3 scripts/check_framework_consistency.py > "$OUT/framework-consistency.json" ||
  die "Verification-framework consistency"
record PASS "Verification-framework consistency"

python3 scripts/check_public_tree.py > "$OUT/public-tree-hygiene.log" ||
  die "Public-tree hygiene"
record PASS "Public-tree hygiene"

python3 scripts/check_release_scope.py > "$OUT/release-scope.log" ||
  die "Declared release-file scope"
record PASS "Declared release-file scope"

if [ -e .lake ]; then
  die "Strict verification requires a clean checkout without a pre-existing .lake directory"
fi

python3 scripts/check_module_coverage.py > "$OUT/project-module-inventory.json" ||
  die "Default-target module coverage"
record PASS "All local Lean modules are default-target roots"

python3 scripts/sync_paper_lean_map.py --check || die "PRD v2 paper-Lean snapshot is stale"
python3 scripts/sync_paper_lean_map.py > "$OUT/mapping-generation.log"
record PASS "PRD v2 statement mapping snapshot"

python3 scripts/check_frozen_interface.py > "$OUT/prd-v2-interface.json" ||
  die "Frozen PRD v2 theorem surface"
record PASS "Frozen PRD v2 theorem surface"

bash scripts/record_tool_versions.sh "$OUT/tool-versions.txt"
python3 scripts/check_tool_versions.py "$OUT/tool-versions.txt" ||
  die "Tool identity and checker hashes"
record PASS "Tool identity and checker hashes"

lake comparator --config comparator.json --paranoid --json \
  > "$OUT/comparator.json" 2> "$OUT/comparator.stderr.log" ||
  die "Comparator or an independent kernel rejected the solution"
python3 scripts/check_comparator_report.py "$OUT/comparator.json" \
  > "$OUT/comparator-summary.log" ||
  die "Required independent-kernel coverage"
record PASS "Comparator statement equality and all independent kernels"

lake build -K jobs=1 > "$OUT/lake-build.log" 2>&1 || die "Full Lake build"
record PASS "Full Lake build"

lake check --paranoid --json \
  > "$OUT/full-project-check.json" 2> "$OUT/full-project-check.stderr.log" ||
  die "Full-project independent-kernel replay"
python3 scripts/check_project_report.py "$OUT/full-project-check.json" \
  > "$OUT/full-project-check-summary.log" ||
  die "Required full-project kernel coverage"
record PASS "Full-project default-target replay by all independent kernels"

bash scripts/check_placeholders.sh > "$OUT/placeholders.log" 2>&1 || die "Placeholder policy"
record PASS "Placeholder policy"

lake env lean verification/generated/PaperLeanCrosswalk.lean \
  > "$OUT/paper-lean-crosswalk.log" 2>&1 || die "Paper-Lean declaration lookup"
record PASS "Paper-Lean declaration lookup"

lake env lean verification/generated/AxiomAudit.lean \
  > "$OUT/axioms.raw.log" 2>&1 || die "Axiom audit elaboration"
python3 scripts/check_axiom_report.py "$OUT/axioms.raw.log" \
  --output "$OUT/axioms.json" || die "Permitted-axiom policy"
record PASS "Permitted-axiom policy"

python3 scripts/make_release_manifest.py --check > "$OUT/release-manifest.log" 2>&1 ||
  die "Release SHA-256 manifest"
record PASS "Release SHA-256 manifest"

printf 'v2.0.0 strict verification completed successfully\n' > "$OUT/COMPLETE"
record PASS "v2.0.0 strict verification"
