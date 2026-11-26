# v1.2.0 verification framework status

Basis: PRD v2 manuscript and its statement-to-declaration table.

This file distinguishes prepared infrastructure from executed verification.
No v1.2.0 pass claim is made until `scripts/strict_verify.sh` succeeds in a
clean clone after the manuscript freeze.

| Requirement | Framework status | Final evidence required |
|---|---|---|
| Lean 4.36.0 and Mathlib migration | Toolchain and exact Mathlib tag commit pinned | Regenerated manifest and clean full build |
| Major-theorem axiom audit | Policy, complete mapping generator and `#print axioms` audit generated | Axiom JSON with no missing or forbidden dependency |
| Independent nanoda replay | Required by Comparator paranoid mode | Successful nanoda kernel report and tool hash |
| `Challenge.lean` | Seven Mathlib-only finite/algebraic statements prepared | Comparator statement equality |
| Comparator | Configuration and proof-bearing `Solution.lean` prepared | Successful Comparator JSON report |
| Strict verification mode | Fail-closed driver prepared | All gates PASS; no SKIP result |
| Paper--Lean correspondence | 126 PRD v2 rows and 150 distinct declaration references captured from the present table | Regeneration after final manuscript freeze and successful `#check` audit |
| GitHub Actions | Clean, uncached Linux workflow prepared | Successful push/PR workflow on the frozen commit |
| con-leche and lean4lean | Required through Lean 4.36 `--paranoid` mode | Successful reports for con-leche, con-ron and lean4lean |

The preserved v1.1.0 crosswalk also has a derived, deterministic visual index
under `visualization/v1.1.0/`.  It is documentation of the earlier release and
is not counted as v1.2.0 verification evidence.

## Freeze procedure

1. Finish the PRD v2 manuscript and update
   `report/STATEMENT_DECLARATION_TABLE.md` from its final supplement.
2. Run `scripts/prepare_v120_freeze.sh` to regenerate the mapping snapshots,
   Lake manifest and repository SHA-256 manifest.
3. Commit those deterministic inputs.
4. Use a clean Linux clone with no `.lake` directory.
5. Run `scripts/strict_verify.sh` or the GitHub Actions workflow.
6. Preserve `verification-output/v1.2.0/`, the final commit SHA, tool hashes
   and archive SHA-256 with the release.
