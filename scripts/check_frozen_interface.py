#!/usr/bin/env python3
"""Validate the tracked PRD v2 theorem-surface snapshot without paper access."""

from __future__ import annotations

import json
from check_catalogue_charge_inputs import check as check_charge_inputs
import re
from collections import Counter
import sys
from pathlib import Path, PurePosixPath


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
from freeze_prd_v2_interface import lean_source_locations, lean_source_hashes, render_passages
from sync_paper_lean_map import parse_table  # noqa: E402


def fail(message: str) -> None:
    raise SystemExit(f"frozen PRD v2 interface failure: {message}")


def main() -> int:
    interface_path = ROOT / "verification" / "prd-v2-interface.json"
    report_path = ROOT / "report" / "STATEMENT_DECLARATION_TABLE.md"
    if not interface_path.is_file():
        fail("verification/prd-v2-interface.json is missing")
    interface = json.loads(interface_path.read_text(encoding="utf-8"))
    if interface.get("schema") != "torus-node-prd-v2-interface-v2":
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
    body_hashes = interface.get("statement_body_sha256")
    if not isinstance(body_hashes, dict) or set(body_hashes) != {
        str(row["paper_label"]) for row in rows
    }:
        fail("statement-body hashes do not cover the crosswalk labels")
    if any(
        not isinstance(digest, str) or not re.fullmatch(r"[0-9a-f]{64}", digest)
        for digest in body_hashes.values()
    ):
        fail("invalid statement-body SHA-256")
    evidence = interface.get("statement_evidence", {})
    if set(evidence) != set(body_hashes):
        fail("paper evidence does not cover exactly the numbered statements")
    passages = interface["axioms_and_remarks"]
    further = interface["additional_proofs"]
    passage_file = ROOT / "report" / "AXIOMS_AND_REMARKS.md"
    if passage_file.read_text(encoding="utf-8") != render_passages(passages, further):
        fail("axiom, remark and additional proof index differs from the manuscript evidence")
    for item in further:
        for label in item["paper_labels"]:
            if label not in evidence or item not in evidence[label]["additional_proofs"]:
                fail(f"unlinked additional proof for {label}")
    for row in rows:
        entry = evidence[row["paper_label"]]
        proof = entry["adjacent_proof"]
        if proof and not re.fullmatch(r"[0-9a-f]{64}", proof["sha256"]):
            fail(f"invalid proof digest for {row['paper_label']}")
        lines = f"{proof['first_line']}–{proof['last_line']}" if proof else ""
        if lines != row["proof_lines"] or entry["named_prerequisites"] != row["named_prerequisites"]:
            fail(f"proof location or explicit prerequisites differ for {row['paper_label']}")
    keys = {key for row in rows for key in row["declarations"]}
    charge_row_count = check_charge_inputs(ROOT)
    locations = lean_source_locations(keys)
    if len(keys) != interface.get("distinct_declaration_count") or locations != interface.get("lean_declaration_sources"):
        fail("Lean declarations differ from the frozen source locations")
    if lean_source_hashes(locations) != interface.get("lean_source_lf_sha256"):
        fail("a cited Lean source differs from its frozen content")
    for key, entry in locations.items():
        if f"[`{key}`](../{entry['path']}#L{entry['line']})" not in report:
            fail(f"missing declaration link for {key}")
    mapped_rows = sum(bool(row["declarations"]) for row in rows)
    if mapped != mapped_rows:
        fail(f"mapped count differs: interface={mapped}, crosswalk={mapped_rows}")
    main = interface.get("main_text_statement_count")
    appendix = interface.get("appendix_statement_count")
    if not isinstance(main, int) or not isinstance(appendix, int) or main + appendix != total:
        fail("main-text and appendix counts do not partition the crosswalk")
    classifications = interface.get("classification_counts", {})
    if classifications != dict(Counter(row["formalisation"] for row in rows)):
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
                "lean_declaration_count": len(keys),
                "checked_winding_rows": charge_row_count,
                "located_paper_proofs": sum(bool(entry["adjacent_proof"]) for entry in evidence.values()) + len(further),
                "axioms_and_remarks": len(passages),
                "source_file_count": len(sources),
                "status": "frozen-interface-consistent",
            },
            indent=2,
        )
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
