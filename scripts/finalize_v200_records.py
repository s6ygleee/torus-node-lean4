#!/usr/bin/env python3
"""Promote a successful v2.0.0 verification run to immutable release records.

Run this only after ``scripts/strict_verify.sh`` succeeds in a clean clone.
The verified source commit is recorded explicitly because the following commit
adds evidence files but does not alter the Lean source that was checked.
"""

from __future__ import annotations

import hashlib
import json
import shutil
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "verification-output" / "v2.0.0"
DESTINATION = ROOT / "verification-records" / "v2.0.0"
REQUIRED = (
    "COMPLETE",
    "verification.tsv",
    "framework-consistency.json",
    "public-tree-hygiene.log",
    "release-scope.log",
    "tool-versions.txt",
    "mapping-generation.log",
    "project-module-inventory.json",
    "comparator.json",
    "comparator-summary.log",
    "comparator.stderr.log",
    "lake-build.log",
    "full-project-check.json",
    "full-project-check-summary.log",
    "full-project-check.stderr.log",
    "placeholders.log",
    "paper-lean-crosswalk.log",
    "axioms.raw.log",
    "axioms.json",
    "release-manifest.log",
)


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def git(*arguments: str) -> str:
    return subprocess.check_output(
        ["git", "-C", str(ROOT), *arguments], text=True, encoding="utf-8"
    ).strip()


def require_clean_tree() -> None:
    if git("status", "--porcelain"):
        raise SystemExit("the verified source tree is not clean")


def validate_source() -> None:
    missing = [name for name in REQUIRED if not (SOURCE / name).is_file()]
    if missing:
        raise SystemExit(f"verification output is incomplete: {missing}")
    complete = (SOURCE / "COMPLETE").read_text(encoding="utf-8").strip()
    if complete != "v2.0.0 strict verification completed successfully":
        raise SystemExit("unexpected COMPLETE marker")
    rows = [
        line.split("\t", 1)
        for line in (SOURCE / "verification.tsv").read_text(encoding="utf-8").splitlines()
        if line.strip()
    ]
    if not rows or any(len(row) != 2 or row[0] != "PASS" for row in rows):
        raise SystemExit("verification.tsv contains a non-PASS or malformed result")
    comparator = json.loads((SOURCE / "comparator.json").read_text(encoding="utf-8"))
    modules = json.loads((SOURCE / "project-module-inventory.json").read_text(encoding="utf-8"))
    axioms = json.loads((SOURCE / "axioms.json").read_text(encoding="utf-8"))
    framework = json.loads(
        (SOURCE / "framework-consistency.json").read_text(encoding="utf-8")
    )
    if framework.get("status") != "framework-consistent":
        raise SystemExit("framework consistency record is not successful")
    if not isinstance(comparator, (dict, list)) or not isinstance(axioms, (dict, list)):
        raise SystemExit("verification JSON records have unexpected roots")
    project_result = subprocess.run(
        [sys.executable, str(ROOT / "scripts" / "check_project_report.py"),
         str(SOURCE / "full-project-check.json")],
        capture_output=True, text=True, encoding="utf-8",
    )
    if project_result.returncode != 0:
        raise SystemExit(project_result.stderr.strip() or "full-project kernel report rejected")
    expected_modules = json.loads(subprocess.check_output(
        [sys.executable, str(ROOT / "scripts" / "check_module_coverage.py")],
        text=True, encoding="utf-8",
    ))
    if modules != expected_modules:
        raise SystemExit("full-project module inventory differs from the verified source")
    required_passes = {
        "All local Lean modules are default-target roots",
        "Full-project default-target replay by all independent kernels",
    }
    if not required_passes.issubset({row[1] for row in rows}):
        raise SystemExit("verification summary lacks full-project replay passes")


def write_index(verified_commit: str) -> None:
    entries = []
    for path in sorted(DESTINATION.iterdir(), key=lambda item: item.name):
        if path.is_file() and path.name not in {"README.md", "index.json"}:
            entries.append(
                {"file": path.name, "bytes": path.stat().st_size, "sha256": sha256(path)}
            )
    payload = {
        "release": "v2.0.0",
        "verified_source_commit": verified_commit,
        "scope": (
            "Evidence produced by strict verification of the recorded source commit. "
            "The evidence-preservation commit adds records only."
        ),
        "records": entries,
    }
    (DESTINATION / "index.json").write_text(
        json.dumps(payload, indent=2) + "\n", encoding="utf-8", newline="\n"
    )
    readme = f"""# Verification records, release 1.2.0

These files were produced by `scripts/strict_verify.sh` for source commit
`{verified_commit}` and copied without modification. The next commit may add
these records and update `SHA256SUMS.txt`; it must not change the verified Lean
source.

`index.json` records the byte length and SHA-256 digest of every copied file.
The records cover the full Lake build, placeholder policy, complete paper
lookup, axiom policy, Comparator equality for seven challenge statements, and
full default-target replay by every independent kernel required by paranoid
mode. They do not prove the open physical interfaces identified in
the paper.
"""
    (DESTINATION / "README.md").write_text(readme, encoding="utf-8", newline="\n")


def main() -> int:
    require_clean_tree()
    validate_source()
    if DESTINATION.exists():
        raise SystemExit(f"destination already exists: {DESTINATION}")
    verified_commit = git("rev-parse", "HEAD")
    DESTINATION.mkdir(parents=True)
    for name in REQUIRED:
        shutil.copyfile(SOURCE / name, DESTINATION / name)
    write_index(verified_commit)
    subprocess.run(
        [sys.executable, str(ROOT / "scripts" / "make_release_manifest.py")],
        cwd=ROOT,
        check=True,
    )
    print(f"preserved v2.0.0 records for source commit {verified_commit}")
    print("Review the records, then commit verification-records/v2.0.0 and SHA256SUMS.txt.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
