#!/usr/bin/env python3
"""Generate the full v1.1.0 manuscript-to-Lean continuity map."""

from __future__ import annotations

import argparse
import html
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "visualization" / "v1.1.0" / "proof-map.json"
OUTPUT = ROOT / "visualization" / "v1.1.0" / "verification-continuity-map.svg"

GROUP_NAMES = {
    "II": "Starting object",
    "HYP": "Four open physical hypotheses",
    "III": "Source geometry and finite completion",
    "IV": "Emergent spacetime",
    "V": "Gravity",
    "VI": "Gauge structure and chiral matter",
    "VII": "Rotating waves and resonance",
    "VIII": "Electromagnetic sector",
    "IX": "Electroweak sector",
    "X": "Strong sector",
    "XI": "Reflection positivity",
    "XII": "Source-to-continuum interface",
    "XIII": "Specialised coupled models",
    "XVII": "Yang--Mills interface",
    "A": "Appendix A: percolation estimates",
    "E": "Appendix E: finite completion results",
}

STATUS = {
    "exact": ("#4f8358", "#a9cf94", "exact"),
    "finite-core": ("#799b66", "#d0e4b5", "finite/core"),
    "supporting": ("#706487", "#c7b1df", "support"),
    "hypothesis": ("#9a6e31", "#efb258", "hypothesis"),
    "other": ("#0b1c25", "#94a4a8", "no counterpart"),
}

def group_key(row: dict[str, object], index: int) -> str:
    number = str(row["number"])
    if index == 0:
        return "II"
    if index <= 4 and row["kind"] == "Hypothesis":
        return "HYP"
    if number.startswith("A."):
        return "A"
    if number.startswith("E."):
        return "E"
    return str(row["section"])


def build_groups(rows: list[dict[str, object]]) -> list[tuple[str, list[dict[str, object]]]]:
    groups: list[tuple[str, list[dict[str, object]]]] = []
    for index, row in enumerate(rows):
        key = group_key(row, index)
        if not groups or groups[-1][0] != key:
            groups.append((key, []))
        groups[-1][1].append(row)
    return groups


def esc(value: object) -> str:
    return html.escape(str(value), quote=True)


def clean_title(value: object, limit: int = 72) -> str:
    text = str(value)
    text = text.replace("$", "").replace("{", "").replace("}", "")
    text = text.replace("--", "-")
    return text if len(text) <= limit else text[: limit - 1].rstrip() + "…"


def render(rows: list[dict[str, object]]) -> str:
    groups = build_groups(rows)
    width, header, row_h, gap = 2600, 265, 34, 30
    heights = [max(160, 116 + len(items) * row_h) for _, items in groups]
    height = header + sum(heights) + gap * (len(groups) - 1) + 205
    trunk_x, left_x, right_x, leaf_w = width // 2, 60, 1520, 1020
    counts = Counter(str(row["status"]) for row in rows)
    mapped = sum(bool(row["declarations"]) for row in rows)
    parts = [f'''<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" role="img" aria-labelledby="title desc">
<title id="title">Torus-Node Lean 4 v1.1.0 full statement continuity map</title>
<desc id="desc">All 126 manuscript statements in reading order. Filled nodes have recorded Lean counterparts; hollow or amber nodes expose gaps. Links do not assert theorem-level dependency.</desc>
<defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#06131f"/><stop offset=".55" stop-color="#0b2730"/><stop offset="1" stop-color="#102b32"/></linearGradient>
<marker id="arrow" viewBox="0 0 10 10" refX="5" refY="8" markerWidth="9" markerHeight="9" orient="auto"><path d="M1 1L5 8 9 1" fill="none" stroke="#b6d59a" stroke-width="1.4"/></marker>
<style>text{{font-family:Inter,Arial,sans-serif;fill:#eef5ee}}.heading{{font:600 36px Georgia,serif}}.subtitle{{font-size:17px;fill:#bfd3c2}}.section{{font-size:23px;font-weight:600}}.summary{{font-size:14px;fill:#b7cdbb}}.number{{font-size:14px;font-weight:600}}.statement{{font-size:14px;fill:#d5e2d6}}.status{{font-size:12px;font-weight:600}}.label{{font-size:14px;font-weight:600}}.note{{font-size:13px;fill:#adc1b1}}.vine{{fill:none;stroke:#557f57;stroke-width:12;stroke-linecap:round}}.vine2{{fill:none;stroke:#a0c67f;stroke-width:2.5;stroke-linecap:round}}.twig{{fill:none;stroke:#6f9a66;stroke-width:5;stroke-linecap:round}}.twig2{{fill:none;stroke:#b0cf91;stroke-width:1.4;stroke-linecap:round}}</style></defs>
<rect width="{width}" height="{height}" rx="28" fill="url(#bg)"/>
<text x="70" y="66" class="heading">Torus-Node v1.1.0 - 126-statement continuity map</text>
<text x="70" y="101" class="subtitle">Start and endpoint are explicit; every theorem, proposition, lemma, corollary, definition and hypothesis is shown.</text>
<text x="70" y="132" class="note">Central vine = manuscript order. Branches = sections. Node links = formal-coverage continuity, not proof dependency.</text><g transform="translate(72 176)">''']
    lx = 0
    for key in ("exact", "finite-core", "supporting", "hypothesis", "other"):
        fill, stroke, label = STATUS[key]
        dash = ' stroke-dasharray="4 3"' if key == "other" else ""
        parts.append(f'<circle cx="{lx + 9}" cy="0" r="8" fill="{fill}" stroke="{stroke}" stroke-width="2"{dash}/><text x="{lx + 25}" y="5" class="note">{esc(label)} {counts[key]}</text>')
        lx += 230
    parts.append(f'<text x="{width - 144}" y="5" text-anchor="end" class="note">126 statements / {mapped} with lookup keys</text></g>')

    start_y = header - 28
    parts += [
        f'<circle cx="{trunk_x}" cy="{start_y}" r="24" fill="#a4cc83" stroke="#e0efd0" stroke-width="3"/>',
        f'<circle cx="{trunk_x}" cy="{start_y}" r="7" fill="#f2f8eb"/>',
        f'<text x="{trunk_x + 38}" y="{start_y - 5}" class="section">START</text>',
        f'<text x="{trunk_x + 38}" y="{start_y + 20}" class="note">II.1 Torus node - first object in the current crosswalk</text>',
    ]

    y = header + 45
    centres: list[float] = []
    layouts = []
    for index, ((key, items), block_h) in enumerate(zip(groups, heights)):
        side = "left" if index % 2 == 0 else "right"
        centres.append(y + block_h / 2)
        layouts.append((key, items, y, block_h, side))
        y += block_h + gap

    end_y = y + 44
    trunk = f'M{trunk_x} {start_y + 25} C{trunk_x - 18} {start_y + 100} {trunk_x + 16} {centres[0] - 60} {trunk_x} {centres[0]}'
    for a, b in zip(centres, centres[1:]):
        mid = (a + b) / 2
        trunk += f' C{trunk_x - 18} {mid - 35} {trunk_x + 18} {mid + 35} {trunk_x} {b}'
    trunk += f' C{trunk_x - 18} {centres[-1] + 60} {trunk_x + 14} {end_y - 55} {trunk_x} {end_y}'
    parts += [f'<path d="{trunk}" class="vine" marker-end="url(#arrow)"/>', f'<path d="{trunk}" class="vine2"/>']

    for key, items, y0, block_h, side in layouts:
        cy = y0 + block_h / 2
        x = left_x if side == "left" else right_x
        leaf_edge = x + leaf_w if side == "left" else x
        control = trunk_x - 145 if side == "left" else trunk_x + 145
        branch = f'M{trunk_x} {cy} C{control} {cy - 10} {leaf_edge + (40 if side == "left" else -40)} {cy + 8} {leaf_edge} {cy}'
        parts += [f'<path d="{branch}" class="twig"/>', f'<path d="{branch}" class="twig2"/>']

        top, bottom = y0 + 8, y0 + block_h - 8
        organic = (
            f'M{x + 46} {top} C{x + 326} {top - 14} {x + 734} {top - 10} {x + leaf_w - 42} {top + 26} '
            f'C{x + leaf_w + 10} {top + block_h * .30} {x + leaf_w + 6} {top + block_h * .72} {x + leaf_w - 34} {bottom - 16} '
            f'C{x + 714} {bottom + 15} {x + 286} {bottom + 12} {x + 38} {bottom - 12} '
            f'C{x - 8} {top + block_h * .70} {x - 6} {top + block_h * .28} {x + 46} {top}Z'
        )
        gaps = sum(str(item["status"]) in {"hypothesis", "other"} for item in items)
        border = "#d39a4b" if gaps else "#6f9f70"
        plural = "s" if gaps != 1 else ""
        parts += [
            f'<path d="{organic}" fill="#0f2c2a" stroke="{border}" stroke-width="2"/>',
            f'<text x="{x + 54}" y="{y0 + 45}" class="section">{esc(GROUP_NAMES[key])}</text>',
            f'<text x="{x + leaf_w - 52}" y="{y0 + 44}" text-anchor="end" class="summary">{len(items)} statements / {gaps} formal gap{plural}</text>',
        ]

        node_x, number_x = x + 60, x + 84
        title_x, status_x = x + 178, x + leaf_w - 54
        first_y = y0 + 91
        previous_mapped: bool | None = None

        for row_index, row in enumerate(items):
            node_y = first_y + row_index * row_h
            is_mapped = bool(row["declarations"])
            if row_index:
                line_style = "" if is_mapped and previous_mapped else ' stroke-dasharray="5 5"'
                line_colour = "#759c70" if is_mapped and previous_mapped else "#b1844b"
                parts.append(f'<line x1="{node_x}" y1="{node_y - row_h + 10}" x2="{node_x}" y2="{node_y - 10}" stroke="{line_colour}" stroke-width="2"{line_style}/>')
            previous_mapped = is_mapped
            status = str(row["status"])
            fill, stroke, label = STATUS[status]
            dash = ' stroke-dasharray="4 3"' if status == "other" else ""
            tooltip = (
                f'{row["number"]} {row["kind"]}: {row["title"]}. '
                f'Formalisation: {row["formalisation"]}. '
                f'Lean lookup keys: {len(row["declarations"])}. Page {row["page"]}.'
            )
            parts += [
                f'<g><title>{esc(tooltip)}</title>',
                f'<circle cx="{node_x}" cy="{node_y}" r="9" fill="{fill}" stroke="{stroke}" stroke-width="2"{dash}/>',
            ]
            if status == "other":
                parts.append(f'<path d="M{node_x - 4} {node_y}H{node_x + 4}" stroke="{stroke}" stroke-width="1.5"/>')
            parts += [
                f'<text x="{number_x}" y="{node_y + 5}" class="number">{esc(row["number"])}</text>',
                f'<text x="{title_x}" y="{node_y + 5}" class="statement">{esc(clean_title(row["title"]))}</text>',
                f'<text x="{status_x}" y="{node_y + 5}" text-anchor="end" class="status" fill="{stroke}">{esc(label)}</text>',
                "</g>",
            ]

        checkpoint_fill = "#9a6e31" if gaps else "#4f8358"
        checkpoint_stroke = "#efb258" if gaps else "#b8d79e"
        direction = 1 if side == "left" else -1
        anchor = "start" if side == "left" else "end"
        parts += [
            f'<circle cx="{trunk_x}" cy="{cy}" r="15" fill="{checkpoint_fill}" stroke="{checkpoint_stroke}" stroke-width="2"/>',
            f'<text x="{trunk_x + direction * 25}" y="{cy - 5}" text-anchor="{anchor}" class="label">{esc(key)}</text>',
            f'<text x="{trunk_x + direction * 25}" y="{cy + 17}" text-anchor="{anchor}" class="note">{gaps} gap{plural}</text>',
        ]

    parts += [
        f'<circle cx="{trunk_x}" cy="{end_y}" r="25" fill="#87ad70" stroke="#d8ebc5" stroke-width="3"/>',
        f'<path d="M{trunk_x - 8} {end_y}L{trunk_x - 1} {end_y + 7} {trunk_x + 11} {end_y - 9}" fill="none" stroke="#f0f7e9" stroke-width="3"/>',
        f'<text x="{trunk_x + 42}" y="{end_y - 5}" class="section">END OF CURRENT CROSSWALK</text>',
        f'<text x="{trunk_x + 42}" y="{end_y + 21}" class="note">E.4 Periodic coexact compactness - documentary endpoint, not a claim that the theory is complete</text>',
        f'<text x="70" y="{height - 46}" class="note">Dashed node links expose a break in formal coverage. Exact theorem-level dependencies require a declaration dependency export and are not inferred from reading order.</text>',
        "</svg>",
    ]
    return "\n".join(parts) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    rows = json.loads(DATA.read_text(encoding="utf-8"))["statements"]
    svg = render(rows)
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_text(encoding="utf-8") != svg:
            print("v1.1.0 continuity map is stale")
            return 1
        return 0
    OUTPUT.write_text(svg, encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
