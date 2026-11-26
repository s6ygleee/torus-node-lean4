# Lean dependency lock

The Lean environment is locked by files at the root of the canonical project:

- `lean-toolchain`: `leanprover/lean4:v4.36.0`;
- `lake-manifest.json`: every dependency, including Mathlib, is pinned to a
  full Git commit rather than a moving branch;
- `lakefile.toml`: defines the single canonical `PaperVerifier` build target.

The v1.2.0 Mathlib request is pinned to tag commit
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The manifest is regenerated only
after the PRD v2 source freeze. The strict runner rejects a missing or stale
manifest before it starts Comparator or `lake build -K jobs=1`.

No second Lean project is part of the finite model scope; the Yang--Mills
analysis is intentionally excluded from this release.
