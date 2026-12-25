#!/usr/bin/env python3
"""Require every local PaperVerifier module to be a default Lake library root."""

from __future__ import annotations

import hashlib
import json
import tomllib
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
LEAN = ROOT / "lean"
LIBRARY = "PaperVerifierTorus"


def main() -> int:
    config = tomllib.loads((ROOT / "lakefile.toml").read_text(encoding="utf-8"))
    if set(config.get("defaultTargets", [])) != {LIBRARY, "Solution"}:
        raise SystemExit("default targets must be PaperVerifierTorus and Solution; Challenge has intentional holes")
    libraries = [
        item for item in config.get("lean_lib", [])
        if item.get("name") == LIBRARY
    ]
    if len(libraries) != 1:
        raise SystemExit(f"expected exactly one {LIBRARY} library")
    roots = libraries[0].get("roots")
    if not isinstance(roots, list) or not roots or len(roots) != len(set(roots)):
        raise SystemExit("library roots are missing or duplicated")
    declared = set(roots)
    files = {
        ".".join(path.relative_to(LEAN).with_suffix("").parts): path
        for path in LEAN.rglob("*.lean")
        if path.is_file() and path.relative_to(LEAN).as_posix() not in {"Challenge.lean", "Solution.lean"}
    }
    missing = sorted(set(files) - declared)
    extra = sorted(declared - set(files))
    if missing or extra:
        raise SystemExit(
            "default-target module coverage mismatch: "
            + json.dumps({"unlisted_source_modules": missing, "missing_files": extra})
        )
    inventory = {
        "schema": "torus-node-project-module-coverage-v1",
        "default_target": LIBRARY,
        "module_count": len(files),
        "modules": [
            {
                "name": name,
                "path": path.relative_to(ROOT).as_posix(),
                "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
            }
            for name, path in sorted(files.items())
        ],
    }
    print(json.dumps(inventory, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())