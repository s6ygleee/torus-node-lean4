# Torus-Node v2.0.0 verification framework

This directory defines the verification gates for the PRD v2 formalisation.
The framework is prepared before the manuscript is frozen; generated records
and pass/fail claims are produced only after the final PRD v2 statement table
has been synchronised.

`scripts/freeze_prd_v2_interface.py` reads the final paper from an explicitly
provided external directory.  It records no local absolute path.  Instead it
stores the theorem-surface hash, relative source names, source hashes, and the
generated statement crosswalk.  It also checks that the counts stated in the
verification supplement agree with the actual theorem environments and that
all appendix-table rows have the same labels and declaration keys as the
source-derived correspondence.
For each numbered claim, the interface gives the adjacent proof lines and hash, explicit dependency labels, cross-references and citations in its statement and proof. Definitions, open hypotheses and numerical entries can be consulted at their own source locations. The aggregate index separately identifies physical results assembled across several statements. [Axioms, remarks and additional proofs](../report/AXIOMS_AND_REMARKS.md) gives these passages their own entries.
The later strict run uses `scripts/check_frozen_interface.py`, which requires
the crosswalk, counts, classifications, relative source list and hashes to
remain internally consistent even though the manuscript itself is distributed
separately.

The trusted statement surface is `lean/Challenge.lean`.  Its seven deliberate
proof holes are filled by declarations in `lean/Solution.lean` and compared by
Lean 4.36 Comparator.  The complete paper mapping remains broader than those
seven advertised statements: `scripts/sync_paper_lean_map.py` reads
`report/STATEMENT_DECLARATION_TABLE.md`, writes the tracked TSV/JSON snapshot,
and generates Lean files containing `#check` and `#print axioms` commands for
every mapped declaration.

`Challenge.lean` is built explicitly for Comparator and is excluded from the
default Lake targets because its proof holes are intentional. The default
targets contain `PaperVerifierTorus` and `Solution`. The module-coverage check
requires every local `PaperVerifier` module to be a root of the first target
and records a SHA-256 digest for each source file. `lake check --paranoid` then
replays the complete default-target export through the bundled kernels.

`framework-requirements.json` enumerates the nine requested v2.0.0 gates and
their prepared files.  It explicitly carries `pass_claim: false`; only the
post-freeze evidence described for each row can support a completed-verification
claim.

Strict verification is fail-closed.  It requires:

1. the pinned Lean 4.36.0 and Mathlib revisions;
2. full coverage of local modules by the default Lake target;
3. a clean Lake build and full default-target independent-kernel replay;
4. no placeholder outside `Challenge.lean`;
5. complete paper-to-Lean lookup checks;
6. the permitted-axiom policy;
7. Comparator equality for seven challenge statements;
8. Lean paranoid, nanoda, con-leche, con-ron and lean4lean acceptance;
9. recorded tool versions, logs, manifest and SHA-256 values.

The strict command uses Lean 4.36 `--paranoid` mode in both Comparator and
`lake check`. The tool record resolves each bundled executable from the
toolchain, records its SHA-256 value, and fails if any required checker identity
is missing. The full-project JSON report and module inventory are retained
with the seven-statement Comparator report.

Run `scripts/strict_verify.sh` only after the PRD v2 source freeze.  Until that
run succeeds, v2.0.0 is a development framework and must not be described as a
completed independent re-verification.

Before Lean elaboration, `scripts/check_framework_consistency.py` checks that
the challenge, solution, Comparator configuration, axiom policy, paper map and
CI entry point describe the same verification surface.
`scripts/check_public_tree.py` rejects private development traces, private
absolute paths, forbidden raster metadata chunks and nonstandard PNG chunks
from the tracked public tree.

After a successful clean run, `scripts/finalize_v120_records.py` validates the
PASS-only summary and required evidence, records the exact verified source
commit, copies the immutable files to `verification-records/v2.0.0/`, and
regenerates the repository SHA-256 manifest.  The evidence-preservation commit
must not modify the verified Lean source.

The GitHub Actions workflow also runs on version tags.  Consequently the
evidence commit is checked again before a GitHub release is used to create the
archival deposit.  The workflow has read-only repository permission and
retains the strict-verification output as a separate artifact.
The action implementations are pinned by commit rather than a moving tag;
their reviewed tag-to-commit correspondence is recorded in
`verification/supply-chain.json`.  The strict run also records the runner OS,
kernel, Python, Git and bubblewrap versions alongside the Lean toolchain.
