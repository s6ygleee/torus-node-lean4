# Torus-node Lean 4 verification and reproducibility archive

> **v2.0.0 development branch.** This tree is being prepared against the PRD
> v2 statement map on Lean 4.36.0. The framework is present, but the clean
> build, Comparator run and independent-kernel records are intentionally
> deferred until the manuscript is frozen. The latest completed public
> release remains v1.1.0.

This repository contains the Lean 4 formalisation and the numerical material
needed to reproduce the finite calculations associated with the torus-node
model. The English manuscript is distributed separately as an arXiv source
package.

Project website — Torus-Node: [https://www.levakuda.com/torus-node/](https://www.levakuda.com/torus-node/)

## Check it in your browser

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/s6ygleee/torus-node-lean4?ref=release/v2.0.0-lean436)

The container installs the pinned Lean toolchain and downloads the Mathlib cache. Then run
`./verify_all.sh` and report the result, pass or fail, through
[starter task #48](https://github.com/s6ygleee/torus-node/issues/48). How to contribute: [CONTRIBUTING.md](CONTRIBUTING.md).

## Contents

- `lean/`: the Lean 4 source tree;
- `numerics/scripts_and_inputs/`: retained calculation programs and declared
  inputs;
- `numerics/outputs_and_logs/`: fixed outputs used for comparison;
- `supplement/reproducibility/`: lock files, interval fixtures, and runners;
- `supplement/reproducibility/diagnostics/`: descriptive finite checks and
  stored results, indexed by mathematical subject;
- `certificates/`: one directory per certificate named in the paper, with
  its statement, program, inputs and stored output;
- `report/`: the statement-to-declaration table in the paper's numbering;
- `tools/`: optional independent verification tools and their lock record.

## Releases

All dates and times are UTC.

| Version | Tag | Commit | Released (UTC) | DOI |
|---|---|---|---|---|
| 1.1.0 (latest) | [v1.1.0](https://github.com/s6ygleee/torus-node-lean4/releases/tag/v1.1.0) | 9774e56 | 2026-11-14 20:31 | [10.5281/zenodo.24229820](https://doi.org/10.5281/zenodo.24229820) |
| 1.0.0 | [v1.0.0](https://github.com/s6ygleee/torus-node-lean4/releases/tag/v1.0.0) | 1d3252b | 2026-11-01 17:18 | [10.5281/zenodo.23863514](https://doi.org/10.5281/zenodo.23863514) |

The concept DOI [10.5281/zenodo.23863513](https://doi.org/10.5281/zenodo.23863513)
resolves to the latest version. Each release keeps its own manifest and
records; a later release does not overwrite an earlier one.

## Reproduction

The v2.0.0 development framework targets Lean `v4.36.0` and Mathlib tag
`v4.36.0` (commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`). The
`lake-manifest.json` file must be regenerated with
`scripts/prepare_v120_freeze.sh` after the PRD v2 source freeze; until then it
is the preserved v1.1.0 baseline manifest and strict verification will fail
closed.

```text
lake build -K jobs=1
```

Use the bounded command above rather than an unqualified `lake build`: Mathlib
compilation can otherwise start one Lean worker per available core and consume
several gigabytes of memory.  The public verification wrapper applies the same
single-worker limit.

On a system with Python 3.12.10 and Node.js v24.18.0, the retained numerical
calculations can be recomputed with:

```text
python supplement/reproducibility/reproduce.py --archive-root .
python supplement/reproducibility/run_interval_certificates.py --archive-root .
```

The reproducibility runner also verifies the SHA-256 records for the four
finite continuation-boundary diagnostics listed in
`supplement/reproducibility/diagnostics/continuation_boundary_checks.md`.
Those diagnostics are not executed by the default runner; each script can be
run separately using the commands in that file.

Each directory in `certificates/` states its reproduction command in its
`README.md`; the programs run with Python and python-flint or with Node.js.

For v2.0.0, `verify_all.sh` invokes fail-closed strict verification. It checks
the complete PRD v2 declaration map, runs the axiom policy, compares the seven
Mathlib-only `Challenge.lean` statements with `Solution.lean`, and uses
`lake check --paranoid` to replay every default-target module with Lean paranoid,
nanoda, con-leche, con-ron and lean4lean. The module inventory records each
source path and SHA-256. Missing checkers or modules are failures.
The completed v1.1.0 records are available from its tagged release, but
they do not establish the v2.0.0 migration.

## Evidence scope

The Lean files prove the finite statements declared in the source tree.
Continuum, source-selection, and infinite-volume claims remain conditional on
the premises stated in the paper. Numerical entries are labelled as
exact finite computations, interval-certified quantities, input-dependent
estimates, numerical diagnostics, or finite consistency checks. A stored
output is not promoted to a theorem merely because it is included here.

The archive does not contain the manuscript source. Its Git history begins
with the public release tree.

The manuscript also uses the finite source-retention checks in
`supplement/reproducibility/finite_source_retention/`. Each check has a
descriptive script and a stored JSON result. Each release
has its own manifest; an earlier release is not overwritten.

The source-to-continuum boundary checks are indexed in
`supplement/reproducibility/diagnostics/continuum_boundary_diagnostics.md`.
They separate proved finite or all-volume statements from the nonlocal signed
source estimate still required for the massless-pole continuation.
The finite coframe-to-link construction, reflection-positive push-forward,
ordered-product blocking and positive Wilson coefficient are recorded in
`supplement/reproducibility/diagnostics/source_derived_link_chain.md`.
The subsequent classical plaquette scaling, exact hypercharge kernel and
mixed-carrier representation boundary are recorded in
`supplement/reproducibility/diagnostics/polar_link_hypercharge_higgs_boundary.md`.

## v1.1.0 visual index

The v1.1.0 tagged release includes a visual index of its statement crosswalk
and Lean import structure, with an SVG, a searchable HTML view, and a PNG
rendering. These files describe that release and are not part of the
v2.0.0 verification payload.
They do not replace kernel verification or broaden a conditional physical
claim.

## Citation

Please cite the release you used by its version DOI (see Releases above);
the current release is v1.1.0, doi:[10.5281/zenodo.24229820](https://doi.org/10.5281/zenodo.24229820).
The citation metadata are in `CITATION.cff`. The DOI [10.5281/zenodo.23863513](https://doi.org/10.5281/zenodo.23863513) always resolves to the latest
version. The repository is `https://github.com/s6ygleee/torus-node-lean4`.
