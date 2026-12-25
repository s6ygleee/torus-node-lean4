# Requested finite verification replay

The finite checks requested by the latest reconciliation session were replayed
in the canonical Lean 4.36 development tree on 2026-12-13:

| Check | Result |
|---|---|
| `SComparisonGeometryMargins.lean` | passed, exit code 0 (2026-12-13 replay) |
| `SComparisonThreshold.lean` | passed, exit code 0 (2026-12-13 replay) |
| `SIntervalMargin.lean` | passed, exit code 0 (2026-12-13 replay) |
| `GoodBoxRenormalizationArithmetic.lean` | passed, exit code 0 (2026-12-13 replay) |
| `SourceCompletionNonIdentifiability.lean` | passed, exit code 0 (2026-12-13 replay) |

All five replay commands returned exit code 0. The earlier Elan network-error
session and unconditional `DONE` markers did not establish success; that
initial PASS report was withdrawn. These successful replays are separate
verified runs using the installed Lean 4.36 toolchain.

The previously recorded full Lake build remains historical at 7,957 jobs;
it was not rerun in this replay.
Poisson--Rips good-box estimate, QIP/homogenisation, source-derived coframe or
gauge law, continuum Ward identities, or H1--H4.
