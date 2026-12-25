#!/usr/bin/env python3
"""Require full-project Lake check and every bundled kernel to accept."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path


REQUIRED_KERNELS = {
    "Lean default", "Lean paranoid", "nanoda",
    "con-leche", "con-ron", "lean4lean",
}
REQUIRED_STAGES = {"resolve_dependencies", "build_report", "check_axioms"}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("report", type=Path)
    args = parser.parse_args()
    try:
        payload = json.loads(args.report.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as error:
        raise SystemExit(f"cannot read full-project check report: {error}")
    if not isinstance(payload, dict):
        raise SystemExit("full-project JSON root is malformed")
    report = payload.get("report")
    if not isinstance(report, dict):
        raise SystemExit("full-project report root is malformed")
    kernels = report.get("kernel_reports")
    if not isinstance(kernels, dict):
        raise SystemExit("full-project kernel reports are missing")
    errors: list[str] = []
    if payload.get("sandboxed") is not True:
        errors.append("full-project check did not report sandboxed execution")
    if report.get("judgement") != "accepted":
        errors.append(f"full-project judgement is {report.get('judgement')!r}")
    for stage in sorted(REQUIRED_STAGES):
        item = report.get(stage)
        if not isinstance(item, dict) or item.get("judgement") != "success":
            errors.append(f"required project stage {stage} did not succeed")
    for name in sorted(REQUIRED_KERNELS):
        item = kernels.get(name)
        if not isinstance(item, dict) or item.get("judgement") != "success":
            errors.append(f"required project kernel {name} did not succeed")
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1
    print("full default-target export accepted by all required kernels")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())