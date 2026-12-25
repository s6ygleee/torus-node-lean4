#!/usr/bin/env python3
"""Fail unless every mapped declaration uses only the permitted Lean axioms."""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("log", type=Path)
    parser.add_argument(
        "--policy", type=Path, default=ROOT / "verification" / "axiom-policy.json"
    )
    parser.add_argument(
        "--mapping", type=Path, default=ROOT / "verification" / "paper-lean-map.json"
    )
    parser.add_argument(
        "--output", type=Path, default=ROOT / "verification-output" / "v2.0.0" / "axioms.json"
    )
    args = parser.parse_args()

    policy = json.loads(args.policy.read_text(encoding="utf-8"))
    mapping = json.loads(args.mapping.read_text(encoding="utf-8"))
    text = args.log.read_text(encoding="utf-8", errors="replace")
    expected = sorted(
        {
            declaration
            for row in mapping["records"]
            for declaration in row["declarations"]
        }
    )
    permitted = set(policy["permitted_axioms"])

    # Lean 4.36 may wrap the axiom list across several output lines.  Parse
    # records one declaration at a time instead of assuming one-line output.
    found: dict[str, list[str]] = {}
    lines = text.splitlines()
    i = 0
    while i < len(lines):
        line = lines[i].lstrip("\ufeff")
        match = re.match(r"^'([^']+)' depends on axioms:\s*\[(.*)$", line)
        if match:
            name = match.group(1)
            payload = match.group(2)
            while "]" not in payload and i + 1 < len(lines):
                i += 1
                payload += " " + lines[i]
            payload = payload.split("]", 1)[0]
            found[name] = [value.strip() for value in payload.split(",") if value.strip()]
        else:
            match = re.match(r"^'([^']+)' does not depend on any axioms", line)
            if match:
                found[match.group(1)] = []
        i += 1
    missing = [name for name in expected if name not in found]
    forbidden = {
        name: sorted(set(axioms) - permitted)
        for name, axioms in found.items()
        if set(axioms) - permitted
    }
    result = {
        "schema": "torus-node-axiom-audit-v1",
        "release": "v2.0.0",
        "permitted_axioms": sorted(permitted),
        "expected_declarations": len(expected),
        "reported_declarations": len(found),
        "missing": missing,
        "forbidden": forbidden,
        "axioms_by_declaration": {name: found[name] for name in sorted(found)},
        "pass": not missing and not forbidden,
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(
        json.dumps(result, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    if missing:
        print("missing axiom reports: " + ", ".join(missing), file=sys.stderr)
    if forbidden:
        for name, axioms in forbidden.items():
            print(f"forbidden axioms for {name}: {', '.join(axioms)}", file=sys.stderr)
    return 0 if result["pass"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
