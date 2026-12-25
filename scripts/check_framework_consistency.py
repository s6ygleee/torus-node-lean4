#!/usr/bin/env python3
"""Check that the v2.0.0 verification framework is internally consistent.

This script performs no Lean elaboration.  It protects the later verification
run from configuration drift between the challenge, solution, Comparator,
axiom policy, crosswalk, and CI entry point.
"""

from __future__ import annotations

import csv
import json
import re
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
NAMESPACE = "TorusNodeChallenge."
LEAN_VERSION = "leanprover/lean4:v4.36.0"
MATHLIB_REV = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"


def fail(message: str) -> None:
    raise SystemExit(f"framework consistency failure: {message}")


def load_json(relative: str) -> object:
    path = ROOT / relative
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as error:
        fail(f"cannot read {relative}: {error}")


def theorem_names(relative: str) -> tuple[set[str], str]:
    text = (ROOT / relative).read_text(encoding="utf-8")
    names = set(re.findall(r"(?m)^theorem\s+([A-Za-z0-9_']+)\b", text))
    if not names:
        fail(f"no theorem declarations found in {relative}")
    return names, text


def main() -> int:
    requirements = load_json("verification/framework-requirements.json")
    if not isinstance(requirements, dict):
        fail("framework requirement record must be a JSON object")
    if requirements.get("state") != "framework-prepared" or requirements.get("pass_claim") is not False:
        fail("framework requirement record makes an executed-verification claim")
    requirement_rows = requirements.get("requirements", [])
    if [row.get("id") for row in requirement_rows if isinstance(row, dict)] != list(range(1, 10)):
        fail("framework requirement identifiers must be exactly 1 through 9")
    for row in requirement_rows:
        for relative in row.get("framework_evidence", []):
            if not (ROOT / relative).is_file():
                fail(f"missing framework evidence for requirement {row.get('id')}: {relative}")

    if (ROOT / "lean-toolchain").read_text(encoding="utf-8").strip() != LEAN_VERSION:
        fail("unexpected Lean toolchain")

    lakefile = (ROOT / "lakefile.toml").read_text(encoding="utf-8")
    for required in (
        'version = "1.2.0"',
        f'rev = "{MATHLIB_REV}"',
        'name = "Challenge"',
        'name = "Solution"',
    ):
        if required not in lakefile:
            fail(f"lakefile.toml lacks {required}")

    challenge_names, challenge_text = theorem_names("lean/Challenge.lean")
    solution_names, solution_text = theorem_names("lean/Solution.lean")
    if challenge_names != solution_names:
        fail(
            "Challenge/Solution theorem sets differ: "
            f"challenge-only={sorted(challenge_names - solution_names)}, "
            f"solution-only={sorted(solution_names - challenge_names)}"
        )

    challenge_holes = re.findall(r"(?m)^\s{2}sorry\s*$", challenge_text)
    if len(challenge_holes) != len(challenge_names):
        fail(
            f"Challenge has {len(challenge_holes)} standalone holes for "
            f"{len(challenge_names)} statements"
        )
    if re.search(r"\bsorry\b", solution_text):
        fail("Solution.lean contains a proof placeholder")

    comparator = load_json("comparator.json")
    policy = load_json("verification/axiom-policy.json")
    if not isinstance(comparator, dict) or not isinstance(policy, dict):
        fail("configuration roots must be JSON objects")
    configured = set(comparator.get("theorem_names", []))
    expected = {NAMESPACE + name for name in challenge_names}
    if configured != expected:
        fail(
            "Comparator theorem set differs from Challenge: "
            f"missing={sorted(expected - configured)}, "
            f"extra={sorted(configured - expected)}"
        )
    if comparator.get("challenge_module") != "Challenge":
        fail("Comparator challenge module is not Challenge")
    if comparator.get("solution_module") != "Solution":
        fail("Comparator solution module is not Solution")
    if comparator.get("external_kernels"):
        fail("Comparator must use the Lean 4.36 --paranoid bundled checker set")
    if set(comparator.get("permitted_axioms", [])) != set(policy.get("permitted_axioms", [])):
        fail("Comparator and axiom policy permit different axioms")
    if set(policy.get("permitted_axioms", [])) & set(policy.get("forbidden_axioms", [])):
        fail("an axiom is both permitted and forbidden")

    map_path = ROOT / "verification" / "challenge-paper-map.tsv"
    with map_path.open(encoding="utf-8", newline="") as stream:
        challenge_rows = list(csv.DictReader(stream, delimiter="\t"))
    mapped = {row["challenge_declaration"] for row in challenge_rows}
    if len(mapped) != len(challenge_rows):
        fail("challenge-paper map has duplicate challenge declarations")
    if mapped != expected:
        fail(
            "challenge-paper map differs from Challenge: "
            f"missing={sorted(expected - mapped)}, extra={sorted(mapped - expected)}"
        )

    with (ROOT / "verification" / "paper-lean-map.tsv").open(
        encoding="utf-8", newline=""
    ) as stream:
        paper_rows = list(csv.DictReader(stream, delimiter="\t"))
    paper_by_id = {}
    for paper_row in paper_rows:
        paper_id = paper_row["paper_id"]
        if paper_id in paper_by_id:
            fail(f"duplicate numbered paper statement {paper_id}")
        paper_by_id[paper_id] = paper_row

    id_pattern = re.compile(
        r"\b(?:Definition|Theorem|Proposition|Lemma|Corollary|Construction|Numerical)"
        r"\s+([IVX]+\.\d+)\b"
    )
    for row in challenge_rows:
        description = row["paper_statement"]
        proof_key = row["proof_declaration"]
        paper_ids = id_pattern.findall(description)
        if not paper_ids:
            if not description.startswith("Unnumbered supporting"):
                fail(f"challenge paper reference lacks a numbered ID: {description}")
            if any(
                proof_key in paper_row["declarations"].split(";")
                for paper_row in paper_rows
            ):
                fail(f"mapped proof key described as unnumbered: {proof_key}")
            continue
        if description.startswith("Unnumbered"):
            fail(f"ambiguous challenge paper reference: {description}")
        for paper_id in paper_ids:
            paper_row = paper_by_id.get(paper_id)
            if paper_row is None:
                fail(f"challenge cites absent paper statement {paper_id}")
            if proof_key not in paper_row["declarations"].split(";"):
                fail(
                    f"challenge proof key {proof_key} is not mapped to "
                    f"paper statement {paper_id}"
                )
    strict = (ROOT / "scripts" / "strict_verify.sh").read_text(encoding="utf-8")
    required_steps = (
        "check_framework_consistency.py",
        "check_public_tree.py",
        "check_module_coverage.py",
        "check_frozen_interface.py",
        "check_tool_versions.py",
        "sync_paper_lean_map.py --check",
        "lake comparator --config comparator.json --paranoid --json",
        "lake build -K jobs=1",
        "lake check --paranoid --json",
        "check_project_report.py",
        "check_placeholders.sh",
        "AxiomAudit.lean",
        "make_release_manifest.py --check",
    )
    missing_steps = [step for step in required_steps if step not in strict]
    if missing_steps:
        fail(f"strict verification lacks steps: {missing_steps}")

    workflow = (ROOT / ".github" / "workflows" / "strict-verification.yml").read_text(
        encoding="utf-8"
    )
    if "bash scripts/strict_verify.sh" not in workflow:
        fail("CI does not invoke strict verification")
    supply = load_json("verification/supply-chain.json")
    if not isinstance(supply, dict):
        fail("supply-chain record must be a JSON object")
    pinned_actions = {
        entry.get("action"): entry.get("commit")
        for entry in supply.get("github_actions", [])
        if isinstance(entry, dict)
    }
    expected_actions = {
        "actions/checkout": "11d5960a326750d5838078e36cf38b85af677262",
        "leanprover/lean-action": "ba3fdfe5c4476c925da13bf11a005ddb47e47aee",
        "actions/upload-artifact": "ea165f8d65b6e75b540449e92b4886f43607fa02",
    }
    if pinned_actions != expected_actions:
        fail("supply-chain action pins differ from the reviewed set")
    workflow_requirements = (
        'tags: ["v*"]',
        "runs-on: ubuntu-24.04",
        "contents: read",
        "persist-credentials: false",
        "if-no-files-found: error",
        "retention-days: 90",
    )
    workflow_requirements += tuple(f"{name}@{commit}" for name, commit in expected_actions.items())
    missing_workflow = [item for item in workflow_requirements if item not in workflow]
    if missing_workflow:
        fail(f"CI release evidence policy is incomplete: {missing_workflow}")
    if not (ROOT / "scripts" / "finalize_v120_records.py").is_file():
        fail("release-record finalizer is missing")
    if not (ROOT / "scripts" / "freeze_prd_v2_interface.py").is_file():
        fail("PRD v2 interface freezer is missing")
    if not (ROOT / "scripts" / "check_frozen_interface.py").is_file():
        fail("frozen PRD v2 interface checker is missing")

    print(
        json.dumps(
            {
                "release": "v2.0.0",
                "challenge_statements": len(expected),
                "framework_requirements": len(requirement_rows),
                "permitted_axioms": sorted(policy.get("permitted_axioms", [])),
                "status": "framework-consistent",
            },
            indent=2,
        )
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
