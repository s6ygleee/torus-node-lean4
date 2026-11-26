#!/usr/bin/env python3
"""Freeze or check the PRD v2 theorem surface without importing the paper.

The paper remains outside this repository.  This script follows its TeX input
graph, extracts theorem-like environments and Lean lookup macros, and records
only relative source names, hashes, classifications, and the generated public
crosswalk.  Local absolute paths are never written to the output.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
REPORT = ROOT / "report" / "STATEMENT_DECLARATION_TABLE.md"
INTERFACE = ROOT / "verification" / "prd-v2-interface.json"
ENVIRONMENTS = (
    "theorem", "lemma", "proposition", "corollary", "definition",
    "hypothesis", "hypothesis*", "construction", "numerical", "nogo",
)


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def strip_comments(text: str) -> str:
    clean = []
    for line in text.splitlines():
        cut = len(line)
        for index, char in enumerate(line):
            if char == "%" and (index == 0 or line[index - 1] != chr(92)):
                cut = index
                break
        clean.append(line[:cut])
    return "\n".join(clean)


def resolve_input(current: Path, argument: str, source_root: Path) -> Path:
    value = argument.strip()
    candidate = current.parent / value
    if candidate.suffix != ".tex":
        candidate = candidate.with_suffix(".tex")
    candidate = candidate.resolve()
    if not candidate.is_file():
        candidate = (source_root / value).with_suffix(".tex").resolve()
    if not candidate.is_file():
        raise SystemExit(f"missing TeX input referenced by {current.name}: {argument}")
    try:
        candidate.relative_to(source_root)
    except ValueError as error:
        raise SystemExit(f"TeX input leaves the paper root: {candidate}") from error
    return candidate


def input_graph(
    main: Path, source_root: Path, *, stop_before_appendix: bool = False
) -> list[tuple[Path, str]]:
    ordered: list[tuple[Path, str]] = []
    seen: set[Path] = set()

    def visit(path: Path) -> None:
        path = path.resolve()
        if path in seen:
            return
        seen.add(path)
        text = strip_comments(path.read_text(encoding="utf-8"))
        if stop_before_appendix and path == main.resolve():
            text = text.split(chr(92) + "appendix", 1)[0]
        ordered.append((path, text))
        for match in re.finditer(r"\\(?:input|include)\s*\{([^}]+)\}", text):
            visit(resolve_input(path, match.group(1), source_root))

    visit(main)
    return ordered


def balanced(text: str, start: int, left: str, right: str) -> tuple[str, int]:
    if start >= len(text) or text[start] != left:
        raise ValueError(f"expected {left!r}")
    depth = 0
    for index in range(start, len(text)):
        if text[index] == left:
            depth += 1
        elif text[index] == right:
            depth -= 1
            if depth == 0:
                return text[start + 1 : index], index + 1
    raise ValueError(f"unterminated {left}{right} group")


def lean_macros(body: str) -> list[tuple[str, str]]:
    results = []
    pattern = re.compile(r"\\(leanpart|leanref|lean)(?![A-Za-z])")
    for match in pattern.finditer(body):
        position = match.end()
        while position < len(body) and body[position].isspace():
            position += 1
        if position < len(body) and body[position] == "[":
            _, position = balanced(body, position, "[", "]")
            while position < len(body) and body[position].isspace():
                position += 1
        if position >= len(body) or body[position] != "{":
            continue
        argument, _ = balanced(body, position, "{", "}")
        results.append((match.group(1), argument))
    return results


def normalise_declarations(argument: str) -> list[str]:
    value = argument.replace(chr(92) + "allowbreak{}", "")
    value = value.replace(chr(92) + "_", "_")
    value = re.sub(r"\s+", "", value)
    return [item for item in value.split(",") if item]


def aux_labels(aux: Path) -> dict[str, tuple[str, str]]:
    if not aux.is_file():
        return {}
    labels: dict[str, tuple[str, str]] = {}
    text = aux.read_text(encoding="utf-8", errors="replace")
    pattern = re.compile(r"\\newlabel\{([^}]+)\}\{\{([^}]*)\}\{([^}]*)\}")
    for label, number, page in pattern.findall(text):
        labels[label] = (number, page)
    return labels


def plain_title(title: str) -> str:
    value = re.sub(r"\\texorpdfstring\{([^{}]*)\}\{[^{}]*\}", r"\1", title)
    value = value.replace("|", " / ")
    return re.sub(r"\s+", " ", value).strip() or "Untitled statement"


def extract_rows(
    files: list[tuple[Path, str]], source_root: Path, labels: dict[str, tuple[str, str]]
) -> list[dict[str, object]]:
    alternatives = "|".join(re.escape(name) for name in ENVIRONMENTS)
    pattern = re.compile(
        rf"\\begin\{{({alternatives})\}}(?:\[([^\]]*)\])?(.*?)\\end\{{\1\}}",
        re.DOTALL,
    )
    rows = []
    fallback = 0
    for path, text in files:
        for match in pattern.finditer(text):
            environment, title, body = match.groups()
            fallback += 1
            label_match = re.search(r"\\label\{([^}]+)\}", body)
            label = label_match.group(1) if label_match else ""
            macros = lean_macros(body)
            declarations = []
            macro_kinds = set()
            for kind, argument in macros:
                macro_kinds.add(kind)
                declarations.extend(normalise_declarations(argument))
            declarations = list(dict.fromkeys(declarations))
            if environment.startswith("hypothesis"):
                formalisation = "hypothesis (not formalised)"
                declarations = []
            elif "leanpart" in macro_kinds:
                formalisation = "finite or conditional core"
            elif "lean" in macro_kinds:
                formalisation = "exact"
            elif "leanref" in macro_kinds:
                formalisation = "supporting lemmas or cited results"
            else:
                formalisation = "no Lean counterpart"
            number, page = labels.get(label, (label or f"unlabelled-{fallback}", ""))
            rows.append({
                "paper_id": number,
                "label": label,
                "kind": environment.rstrip("*").replace("nogo", "no-go result").title(),
                "title": plain_title(title or ""),
                "declarations": declarations,
                "formalisation": formalisation,
                "page": page,
                "source": path.relative_to(source_root).as_posix(),
            })
    return rows


def surface_payload(rows: list[dict[str, object]]) -> list[dict[str, object]]:
    keys = ("label", "kind", "title", "declarations", "formalisation", "source")
    return [{key: row[key] for key in keys} for row in rows]


def narrative_counts(supplement: Path) -> dict[str, int]:
    text = re.sub(r"\s+", " ", strip_comments(supplement.read_text(encoding="utf-8")))
    patterns = {
        "statements": r"contains (\d+) non-axiom theorem-like environments",
        "hypothesis": r"(\d+) explicit hypotheses and \d+ other environments",
        "definition": r"namely (\d+) definitions and \d+ results",
        "exact": r"environments, (\d+) are formalised exactly",
        "finite or conditional core": r"exactly, (\d+) through a finite or conditional core",
        "supporting lemmas or cited results": r"conditional core, and (\d+) through formalised lemmas",
        "no Lean counterpart": r"cited external results; (\d+) have no Lean counterpart",
    }
    found = {}
    for key, pattern in patterns.items():
        match = re.search(pattern, text)
        if match:
            found[key] = int(match.group(1))
    return found


def validate_counts(rows: list[dict[str, object]], stated: dict[str, int]) -> None:
    actual = Counter(str(row["formalisation"]) for row in rows)
    actual["statements"] = len(rows)
    actual["hypothesis"] = sum(row["kind"] == "Hypothesis" for row in rows)
    actual["definition"] = sum(row["kind"] == "Definition" for row in rows)
    disagreements = {
        key: {"supplement": value, "extracted": actual[key]}
        for key, value in stated.items()
        if actual[key] != value
    }
    if disagreements:
        raise SystemExit("supplement count mismatch: " + json.dumps(disagreements, sort_keys=True))


def render_report(rows: list[dict[str, object]], surface_hash: str) -> str:
    lines = [
        "# Statement-to-declaration table",
        "",
        "Generated from the frozen PRD v2 TeX input graph, including the main",
        "text and theorem-like appendix environments, by",
        "`scripts/freeze_prd_v2_interface.py`.  Labels and page numbers come from",
        "the paper source and its final auxiliary file.  A finite or conditional",
        "core does not establish a broader open physical interface.",
        "",
        f"Theorem-surface SHA-256: `{surface_hash}`.",
        "",
        "| No. | Kind | Title | Lean declaration | Formalisation | Page |",
        "|---|---|---|---|---|---|",
    ]
    for row in rows:
        declarations = ", ".join(f"`{name}`" for name in row["declarations"]) or "??"
        cells = [
            str(row["paper_id"]), str(row["kind"]), str(row["title"]), declarations,
            str(row["formalisation"]), str(row["page"]),
        ]
        lines.append("| " + " | ".join(cells) + " |")
    return "\n".join(lines) + "\n"


def build(paper_root: Path) -> tuple[str, dict[str, object]]:
    source_root = paper_root.resolve()
    main = source_root / "en" / "main.tex"
    supplement = source_root / "supplement" / "en" / "F_formal_verification.tex"
    if not main.is_file() or not supplement.is_file():
        raise SystemExit("paper root must contain en/main.tex and supplement/en/F_formal_verification.tex")
    files = input_graph(main, source_root)
    main_files = {
        path.relative_to(source_root).as_posix()
        for path, _ in input_graph(main, source_root, stop_before_appendix=True)
    }
    aux = source_root / "en" / "main.aux"
    if not aux.is_file():
        raise SystemExit("en/main.aux is required to freeze statement numbers and pages")
    rows = extract_rows(files, source_root, aux_labels(aux))
    main_rows = [row for row in rows if row["source"] in main_files]
    counted_kinds = {"Definition", "Theorem", "Lemma", "Proposition", "Corollary", "Hypothesis"}
    narrative_rows = [row for row in main_rows if row["kind"] in counted_kinds]
    stated = narrative_counts(supplement)
    expected_narrative = {
        "statements", "hypothesis", "definition", "exact",
        "finite or conditional core", "supporting lemmas or cited results",
        "no Lean counterpart",
    }
    if set(stated) != expected_narrative:
        raise SystemExit(
            "verification supplement does not state the complete count summary: "
            + json.dumps(sorted(expected_narrative - set(stated)))
        )
    validate_counts(narrative_rows, stated)
    canonical = json.dumps(surface_payload(rows), sort_keys=True, ensure_ascii=False).encode("utf-8")
    surface_hash = sha256(canonical)
    counts = Counter(str(row["formalisation"]) for row in rows)
    interface = {
        "schema": "torus-node-prd-v2-interface-v1",
        "paper_basis": "PRD v2",
        "main_entry": "en/main.tex",
        "auxiliary_file": {"path": "en/main.aux", "sha256": sha256(aux.read_bytes())},
        "theorem_surface_sha256": surface_hash,
        "statement_count": len(rows),
        "main_text_statement_count": len(main_rows),
        "supplement_narrative_statement_count": len(narrative_rows),
        "custom_numbered_environment_count": len(main_rows) - len(narrative_rows),
        "appendix_statement_count": len(rows) - len(main_rows),
        "mapped_statement_count": sum(bool(row["declarations"]) for row in rows),
        "classification_counts": dict(sorted(counts.items())),
        "main_text_classification_counts": dict(
            sorted(Counter(str(row["formalisation"]) for row in main_rows).items())
        ),
        "supplement_narrative_classification_counts": dict(
            sorted(Counter(str(row["formalisation"]) for row in narrative_rows).items())
        ),
        "source_files": [
            {"path": path.relative_to(source_root).as_posix(), "sha256": sha256(path.read_bytes())}
            for path, _ in files
        ],
    }
    return render_report(rows, surface_hash), interface


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--paper-root", required=True, type=Path)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--write", action="store_true")
    mode.add_argument("--check", action="store_true")
    mode.add_argument("--check-surface", action="store_true")
    args = parser.parse_args()
    report, interface = build(args.paper_root)
    if args.write:
        REPORT.write_text(report, encoding="utf-8", newline="\n")
        INTERFACE.write_text(json.dumps(interface, indent=2) + "\n", encoding="utf-8", newline="\n")
    elif args.check or args.check_surface:
        if not INTERFACE.is_file():
            raise SystemExit("verification/prd-v2-interface.json is missing")
        recorded = json.loads(INTERFACE.read_text(encoding="utf-8"))
        if recorded.get("theorem_surface_sha256") != interface["theorem_surface_sha256"]:
            raise SystemExit("PRD v2 theorem surface changed after freeze")
        if args.check and (
            not REPORT.is_file()
            or REPORT.read_text(encoding="utf-8") != report
            or recorded != interface
        ):
            raise SystemExit("PRD v2 interface files are stale")
    else:
        print(json.dumps(interface, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
