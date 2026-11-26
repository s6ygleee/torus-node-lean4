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


def write_branch_svg(out: Path, rows: list[dict[str, object]], graph: dict[str, list[str]]) -> None:
    """Draw an organic explanatory map of the common proof trunk and sectors."""
    counts = Counter(str(row["status"]) for row in rows)
    mapped = sum(bool(row["declarations"]) for row in rows)
    declarations = len({d for row in rows for d in row["declarations"]})
    svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="1400" height="900" viewBox="0 0 1400 900" role="img" aria-labelledby="branch-title branch-desc">
<title id="branch-title">Torus-Node Lean 4 v1.1.0 proof-structure map</title>
<desc id="branch-desc">An organic branching view. A common finite proof trunk grows from trusted definitions through finite completion and statement correspondence to kernel evidence. Curved branches identify the source geometry, spacetime and gravity, gauge and matter, electromagnetic and electroweak, and open continuum sectors.</desc>
<defs>
  <linearGradient id="branch-bg" x1="0" y1="1" x2="1" y2="0"><stop stop-color="#06121f"/><stop offset=".58" stop-color="#0b2430"/><stop offset="1" stop-color="#102b36"/></linearGradient>
  <linearGradient id="trunk" x1="0" y1="1" x2="0" y2="0"><stop stop-color="#355f43"/><stop offset=".55" stop-color="#568b5c"/><stop offset="1" stop-color="#87b56e"/></linearGradient>
  <filter id="soft"><feGaussianBlur stdDeviation="12"/></filter>
  <style>
    text{{font-family:Inter,'Source Sans 3',Arial,sans-serif;fill:#edf5ed}} .title{{font:600 34px Georgia,serif}} .subtitle{{font-size:16px;fill:#b9d0c3}} .node-title{{font-size:20px;font-weight:600}} .node-text{{font-size:14px;fill:#c9ddcf}} .trunk-label{{font-size:14px;font-weight:600;fill:#dcebdc}} .small{{font-size:12px;fill:#a9c2b0}} .count{{font-size:13px;font-weight:600}} .branch{{fill:none;stroke:#537e58;stroke-width:10;stroke-linecap:round}} .branch-hi{{fill:none;stroke:#8eb57a;stroke-width:2.5;stroke-linecap:round}} .twig{{fill:none;stroke:#6f9d68;stroke-width:3;stroke-linecap:round}} .leaf{{fill:#6e9c67;stroke:#a6c794;stroke-width:1}} .leaf-core{{fill:#4b7d58;stroke:#8ebb82;stroke-width:1.5}} .open-leaf{{fill:#8b6d3f;stroke:#e2ad5c;stroke-width:1.5}} .support-leaf{{fill:#6e6385;stroke:#bca6d9;stroke-width:1.5}}
  </style>
</defs>
<rect width="1400" height="900" rx="24" fill="url(#branch-bg)"/>
<circle cx="700" cy="470" r="250" fill="#3f7650" opacity=".07" filter="url(#soft)"/>
<text x="64" y="62" class="title">Lean 4 proof structure - v1.1.0</text>
<text x="64" y="91" class="subtitle">The main stem is the shared finite argument; sector-specific results grow as branches.</text>

<!-- root system and common trunk -->
<path d="M700 820 C650 842 603 858 535 866 M700 820 C748 846 810 858 884 864 M700 820 C681 851 675 869 670 884 M700 820 C720 850 733 870 742 886" class="twig" opacity=".7"/>
<path d="M700 818 C681 744 719 696 700 626 C683 560 719 511 700 444 C684 383 716 332 700 270 C691 229 701 190 700 145" stroke="url(#trunk)" stroke-width="17" fill="none" stroke-linecap="round"/>
<path d="M700 818 C688 748 715 696 700 626 C688 560 714 510 700 444 C690 383 712 332 700 270 C695 229 702 190 700 145" stroke="#b9d59a" stroke-width="2.4" fill="none" stroke-linecap="round" opacity=".75"/>

<!-- connected sector branches -->
<path d="M696 682 C600 666 522 646 426 606 C370 582 315 572 252 574" class="branch"/><path d="M696 682 C600 666 522 646 426 606 C370 582 315 572 252 574" class="branch-hi"/>
<path d="M697 518 C590 491 505 446 424 392 C365 353 301 340 232 344" class="branch"/><path d="M697 518 C590 491 505 446 424 392 C365 353 301 340 232 344" class="branch-hi"/>
<path d="M704 592 C812 579 881 548 962 514 C1020 490 1076 482 1143 488" class="branch"/><path d="M704 592 C812 579 881 548 962 514 C1020 490 1076 482 1143 488" class="branch-hi"/>
<path d="M703 422 C806 401 883 367 960 333 C1022 306 1087 300 1152 310" class="branch"/><path d="M703 422 C806 401 883 367 960 333 C1022 306 1087 300 1152 310" class="branch-hi"/>
<path d="M702 274 C802 264 874 226 956 194 C1015 171 1077 167 1143 176" class="branch"/><path d="M702 274 C802 264 874 226 956 194 C1015 171 1077 167 1143 176" class="branch-hi" stroke-dasharray="7 6"/>

<!-- small leaves make branch direction visible -->
<g transform="translate(515 637) rotate(-24)"><ellipse class="leaf" cx="0" cy="0" rx="18" ry="8"/><ellipse class="leaf" cx="28" cy="-8" rx="17" ry="8" transform="rotate(-28 28 -8)"/></g>
<g transform="translate(472 425) rotate(-34)"><ellipse class="leaf-core" cx="0" cy="0" rx="18" ry="8"/><ellipse class="leaf" cx="29" cy="-10" rx="17" ry="8" transform="rotate(-32 29 -10)"/></g>
<g transform="translate(884 545) rotate(18)"><ellipse class="support-leaf" cx="0" cy="0" rx="18" ry="8"/><ellipse class="leaf" cx="28" cy="8" rx="17" ry="8" transform="rotate(28 28 8)"/></g>
<g transform="translate(899 358) rotate(20)"><ellipse class="leaf-core" cx="0" cy="0" rx="18" ry="8"/><ellipse class="leaf" cx="28" cy="8" rx="17" ry="8" transform="rotate(28 28 8)"/></g>
<g transform="translate(886 219) rotate(18)"><ellipse class="open-leaf" cx="0" cy="0" rx="18" ry="8"/><ellipse class="open-leaf" cx="28" cy="8" rx="17" ry="8" transform="rotate(28 28 8)"/></g>

<!-- organic sector leaves -->
<path d="M92 548 C145 514 350 510 430 564 C456 612 400 668 305 681 C200 696 105 657 82 607 C76 584 80 563 92 548Z" fill="#102e2a" stroke="#68a36d" stroke-width="2"/>
<text x="118" y="568" class="node-title">Source geometry</text><text x="118" y="598" class="node-text">Poisson source and finite support</text><text x="118" y="623" class="node-text">D4 moves, level-3 data, source no-go</text><text x="118" y="648" class="small">finite definitions feed the common stem</text>

<path d="M74 315 C132 279 352 272 437 329 C460 383 408 444 305 456 C196 468 93 432 66 378 C57 353 61 330 74 315Z" fill="#102d2d" stroke="#6a9b79" stroke-width="2"/>
<text x="103" y="337" class="node-title">Spacetime and gravity</text><text x="103" y="368" class="node-text">dimension and Lorentz-signature core</text><text x="103" y="393" class="node-text">relational covariance and finite gravity lemmas</text><text x="103" y="419" class="small">continuum gravity remains conditional</text>

<path d="M969 470 C1028 443 1262 448 1321 507 C1338 558 1277 617 1170 626 C1068 635 982 599 954 548 C946 520 951 490 969 470Z" fill="#142b2b" stroke="#739b77" stroke-width="2"/>
<text x="993" y="493" class="node-title">Gauge and matter</text><text x="993" y="524" class="node-text">commutant blocks and gauge covariance</text><text x="993" y="549" class="node-text">finite links and anomaly cancellation</text><text x="993" y="575" class="small">physical selection is stated separately</text>

<path d="M976 285 C1037 256 1260 261 1320 320 C1337 370 1278 429 1171 438 C1068 447 984 412 958 361 C950 333 957 304 976 285Z" fill="#142c30" stroke="#65a8a1" stroke-width="2"/>
<text x="1000" y="308" class="node-title">Electromagnetic and EW</text><text x="1000" y="339" class="node-text">Maxwell form and photon null direction</text><text x="1000" y="364" class="node-text">tree-level masses and finite coercivity</text><text x="1000" y="390" class="small">nonperturbative gaps remain outside the leaf</text>

<path d="M968 147 C1034 118 1255 122 1321 178 C1337 227 1281 279 1175 286 C1076 292 985 259 958 215 C948 189 952 164 968 147Z" fill="#30291d" stroke="#d59b4d" stroke-width="2" stroke-dasharray="7 5"/>
<text x="995" y="169" class="node-title">Continuum interface</text><text x="995" y="199" class="node-text">Ward, Hodge and OS premises</text><text x="995" y="224" class="node-text">source-to-continuum bridge and four hypotheses</text><text x="995" y="249" class="small">open obligations - not kernel conclusions</text>

<!-- milestones on the main stem -->
<g><circle cx="700" cy="790" r="13" class="leaf-core"/><text x="725" y="796" class="trunk-label">Trusted finite definitions</text></g>
<g><circle cx="700" cy="650" r="13" class="leaf-core"/><text x="725" y="656" class="trunk-label">Torus-node objects</text></g>
<g><circle cx="700" cy="530" r="13" class="leaf-core"/><text x="725" y="536" class="trunk-label">Finite completion</text></g>
<g><circle cx="700" cy="400" r="13" class="leaf-core"/><text x="725" y="406" class="trunk-label">Common algebraic core</text></g>
<g><circle cx="700" cy="255" r="13" class="support-leaf"/><text x="720" y="248" class="trunk-label">Paper crosswalk</text><text x="720" y="268" class="small">{mapped} mapped rows / {declarations} lookup keys</text></g>
<g><circle cx="700" cy="137" r="20" fill="#9fc885" stroke="#d8edc1" stroke-width="2"/><circle cx="700" cy="137" r="6" fill="#eff7e6"/><text x="728" y="143" class="node-title">Kernel evidence</text></g>

<!-- compact legend and evidence counts -->
<g transform="translate(74 826)"><ellipse class="leaf-core" cx="12" cy="0" rx="12" ry="6"/><text x="30" y="5" class="small">exact {counts['exact']}</text><ellipse class="leaf" cx="128" cy="0" rx="12" ry="6"/><text x="146" y="5" class="small">finite/core {counts['finite-core']}</text><ellipse class="support-leaf" cx="282" cy="0" rx="12" ry="6"/><text x="300" y="5" class="small">supporting {counts['supporting']}</text><ellipse class="open-leaf" cx="421" cy="0" rx="12" ry="6"/><text x="439" y="5" class="small">hypotheses {counts['hypothesis']}</text><ellipse cx="572" cy="0" rx="12" ry="6" fill="#62717a" stroke="#9babb3"/><text x="590" y="5" class="small">no Lean counterpart {counts['other']}</text></g>
<text x="1326" y="850" text-anchor="end" class="small">Explanatory layout; exact records remain in the crosswalk and dependency JSON.</text>
</svg>'''
    (out / "verification-branch-map.svg").write_text(svg + "\n", encoding="utf-8")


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
- `verification-branch-map.svg`: organic common-trunk and sector-branch view.
- `verification-branch-map.png`: high-resolution raster rendering of the branch map.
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
    write_branch_svg(out, rows, graph)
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
