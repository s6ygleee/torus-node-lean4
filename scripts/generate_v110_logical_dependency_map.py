#!/usr/bin/env python3
"""Generate the exact internal-module dependency forest for v1.1.0."""

from __future__ import annotations

import argparse
import html
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "visualization" / "v1.1.0" / "module-dependencies.json"
OUTPUT = ROOT / "visualization" / "v1.1.0" / "verification-logical-dependency-map.svg"
PREFIX = "PaperVerifier.TorusModel."


def esc(value: object) -> str:
    return html.escape(str(value), quote=True)


def load_graph() -> dict[str, list[str]]:
    raw = json.loads(DATA.read_text(encoding="utf-8"))["modules"]
    return {
        name.removeprefix(PREFIX): sorted(
            dependency.removeprefix(PREFIX)
            for dependency in dependencies
            if dependency.startswith(PREFIX)
        )
        for name, dependencies in raw.items()
        if name.startswith(PREFIX)
    }


def consumers(graph: dict[str, list[str]]) -> dict[str, list[str]]:
    reverse = {name: [] for name in graph}
    for name, dependencies in graph.items():
        for dependency in dependencies:
            reverse[dependency].append(name)
    return {name: sorted(values) for name, values in reverse.items()}


def components(graph: dict[str, list[str]], reverse: dict[str, list[str]]) -> list[list[str]]:
    remaining = set(graph)
    result: list[list[str]] = []
    while remaining:
        seed = min(remaining)
        stack, component = [seed], set()
        while stack:
            node = stack.pop()
            if node in component:
                continue
            component.add(node)
            stack.extend(set(graph[node]) | set(reverse[node]))
        remaining -= component
        result.append(sorted(component))
    return sorted(result, key=lambda values: (-len(values), values[0]))


def layers(component: list[str], graph: dict[str, list[str]]) -> list[list[str]]:
    inside = set(component)
    depth: dict[str, int] = {}
    while len(depth) < len(component):
        changed = False
        for node in component:
            if node in depth:
                continue
            prerequisites = [name for name in graph[node] if name in inside]
            if all(name in depth for name in prerequisites):
                depth[node] = 0 if not prerequisites else 1 + max(depth[name] for name in prerequisites)
                changed = True
        if not changed:
            raise ValueError(f"cycle in component: {component}")
    result: list[list[str]] = []
    for level in range(max(depth.values()) + 1):
        result.append(sorted(node for node, value in depth.items() if value == level))
    return result


def component_name(component: list[str]) -> str:
    names = set(component)
    if "D4SourceStatements" in names:
        return "D4 source, weights and finite-retention chain"
    if "Integration" in names:
        return "Isotropy, electroweak, wave and integration chain"
    if "PolarLinkReflectionPositivity" in names:
        return "Reflection-positive limit chain"
    labels = {
        "MatterStructural": "Matter structure",
        "CombinedWardRemainder": "Ward remainder",
        "HoleHolonomySubtorus": "Hole-holonomy compactness",
        "CellFormula": "Cell formula",
        "FiniteConfiguration": "Finite Poisson configuration",
    }
    for key, label in labels.items():
        if key in names:
            return label
    return component[0]


def draw_component(
    parts: list[str], component: list[str], graph: dict[str, list[str]],
    reverse: dict[str, list[str]], x: float, y: float, width: float, height: float,
) -> None:
    levels = layers(component, graph)
    parts.append(
        f'<rect x="{x}" y="{y}" width="{width}" height="{height}" rx="24" '
        'fill="#0d2930" fill-opacity=".68" stroke="#456b67" stroke-width="1.5"/>'
    )
    parts.append(f'<text x="{x + 28}" y="{y + 39}" class="component">{esc(component_name(component))}</text>')
    edge_count = sum(1 for node in component for dependency in graph[node] if dependency in component)
    parts.append(
        f'<text x="{x + width - 28}" y="{y + 38}" text-anchor="end" class="small">'
        f'{len(component)} modules / {edge_count} direct internal imports</text>'
    )
    top, bottom = y + 78, y + height - 30
    usable_height = bottom - top
    positions: dict[str, tuple[float, float]] = {}
    for level_index, level in enumerate(levels):
        px = x + 150 if len(levels) == 1 else x + 150 + level_index * (width - 300) / (len(levels) - 1)
        for row_index, node in enumerate(level):
            py = (top + bottom) / 2 if len(level) == 1 else top + row_index * usable_height / (len(level) - 1)
            positions[node] = (px, py)

    inside = set(component)
    for consumer in component:
        cx, cy = positions[consumer]
        for dependency in graph[consumer]:
            if dependency not in inside:
                continue
            dx, dy = positions[dependency]
            mid = (dx + cx) / 2
            parts.append(
                f'<path d="M{dx + 118} {dy} C{mid} {dy} {mid} {cy} {cx - 118} {cy}" '
                'class="edge" marker-end="url(#arrow)"/>'
            )

    for node in component:
        px, py = positions[node]
        prerequisites = [name for name in graph[node] if name in inside]
        users = [name for name in reverse[node] if name in inside]
        if not prerequisites:
            css, tag = "root", "INPUT"
        elif not users:
            css, tag = "sink", "OUTPUT"
        else:
            css, tag = "middle", "STEP"
        tooltip = (
            f'{PREFIX}{node}. Direct internal prerequisites: '
            f'{", ".join(prerequisites) if prerequisites else "none"}. '
            f'Direct internal consumers: {", ".join(users) if users else "none"}.'
        )
        parts += [
            f'<g><title>{esc(tooltip)}</title><rect x="{px - 118}" y="{py - 22}" width="236" height="44" rx="15" class="node {css}"/>',
            f'<text x="{px}" y="{py + 5}" text-anchor="middle" class="node-label">{esc(node)}</text>',
            f'<text x="{px}" y="{py - 31}" text-anchor="middle" class="tag">{tag}</text></g>',
        ]


def render(graph: dict[str, list[str]]) -> str:
    reverse = consumers(graph)
    all_components = components(graph, reverse)
    connected = [values for values in all_components if len(values) > 1]
    isolated = [values[0] for values in all_components if len(values) == 1]
    edge_count = sum(len(values) for values in graph.values())
    width, height = 4200, 3650
    parts = [f'''<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" role="img" aria-labelledby="logical-title logical-desc">
<title id="logical-title">Torus-Node v1.1.0 proof dependency forest at module level</title>
<desc id="logical-desc">All 94 TorusModel modules. Solid arrows show the 42 recorded direct internal imports from prerequisite to consumer. Eight connected proof components and 52 modules without an internal TorusModel import are shown without inventing links between them.</desc>
<defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#06131f"/><stop offset=".58" stop-color="#0a252d"/><stop offset="1" stop-color="#102d31"/></linearGradient>
<marker id="arrow" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="8" markerHeight="8" orient="auto"><path d="M1 1L8 5 1 9" fill="none" stroke="#aacb90" stroke-width="1.4"/></marker>
<style>text{{font-family:Inter,Arial,sans-serif;fill:#edf5ee}}.h{{font:600 40px Georgia,serif}}.sub{{font-size:17px;fill:#bed2c1}}.component{{font-size:21px;font-weight:600}}.small{{font-size:13px;fill:#abc0ae}}.node{{stroke-width:2}}.root{{fill:#173b32;stroke:#a9cf94}}.middle{{fill:#123a42;stroke:#80b7b0}}.sink{{fill:#354b31;stroke:#d9eaa9}}.isolated{{fill:#142d35;stroke:#71858a;stroke-dasharray:5 4}}.node-label{{font-size:12px;font-weight:600}}.tag{{font-size:10px;fill:#bcd0bd}}.edge{{fill:none;stroke:#83a971;stroke-width:2.4;stroke-linecap:round}}</style></defs>
<rect width="{width}" height="{height}" rx="28" fill="url(#bg)"/>
<text x="70" y="68" class="h">Torus-Node v1.1.0 - proof dependency forest (module level)</text>
<text x="70" y="107" class="sub">Read left to right inside each component: a solid arrow runs from a prerequisite module to the module that imports it.</text>
<text x="70" y="138" class="small">This is organised by recorded proof dependency, not by manuscript chapter. Separate components remain separate; no semantic edge is invented.</text>
<text x="4130" y="70" text-anchor="end" class="component">{len(graph)} modules · {edge_count} edges</text>
<text x="4130" y="100" text-anchor="end" class="small">{len(connected)} connected proof components · {len(isolated)} internally isolated modules</text>''']

    draw_component(parts, connected[0], graph, reverse, 70, 190, 4060, 760)
    draw_component(parts, connected[1], graph, reverse, 70, 980, 4060, 610)
    small_slots = [
        (70, 1620, 1300, 260), (1450, 1620, 1300, 260), (2830, 1620, 1300, 260),
        (70, 1910, 1300, 260), (1450, 1910, 1300, 260), (2830, 1910, 1300, 260),
    ]
    for component, slot in zip(connected[2:], small_slots):
        draw_component(parts, component, graph, reverse, *slot)

    parts += [
        '<rect x="70" y="2200" width="4060" height="1320" rx="24" fill="#0b232b" fill-opacity=".72" stroke="#425b61" stroke-width="1.5"/>',
        '<text x="98" y="2242" class="component">Internally isolated proof modules</text>',
        f'<text x="4102" y="2241" text-anchor="end" class="small">{len(isolated)} modules with no TorusModel-to-TorusModel import edge</text>',
        '<text x="98" y="2270" class="small">These modules may contain valid self-contained proofs or depend on Mathlib. Their results are not connected to another TorusModel module by the recorded import graph.</text>',
    ]
    columns = 5
    rows = (len(isolated) + columns - 1) // columns
    for index, node in enumerate(sorted(isolated)):
        column, row = divmod(index, rows)
        px = 120 + column * 800
        py = 2325 + row * 101
        parts += [
            f'<g><title>{esc(PREFIX + node)}. No direct internal TorusModel import or consumer in this graph.</title>',
            f'<rect x="{px}" y="{py}" width="690" height="56" rx="17" class="node isolated"/>',
            f'<circle cx="{px + 24}" cy="{py + 28}" r="7" fill="#71858a"/>',
            f'<text x="{px + 44}" y="{py + 33}" class="node-label">{esc(node)}</text></g>',
        ]

    parts += [
        '<g transform="translate(70 3590)"><rect x="0" y="-18" width="110" height="36" rx="12" class="node root"/><text x="55" y="4" text-anchor="middle" class="tag">INPUT</text><rect x="190" y="-18" width="110" height="36" rx="12" class="node middle"/><text x="245" y="4" text-anchor="middle" class="tag">STEP</text><rect x="380" y="-18" width="110" height="36" rx="12" class="node sink"/><text x="435" y="4" text-anchor="middle" class="tag">OUTPUT</text><line x1="570" y1="0" x2="660" y2="0" class="edge" marker-end="url(#arrow)"/><text x="680" y="5" class="small">exact direct internal import, prerequisite to consumer</text></g>',
        '<text x="4130" y="3575" text-anchor="end" class="small">An import is a conservative module-level dependency, not yet an exact theorem-to-theorem use edge.</text>',
        '<text x="4130" y="3602" text-anchor="end" class="small">A declaration dependency export after the Lean 4.36 replay is required for the theorem-level graph.</text>',
        '</svg>',
    ]
    return "\n".join(parts) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    svg = render(load_graph())
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_text(encoding="utf-8") != svg:
            print("v1.1.0 logical dependency map is stale")
            return 1
        return 0
    OUTPUT.write_text(svg, encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
