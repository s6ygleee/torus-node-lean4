#!/usr/bin/env python3
"""Require success from every kernel requested by strict Comparator mode."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

REQUIRED = {"Lean default", "Lean paranoid", "nanoda", "con-leche", "con-ron", "lean4lean"}
REQUIRED_STAGES = {
    "resolve_dependencies",
    "build_challenge",
    "export_challenge",
    "build_solution",
    "export_solution",
    "compare_statements",
    "check_axioms",
}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("report", type=Path)
    args = parser.parse_args()
    payload = json.loads(args.report.read_text(encoding="utf-8"))
    report = payload.get("report", {})
    if not isinstance(report, dict):
        print("Comparator report root is malformed", file=sys.stderr)
        return 1
    reports = report.get("kernel_reports", {})
    if not isinstance(reports, dict):
        print("Comparator kernel report is malformed", file=sys.stderr)
        return 1
    errors = []
    if payload.get("sandboxed") is not True:
        errors.append("Comparator did not report sandboxed execution")
    if report.get("judgement") != "accepted":
        errors.append(f"overall judgement is {report.get('judgement')!r}, not 'accepted'")
    missing_stages = sorted(REQUIRED_STAGES - set(report))
    failed_stages = sorted(
        name for name in REQUIRED_STAGES & set(report)
        if not isinstance(report[name], dict) or report[name].get("judgement") != "success"
    )
    missing = sorted(REQUIRED - set(reports))
    failed = sorted(
        name for name in REQUIRED & set(reports)
        if not isinstance(reports[name], dict)
        or reports[name].get("judgement") != "success"
    )
    if missing:
        errors.append("missing Comparator kernels: " + ", ".join(missing))
    if failed:
        errors.append("failed Comparator kernels: " + ", ".join(failed))
    if missing_stages:
        errors.append("missing Comparator stages: " + ", ".join(missing_stages))
    if failed_stages:
        errors.append("failed Comparator stages: " + ", ".join(failed_stages))
    if errors:
        for error in errors:
            print(error, file=sys.stderr)
        return 1
    print("Comparator accepted every required stage and kernel in sandboxed mode")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
