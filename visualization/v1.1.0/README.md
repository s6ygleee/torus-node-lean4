# Lean 4 v1.1.0 visual index

This directory is a derived documentation view. It does not modify the
preserved v1.1.0 proof sources.

- `verification-overview.svg`: compact publication figure.
- `verification-overview.png`: 2320 by 1080 raster rendering of the SVG.
- `verification-branch-map.svg`: organic common-trunk and sector-branch view.
- `verification-branch-map.png`: high-resolution raster rendering of the branch map.
- `index.html`: searchable statement and module view.
- `proof-map.json`: machine-readable paper correspondence.
- `module-dependencies.json`: syntactic project-import graph.

The input contains 126 paper statements and 103 Lean modules.
Formalisation labels are reproduced from the release crosswalk. A finite or
conditional core must not be read as a proof of an open physical interface.

Regenerate with `python3 scripts/generate_v110_visualization.py`. Use `--check`
to compare deterministic output with the tracked files.
