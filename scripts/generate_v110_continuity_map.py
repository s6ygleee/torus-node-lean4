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
ARCH_OUTPUT = ROOT / "visualization" / "v1.1.0" / "verification-architecture-map.svg"
TREE_OUTPUT = ROOT / "visualization" / "v1.1.0" / "verification-proof-tree.svg"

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
<text x="70" y="132" class="note">Thin central vine = manuscript order. Green segments = covered transitions. Amber dashes = transitions across formal gaps. Internal twigs = statements, not proof dependencies.</text><g transform="translate(72 176)">''']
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
    parts.append(f'<path d="{trunk}" class="vine" opacity=".32"/>')
    points = [start_y + 25, *centres, end_y]
    point_gaps = [0, *(sum(str(item["status"]) in {"hypothesis", "other"} for item in items) for _, items, _, _, _ in layouts), 0]
    for segment_index, (a, b) in enumerate(zip(points, points[1:])):
        mid = (a + b) / 2
        segment = f'M{trunk_x} {a} C{trunk_x - 18} {mid - 30} {trunk_x + 18} {mid + 30} {trunk_x} {b}'
        broken = bool(point_gaps[segment_index] or point_gaps[segment_index + 1])
        colour = "#d39a4b" if broken else "#a0c67f"
        dash = ' stroke-dasharray="10 8"' if broken else ""
        marker = ' marker-end="url(#arrow)"' if segment_index == len(points) - 2 else ""
        parts.append(f'<path d="{segment}" fill="none" stroke="{colour}" stroke-width="3.2" stroke-linecap="round"{dash}{marker}/>' )

    for key, items, y0, block_h, side in layouts:
        cy = y0 + block_h / 2
        x = left_x if side == "left" else right_x
        leaf_edge = x + leaf_w if side == "left" else x
        stem_x = x + leaf_w - 60 if side == "left" else x + 60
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
            f'<line x1="{leaf_edge}" y1="{cy}" x2="{stem_x}" y2="{cy}" stroke="#719a68" stroke-width="3"/>',
            f'<text x="{x + 54}" y="{y0 + 45}" class="section">{esc(GROUP_NAMES[key])}</text>',
            f'<text x="{x + leaf_w - 52}" y="{y0 + 44}" text-anchor="end" class="summary">{len(items)} statements / {gaps} formal gap{plural}</text>',
        ]

        if side == "left":
            node_x, number_x = stem_x - 28, x + 54
            title_x, status_x = x + 145, x + leaf_w - 112
        else:
            node_x, number_x = stem_x + 28, x + 110
            title_x, status_x = x + 205, x + leaf_w - 54
        first_y = y0 + 91
        previous_mapped: bool | None = None

        for row_index, row in enumerate(items):
            node_y = first_y + row_index * row_h
            is_mapped = bool(row["declarations"])
            if row_index:
                line_style = "" if is_mapped and previous_mapped else ' stroke-dasharray="5 5"'
                line_colour = "#759c70" if is_mapped and previous_mapped else "#b1844b"
                parts.append(f'<line x1="{stem_x}" y1="{node_y - row_h}" x2="{stem_x}" y2="{node_y}" stroke="{line_colour}" stroke-width="2"{line_style}/>')
            previous_mapped = is_mapped
            status = str(row["status"])
            fill, stroke, label = STATUS[status]
            dash = ' stroke-dasharray="4 3"' if status == "other" else ""
            twig_end = node_x + 10 if side == "left" else node_x - 10
            twig_colour = "#759c70" if is_mapped else "#b1844b"
            twig_dash = "" if is_mapped else ' stroke-dasharray="5 5"'
            tooltip = (
                f'{row["number"]} {row["kind"]}: {row["title"]}. '
                f'Formalisation: {row["formalisation"]}. '
                f'Lean lookup keys: {len(row["declarations"])}. Page {row["page"]}.'
            )
            parts += [
                f'<g><title>{esc(tooltip)}</title>',
                f'<line x1="{stem_x}" y1="{node_y}" x2="{twig_end}" y2="{node_y}" stroke="{twig_colour}" stroke-width="2"{twig_dash}/>',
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


def render_architecture(rows: list[dict[str, object]]) -> str:
    grouped = {key: items for key, items in build_groups(rows)}
    width, height = 4050, 3100
    boxes = {
        "A": (120, 170, 700, 360),
        "IV": (1030, 180, 700, 430),
        "V": (1940, 150, 700, 430),
        "XIII": (2920, 260, 650, 300),
        "E": (1100, 760, 700, 330),
        "XI": (2050, 720, 700, 350),
        "III": (170, 990, 800, 670),
        "XII": (2900, 1000, 700, 390),
        "VI": (1080, 1320, 800, 720),
        "VII": (2070, 1410, 700, 320),
        "VIII": (2940, 1480, 700, 520),
        "IX": (2070, 2020, 700, 500),
        "X": (1040, 2290, 650, 300),
        "XVII": (1870, 2600, 700, 320),
    }
    labels = {
        "III": "Source and finite completion",
        "IV": "Spacetime",
        "V": "Gravity",
        "VI": "Gauge and chiral matter",
        "VII": "Wave and resonance",
        "VIII": "Electromagnetism",
        "IX": "Electroweak sector",
        "X": "Strong sector",
        "XI": "Reflection positivity",
        "XII": "Continuum interface",
        "XIII": "Coupled specialisations",
        "XVII": "Yang--Mills interface",
        "A": "Percolation support",
        "E": "Finite-completion support",
    }
    parts = [f'''<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" role="img" aria-labelledby="arch-title arch-desc">
<title id="arch-title">Torus-Node v1.1.0 model architecture and formal-coverage map</title>
<desc id="arch-desc">The main construction grows from the Torus node through the finite source toward the conditional continuum interface. Spacetime, gravity, gauge, electromagnetic, electroweak, strong and reflection-positive branches leave the core, sometimes merge again, and sometimes terminate at open hypotheses. Every manuscript statement is shown as a leaf within its sector.</desc>
<defs><linearGradient id="abg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#06131f"/><stop offset=".6" stop-color="#0b2630"/><stop offset="1" stop-color="#102d31"/></linearGradient>
<marker id="ahead" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="10" markerHeight="10" orient="auto"><path d="M1 1L8 5 1 9" fill="none" stroke="context-stroke" stroke-width="1.5"/></marker>
<style>text{{font-family:Inter,Arial,sans-serif;fill:#edf5ee}}.h{{font:600 38px Georgia,serif}}.sub{{font-size:17px;fill:#bfd1c2}}.boxh{{font-size:22px;font-weight:600}}.small{{font-size:13px;fill:#aac0ad}}.leaftext{{font-size:12px;font-weight:600}}.core{{fill:none;stroke:#a4c982;stroke-width:10;stroke-linecap:round;marker-end:url(#ahead)}}.branch{{fill:none;stroke:#719b68;stroke-width:5;stroke-linecap:round;marker-end:url(#ahead)}}.support{{fill:none;stroke:#9d89b7;stroke-width:4;stroke-dasharray:9 7;marker-end:url(#ahead)}}.open{{fill:none;stroke:#d59a47;stroke-width:4;stroke-dasharray:10 7;marker-end:url(#ahead)}}</style></defs>
<rect width="{width}" height="{height}" rx="28" fill="url(#abg)"/>
<text x="65" y="65" class="h">Torus-Node v1.1.0 - model architecture and proof-coverage branches</text>
<text x="65" y="101" class="sub">The thick route is the common construction. Side branches may rejoin, remain auxiliary, or terminate at an open hypothesis.</text>
<text x="65" y="132" class="small">Statement leaves show formal coverage. Section-level arrows describe the manuscript's construction, not declaration-level Lean proof dependencies.</text>''']

    def edge(path: str, kind: str) -> None:
        parts.append(f'<path d="{path}" class="{kind}"/>')

    # The shared construction and the branches that return to it.
    edge("M120 1300 C135 1300 150 1300 170 1300", "core")
    edge("M970 1220 C1600 1110 2270 1110 2900 1190", "core")
    edge("M3600 1190 C3640 1190 3660 1190 3700 1190", "core")
    edge("M760 990 C850 760 930 560 1030 420", "branch")
    edge("M1730 390 C1810 350 1870 350 1940 365", "branch")
    edge("M2640 365 C2740 360 2840 380 2920 410", "branch")
    edge("M3240 560 C3240 720 3240 850 3240 1000", "branch")
    edge("M970 1390 C1010 1500 1040 1600 1080 1660", "branch")
    edge("M1880 1600 C1950 1540 2010 1530 2070 1560", "branch")
    edge("M2770 1570 C2830 1570 2880 1600 2940 1660", "branch")
    edge("M1710 2040 C1850 2140 1940 2220 2070 2260", "branch")
    edge("M1450 2040 C1390 2140 1340 2210 1360 2290", "branch")
    edge("M1690 2440 C1760 2560 1810 2660 1870 2740", "branch")
    edge("M970 1100 C1350 850 1670 850 2050 895", "branch")
    edge("M2750 895 C2810 970 2850 1070 2900 1160", "branch")
    edge("M1880 1470 C2240 1040 2570 600 2920 430", "branch")

    # Auxiliary inputs and explicitly open endpoints.
    edge("M470 530 C470 700 470 830 520 990", "support")
    edge("M1100 920 C980 930 900 1000 820 1080", "support")
    edge("M1800 920 C2200 920 2540 1030 2900 1160", "support")
    edge("M3640 1740 C3660 1740 3675 1740 3700 1740", "open")
    edge("M2770 2260 C2800 2260 2820 2260 2850 2260", "open")
    edge("M2570 2760 C2620 2760 2670 2760 2720 2760", "open")
    edge("M2750 840 C2780 840 2810 840 2840 840", "open")

    parts += [
        '<circle cx="88" cy="1300" r="31" fill="#9fc981" stroke="#e1efd3" stroke-width="3"/>',
        '<text x="88" y="1306" text-anchor="middle" class="boxh">S</text>',
        '<text x="58" y="1355" class="small">START: II.1 Torus node</text>',
        '<circle cx="3730" cy="1190" r="31" fill="#87ad70" stroke="#d9eac8" stroke-width="3"/>',
        '<text x="3730" y="1197" text-anchor="middle" class="boxh">E</text>',
        '<text x="3370" y="1242" class="small">END OF MAIN CONSTRUCTION: conditional continuum interface</text>',
    ]
    for x, y, code, text_value in (
        (3730, 1740, "H1", "Wilson photon"),
        (2880, 2260, "H2", "Electroweak gap"),
        (2750, 2760, "H3", "Yang--Mills gap"),
        (2870, 840, "H4", "Averaged reflection positivity"),
    ):
        parts.append(f'<circle cx="{x}" cy="{y}" r="27" fill="#8e672f" stroke="#efb258" stroke-width="3"/>')
        parts.append(f'<text x="{x}" y="{y + 6}" text-anchor="middle" class="leaftext">{code}</text>')
        parts.append(f'<text x="{x + 38}" y="{y + 5}" class="small">{esc(text_value)} - open</text>')

    for key, (x, y, w, h) in boxes.items():
        items = grouped[key]
        gaps = sum(str(item["status"]) in {"hypothesis", "other"} for item in items)
        border = "#9d89b7" if key in {"A", "E"} else ("#d39a4b" if gaps else "#6f9f70")
        shape = (
            f'M{x + 42} {y} C{x + w * .30} {y - 12} {x + w * .72} {y - 8} {x + w - 38} {y + 26} '
            f'C{x + w + 8} {y + h * .32} {x + w + 5} {y + h * .72} {x + w - 32} {y + h - 18} '
            f'C{x + w * .72} {y + h + 12} {x + w * .28} {y + h + 10} {x + 35} {y + h - 14} '
            f'C{x - 7} {y + h * .70} {x - 5} {y + h * .28} {x + 42} {y}Z'
        )
        parts.append(f'<path d="{shape}" fill="#0f2c2a" stroke="{border}" stroke-width="2.2"/>')
        parts.append(f'<text x="{x + 45}" y="{y + 43}" class="boxh">{esc(labels[key])}</text>')
        parts.append(f'<text x="{x + w - 42}" y="{y + 42}" text-anchor="end" class="small">{len(items)} statements / {gaps} gaps</text>')
        columns = 2 if len(items) > 8 else 1
        rows_per_column = (len(items) + columns - 1) // columns
        row_step = min(38, (h - 105) / max(1, rows_per_column - 1)) if rows_per_column > 1 else 36
        for index, item in enumerate(items):
            column = index // rows_per_column
            row_index = index % rows_per_column
            px = x + 52 + column * (w / columns)
            py = y + 88 + row_index * row_step
            status = str(item["status"])
            fill, stroke, status_label = STATUS[status]
            dash = ' stroke-dasharray="4 3"' if status == "other" else ""
            tooltip = f'{item["number"]} {item["kind"]}: {item["title"]}. {item["formalisation"]}.'
            parts.append(f'<g><title>{esc(tooltip)}</title><ellipse cx="{px}" cy="{py}" rx="17" ry="9" fill="{fill}" stroke="{stroke}" stroke-width="2"{dash}/><text x="{px + 25}" y="{py + 5}" class="leaftext">{esc(item["number"])}</text></g>')

    parts += [
        '<g transform="translate(65 3025)"><line x1="0" y1="0" x2="75" y2="0" class="core"/><text x="90" y="5" class="small">common construction</text><line x1="300" y1="0" x2="375" y2="0" class="branch"/><text x="390" y="5" class="small">derived branch or re-entry</text><line x1="680" y1="0" x2="755" y2="0" class="support"/><text x="770" y="5" class="small">auxiliary support</text><line x1="1010" y1="0" x2="1085" y2="0" class="open"/><text x="1100" y="5" class="small">open termination</text></g>',
        f'<text x="{width - 65}" y="3060" text-anchor="end" class="small">All 126 statements are present: II.1 at START, 4 hypotheses at open endpoints, and 121 leaves inside the sector branches.</text>',
        f'<text x="{width - 65}" y="3082" text-anchor="end" class="small">For exact declaration-level dependency, use a Lean dependency export; this architecture does not infer unrecorded theorem edges.</text>',
        "</svg>",
    ]
    return "\n".join(parts) + "\n"




def render_proof_tree(rows: list[dict[str, object]]) -> str:
    """Render a unidirectional botanical map of the manuscript proof architecture."""
    grouped = {key: items for key, items in build_groups(rows)}
    width, height = 4000, 5100
    anchors = {
        "A": (570, 650, "left"), "III": (2000, 850, "left"),
        "E": (3260, 900, "right"), "IV": (2000, 1530, "left"),
        "V": (1080, 2180, "left"), "XIII": (520, 2860, "left"),
        "VI": (2730, 2140, "right"), "VII": (3060, 2820, "right"),
        "VIII": (3260, 3440, "right"), "IX": (2480, 3390, "left"),
        "X": (1560, 2910, "left"), "XVII": (1510, 3540, "left"),
        "XI": (760, 3780, "left"), "XII": (2000, 4310, "right"),
    }
    names = {
        "A": "Percolation estimates", "III": "Source and finite completion",
        "E": "Finite-completion results", "IV": "Emergent spacetime",
        "V": "Gravity", "XIII": "Coupled specialisations",
        "VI": "Gauge structure and chiral matter", "VII": "Rotating waves and resonance",
        "VIII": "Electromagnetic sector", "IX": "Electroweak sector",
        "X": "Strong sector", "XVII": "Yang--Mills interface",
        "XI": "Reflection positivity", "XII": "Source-to-continuum interface",
    }
    parts = [f'''<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" role="img" aria-labelledby="tree-title tree-desc">
<title id="tree-title">Torus-Node v1.1.0 unidirectional proof tree</title>
<desc id="tree-desc">A top-to-bottom map with one dominant construction trunk, returning physical branches, auxiliary inputs, 121 statement leaves and four open physical endpoints.</desc>
<defs><linearGradient id="tbg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#06131f"/><stop offset=".58" stop-color="#0a252d"/><stop offset="1" stop-color="#102d31"/></linearGradient>
<filter id="glow"><feGaussianBlur stdDeviation="3" result="b"/><feMerge><feMergeNode in="b"/><feMergeNode in="SourceGraphic"/></feMerge></filter>
<marker id="thead" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="9" markerHeight="9" orient="auto"><path d="M1 1L8 5 1 9" fill="none" stroke="context-stroke" stroke-width="1.4"/></marker>
<style>text{{font-family:Inter,Arial,sans-serif;fill:#edf5ee}}.h{{font:600 40px Georgia,serif}}.sub{{font-size:17px;fill:#bed2c1}}.sector{{font-size:21px;font-weight:600}}.code{{font-size:12px;font-weight:600}}.note{{font-size:13px;fill:#abc0ae}}.trunk{{fill:none;stroke:#a4ca82;stroke-width:15;stroke-linecap:round}}.trunk-hi{{fill:none;stroke:#deedc8;stroke-width:2.5;stroke-linecap:round}}.branch{{fill:none;stroke:#739c69;stroke-width:6;stroke-linecap:round}}.twig{{fill:none;stroke:#88aa76;stroke-width:2;stroke-linecap:round}}.support{{fill:none;stroke:#9d89b7;stroke-width:4;stroke-dasharray:10 8}}.open{{fill:none;stroke:#d59a47;stroke-width:4;stroke-dasharray:11 8}}</style></defs>
<rect width="{width}" height="{height}" rx="28" fill="url(#tbg)"/>
<text x="70" y="70" class="h">Torus-Node v1.1.0 - proof architecture as a branching tree</text>
<text x="70" y="109" class="sub">Read downward: the common construction is the thick trunk; physical sectors branch, re-enter, or end at an open hypothesis.</text>
<text x="70" y="140" class="note">Every numbered leaf is a manuscript statement. Section-level branches express the model architecture, not unrecorded declaration-level Lean dependencies.</text>''']

    def path(d: str, cls: str) -> None:
        parts.append(f'<path d="{d}" class="{cls}"/>')

    trunk = "M2000 255 C1980 430 2025 620 2000 850 C1980 1080 2020 1320 2000 1530 C1980 2030 2025 3650 2000 4310 C1990 4540 2000 4710 2000 4860"
    path(trunk, "trunk")
    path(trunk, "trunk-hi")

    for d in (
        "M2000 850 C1620 1160 1310 1660 1080 2180",
        "M1080 2180 C820 2420 630 2640 520 2860",
        "M520 2860 C650 3500 1120 4050 2000 4310",
        "M2000 1530 C2320 1710 2520 1910 2730 2140",
        "M2730 2140 C2870 2400 2970 2620 3060 2820",
        "M3060 2820 C3140 3010 3210 3220 3260 3440",
        "M2730 2140 C2630 2540 2540 2980 2480 3390",
        "M2000 1530 C1820 2050 1650 2550 1560 2910",
        "M1560 2910 C1540 3140 1520 3350 1510 3540",
        "M1510 3540 C1620 3860 1790 4140 2000 4310",
        "M2000 1530 C1490 2110 1030 2990 760 3780",
        "M760 3780 C1040 4000 1460 4200 2000 4310",
    ):
        path(d, "branch")

    path("M570 650 C1030 620 1510 700 2000 850", "support")
    path("M3260 900 C2800 900 2400 880 2000 850", "support")
    path("M3260 900 C2920 1850 2580 3370 2000 4310", "support")
    path("M3260 3440 C3450 3600 3550 3810 3630 4010", "open")
    path("M2480 3390 C2600 3690 2710 3920 2790 4100", "open")
    path("M1510 3540 C1380 3790 1300 4010 1250 4210", "open")
    path("M760 3780 C560 3960 440 4140 370 4340", "open")

    for key, (root_x, root_y, side) in anchors.items():
        items = grouped[key]
        direction = -1 if side == "left" else 1
        branch_count = (len(items) + 3) // 4
        leaf_anchor = "end" if side == "left" else "start"
        title_anchor = "start" if side == "left" else "end"
        label_x = root_x - direction * 28
        parts.append(f'<circle cx="{root_x}" cy="{root_y}" r="15" fill="#547d58" stroke="#c4dda9" stroke-width="2.5"/>')
        parts.append(f'<text x="{label_x}" y="{root_y - 25}" text-anchor="{title_anchor}" class="sector">{esc(key)}  {esc(names[key])}</text>')
        parts.append(f'<text x="{label_x}" y="{root_y - 4}" text-anchor="{title_anchor}" class="note">{len(items)} statement leaves</text>')
        for branch_index in range(branch_count):
            chunk = items[branch_index * 4 : branch_index * 4 + 4]
            branch_y = root_y + (branch_index - (branch_count - 1) / 2) * 108
            fork_x = root_x + direction * (105 + 14 * abs(branch_index - (branch_count - 1) / 2))
            parts.append(
                f'<path d="M{root_x} {root_y} Q{root_x + direction * 45} {branch_y} {fork_x} {branch_y}" class="twig"/>'
            )
            for leaf_index, item in enumerate(chunk):
                leaf_y = branch_y + (leaf_index - (len(chunk) - 1) / 2) * 27
                leaf_x = root_x + direction * (260 + leaf_index * 24)
                status = str(item["status"])
                fill, stroke, _ = STATUS[status]
                dash = ' stroke-dasharray="4 3"' if status == "other" else ""
                tooltip = (
                    f'{item["number"]} {item["kind"]}: {item["title"]}. '
                    f'Formalisation: {item["formalisation"]}. '
                    f'Lean lookup keys: {len(item["declarations"])}.'
                )
                parts.append(f'<g><title>{esc(tooltip)}</title>')
                parts.append(
                    f'<path d="M{fork_x} {branch_y} Q{root_x + direction * 190} {leaf_y} {leaf_x} {leaf_y}" class="twig"/>'
                )
                parts.append(
                    f'<ellipse cx="{leaf_x}" cy="{leaf_y}" rx="13" ry="8" fill="{fill}" stroke="{stroke}" stroke-width="2"{dash}/>'
                )
                text_x = leaf_x + direction * 19
                parts.append(
                    f'<text x="{text_x}" y="{leaf_y + 4}" text-anchor="{leaf_anchor}" class="code">{esc(item["number"])}</text></g>'
                )

    first = rows[0]
    parts += [
        f'<g><title>{esc(first["number"])} {esc(first["kind"])}: {esc(first["title"])}</title>',
        '<circle cx="2000" cy="255" r="29" fill="#9fc981" stroke="#e1efd3" stroke-width="3" filter="url(#glow)"/>',
        '<text x="2000" y="261" text-anchor="middle" class="code">START</text></g>',
        '<text x="2045" y="245" class="sector">II.1 Torus node</text>',
        '<text x="2045" y="270" class="note">first object in the manuscript-to-Lean crosswalk</text>',
    ]
    hypotheses = grouped["HYP"]
    endpoints = [
        (3630, 4010, "H1", "Wilson photon"),
        (2790, 4100, "H2", "Electroweak gap"),
        (1250, 4210, "H3", "Yang--Mills gap"),
        (370, 4340, "H4", "Averaged reflection positivity"),
    ]
    for item, (x, y, code, label) in zip(hypotheses, endpoints):
        tooltip = f'{item["number"]} {item["kind"]}: {item["title"]}. {item["formalisation"]}.'
        parts += [
            f'<g><title>{esc(tooltip)}</title><circle cx="{x}" cy="{y}" r="25" fill="#8e672f" stroke="#efb258" stroke-width="3"/>',
            f'<text x="{x}" y="{y + 5}" text-anchor="middle" class="code">{code}</text></g>',
            f'<text x="{x + 38}" y="{y + 5}" class="note">{esc(label)} - open endpoint</text>',
        ]

    parts += [
        '<circle cx="2000" cy="4860" r="29" fill="#87ad70" stroke="#d9eac8" stroke-width="3" filter="url(#glow)"/>',
        '<path d="M1989 4860L1997 4868 2012 4850" fill="none" stroke="#f0f7e9" stroke-width="3"/>',
        '<text x="2045" y="4850" class="sector">END OF THE CURRENT CONSTRUCTION</text>',
        '<text x="2045" y="4875" class="note">conditional source-to-continuum interface; not a claim that the open physical hypotheses are solved</text>',
        '<g transform="translate(70 5005)"><line x1="0" y1="0" x2="78" y2="0" class="trunk"/><text x="95" y="5" class="note">common construction</text><line x1="330" y1="0" x2="408" y2="0" class="branch"/><text x="425" y="5" class="note">derived branch / re-entry</text><line x1="760" y1="0" x2="838" y2="0" class="support"/><text x="855" y="5" class="note">auxiliary input</text><line x1="1100" y1="0" x2="1178" y2="0" class="open"/><text x="1195" y="5" class="note">open termination</text></g>',
        '<text x="3930" y="5010" text-anchor="end" class="note">126 statements: 1 start + 121 sector leaves + 4 open hypotheses</text>',
        '<text x="3930" y="5040" text-anchor="end" class="note">Exact declaration dependencies require a Lean dependency export; this map preserves that distinction.</text>',
        '</svg>',
    ]
    return "\n".join(parts) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    rows = json.loads(DATA.read_text(encoding="utf-8"))["statements"]
    svg = render(rows)
    architecture_svg = render_architecture(rows)
    proof_tree_svg = render_proof_tree(rows)
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_text(encoding="utf-8") != svg:
            print("v1.1.0 continuity map is stale")
            return 1
        if not ARCH_OUTPUT.exists() or ARCH_OUTPUT.read_text(encoding="utf-8") != architecture_svg:
            print("v1.1.0 architecture map is stale")
            return 1
        if not TREE_OUTPUT.exists() or TREE_OUTPUT.read_text(encoding="utf-8") != proof_tree_svg:
            print("v1.1.0 proof tree is stale")
            return 1
        return 0
    OUTPUT.write_text(svg, encoding="utf-8")
    ARCH_OUTPUT.write_text(architecture_svg, encoding="utf-8")
    TREE_OUTPUT.write_text(proof_tree_svg, encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
