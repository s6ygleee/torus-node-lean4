# Lean 4 v1.1.0 visual index

This directory is a derived documentation view. It does not modify the
preserved v1.1.0 proof sources.

- `verification-overview.svg`: compact publication figure.
- `verification-overview.png`: 2320 by 1080 raster rendering of the SVG.
- `verification-branch-map.svg`: organic common-trunk and sector-branch view.
- `verification-branch-map.png`: high-resolution raster rendering of the branch map.
- `verification-continuity-map.svg`: all 126 statements from the explicit start
  to the current crosswalk endpoint, with formal-coverage gaps exposed.
- `verification-continuity-map.png`: full-height raster rendering of the
  statement continuity map.
- `verification-architecture-map.svg`: core construction, returning branches,
  auxiliary branches and open endpoints, with all 126 statements represented.
- `verification-architecture-map.png`: raster rendering of the architecture
  map for overview reading.
- `verification-proof-tree.svg`: top-to-bottom proof-architecture tree with a
  dominant construction trunk, statement-level twigs, re-entry paths and open
  physical endpoints.
- `verification-proof-tree.png`: raster rendering of the proof tree for
  zoomable overview reading.
- `verification-logical-dependency-map.svg`: all 94 TorusModel modules arranged
  by the 42 recorded direct internal imports rather than by manuscript section;
  disconnected components and internally isolated modules remain explicit.
- `verification-logical-dependency-map.png`: high-resolution rendering of the
  module-level proof dependency forest.
- `index.html`: searchable statement and module view.
- `proof-map.json`: machine-readable paper correspondence.
- `module-dependencies.json`: syntactic project-import graph.

The input contains 126 paper statements and 103 Lean modules.
Formalisation labels are reproduced from the release crosswalk. A finite or
conditional core must not be read as a proof of an open physical interface.

Regenerate with `python3 scripts/generate_v110_visualization.py`. Use `--check`
to compare deterministic output with the tracked files.

Regenerate the full continuity map with
`python3 scripts/generate_v110_continuity_map.py`; use `--check` to verify that
its tracked SVG is current.
