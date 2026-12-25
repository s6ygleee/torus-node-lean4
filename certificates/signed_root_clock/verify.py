"""Reproduce the finite history, clock and root-moment calculations with fractions."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
import json


PAIRS = list(combinations(range(4), 2))
ROOTS = []
for i, j in PAIRS:
    for a, b in product((-1, 1), repeat=2):
        root = [0] * 4
        root[i], root[j] = a, b
        ROOTS.append(tuple(root))
HISTORIES = [None, *PAIRS]
CLOCKS = (0, 2, -2, 3, -3, 5, -5)
UNIFORM = {r: F(1, 24) for r in ROOTS}
MAGNITUDES = {0: F(1, 4), 2: F(1, 10), 3: F(1, 4), 5: F(2, 5)}


def root_data(r):
    i, j = (k for k in range(4) if r[k] != 0)
    h = None if r[i] == r[j] else (i, j)
    return (i, j), h, r[i]


def push_forward(law, q):
    out = {(h, c): F(0) for h in HISTORIES for c in CLOCKS}
    for r, mass in law.items():
        _, h, sign = root_data(r)
        for n, prob in q.items():
            out[h, sign * n] += mass * prob
    return out


def target(q):
    return {(h, c): (F(1, 2) if h is None else F(1, 12))
            * (q[0] if c == 0 else q[abs(c)] / 2)
            for h in HISTORIES for c in CLOCKS}


def tv(left, right):
    return sum(abs(left[k] - right[k]) for k in left) / 2


def tv_from_signed_rows(law, q):
    signed = {(h, s): F(0) for h in HISTORIES for s in (-1, 1)}
    for r, p in law.items():
        _, h, s = root_data(r)
        signed[h, s] += p
    distance = F(0)
    for h in HISTORIES:
        pos, neg = signed[h, 1], signed[h, -1]
        hmass = F(1, 2) if h is None else F(1, 12)
        error = abs(pos + neg - hmass)
        distance += q[0] * error + (1 - q[0]) * max(error, abs(pos - neg))
    return distance / 2


def expectation(law, observable):
    return sum(prob * observable(r) for r, prob in law.items())


def target_vertex(positive_pair, negative_pair):
    choice = {1: positive_pair, -1: negative_pair}
    weights = {}
    for r in ROOTS:
        pair, h, s = root_data(r)
        weights[r] = F(1, 24) if h is not None else F(pair == choice[s], 4)
    return weights


def moment_vertex(a, b, c):
    # The opposite pairs 12/34, 13/24 and 14/23 have the same imbalance.
    imbalance = dict(zip(PAIRS, (a, b, c, c, b, a)))
    weights = {}
    for r in ROOTS:
        pair, h, s = root_data(r)
        weights[r] = F(1, 24) if h is not None else (F(1, 12) + s * imbalance[pair]) / 2
    return weights


def rank(rows):
    data = [[F(val) for val in row] for row in rows]
    pivots = 0
    for col in range(len(data[0])):
        pivot = next((n for n in range(pivots, len(data)) if data[n][col]), None)
        if pivot is None:
            continue
        data[pivots], data[pivot] = data[pivot], data[pivots]
        scale = data[pivots][col]
        data[pivots] = [v / scale for v in data[pivots]]
        for n in range(pivots + 1, len(data)):
            scale = data[n][col]
            if scale:
                data[n] = [x - scale * y for x, y in zip(data[n], data[pivots])]
        pivots += 1
    return pivots


def mark_matrix(q):
    columns = [push_forward({r: F(1)}, q) for r in ROOTS]
    return [[col[h, c] for col in columns] for h in HISTORIES for c in CLOCKS]


def permute(r, perm):
    s = [0] * 4
    for j in range(4):
        s[perm[j]] = r[j]
    return tuple(s)


def main():
    q = MAGNITUDES
    expected = target(q)
    assert sum(q.values()) == sum(expected.values()) == 1
    assert push_forward(UNIFORM, q) == expected
    vertices = [target_vertex(a, b) for a in PAIRS for b in PAIRS]
    assert len({tuple(w.values()) for w in vertices}) == 36
    assert all(push_forward(w, q) == expected for w in vertices)

    a = F(1, 12)
    hexagon = [moment_vertex(*t) for t in permutations((a, -a, F(0)))]
    for w in hexagon:
        assert min(w.values()) >= 0 and sum(w.values()) == 1
        assert push_forward(w, q) == expected
        for i in range(4):
            assert expectation(w, lambda r: r[i]) == 0
            for j in range(4):
                assert expectation(w, lambda r: r[i]*r[j]) == F(i == j, 2)
        observed = [expectation(w, lambda r: r[0]**2 * r[j]) for j in (1, 2)]
        assert any(observed)
    assert any(expectation(w, lambda r: r[0]**2 * r[1]) == 0 for w in hexagon)
    assert any(expectation(w, lambda r: r[0]**2 * r[2]) == 0 for w in hexagon)

    rows = mark_matrix(q)
    second = [[r[i]*r[j] for r in ROOTS] for i in range(4) for j in range(i, 4)]
    first = [[r[i] for r in ROOTS] for i in range(4)]
    cubic = [[r[0]**2 * r[j] for r in ROOTS] for j in (1, 2)]
    cyclic = [[int(permute(r, (1, 2, 0, 3)) == s) - int(r == s) for r in ROOTS] for s in ROOTS]
    ranks = [rank(rows), rank(rows + second), rank(rows + second + first)]
    ranks += [rank(rows + second + first + cubic[:1]), rank(rows + second + first + cubic)]
    assert ranks == [14, 19, 22, 23, 24]
    assert rank(rows + second + first + cyclic) == 24

    directed, inverse_even = {}, {}
    for r in ROOTS:
        _, h, s = root_data(r)
        directed[r] = F(1, 27) if h is not None else (F(1, 54) if s == 1 else F(2, 27))
        inverse_even[r] = F(1, 18) if h is not None else F(1, 36)
    source_moments = {}
    for name, law, mean, second_moment, cubic in [
            ("directed", directed, F(-1, 6), F(1, 54), F(-1, 18)),
            ("inverse_even", inverse_even, F(0), F(-1, 18), F(0))]:
        assert sum(law.values()) == 1
        for r in ROOTS:
            assert law[r] == law[permute(r, (1, 2, 0, 3))]
        for i, j in PAIRS:
            assert expectation(law, lambda r: r[i]) == mean
            assert expectation(law, lambda r: r[j]) == mean
            assert expectation(law, lambda r: r[i] * r[j]) == second_moment
            assert expectation(law, lambda r: r[i]**2 * r[j]) == cubic
        source_moments[name] = [str(mean), str(second_moment), str(cubic)]
    assert tv(directed, UNIFORM) == F(7, 36)
    assert tv(inverse_even, UNIFORM) == F(1, 6)
    tests = [q, {0: F(1), 2: F(0), 3: F(0), 5: F(0)},
             {0: F(0), 2: F(1), 3: F(0), 5: F(0)}]
    for seed in tests:
        t = target(seed)
        assert tv(push_forward(directed, seed), t) == (7 - 5 * seed[0]) / 36
        assert tv(push_forward(inverse_even, seed), t) == F(1, 6)
        for w in [UNIFORM, directed, inverse_even, *vertices, *hexagon]:
            assert tv(push_forward(w, seed), t) == tv_from_signed_rows(w, seed)
    assert rank(mark_matrix(tests[1])) == 7
    assert rank(mark_matrix(tests[2])) == 14
    print(json.dumps({
        "roots": len(ROOTS), "output_marks": len(expected),
        "target_fibre_dimension": 24 - ranks[0], "target_fibre_vertices": len(vertices),
        "ranks_marks_second_first_and_two_cubics": ranks,
        "centred_isotropic_fibre_vertices": len(hexagon),
        "rank_with_coordinate_three_cycle_in_place_of_cubics": 24,
        "directed_tv_after_clock_at_q0_one_quarter": str(tv(push_forward(directed, q), expected)),
        "inverse_even_tv_after_clock": str(tv(push_forward(inverse_even, q), expected)),
        "source_mean_mixed_second_mixed_third": source_moments,
        "minimum_root_tv_to_target_directed": "7/36",
        "minimum_root_tv_to_target_inverse_even": "1/6",
    }, indent=2))


if __name__ == "__main__":
    main()
