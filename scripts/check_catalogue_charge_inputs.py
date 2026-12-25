#!/usr/bin/env python3
"""Match the Lean winding rows to the published input and verify the integer charge calculations."""
import hashlib
import json
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def inverse_integer(value):
    inverse = 1 / Fraction(str(value))
    if inverse.denominator != 1 or inverse <= 0:
        raise ValueError(f"invalid inverse tilt {value}")
    return inverse.numerator


def charge_rows(root):
    outputs = root / "numerics/outputs_and_logs"
    inputs = root / "numerics/scripts_and_inputs"
    data = json.loads((outputs / "vacuum_charge_audit.json").read_bytes())
    sources = {"catalogueSourceSha256": inputs / "vacuum_catalogue.cjs",
               "cycleInputSha256": inputs / "cycle_valid.cjs",
               "capturedCatalogueLogSha256": outputs / "vacuum_catalogue.log"}
    for key, path in sources.items():
        if hashlib.sha256(path.read_bytes()).hexdigest() != data[key]:
            raise ValueError(f"catalogue input changed: {path.name}")
    result = []
    for index, row in enumerate(data["rows"], 1):
        p = row["parameters"]
        b1, b2, r = inverse_integer(p["b1"]), inverse_integer(p["b2"]), p["rInverse"]
        values = (row["row"], b1, b2, r, p["na2"], p["nb1"], p["nd2"])
        if values[0] != index or not all(type(n) is int for n in values) or r <= 0:
            raise ValueError(f"invalid integer winding data at row {index}")
        charge = 3 * p["na2"] * b1 * r + 2 * p["nb1"] * b2 + p["nd2"] * b1
        step = 2 * b1 * b2
        accepted = charge <= 16 and (16-charge) % step == 0
        if (charge, step, accepted) != (row["firstCharge"], row["horizontalUnit"], row["chargeCompletable"]):
            raise ValueError(f"horizontal charge disagrees at row {index}")
        result.append(values)
    return result


def lean_rows(rows):
    return "[\n" + ",\n".join("    ⟨" + ", ".join(map(str,row)) + "⟩" for row in rows) + "\n  ]"


def check(root=ROOT):
    rows = charge_rows(root)
    source = (root / "lean/PaperVerifier/TorusModel/CatalogueCharge.lean").read_text(encoding="utf-8")
    marker = "def windingRows : List WindingRow :=\n  "
    if source.count(marker) != 1 or source.split(marker, 1)[1].split("\n\n",1)[0] != lean_rows(rows):
        raise ValueError("Lean winding rows differ from the integer projection of the catalogue")
    return len(rows)


if __name__ == "__main__":
    print(f"{check()} archived winding rows agree with the Lean inputs")
