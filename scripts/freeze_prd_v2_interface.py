#!/usr/bin/env python3
"""Freeze or check the PRD v2 theorem surface without importing the paper.

The paper remains outside this repository.  This script follows its TeX input
graph, extracts theorem-like environments and Lean lookup macros, and records
only relative source names, hashes, classifications, and the generated public
crosswalk.  Local absolute paths are never written to the output.
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
REPORT = ROOT / "report" / "STATEMENT_DECLARATION_TABLE.md"
PASSAGES = ROOT / "report" / "AXIOMS_AND_REMARKS.md"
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
    pattern = re.compile(r"\\(leansupportpart|leanpart|leanref|lean)(?![A-Za-z])")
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
        kind = "leanref" if match.group(1) == "leansupportpart" else match.group(1)
        results.append((kind, argument))
    return results


def labelled_lean_macros(
    files: list[tuple[Path, str]],
) -> dict[str, list[tuple[str, str]]]:
    """Read label-keyed Lean markers placed outside protected theorem bodies."""
    results: dict[str, list[tuple[str, str]]] = {}
    pattern = re.compile(r"\\(leanclaimsupport|leanclaimpart|leanclasspart|leanclaimref|leanclaim)(?![A-Za-z])")
    kind_map = {
        "leanclaimsupport": "leanref",
        "leanclaimpart": "leanpart",
        "leanclasspart": "leanpart",
        "leanclaimref": "leanref",
        "leanclaim": "lean",
    }
    for _, text in files:
        for match in pattern.finditer(text):
            position = match.end()
            while position < len(text) and text[position].isspace():
                position += 1
            if position < len(text) and text[position] == "[":
                _, position = balanced(text, position, "[", "]")
                while position < len(text) and text[position].isspace():
                    position += 1
            if position >= len(text) or text[position] != "{":
                continue
            label, position = balanced(text, position, "{", "}")
            while position < len(text) and text[position].isspace():
                position += 1
            if position >= len(text) or text[position] != "{":
                continue
            declarations, _ = balanced(text, position, "{", "}")
            results.setdefault(label, []).append(
                (kind_map[match.group(1)], declarations)
            )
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


def statement_evidence(text: str, match: re.Match, label: str, aliases: list[str]) -> dict:
    """Index explicit manuscript evidence. Never assign a later proof across intervening prose."""
    start = re.compile(r"\s*(\\begin\{proof\})").match(text, match.end())
    proof = None
    body = match.group(3)
    if start:
        end = text.find(r"\end{proof}", start.end())
        if end < 0:
            raise ValueError(f"unterminated proof following {label}")
        end += len(r"\end{proof}")
        proof_text = text[start.start(1):end]
        proof = {
            "first_line": text.count("\n", 0, start.start(1)) + 1,
            "last_line": text.count("\n", 0, end) + 1,
            "sha256": sha256(proof_text.encode("utf-8")),
        }
        body += "\n" + proof_text

    def labels_in(pattern: str, source: str) -> list[str]:
        return list(dict.fromkeys(
            key.strip() for group in re.findall(pattern, source)
            for key in group.split(",") if key.strip()
        ))

    own = {label, *aliases, *re.findall(r"\\label\{([^{}]+)\}", body)}
    return {
        "adjacent_proof": proof,
        "named_prerequisites": labels_in(r"\\uses\s*\{([^{}]+)\}", body),
        "cross_references": [
            key for key in labels_in(r"\\(?:ref|eqref|gref|cref|Cref|autoref)\*?\s*\{([^{}]+)\}", body)
            if key not in own
        ],
        "cited_literature": labels_in(r"\\cite(?:p|t)?\*?\s*(?:\[[^\]]*\]\s*){0,2}\{([^{}]+)\}", body),
    }


def extract_rows(
    files: list[tuple[Path, str]], source_root: Path, labels: dict[str, tuple[str, str]]
) -> list[dict[str, object]]:
    alternatives = "|".join(re.escape(name) for name in ENVIRONMENTS)
    pattern = re.compile(
        rf"\\begin\{{({alternatives})\}}(?:\[([^\]]*)\])?(.*?)\\end\{{\1\}}",
        re.DOTALL,
    )
    labelled_macros = labelled_lean_macros(files)
    rows = []
    fallback = 0
    for path, text in files:
        for match in pattern.finditer(text):
            environment, title, body = match.groups()
            fallback += 1
            label_matches = re.findall(r"\\label\{([^}]+)\}", body)
            label = label_matches[0] if label_matches else ""
            aliases = [name for name in label_matches[1:] if name.split(":", 1)[0] == label.split(":", 1)[0]]
            macros = lean_macros(body)
            macros.extend(labelled_macros.get(label, []))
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
            if label == "prop:adjacent-right-controls":
                # Its Lean key proves only the path-support combinatorics.
                formalisation = "supporting lemmas or cited results"
            number, page = labels.get(label, (label or f"unlabelled-{fallback}", ""))
            rows.append({
                "paper_id": number,
                "label": label,
                "aliases": aliases,
                "evidence": statement_evidence(text, match, label, aliases),
                "kind": environment.rstrip("*").replace("nogo", "no-go result").title(),
                "title": plain_title(title or ""),
                "statement_sha256": sha256(
                    re.sub(r"\s+", " ", body).strip().encode("utf-8")
                ),
                "declarations": declarations,
                "formalisation": formalisation,
                "page": page,
                "source": path.relative_to(source_root).as_posix(),
                "source_line": text.count("\n", 0, match.start()) + 1,
            })
    return rows


def surface_payload(rows: list[dict[str, object]]) -> list[dict[str, object]]:
    keys = (
        "label", "aliases", "kind", "title", "statement_sha256",
        "declarations", "formalisation", "source",
    )
    return [{key: row[key] for key in keys} for row in rows]


def narrative_counts(supplement: Path) -> dict[str, int]:
    text = re.sub(r"\s+", " ", strip_comments(supplement.read_text(encoding="utf-8")))
    patterns = {
        "statements": r"contains (\d+) non-axiom theorem-like environments",
        "hypothesis": r"(\d+) explicit hypotheses and \d+ other environments",
        "definition": r"namely (\d+) definitions and \d+ results",
        "exact": r"environments, (\d+) are formalised exactly",
        "finite or conditional core": r"exactly, (\d+) through a finite or conditional core",
        "supporting lemmas or cited results": r"conditional core, and (\d+) through formalised (?:supporting )?lemmas",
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


def validate_labels(rows: list[dict[str, object]]) -> None:
    labels = [str(row["label"]) for row in rows]
    labels.extend(str(alias) for row in rows for alias in row["aliases"])
    missing = [
        {"source": row["source"], "title": row["title"]}
        for row in rows
        if not row["label"]
    ]
    duplicates = sorted(
        label for label, count in Counter(labels).items() if label and count > 1
    )
    if missing or duplicates:
        raise SystemExit(
            "unstable statement labels: "
            + json.dumps(
                {"missing": missing, "duplicates": duplicates},
                ensure_ascii=False,
                sort_keys=True,
            )
        )


def lean_command_lines(source: str):
    """Keep code positions while ignoring nested comments and strings."""
    depth = 0
    quoted = False
    for line in source.splitlines():
        code = []
        i = 0
        while i < len(line):
            pair = line[i:i+2]
            if depth:
                if pair in {"/-", "-/"}:
                    depth += 1 if pair == "/-" else -1
                    i += 2
                else:
                    i += 1
            elif quoted:
                if line[i] == "\\":
                    i += 2
                else:
                    quoted = line[i] != '"'
                    i += 1
            elif pair == "--":
                break
            elif pair == "/-":
                code.append(" ")
                depth = 1
                i += 2
            elif line[i] == '"':
                code.append(" ")
                quoted = True
                i += 1
            else:
                code.append(line[i])
                i += 1
        yield "".join(code).strip()


def lean_source_locations(keys: set[str]) -> dict[str, dict]:
    """Resolve exact qualified source names; conflicting definitions cannot win by order."""
    declaration = re.compile(
        r"^(?:@\[[^\]]*\]\s*)*(?:(?:noncomputable|protected|public|unsafe|partial)\s+)*"
        r"(theorem|lemma|def|abbrev|structure|class|inductive|opaque|axiom|alias)\s+([\w.']+)"
    )
    found = {}
    for path in sorted((ROOT / "lean" / "PaperVerifier").rglob("*.lean")):
        scopes = []
        for number, line in enumerate(lean_command_lines(path.read_text(encoding="utf-8")), 1):
            scope = re.match(r"^(?:noncomputable\s+)?(namespace|section|mutual)\b(?:\s+([\w.']+))?", line)
            if scope:
                scopes.append(scope[2] if scope[1] == "namespace" else "")
            elif re.fullmatch(r"end(?:\s+[\w.']+)?", line):
                if scopes:
                    scopes.pop()
            else:
                match = declaration.match(line)
                if match:
                    kind, name = match.groups()
                    if name.startswith("_root_."):
                        name = name.removeprefix("_root_.")
                    else:
                        name = ".".join([scope for scope in scopes if scope] + [name])
                    if name in keys:
                        if name in found:
                            raise ValueError(f"ambiguous Lean source for {name}")
                        found[name] = {"path": path.relative_to(ROOT).as_posix(), "line": number, "kind": kind}
    if missing := keys - found.keys():
        raise ValueError(f"missing exact Lean source locations: {sorted(missing)}")
    return dict(sorted(found.items()))


def lean_source_hashes(locations: dict) -> dict[str, str]:
    paths = sorted({item["path"] for item in locations.values()})
    return {name: sha256((ROOT / name).read_text(encoding="utf-8").encode("utf-8")) for name in paths}


def supplementary_evidence(files, source_root, labels, rows):
    """Keep axioms, interpretive remarks and labelled additional proofs outside theorem totals."""
    with (ROOT / "verification/paper-aggregate-claim-map.tsv").open(encoding="utf-8", newline="") as handle:
        aggregate = list(csv.DictReader(handle, delimiter="\t"))
    by_label = {row["label"]: row for row in rows}
    attached = set()
    for row in rows:
        evidence = row["evidence"]
        evidence["additional_proofs"] = []
        local = evidence["adjacent_proof"]
        if local:
            attached.add((row["source"], local["first_line"]))
    passages, other_proofs = [], []
    pattern = re.compile(r"\\begin\{(remark|example|namedaxiom)\}(?:\[([^\]]*)\])?(.*?)\\end\{\1\}", re.S)
    proof_pattern = re.compile(r"\\begin\{proof\}(?:\[([^\]]*)\])?(.*?)\\end\{proof\}", re.S)
    for path, text in files:
        source = path.relative_to(source_root).as_posix()
        for match in pattern.finditer(text):
            kind, title, body = match.groups()
            if kind == "namedaxiom":
                ax, pos = balanced(body, 0, "{", "}")
                title, pos = balanced(body, pos, "{", "}")
                kind = "Axiom " + ax
                body = body[pos:]
            else:
                kind = kind.title()
            primary = re.match(r"\s*\\label\{([^}]+)\}", body)
            label = primary[1] if primary else ""
            anchors = set(re.findall(r"\\label\{([^}]+)\}", body))
            groups = [item for item in aggregate if item["source_file"] == source and item["source_anchor"] in anchors]
            references = list(dict.fromkeys(re.findall(r"\\(?:ref|eqref|gref)\{([^{}]+)\}", body)))
            direct = [key for _, argument in lean_macros(body) for key in normalise_declarations(argument)]
            passages.append({"kind": kind, "title": plain_title(title) if title else "Untitled remark",
                "label": label, "number": labels.get(label, ("",""))[0], "page": labels.get(label, ("",""))[1],
                "source": source, "first_line": text.count("\n",0,match.start())+1,
                "last_line": text.count("\n",0,match.end())+1, "sha256": sha256(match[0].encode("utf-8")),
                "cited_paper_labels": [key for key in references if key not in anchors],
                "cited_literature": list(dict.fromkeys(key.strip() for group in re.findall(r"\\cite(?:\[[^\]]*\])*\{([^{}]+)\}", body) for key in group.split(",") if key.strip())),
                "direct_lean_keys": direct, "aggregate_groups": [g["claim_id"] for g in groups],
                "aggregate_fragment_keys": sorted({k for g in groups for k in g["lean_keys"].split(";") if k})})
        for match in proof_pattern.finditer(text):
            first = text.count("\n", 0, match.start()) + 1
            if (source, first) in attached:
                continue
            title = match[1] or ""
            named = list(dict.fromkeys(re.findall(r"\\(?:ref|gref)\{([^{}]+)\}", title)))
            if not named or any(name not in by_label for name in named):
                raise ValueError(f"proof needs an explicit statement reference at {source}:{first}")
            entry = {"source":source, "first_line":first, "last_line":text.count("\n",0,match.end())+1,
                     "sha256":sha256(match[0].encode("utf-8")), "paper_labels":named,
                     "cited_paper_labels":list(dict.fromkeys(re.findall(r"\\(?:ref|eqref|gref)\{([^{}]+)\}",match[2])))}
            other_proofs.append(entry)
            for name in named:
                by_label[name]["evidence"]["additional_proofs"].append(entry)
    return passages, other_proofs


def render_passages(passages, proofs):
    lines = ["# Axioms, remarks and additional proofs", "",
             "Axioms specify model inputs. The remark entries locate interpretations, comparisons and conditional calculations.", "",
             "The last column identifies claim groups with an anchor inside the passage. Their formal counterparts apply to the individual results described in [the aggregate index](../verification/paper-aggregate-claim-map.tsv). References to other parts of the paper and exact source intervals are in [the evidence index](../verification/prd-v2-interface.json).", "",
             "| Passage | Title | TeX source | Claim groups |", "|---|---|---|---|"]
    for entry in passages:
        name = entry["kind"] + (" " + entry["number"] if entry["number"] and not entry["kind"].startswith("Axiom ") else "")
        anchor = (" (\x60" + entry["label"] + "\x60)") if entry["label"] else ""
        groups = ", ".join(entry["aggregate_groups"]) or "—"
        title = entry["title"].replace("|", "/")
        lines.append(f"| {name}{anchor} | {title} | {entry['source']}:{entry['first_line']} | {groups} |")
    lines += ["", "## Additional proofs in the appendices", ""]
    for entry in proofs:
        keys = ", ".join(f"\x60{k}\x60" for k in entry["paper_labels"])
        lines.append(f"- {keys} has a further proof in {entry['source']}, lines {entry['first_line']}–{entry['last_line']}.")
    lines += ["", "The [numbered-statement correspondence](STATEMENT_DECLARATION_TABLE.md) gives the proof immediately following each theorem, lemma, proposition, corollary and no-go result.", ""]
    return "\n".join(lines)


def render_report(rows: list[dict[str, object]], surface_hash: str, locations: dict) -> str:
    lines = [
        "# Paper statements and formal counterparts",
        "",
        "This table covers every numbered theorem-like, construction, numerical",
        "and no-go environment in the PRD v2 manuscript and its appendices.",
        "The [axiom and remark index](AXIOMS_AND_REMARKS.md) lists the other statement environments and additional proofs.",
        "The source column identifies the TeX statement, and the Lean column",
        "links each exact declaration name to its definition in the Lean sources.",
        "A finite or conditional core establishes only its stated subclaim.",
        "The proof column gives the source lines of an immediately following proof.",
        "Named inputs are the manuscript’s explicit dependency labels. Other cross-references",
        "and literature cited in the statement or that proof are listed in",
        "[the statement evidence index](../verification/prd-v2-interface.json).",
        "The abstract and conclusion are indexed in",
        "[HEADLINE_CLAIM_SCOPE.md](HEADLINE_CLAIM_SCOPE.md).",
        "",
        f"Theorem-surface SHA-256: `{surface_hash}`.",
        "",
        "| No. | LaTeX label | Kind | Title | Lean declaration | Formalisation | Page | TeX source | Proof lines | Named inputs |",
        "|---|---|---|---|---|---|---|---|---|---|",
    ]
    for row in rows:
        declarations = ", ".join(
            f"[`{name}`](../{locations[name]['path']}#L{locations[name]['line']})"
            for name in row["declarations"]
        ) or "not formalised"
        evidence = row["evidence"]
        proof = evidence["adjacent_proof"]
        cells = [
            str(row["paper_id"]), str(row["label"]), str(row["kind"]),
            str(row["title"]), declarations, str(row["formalisation"]),
            str(row["page"]), f"{row['source']}:{row['source_line']}",
            f"{proof['first_line']}–{proof['last_line']}" if proof else "—",
            ", ".join(evidence["named_prerequisites"]) or "—",
        ]
        lines.append("| " + " | ".join(cells) + " |")
    aliases = [(alias, row["label"]) for row in rows for alias in row["aliases"]]
    if aliases:
        lines.extend(["", "Alternate LaTeX labels for the same statements:"])
        lines.extend(f"- `{alias}` refers to `{primary}`." for alias, primary in aliases)
    return "\n".join(lines) + "\n"


def distinct_declaration_count(rows: list[dict[str, object]]) -> int:
    return len({key for row in rows for key in row["declarations"]})


def validate_lookup_totals(text: str, rows: list[dict[str, object]]) -> None:
    """Compare editorial totals when the supplement states them in its overview."""
    overview = " ".join(text.split())
    actual = distinct_declaration_count(rows)
    patterns = (
        r"complete paper correspondence uses (\d+) distinct Lean lookup keys",
        r"Comparator coverage of seven statements is not coverage of all (\d+) declarations",
    )
    for pattern in patterns:
        for match in re.finditer(pattern, overview):
            if int(match.group(1)) != actual:
                raise ValueError(
                    f"supplement states {match.group(1)} distinct Lean declarations"
                    f" but the full paper index has {actual}"
                )


def validate_full_correspondence_table(
    supplement: Path, rows: list[dict[str, object]]
) -> None:
    """Require every displayed row and lookup key to match the TeX statements."""
    text = strip_comments(supplement.read_text(encoding="utf-8"))
    validate_lookup_totals(text, rows)
    caption = r"\label{tab:lean-correspondence}"
    caption_pos = text.find(caption)
    start = text.rfind(r"{\footnotesize\TableStart", 0, caption_pos)
    if caption_pos < 0 or start < 0:
        raise SystemExit("complete Lean correspondence table is missing")
    end = text.find(r"\end{supertabular}}", caption_pos)
    if end < 0:
        raise SystemExit("complete Lean correspondence table is unterminated")
    expected = {
        str(row["label"]): set(row["declarations"])
        for row in rows
    }
    displayed: dict[str, set[str]] = {}
    for line in text[start:end].splitlines():
        if " & " not in line or not line.rstrip().endswith(r"\\"):
            continue
        labels = re.findall(r"\\gref\{([^}]+)\}", line)
        if not labels:
            continue
        if len(labels) != 1 or labels[0] in displayed:
            raise SystemExit("duplicate or ambiguous Lean correspondence row")
        cleaned = line.replace(r"\allowbreak{}", "")
        keys = re.findall(r"\\path\{([^}]+)\}", cleaned)
        keys.extend(
            key.replace(r"\_", "_")
            for key in re.findall(r"\\texttt\{([^}]+)\}", cleaned)
        )
        displayed[labels[0]] = set(keys)
    missing = sorted(set(expected) - set(displayed))
    extra = sorted(set(displayed) - set(expected))
    different = sorted(
        label for label in set(expected) & set(displayed)
        if expected[label] != displayed[label]
    )
    if missing or extra or different:
        raise SystemExit(
            "Lean correspondence table differs from paper declarations: "
            + json.dumps(
                {"missing": missing, "extra": extra, "key_mismatch": different},
                sort_keys=True,
            )
        )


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
    labels = aux_labels(aux)
    rows = extract_rows(files, source_root, labels)
    passages, other_proofs = supplementary_evidence(files, source_root, labels, rows)
    validate_labels(rows)
    validate_full_correspondence_table(supplement, rows)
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
    locations = lean_source_locations({k for row in rows for k in row["declarations"]})
    interface = {
        "axioms_and_remarks": passages,
        "additional_proofs": other_proofs,
        "lean_declaration_sources": locations,
        "lean_source_lf_sha256": lean_source_hashes(locations),
        "schema": "torus-node-prd-v2-interface-v2",
        "paper_basis": "PRD v2",
        "main_entry": "en/main.tex",
        "auxiliary_file": {"path": "en/main.aux", "sha256": sha256(aux.read_bytes())},
        "theorem_surface_sha256": surface_hash,
        "statement_evidence": {str(row["label"]): row["evidence"] for row in rows},
        "statement_body_sha256": {
            str(row["label"]): str(row["statement_sha256"]) for row in rows
        },
        "statement_count": len(rows),
        "main_text_statement_count": len(main_rows),
        "supplement_narrative_statement_count": len(narrative_rows),
        "custom_numbered_environment_count": len(main_rows) - len(narrative_rows),
        "appendix_statement_count": len(rows) - len(main_rows),
        "mapped_statement_count": sum(bool(row["declarations"]) for row in rows),
        "distinct_declaration_count": distinct_declaration_count(rows),
        "classification_counts": dict(sorted(counts.items())),
        "main_text_classification_counts": dict(
            sorted(Counter(str(row["formalisation"]) for row in main_rows).items())
        ),
        "supplement_narrative_classification_counts": dict(
            sorted(Counter(str(row["formalisation"]) for row in narrative_rows).items())
        ),
        "label_aliases": {
            alias: row["label"] for row in rows for alias in row["aliases"]
        },
        "source_files": [
            {"path": path.relative_to(source_root).as_posix(), "sha256": sha256(path.read_bytes())}
            for path, _ in files
        ],
    }
    return render_report(rows, surface_hash, locations), interface


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--paper-root", required=True, type=Path)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--write", action="store_true")
    mode.add_argument("--check", action="store_true")
    mode.add_argument("--check-surface", action="store_true")
    args = parser.parse_args()
    report, interface = build(args.paper_root)
    passages = render_passages(interface["axioms_and_remarks"], interface["additional_proofs"])
    if args.write:
        PASSAGES.write_text(passages, encoding="utf-8", newline="\n")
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
            or not PASSAGES.is_file() or PASSAGES.read_text(encoding="utf-8") != passages
            or recorded != interface
        ):
            raise SystemExit("PRD v2 interface files are stale")
    else:
        print(json.dumps(interface, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
