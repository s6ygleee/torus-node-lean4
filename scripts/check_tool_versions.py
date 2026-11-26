#!/usr/bin/env python3
"""Require complete tool identity records for the strict verification run."""

from __future__ import annotations

import argparse
import re
from pathlib import Path


EXPECTED_MATHLIB = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
CHECKERS = ("lean_paranoid", "nanoda", "con_leche", "con_ron", "lean4lean")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("record", type=Path)
    args = parser.parse_args()
    values = {}
    for line in args.record.read_text(encoding="utf-8").splitlines():
        if "=" in line:
            key, value = line.split("=", 1)
            values[key] = value
    errors = []
    if values.get("lean_toolchain") != "leanprover/lean4:v4.36.0":
        errors.append("unexpected Lean toolchain")
    if values.get("mathlib_requested_revision") != EXPECTED_MATHLIB:
        errors.append("unexpected requested Mathlib revision")
    if values.get("mathlib_manifest_revision") != EXPECTED_MATHLIB:
        errors.append("unexpected manifest Mathlib revision")
    if not re.fullmatch(r"[0-9a-f]{40}", values.get("git_commit", "")):
        errors.append("missing Git commit identity")
    for key in ("os_release", "kernel", "python_version", "git_version", "bubblewrap_version"):
        if not values.get(key) or values.get(key) in {"MISSING", "UNREPORTED"}:
            errors.append(f"missing {key} record")
    for key in ("lean", "lake"):
        if not values.get(f"{key}_path"):
            errors.append(f"missing {key} executable path")
        if not re.fullmatch(r"[0-9a-f]{64}", values.get(f"{key}_sha256", "")):
            errors.append(f"missing {key} SHA-256")
    for checker in CHECKERS:
        path = values.get(f"{checker}_path", "")
        digest = values.get(f"{checker}_sha256", "")
        if not path or path == "MISSING":
            errors.append(f"missing {checker} executable")
        if not re.fullmatch(r"[0-9a-f]{64}", digest):
            errors.append(f"missing {checker} SHA-256")
        if values.get(f"{checker}_bundle") != "leanprover/lean4:v4.36.0":
            errors.append(f"unexpected {checker} bundle identity")
        if not values.get(f"{checker}_version"):
            errors.append(f"missing {checker} version record")
    if errors:
        for error in errors:
            print(error)
        return 1
    print("tool identity record contains every required checker and digest")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
