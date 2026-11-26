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
2. Run `scripts/prepare_v120_freeze.sh /path/to/prd_submission`.  It follows
   the paper's TeX input graph, verifies the supplement's statement counts,
   freezes the theorem surface without recording a local absolute path, and
   regenerates the mapping snapshots, Lake manifest and repository SHA-256
   manifest.
3. Commit those deterministic inputs.
4. Use a clean Linux clone with no `.lake` directory.
5. Run `scripts/strict_verify.sh` or the GitHub Actions workflow.
6. Run `scripts/finalize_v120_records.py` in that clean tree.  It validates the
   successful run, records the verified source commit, copies the evidence to
   `verification-records/v1.2.0/`, and regenerates `SHA256SUMS.txt`.
7. Review and commit only the new verification records and checksum manifest;
   do not alter the Lean source between the verified commit and this evidence
   commit.
8. Push the evidence commit and require the branch workflow to pass.  Create
   the `v1.2.0` tag only from that commit; the tag triggers the same clean
   strict workflow and retains its verification artifact for 90 days.
9. Create the GitHub release from the accepted tag, allow the connected Zenodo
   record to archive it, and preserve the tag, workflow run, tool hashes,
   repository archive SHA-256 and Zenodo identifiers with the release notes.
