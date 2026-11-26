#!/usr/bin/env python3
"""Validate the tracked PRD v2 theorem-surface snapshot without paper access."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path, PurePosixPath


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
from sync_paper_lean_map import parse_table  # noqa: E402


def fail(message: str) -> None:
    raise SystemExit(f"frozen PRD v2 interface failure: {message}")


def main() -> int:
    interface_path = ROOT / "verification" / "prd-v2-interface.json"
    report_path = ROOT / "report" / "STATEMENT_DECLARATION_TABLE.md"
    if not interface_path.is_file():
        fail("verification/prd-v2-interface.json is missing")
    interface = json.loads(interface_path.read_text(encoding="utf-8"))
    if interface.get("schema") != "torus-node-prd-v2-interface-v1":
        fail("unexpected schema")
    surface_hash = interface.get("theorem_surface_sha256", "")
    if not re.fullmatch(r"[0-9a-f]{64}", surface_hash):
        fail("invalid theorem-surface SHA-256")
    report = report_path.read_text(encoding="utf-8")
    if f"Theorem-surface SHA-256: `{surface_hash}`." not in report:
        fail("crosswalk does not identify the frozen theorem surface")
    rows = parse_table(report_path)
    total = interface.get("statement_count")
    mapped = interface.get("mapped_statement_count")
    if total != len(rows):
        fail(f"statement count differs: interface={total}, crosswalk={len(rows)}")
    mapped_rows = sum(bool(row["declarations"]) for row in rows)
    if mapped != mapped_rows:
        fail(f"mapped count differs: interface={mapped}, crosswalk={mapped_rows}")
    main = interface.get("main_text_statement_count")
    appendix = interface.get("appendix_statement_count")
    if not isinstance(main, int) or not isinstance(appendix, int) or main + appendix != total:
        fail("main-text and appendix counts do not partition the crosswalk")
    classifications = interface.get("classification_counts", {})
    if not isinstance(classifications, dict) or sum(classifications.values()) != total:
        fail("classification counts do not sum to the statement count")
    sources = interface.get("source_files", [])
    if not isinstance(sources, list) or not sources:
        fail("source-file hash list is empty")
    seen = set()
    for entry in sources:
        if not isinstance(entry, dict):
            fail("malformed source-file entry")
        name, digest = entry.get("path", ""), entry.get("sha256", "")
        pure = PurePosixPath(name)
        if not name or pure.is_absolute() or ".." in pure.parts or ":" in name:
            fail(f"non-relative source path: {name!r}")
        if name in seen:
            fail(f"duplicate source path: {name}")
        seen.add(name)
        if not re.fullmatch(r"[0-9a-f]{64}", digest):
            fail(f"invalid source SHA-256 for {name}")
    auxiliary = interface.get("auxiliary_file", {})
    if auxiliary.get("path") != "en/main.aux" or not re.fullmatch(
        r"[0-9a-f]{64}", auxiliary.get("sha256", "")
    ):
        fail("invalid final auxiliary-file record")
    print(
        json.dumps(
            {
                "paper_basis": interface.get("paper_basis"),
                "theorem_surface_sha256": surface_hash,
                "statement_count": total,
                "mapped_statement_count": mapped,
                "source_file_count": len(sources),
                "status": "frozen-interface-consistent",
            },
            indent=2,
        )
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
