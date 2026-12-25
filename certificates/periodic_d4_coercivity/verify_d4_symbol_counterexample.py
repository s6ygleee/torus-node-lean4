"""Exact Laurent-polynomial certificate for the D4 root-link Hodge symbol.

For axis momentum k=(theta,0,0,0), z=exp(i theta). The local one-cochain
symbol is assembled from triangle incidence and the vertex gradient. Its
coexact two-dimensional block disproves the scalar cubic comparison formula.
No floating-point arithmetic or external package is used.
"""

from itertools import combinations, product


ZERO = (0, 0, 0, 0)


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def neg(a):
    return tuple(-x for x in a)


def padd(a, b):
    out = dict(a)
    for exponent, coefficient in b.items():
        out[exponent] = out.get(exponent, 0) + coefficient
        if out[exponent] == 0:
            del out[exponent]
    return out


def pscale(c, a):
    return {exponent: c * value for exponent, value in a.items() if c * value}


def pmul(a, b):
    out = {}
    for e1, c1 in a.items():
        for e2, c2 in b.items():
            out = padd(out, {e1 + e2: c1 * c2})
    return out


def star(a):
    return {-exponent: coefficient for exponent, coefficient in a.items()}


def mono(exponent):
    return {exponent: 1}


def at_one(a):
    return sum(a.values())


def padd_all(polynomials):
    result = {}
    for polynomial in polynomials:
        result = padd(result, polynomial)
    return result


roots = []
for i, j in combinations(range(4), 2):
    for si, sj in product((1, -1), repeat=2):
        root = [0] * 4
        root[i], root[j] = si, sj
        roots.append(tuple(root))

positive = [root for root in roots if next(x for x in root if x) > 0]
direction = {root: i for i, root in enumerate(positive)}
root_set = set(roots)


def canonical_triangle(vertices):
    ordered = sorted(vertices)
    base = ordered[0]
    return tuple(sub(vertex, base) for vertex in ordered)


triangles = {
    canonical_triangle((ZERO, first, add(first, second)))
    for first, second in product(roots, repeat=2)
    if add(first, second) in root_set
}


def oriented_edge(a, b):
    delta = sub(b, a)
    if delta in direction:
        return a, direction[delta], 1
    return b, direction[neg(delta)], -1


size = len(positive)
matrix = [[{} for _ in range(size)] for _ in range(size)]
for a, b, c in triangles:
    row = [{} for _ in range(size)]
    for (start, end), boundary_sign in (
        ((a, b), 1),
        ((b, c), 1),
        ((a, c), -1),
    ):
        base, index, orientation = oriented_edge(start, end)
        row[index] = padd(
            row[index], pscale(boundary_sign * orientation, mono(base[0]))
        )
    for i in range(size):
        for j in range(size):
            matrix[i][j] = padd(matrix[i][j], pmul(star(row[i]), row[j]))

gradient = [padd(mono(root[0]), {0: -1}) for root in positive]
for i in range(size):
    for j in range(size):
        matrix[i][j] = padd(matrix[i][j], pmul(gradient[i], star(gradient[j])))


def matvec(vector):
    return [
        padd_all(pmul(matrix[i][j], {0: vector[j]}) for j in range(size))
        for i in range(size)
    ]


u = [0] * size
u[0], u[1] = 1, -1
v = [0] * size
for index in (6, 7, 8, 9):
    v[index] = 1

one_plus_z = {0: 1, 1: 1}
one_plus_z_inv = {0: 1, -1: 1}
expected_u = [
    padd({0: 8 * u[i]} if u[i] else {}, pscale(-2 * v[i], one_plus_z_inv))
    for i in range(size)
]
expected_v = [
    padd(pscale(-4 * u[i], one_plus_z), {0: 4 * v[i]} if v[i] else {})
    for i in range(size)
]

def require(condition, description):
    if not condition:
        raise AssertionError(description)


require(len(roots) == 24, "D4 root count")
require(size == 12, "positive-root direction count")
require(len(triangles) == 32, "triangle-template count")
require(matvec(u) == expected_u, "first invariant-block identity")
require(matvec(v) == expected_v, "second invariant-block identity")
require(
    padd_all(pmul(star(gradient[i]), {0: u[i]}) for i in range(size)) == {},
    "first coexact vector",
)
require(
    padd_all(pmul(star(gradient[i]), {0: v[i]}) for i in range(size)) == {},
    "second coexact vector",
)
require(matrix[0][2] == {-1: -1, 1: -1}, "non-scalar off-diagonal")

at_zero = [[at_one(matrix[i][j]) for j in range(size)] for i in range(size)]
require(all(at_zero[i][i] == 8 for i in range(size)), "zero-momentum diagonal")
require(at_zero[0][2] == -2, "zero-momentum off-diagonal")
require(
    all(
        sum(at_zero[i][k] * at_zero[k][j] for k in range(size))
        == 12 * at_zero[i][j]
        for i in range(size)
        for j in range(size)
    ),
    "zero-momentum projector polynomial",
)
require(sum(at_zero[i][i] for i in range(size)) == 96, "zero-momentum trace")

# The invariant coexact block has eigenvalues
# 6 +/- 2 sqrt(5 + 4 cos(theta)). At theta=2 pi/3, its lower eigenvalue
# is 6 - 2 sqrt(3) < 3, since 9 < 12. The cubic comparison value is 3.
require(9 < 12, "L=3 eigenvalue inequality")
print("roots=24, positive_directions=12, triangle_templates=32")
print("A_02(z)=-z-z^-1; A_02(0)=-2")
print("A(0)^2=12 A(0); trace A(0)=96; spectrum: 0 (4), 12 (8)")
print("coexact block: [[8,-2 sqrt(2)(1+z)],[-2 sqrt(2)(1+z^-1),4]]")
print("L=3 coexact eigenvalue <= 6-2 sqrt(3) < cubic comparison 3")
