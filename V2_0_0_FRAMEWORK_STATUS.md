# v2.0.0 verification framework status

Basis: PRD v2 manuscript and its statement-to-declaration table.

This file distinguishes prepared infrastructure from executed verification.
No v2.0.0 pass claim is made until `scripts/strict_verify.sh` succeeds in a
clean clone after the manuscript freeze.

## Latest local Lean checks (2026-12-19)

The current development tree builds with Lean 4.36.0 (7,969 Lake jobs). The
130 local Lean modules are all declared as default-target roots, and the frozen
PRD v2 interface check passes with 187 numbered statements, 117 mapped
statements, and 223 distinct Lean declarations. The generated lookup audit
elaborates all 223 declarations. A fresh `#print axioms` audit reports all 223
declarations and finds no dependency outside `propext`, `Classical.choice`,
and `Quot.sound`. The placeholder policy also passes: only the seven explicit
Comparator challenge holes remain.

These checks establish local elaboration and the stated axiom-policy result;
they do not establish that the seven Challenge statements have passed
Comparator or that the full project has passed an independent kernel. On this
Windows host, `lake check --paranoid --json` stops because `bwrap` requires
Linux namespaces. The current WSL command also reports that WSL is not
installed. A fresh nanoda pilot on `PaperVerifier.TorusModel.CellFormula`
checked 223,538 declarations with zero typechecker errors; its exporter, nanoda,
and export hashes are recorded in the ignored local file
`verification-output/v2.0.0/nanoda-current-cellformula.json`. The full nanoda
replay over all 122 root imports (covering 129 source modules) remains pending.
The current Lean tree proves `TorusModel.twistOne_prod` and
`TorusModel.twistN_prod` in `LinkBlocking.lean`. For a finite ordered path in a
group, inserting a central factor at any valid link position multiplies the
ordered product by that factor; repeating the insertion multiplies it by the
corresponding power. The updated module and full project build pass, and
`#print axioms` reports only `propext` for both product lemmas. A fresh nanoda
run checked the updated module's 327,627-declaration transitive environment
with zero typechecker errors; one diagnostic was emitted because nanoda could
not print an axiom summary. This is a finite algebraic result: it does not prove
the Haar-integral or partition-function identity in the Yang--Mills statement.
The verifier now detects the local Lean 4.36 exporter; the nanoda executable must be supplied through
`NANODA_TOOLS_DIR` or `NANODA_BINARY`. A clean Linux clone, Comparator, and the
full independent-kernel replay remain required before claiming strict
verification.

An earlier local full build with Lean 4.36.0 and the regenerated Mathlib manifest completed in 7,951 Lake jobs; it is superseded by the 7,969-job build above. Build evidence does not replace the clean-clone strict verification, independent-kernel replay, or final manuscript-freeze evidence.

A local #print axioms pass covered all 223 declarations on the regenerated interface: all reports were present, none were missing, and every dependency was within the permitted set (propext, Classical.choice, Quot.sound). This remains local audit evidence, not a clean-clone strict-verification record.

The current PRD v2 interface contains 187 numbered statements: 117 are linked to 223 distinct Lean declarations, 63 have no direct Lean counterpart, and seven are explicitly open hypotheses. Lean 4.36.0 nanoda pilots independently checked the complete transitive environments imported by `PaperVerifier.TorusModel.CellFormula` (223,538 declarations) and `PaperVerifier.TorusModel.StrongSector` (314,797 declarations), each with zero typechecker errors. Each run emitted one nanoda pretty-printer diagnostic (`Unable to print axioms`); these module pilots do not constitute an independent full-project pass. The current root file has 123 direct imports. The nanoda inventory must be regenerated from that root after the manuscript and formal source are frozen.

Four additional v2 modules now compile locally with Lean 4.36.0:
`D4CoexactAxis`, `PeriodicTransverseRank`, `GravityTracefreeEinstein`, and
`ConditionalContinuumCore`. They respectively formalise a scalar consequence
of the certified D4 axis block, rank-nullity arithmetic from the stated
Fourier block census, the pointwise algebraic trace-free-to-Einstein
rearrangement, and the conjunction of the existing Prokhorov/RP and Ward-tail
implications. These are deliberately narrower than the complete paper claims.
They are included in the regenerated frozen interface, which now reports
187 statements, 117 mapped statements, and 223 distinct declarations.
The root `PaperVerifier` target also builds successfully with all 122 imports
(7,969 jobs in the latest local build). The nine new declarations use only the
permitted dependencies `propext`, `Classical.choice`, and `Quot.sound`; the
local details are recorded in `verification/V2_EXPANSION_AXIOM_REPORT.md`.

| Requirement | Framework status | Final evidence required |
|---|---|---|
| Lean 4.36.0 and Mathlib migration | Toolchain and exact Mathlib tag commit pinned | Regenerated manifest and clean full build |
| Major-theorem axiom audit | Policy, complete mapping generator and `#print axioms` audit generated | Axiom JSON with no missing or forbidden dependency |
| Independent nanoda replay | Required for the seven-statement Comparator and full default-target `lake check --paranoid` | Successful full-project nanoda kernel report, complete module inventory and tool hash |
| `Challenge.lean` | Seven Mathlib-only finite/algebraic statements prepared | Comparator statement equality |
| Comparator | Configuration and proof-bearing `Solution.lean` prepared | Successful Comparator JSON report |
| Strict verification mode | Fail-closed driver prepared | All gates PASS; no SKIP result |
| Paper--Lean correspondence | The [statement table](report/STATEMENT_DECLARATION_TABLE.md) gives each paper label, corresponding Lean declarations and the scope of the correspondence. The [manuscript interface](verification/prd-v2-interface.json) records the counts for the same source. | Regeneration after final manuscript freeze, successful `#check` audit, and review of each declaration against the full paper statement |
| GitHub Actions | Clean, uncached Linux workflow prepared | Successful push/PR workflow on the frozen commit |
| con-leche and lean4lean | Required for Comparator and full default-target `lake check --paranoid` | Successful full-project reports for con-leche, con-ron and lean4lean |

The preserved v1.1.0 crosswalk also has a derived, deterministic visual index
under `visualization/v1.1.0/`.  It is documentation of the earlier release and
is not counted as v2.0.0 verification evidence.

## Freeze procedure

The interface check was rerun on 2026-12-19 against the currently frozen PRD v2
surface; all four narrow modules are present in the generated lookup and axiom
audits. This does not freeze a later manuscript revision or constitute a
release pass. The Comparator requires Linux user namespaces (`bwrap`) and
cannot run in the present Windows environment; this is an environment
limitation, not a proof result.
The public-tree hygiene scan currently passes for 564 manifest candidates.
The earlier WSL check is superseded by the 2026-12-19 check above.
The release-scope check is not yet green: it identifies historical v1.1.0
records, internal review notes, visualisation assets, and the untracked
`MultiTorusCorrelation_tmp.lean` as outside the v2.0.0 public payload.  These
items are preserved locally until the final archive selection; they must be
excluded or moved to a non-public historical location before release.
The current exclusion list contains 53 paths and is saved in
`verification-output/v2.0.0/release-scope-exclusions-2026-12-06.txt`.
An isolated public staging tree was created without deleting the development
tree: `../torus-node-lean4-v2.0.0-public-staging/`.  It contains 541 selected
files (about 1.9 MiB), excludes the 53 paths above, and passes public-tree
hygiene.  Its only release-scope failures are the deliberately unfrozen
`README.md` and `MANUSCRIPT_INTERFACE.md` markers.
The staging tree is now an empty-history Git repository on branch `main`; no
commit, author identity, tag, or remote has been created.
The 541 selected files are now staged in that repository's index, but remain
uncommitted pending the final manuscript freeze and author email.
The finite-source certificate, periodic $D_4$ all-volume bound, and numerical
continuum Ward check have been rerun successfully.  Their PASS results remain
finite or conditional evidence: the Ward certificate itself reports that it
does not establish global completion, and neither run proves the physical
source-to-continuum hypotheses.
The complete local results are recorded in the ignored file
`verification-output/v2.0.0/local-checks-2026-12-06.json` for later comparison
with the clean Linux release record.  The placeholder scan also passes: there
are no `sorry`, `admit`, or project-local axiom declarations outside the seven
intentional Comparator challenge holes.
The Lean build, placeholder scan, paper lookup check and permitted-axiom audit
pass locally. A Lean 4.36 exporter and nanoda pilot are configured on this
Windows tree, but the full 122-import nanoda replay has not yet completed.
Comparator, `lake check --paranoid`, con-leche, con-ron and lean4lean still
require the prepared Linux environment because Comparator relies on `bwrap`
and Linux namespaces. These local results are therefore not a strict-verification pass.
The strict driver now removes any stale `COMPLETE` marker before starting, so
a failed rerun cannot be mistaken for a successful verification.
An attempted local strict run stopped before the first gate because the Git
Bash environment exposes neither `python` nor `python3`; importantly, the
`COMPLETE` marker remained absent.  The strict run therefore remains
unexecuted, rather than being reported as a failure of the formalisation.

Bash with the local Python and Lean paths supplied was also tested.  The strict
driver passed the pinned-manifest, framework-consistency and public-hygiene
gates, then stopped at the declared release-scope gate; `COMPLETE` remained
absent.  This confirms the fail-closed behavior at the first real release
blocker.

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
   `verification-records/v2.0.0/`, and regenerates `SHA256SUMS.txt`.
7. Review and commit only the new verification records and checksum manifest;
   do not alter the Lean source between the verified commit and this evidence
   commit.
8. Push the evidence commit and require the branch workflow to pass.  Create
   the `v2.0.0` tag only from that commit; the tag triggers the same clean
   strict workflow and retains its verification artifact for 90 days.
9. Create the GitHub release from the accepted tag, allow the connected Zenodo
   record to archive it, and preserve the tag, workflow run, tool hashes,
   repository archive SHA-256 and Zenodo identifiers with the release notes.


## Additional finite blocking result (2026-12-19)

The Lean module now includes `TorusModel.linkBlock_event_probability`: for measurable source-to-link and blocking maps, the probability of a measurable blocked-link event equals the source measure of its preimage. The statement uses the existing push-forward law and measurable-map hypotheses; it does not assert invariance under a central twist or identify a physical Wilson action. Its axiom report is `propext`, `Classical.choice`, and `Quot.sound`, all permitted by the project policy.

After this addition, the full `lake build` succeeds with 7,967 jobs; the frozen interface, paper--Lean crosswalk, framework-consistency, and placeholder checks pass. Nanoda checked the current LinkBlocking transitive environment: 327,627 declarations, zero typechecker errors, and one axiom-printer diagnostic. This is a single-module result, not a full-project replay.
## Statement XII.5 mapping review (2026-12-19)

The repository contains TorusModel.FiniteCompletion.pushforward_comp and TorusModel.FiniteCompletion.invariant_function_constant, which cover the abstract push-forward semigroup law and the transitive-action invariant-selector implication. The generated statement table still lists prop:semigroup-selector as unmapped. These declarations are candidate supporting results, not a verified full correspondence to the paper proposition; the paper-side theorem annotation and exact assumptions must be reconciled before changing the frozen crosswalk.
## Gibbs normalization theorem and refreshed interface check (2026-12-19)

The bounded-action Gibbs normalization theorem `TorusModel.Gibbs.partition_pos_ne_top_of_bounded_action` is covered by the 7,967-job local build recorded above. Its proof assumes a globally bounded real action and a reference measure with finite positive total mass; it proves that the Boltzmann partition function is finite and nonzero. A direct `#print axioms` run is saved in `verification-output/v2.0.0/axioms-general-gibbs.txt`; the reported dependencies are `propext`, `Classical.choice`, and `Quot.sound`.

The current PRD interface snapshot now agrees with its statement table: 187 statements, 117 with Lean declarations, 223 distinct declarations, with classification counts 8 exact, 39 finite or conditional core, 70 supporting lemmas or cited results, 63 without a Lean counterpart, and 7 open hypotheses. `scripts/check_frozen_interface.py` passes. The nanoda pilot predates the Gibbs theorem, so the new theorem has not yet received an independent-kernel replay. The full clean-clone strict verification remains outstanding.

## Blocked Gibbs-law corollary (2026-12-19)

Added `TorusModel.Gibbs.blocked_measure_isProbability_of_bounded_action` to `GeneralGibbsMeasure.lean`. It combines the bounded-action partition estimate with the existing measurable push-forward construction: if the action is measurable and globally bounded, the reference measure has finite positive total mass, and the blocking map is measurable, then the blocked Gibbs law is a probability measure. The target module rebuilt successfully (`lake build PaperVerifier.TorusModel.GeneralGibbsMeasure`, 4,205 jobs). This remains conditional finite-volume mathematics; it does not prove that the physical Poisson source has finite total mass or a uniformly bounded action.

## Closed-walk finite tail bounds (2026-12-20)

Added `PaperVerifier.TorusModel.ClosedWalkTail` to the Lean library and default-target roots. It proves two finite numerical estimates for `0 ≤ r < 1`: a geometric tail bound and its logarithm-weighted form, `Σ_{k<M} r^(N+1+k)/(N+1+k) ≤ r^(N+1)/((N+1)(1-r))`. The latter is the finite-cutoff bound used in the closed-walk truncation estimate; it does not prove the random-operator spectral-radius premise, the infinite-volume Gibbs construction, or a continuum limit. Both declarations were checked by `#print axioms` and depend only on `propext`, `Classical.choice`, and `Quot.sound`; output is in `verification-output/v2.0.0/axioms-closedwalk-tail.txt`.

After adding this module, `lake build` succeeds with 7,969 jobs, module coverage passes for all 130 Lean modules, public-tree hygiene passes for 565 manifest candidates, and the PRD interface check passes with 187 statements / 117 mapped / 223 declarations. The new module is not part of the paper statement crosswalk. It has not yet been checked by nanoda. The clean-clone strict verification remains outstanding.
## Refreshed local verification after the closed-walk additions (2026-12-20)

The regenerated 223-declaration `AxiomAudit.lean` was executed and checked: all 223 reports are present, no forbidden axiom appears, and `check_axiom_report.py` passes. The statement-map snapshot check passes. `check_module_coverage.py` confirms 130 Lean modules in the default-target roots; `check_framework_consistency.py` passes; placeholder inspection finds only the seven declared Comparator challenge holes; public-tree hygiene passes for 565 manifest candidates. The full Lean build passes with 7,969 jobs. These are local checks on the development tree. Nanoda has not yet replayed the new closed-walk module, and the clean Linux strict-verification run is still outstanding.
