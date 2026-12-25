#!/usr/bin/env python3
"""Build a deterministic paper-claim to certificate/Lean file index."""

from __future__ import annotations

import csv
import hashlib
import json
from io import StringIO
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

RECORDS = [
    {
        "paper_label": "prop:d4-coexact-symbol-counterexample",
        "scope": "exact finite incidence certificate plus formal algebraic inequality",
        "files": [
            "certificates/periodic_d4_coercivity/verify_d4_symbol_counterexample.py",
            "certificates/periodic_d4_coercivity/verify_d4_symbol_counterexample_output.txt",
            "lean/PaperVerifier/TorusModel/D4CoexactAxis.lean",
        ],
    },
    {
        "paper_label": "thm:d4-coexact-uniform",
        "scope": "finite incidence and all-volume combinatorial premise certificate; analytic theorem remains in the paper",
        "files": [
            "certificates/periodic_d4_coercivity/verify_all_volume_bound.py",
            "certificates/periodic_d4_coercivity/verify_all_volume_bound_output.txt",
        ],
    },
    {
        "paper_label": "lem:periodic-transverse-rank",
        "scope": "formal rank-nullity arithmetic conditional on the Fourier block-rank census",
        "files": [
            "lean/PaperVerifier/TorusModel/PeriodicTransverseRank.lean",
        ],
    },
    {
        "paper_label": "prop:source-polar-links",
        "scope": "finite numerical polar-link witness; covariance proof remains in the paper",
        "files": [
            "supplement/reproducibility/diagnostics/polar_link_hypercharge_higgs_boundary_check.py",
            "supplement/reproducibility/diagnostics/polar_link_hypercharge_higgs_boundary_result.json",
            "supplement/reproducibility/diagnostics/polar_link_hypercharge_higgs_boundary_output.txt",
        ],
    },
    {
        "paper_label": "thm:gravity",
        "scope": "formal pointwise algebraic reduction only; continuum geometry and positivity remain premises",
        "files": [
            "lean/PaperVerifier/TorusModel/GravityTracefreeEinstein.lean",
        ],
    },
    {
        "paper_label": "thm:source-continuum",
        "scope": "formal Prokhorov/RP and Ward-summability core plus scalar certificate; the eight source conditions remain premises",
        "files": [
            "certificates/finite_ward_remainder/ward_tail_sums.py",
            "certificates/finite_ward_remainder/ward_tail_sums_output.txt",
            "lean/PaperVerifier/TorusModel/ConditionalContinuumCore.lean",
        ],
    },
]


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main() -> int:
    rows = []
    for record in RECORDS:
        for relative in record["files"]:
            path = ROOT / relative
            if not path.is_file():
                raise SystemExit(f"missing indexed evidence: {relative}")
            rows.append(
                {
                    "paper_label": record["paper_label"],
                    "scope": record["scope"],
                    "path": relative,
                    "sha256": digest(path),
                }
            )

    verification = ROOT / "verification"
    verification.mkdir(exist_ok=True)
    payload = {
        "schema": "torus-node-claim-certificate-index-v1",
        "paper_basis": "PRD v2",
        "records": rows,
    }
    (verification / "claim-certificate-index.json").write_text(
        json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    out = StringIO()
    writer = csv.DictWriter(
        out, fieldnames=["paper_label", "scope", "path", "sha256"],
        delimiter="\t", lineterminator="\n"
    )
    writer.writeheader()
    writer.writerows(rows)
    (verification / "claim-certificate-index.tsv").write_text(
        out.getvalue(), encoding="utf-8", newline=""
    )
    print(f"indexed {len(rows)} evidence files for {len(RECORDS)} paper claims")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

