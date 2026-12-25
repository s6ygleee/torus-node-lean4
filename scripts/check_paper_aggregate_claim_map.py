#!/usr/bin/env python3
"""Check the paper-wide aggregate claim index against manuscript anchors and Lean keys."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CLAIMS = ROOT / "verification" / "paper-aggregate-claim-map.tsv"
STATEMENTS = ROOT / "verification" / "paper-lean-map.tsv"
REQUIRED = {
    "claim_id", "source_file", "source_anchor", "standing", "lean_keys",
    "formal_scope", "other_evidence", "remaining_requirement",
}


def rows(path: Path) -> list[dict[str, str]]:
    with path.open("r", encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if set(reader.fieldnames or []) != REQUIRED:
            raise ValueError(f"{path.name}: unexpected columns")
        result = list(reader)
    if not result:
        raise ValueError(f"{path.name}: empty map")
    return result


def statement_keys() -> set[str]:
    with STATEMENTS.open("r", encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        return {
            key.strip()
            for row in reader
            for key in row["declarations"].split(";")
            if key.strip()
        }


def check(paper_root: Path) -> dict[str, object]:
    claims = rows(CLAIMS)
    known = statement_keys()
    seen: set[str] = set()
    errors: list[str] = []
    indexed_keys: set[str] = set()
    for row in claims:
        claim_id = row["claim_id"]
        if not claim_id or claim_id in seen:
            errors.append(f"duplicate or empty claim id: {claim_id!r}")
        seen.add(claim_id)
        source = paper_root / row["source_file"]
        if not source.is_file():
            errors.append(f"{claim_id}: missing source {source}")
            continue
        anchor = row["source_anchor"]
        if anchor and r"\label{" + anchor + "}" not in source.read_text(encoding="utf-8"):
            errors.append(f"{claim_id}: missing LaTeX label {anchor}")
        keys = [item.strip() for item in row["lean_keys"].split(";") if item.strip()]
        indexed_keys.update(keys)
        for key in keys:
            if key not in known:
                errors.append(f"{claim_id}: Lean key absent from numbered map: {key}")
        for column in ("standing", "formal_scope", "other_evidence", "remaining_requirement"):
            if not row[column].strip():
                errors.append(f"{claim_id}: empty {column}")
    if errors:
        raise ValueError("\n".join(errors))
    return {
        "status": "aggregate-claim-map-consistent",
        "claim_count": len(claims),
        "lean_fragment_key_count": len(indexed_keys),
        "numbered_statement_map": str(STATEMENTS.relative_to(ROOT)),
        "map_sha256": hashlib.sha256(CLAIMS.read_bytes()).hexdigest(),
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("paper_root", type=Path, help="directory containing en/")
    args = parser.parse_args()
    print(json.dumps(check(args.paper_root), indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())