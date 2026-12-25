"""Exact finite incidence checks for an analytic all-volume D4 coexact bound.

The script verifies all combinatorial premises of the proof in README.md.
It does not numerically sample volume sizes or claim a Lean formalization.

Bloch convention: a vertex field at x has value chi(x), an oriented
positive-root edge (x,x+r) has value chi(x) f_r, and the gradient coefficient
is g_r=chi(r)-1. The triangle coboundary is the row q acting on f;
therefore the one-cochain Hodge contribution is q* q, not q q*.
"""

from itertools import combinations, product


ZERO = (0, 0, 0, 0)


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def neg(a):
    return tuple(-x for x in a)


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def p_add(a, b):
    out = dict(a)
    for exponent, value in b.items():
        out[exponent] = out.get(exponent, 0) + value
        if out[exponent] == 0:
            del out[exponent]
    return out


def p_scale(value, a):
    return {exponent: value * coefficient
            for exponent, coefficient in a.items()
            if value * coefficient}


def p_mul(a, b):
    out = {}
    for exponent_a, value_a in a.items():
        for exponent_b, value_b in b.items():
            out = p_add(out, {add(exponent_a, exponent_b): value_a * value_b})
    return out


def monomial(exponent):
    return {exponent: 1}


roots = []
for i, j in combinations(range(4), 2):
    for si, sj in product((1, -1), repeat=2):
        root = [0] * 4
        root[i], root[j] = si, sj
        roots.append(tuple(root))
root_set = set(roots)
positive = [r for r in roots if next(x for x in r if x) > 0]
direction = {r: i for i, r in enumerate(positive)}
require(len(roots) == 24 and len(root_set) == 24, "root count")
require(len(positive) == 12, "positive-root count")


def canonical_triangle(vertices):
    ordered = sorted(vertices)
    base = ordered[0]
    return tuple(sub(vertex, base) for vertex in ordered)


triangles = {
    canonical_triangle((ZERO, r, add(r, s)))
    for r, s in product(roots, repeat=2)
    if add(r, s) in root_set
}
require(len(triangles) == 32, "local triangle-template count")


def oriented_edge(a, b):
    delta = sub(b, a)
    if delta in direction:
        return a, direction[delta], 1
    require(neg(delta) in direction, "triangle edge is not a D4 root")
    return b, direction[neg(delta)], -1


rows = []
for a, b, c in sorted(triangles):
    row = [{} for _ in positive]
    for (start, end), boundary_sign in (
        ((a, b), 1), ((b, c), 1), ((a, c), -1)
    ):
        base, index, orientation = oriented_edge(start, end)
        row[index] = p_add(
            row[index],
            p_scale(boundary_sign * orientation, monomial(base))
        )
    rows.append(row)

gradient = [
    p_add(monomial(r), {ZERO: -1})
    for r in positive
]
for row in rows:
    d1d0 = {}
    for q, g in zip(row, gradient):
        d1d0 = p_add(d1d0, p_mul(q, g))
    require(d1d0 == {}, "the exact Laurent identity d1(k)d0(k)=0")

adjacent_negative = 0
adjacent_positive = 0
orthogonal = 0
for r, s in product(roots, repeat=2):
    inner = dot(r, s)
    if inner == -1:
        adjacent_negative += 1
        end = add(r, s)
        require(end in root_set, "adjacent root sum")
        require(canonical_triangle((ZERO, r, end)) in triangles,
                "missing first oriented triangle")
        require(canonical_triangle((ZERO, s, end)) in triangles,
                "missing second oriented triangle")
    elif inner == 1:
        adjacent_positive += 1
        require(dot(r, neg(s)) == -1, "positive adjacency reversal")
    elif inner == 0:
        orthogonal += 1
        support = [i for i, value in enumerate(r) if value]
        i, j = support
        common = [k for k in range(4) if k not in support]
        if set(s[idx] for idx in support) == {0}:
            # Disjoint support: use one index of s.
            k = next(idx for idx in common if s[idx])
        else:
            # Same support: either remaining index works.
            k = common[0]
        a = [0] * 4
        b = [0] * 4
        a[i], a[k] = r[i], 1
        b[j], b[k] = r[j], -1
        a, b = tuple(a), tuple(b)
        require(a in root_set and b in root_set, "orthogonal decomposition roots")
        require(add(a, b) == r, "orthogonal decomposition sum")
        require(dot(a, b) == -1, "decomposition adjacency")
        for t in (a, b):
            require(abs(dot(t, r)) == 1 and abs(dot(t, s)) == 1,
                    "common adjacent root")
require((adjacent_negative, adjacent_positive, orthogonal) ==
        (192, 192, 144), "ordered root-pair counts")

# At a root-trivial character chi(r)=1, d0=0 and all q entries are integers.
q_zero = [[sum(poly.values()) for poly in row] for row in rows]
size = len(positive)
hodge_zero = [
    [sum(row[i] * row[j] for row in q_zero) for j in range(size)]
    for i in range(size)
]
for i in range(size):
    for j in range(size):
        square = sum(hodge_zero[i][k] * hodge_zero[k][j]
                     for k in range(size))
        require(square == 12 * hodge_zero[i][j],
                "root-trivial Hodge projector polynomial")
require(sum(hodge_zero[i][i] for i in range(size)) == 96,
        "root-trivial Hodge trace")
require(hodge_zero[0][2] == -2, "root-trivial off-diagonal coefficient")

print("roots=24, positive_directions=12, local_triangle_templates=32")
print("ordered_pairs: inner=-1:192, inner=+1:192, inner=0:144")
print("every adjacent pair has both oriented local triangles")
print("every orthogonal pair has a two-root decomposition with a common neighbor")
print("Laurent identity d1(k)d0(k)=0 verified for all 32 local triangles")
print("root-trivial A^2=12A, trace(A)=96, spectrum: 0 (4), 12 (8)")
print("analytic proof: |C_adjacent|<=2D, |C_orthogonal|<=8D")
print("analytic proof: ||f||^2<=768 D^2/G^2 on the coexact sector")
print("all L>=2: lambda_min_coexact(L)>=sin^2(pi/L)/192")
print("all L>=2: L^2 lambda_min_coexact(L)>=1/48")
