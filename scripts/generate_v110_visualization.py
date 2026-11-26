#!/usr/bin/env python3
"""Generate a deterministic visual index for the preserved v1.1.0 release.

The generator reads the published statement crosswalk and the syntactic Lean
import graph.  It documents the release; it does not perform kernel checking.
"""

from __future__ import annotations

import argparse
import hashlib
import html
import json
import re
import tempfile
from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
TABLE = ROOT / "report" / "STATEMENT_DECLARATION_TABLE.md"
LEAN = ROOT / "lean"
TRACKED = ROOT / "visualization" / "v1.1.0"

LABELS = {
    "exact": "Exact formal counterpart",
    "finite-core": "Finite or conditional core",
    "supporting": "Supporting formal lemmas",
    "hypothesis": "Open hypothesis",
    "other": "Other recorded scope",
}
COLORS = {
    "exact": "#4fd1c5",
    "finite-core": "#63b3ed",
    "supporting": "#d6bcfa",
    "hypothesis": "#f6ad55",
    "other": "#a0aec0",
}


def scope_key(scope: str) -> str:
    value = scope.lower()
    if value.strip() == "exact":
        return "exact"
    if "finite or conditional core" in value:
        return "finite-core"
    if "supporting" in value:
        return "supporting"
    if "hypothesis" in value or "not formalised" in value:
        return "hypothesis"
    return "other"


def parse_crosswalk() -> list[dict[str, object]]:
    rows: list[dict[str, object]] = []
    for line in TABLE.read_text(encoding="utf-8").splitlines():
        if not line.startswith("|") or line.startswith("|---"):
            continue
        cells = [cell.strip() for cell in line.strip().strip("|").split("|")]
        if len(cells) != 6 or cells[0] == "No.":
            continue
        number, kind, title, declaration_cell, scope, page = cells
        section = re.match(r"([IVXLCDM]+)", number)
        rows.append({
            "number": number,
            "section": section.group(1) if section else "H",
            "kind": kind,
            "title": title,
            "declarations": re.findall(r"`([^`]+)`", declaration_cell),
            "formalisation": scope,
            "status": scope_key(scope),
            "page": page,
        })
    if not rows:
        raise SystemExit(f"no rows parsed from {TABLE}")
    return rows


def lean_module(path: Path) -> str:
    return ".".join(path.relative_to(LEAN).with_suffix("").parts)


def parse_import_graph() -> dict[str, list[str]]:
    modules = {lean_module(path): path for path in LEAN.rglob("*.lean")}
    graph: dict[str, list[str]] = {}
    for name, path in sorted(modules.items()):
        imports = []
        for line in path.read_text(encoding="utf-8").splitlines():
            match = re.fullmatch(r"\s*import\s+([A-Za-z0-9_.]+)\s*", line)
            if match and match.group(1) in modules:
                imports.append(match.group(1))
        graph[name] = sorted(set(imports))
    return graph


def write_data(out: Path, rows: list[dict[str, object]], graph: dict[str, list[str]]) -> None:
    proof_map = {
        "release": "v1.1.0",
        "source": "report/STATEMENT_DECLARATION_TABLE.md",
        "source_sha256": hashlib.sha256(TABLE.read_bytes()).hexdigest(),
        "interpretation": "Recorded correspondence; not a substitute for kernel checking.",
        "statements": rows,
    }
    (out / "proof-map.json").write_text(
        json.dumps(proof_map, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    (out / "module-dependencies.json").write_text(
        json.dumps({"release": "v1.1.0", "modules": graph}, indent=2) + "\n",
        encoding="utf-8",
    )


def write_svg(out: Path, rows: list[dict[str, object]], graph: dict[str, list[str]]) -> None:
    counts = Counter(str(row["status"]) for row in rows)
    mapped = sum(bool(row["declarations"]) for row in rows)
    declarations = len({d for row in rows for d in row["declarations"]})
    cards = []
    for i, key in enumerate(LABELS):
        x = 60 + 215 * i
        cards.append(
            f'<rect x="{x}" y="350" width="190" height="92" rx="13" fill="#13243d" '
            f'stroke="{COLORS[key]}"/><text x="{x+16}" y="384" class="n">{counts[key]}</text>'
            f'<text x="{x+16}" y="416" class="s">{html.escape(LABELS[key])}</text>'
        )
    edges = sum(map(len, graph.values()))
    svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="1160" height="540" viewBox="0 0 1160 540" role="img" aria-labelledby="t d">
<title id="t">Torus-Node Lean 4 v1.1.0 verification map</title><desc id="d">Paper statements, Lean declarations, and recorded formalisation scopes.</desc>
<defs><linearGradient id="bg"><stop stop-color="#071426"/><stop offset="1" stop-color="#102b46"/></linearGradient><marker id="a" markerWidth="10" markerHeight="10" refX="9" refY="3" orient="auto"><path d="M0,0 L0,6 L9,3z" fill="#8fb8d8"/></marker><style>text{{font-family:Arial,sans-serif;fill:#edf6ff}}.h{{font:600 32px Georgia,serif}}.b{{font-size:20px;font-weight:600}}.n{{font-size:29px;font-weight:700}}.s{{font-size:13px;fill:#c9d9e8}}.p{{font-size:15px;fill:#b9cee1}}</style></defs>
<rect width="1160" height="540" rx="18" fill="url(#bg)"/><text x="60" y="62" class="h">Lean 4 verification map - v1.1.0</text><text x="60" y="92" class="p">Documented correspondence and syntactic project structure</text>
<rect x="60" y="136" width="280" height="130" rx="16" fill="#13243d" stroke="#3c6f94"/><text x="84" y="178" class="b">Paper statements</text><text x="84" y="222" class="n">{len(rows)}</text><text x="84" y="248" class="p">definitions through open hypotheses</text>
<line x1="340" y1="201" x2="425" y2="201" stroke="#8fb8d8" stroke-width="3" marker-end="url(#a)"/>
<rect x="440" y="136" width="280" height="130" rx="16" fill="#13243d" stroke="#3c6f94"/><text x="464" y="178" class="b">Lean declarations</text><text x="464" y="222" class="n">{declarations}</text><text x="464" y="248" class="p">lookup keys across {mapped} mapped rows</text>
<line x1="720" y1="201" x2="805" y2="201" stroke="#8fb8d8" stroke-width="3" marker-end="url(#a)"/>
<rect x="820" y="136" width="280" height="130" rx="16" fill="#13243d" stroke="#3c6f94"/><text x="844" y="178" class="b">Kernel evidence</text><text x="844" y="210" class="p">release checks remain distinct</text><text x="844" y="235" class="p">from conditional physical claims</text>
<text x="60" y="320" class="b">Formalisation scope in the release crosswalk</text>{''.join(cards)}
<rect x="60" y="474" width="1040" height="40" rx="10" fill="#0b1c30" stroke="#315979"/><text x="78" y="499" class="p">Syntactic structure: {len(graph)} Lean modules, {edges} internal import edges. This figure is not a proof certificate.</text></svg>'''
    (out / "verification-overview.svg").write_text(svg + "\n", encoding="utf-8")


def write_html(out: Path, rows: list[dict[str, object]], graph: dict[str, list[str]]) -> None:
    statement_data = json.dumps(rows, ensure_ascii=False).replace("</", "<\\/")
    module_data = json.dumps(graph).replace("</", "<\\/")
    status_options = "".join(f'<option value="{k}">{html.escape(v)}</option>' for k, v in LABELS.items())
    page = f'''<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Lean 4 v1.1.0 verification map</title><style>
:root{{color-scheme:dark;--bg:#071426;--panel:#10233b;--line:#315979;--text:#edf6ff;--muted:#b9cee1}}*{{box-sizing:border-box}}body{{margin:0;background:var(--bg);color:var(--text);font:16px/1.5 Arial,sans-serif}}main{{max-width:1250px;margin:auto;padding:42px 22px 70px}}h1,h2{{font-family:Georgia,serif}}.note{{color:var(--muted);max-width:82ch}}.controls{{display:grid;grid-template-columns:2fr 1fr;gap:12px;margin:24px 0}}input,select{{padding:12px;background:#0b1c30;color:var(--text);border:1px solid var(--line);border-radius:8px}}.wrap{{overflow:auto;border:1px solid var(--line);border-radius:12px}}table{{border-collapse:collapse;width:100%;min-width:940px}}th,td{{padding:11px 13px;border-bottom:1px solid #203c57;text-align:left;vertical-align:top}}th{{background:#132b47}}code{{color:#9de5df}}details{{margin-top:28px;padding:16px;background:var(--panel);border:1px solid var(--line);border-radius:12px}}#mods{{columns:2}}@media(max-width:700px){{.controls{{grid-template-columns:1fr}}#mods{{columns:1}}}}</style></head><body><main>
<h1>Lean 4 verification map - v1.1.0</h1><p class="note">Searchable paper-to-declaration correspondence and syntactic import structure. This documentation does not replace kernel verification and does not promote conditional results to theorems.</p>
<div class="controls"><input id="q" type="search" placeholder="Search title or Lean declaration" aria-label="Search"><select id="st"><option value="">All formalisation scopes</option>{status_options}</select></div><p id="count" class="note"></p>
<div class="wrap"><table><thead><tr><th>No.</th><th>Kind</th><th>Statement</th><th>Lean declaration</th><th>Scope</th><th>Page</th></tr></thead><tbody id="body"></tbody></table></div>
<details><summary>Lean module import graph</summary><p class="note">Only imports between project modules are shown.</p><div id="mods"></div></details>
<script id="data" type="application/json">{statement_data}</script><script id="modules" type="application/json">{module_data}</script><script>
const rows=JSON.parse(document.getElementById('data').textContent),mods=JSON.parse(document.getElementById('modules').textContent),labels={json.dumps(LABELS)};const esc=s=>String(s).replace(/[&<>"']/g,c=>({{'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}}[c]));function draw(){{const q=document.getElementById('q').value.toLowerCase(),st=document.getElementById('st').value,f=rows.filter(x=>(!st||x.status===st)&&(!q||[x.number,x.kind,x.title,x.formalisation,...x.declarations].join(' ').toLowerCase().includes(q)));document.getElementById('body').innerHTML=f.map(x=>`<tr><td>${{esc(x.number)}}</td><td>${{esc(x.kind)}}</td><td>${{esc(x.title)}}</td><td>${{x.declarations.length?x.declarations.map(d=>`<code>${{esc(d)}}</code>`).join('<br>'):'-'}}</td><td>${{esc(labels[x.status]||x.formalisation)}}</td><td>${{esc(x.page)}}</td></tr>`).join('');document.getElementById('count').textContent=`${{f.length}} of ${{rows.length}} statements shown`;}}document.getElementById('q').addEventListener('input',draw);document.getElementById('st').addEventListener('input',draw);document.getElementById('mods').innerHTML=Object.entries(mods).map(([n,d])=>`<p><code>${{esc(n)}}</code><br><small>${{d.length?'imports '+d.map(esc).join(', '):'no internal imports'}}</small></p>`).join('');draw();</script></main></body></html>'''
    (out / "index.html").write_text(page + "\n", encoding="utf-8")


def write_readme(out: Path, rows: list[dict[str, object]], graph: dict[str, list[str]]) -> None:
    content = f"""# Lean 4 v1.1.0 visual index

This directory is a derived documentation view. It does not modify the
preserved v1.1.0 proof sources.

- `verification-overview.svg`: compact publication figure.
- `verification-overview.png`: 2320 by 1080 raster rendering of the SVG.
- `index.html`: searchable statement and module view.
- `proof-map.json`: machine-readable paper correspondence.
- `module-dependencies.json`: syntactic project-import graph.

The input contains {len(rows)} paper statements and {len(graph)} Lean modules.
Formalisation labels are reproduced from the release crosswalk. A finite or
conditional core must not be read as a proof of an open physical interface.

Regenerate with `python3 scripts/generate_v110_visualization.py`. Use `--check`
to compare deterministic output with the tracked files.
"""
    (out / "README.md").write_text(content, encoding="utf-8")


def generate(out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    rows, graph = parse_crosswalk(), parse_import_graph()
    write_data(out, rows, graph)
    write_svg(out, rows, graph)
    write_html(out, rows, graph)
    write_readme(out, rows, graph)


def snapshot(root: Path) -> dict[str, bytes]:
    return {
        p.relative_to(root).as_posix(): p.read_bytes()
        for p in root.rglob("*")
        if p.is_file() and p.suffix.lower() != ".png"
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    if not args.check:
        generate(TRACKED)
        return 0
    with tempfile.TemporaryDirectory(prefix="torus-node-viz-") as temp:
        candidate = Path(temp)
        generate(candidate)
        if snapshot(candidate) != snapshot(TRACKED):
            print("v1.1.0 visual index is stale")
            return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
