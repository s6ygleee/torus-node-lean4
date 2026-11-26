#!/usr/bin/env python3
"""Require success from every kernel requested by strict Comparator mode."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

REQUIRED = {"Lean default", "Lean paranoid", "nanoda", "con-leche", "con-ron", "lean4lean"}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("report", type=Path)
    args = parser.parse_args()
    payload = json.loads(args.report.read_text(encoding="utf-8"))
    reports = payload.get("report", {}).get("kernel_reports", {})
    missing = sorted(REQUIRED - set(reports))
    failed = sorted(
        name for name in REQUIRED & set(reports)
        if reports[name].get("judgement") != "success"
    )
    if missing:
        print("missing Comparator kernels: " + ", ".join(missing), file=sys.stderr)
    if failed:
        print("failed Comparator kernels: " + ", ".join(failed), file=sys.stderr)
    return 0 if not missing and not failed else 1


if __name__ == "__main__":
    raise SystemExit(main())
