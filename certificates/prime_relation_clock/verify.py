"""Verify bounds for the three prime correspondences with rational arithmetic."""
import json
from fractions import Fraction as Q
from math import prod
from pathlib import Path


def log_bounds(value, terms=16):
    x = (value - 1) / (value + 1)
    assert 0 <= x < 1
    lower = 2 * sum(x ** (2*k + 1) / (2*k + 1) for k in range(terms))
    tail = 2 * x ** (2*terms + 1) / ((2*terms + 1) * (1 - x*x))
    return lower, lower + tail


def add(x, y):
    return x[0] + y[0], x[1] + y[1]


def sub(x, y):
    return x[0] - y[1], x[1] - y[0]


def mul(x, y):
    endpoints = [a*b for a in x for b in y]
    return min(endpoints), max(endpoints)


def div(x, y):
    assert y[0] > 0
    return mul(x, (1/y[1], 1/y[0]))


def point(n):
    return Q(n), Q(n)


def decimals(x, places=8):
    unit = 10 ** places
    def fixed(v):
        return f"{v//unit}.{v%unit:0{places}d}"
    lo = (x[0] * unit).__floor__()
    hi = (x[1] * unit).__ceil__()
    assert lo >= 0
    return [fixed(lo), fixed(hi)]


def secants():
    a, b, c = [log_bounds(x) for x in (Q(2), Q(3,2), Q(5,4))]
    logs = {2: a, 3: add(a,b), 5: add(add(a,a),c)}
    plus_one = {2: logs[3], 3: add(a,a), 5: add(a,logs[3])}
    f = {p: div(plus_one[p], logs[p]) for p in logs}
    D = {p: add(logs[p], b) for p in logs}
    theta = div(sub(logs[5],logs[3]), sub(logs[5],logs[2]))
    rest = sub(point(1),theta)
    delta = sub(add(mul(theta,f[2]),mul(rest,f[5])), f[3])
    bound = add(mul(theta,div(mul(D[2],D[2]),a)),
                mul(rest,div(mul(D[5],D[5]),logs[5])))
    small = sub(delta, div(bound, point(20)))
    two = div(b,mul(a,a))
    five = div(sub(b,c),mul(logs[5],logs[5]))
    difference = sub(two,five)
    error = div(mul(logs[3],logs[3]),mul(a,a))
    special = sub(difference,mul(point(Q(3,10)),error))
    assert small[0] > Q(1,100)
    assert special[0] > Q(19,1000)
    return {name: decimals(x) for name,x in (
        ("three_prime_chord_defect",delta), ("geometric_error_coefficient",bound),
        ("chord_defect_at_one_twentieth",small),
        ("beta_one_two_prime_difference",difference),
        ("beta_one_geometric_error_coefficient",error),
        ("beta_one_margin_at_three_tenths",special))}


def finite_checks():
    per_sign = {p:p+1 for p in (2,3,5)}
    for p in per_sign:
        for b in range(p):
            delta = min(b,p-b)
            def cosh_distance(y):
                return (p+Q(1,p))/2 + Q(delta**2,2*p*y*y)
            at_first = cosh_distance(2*p)
            at_second = cosh_distance(4*p)
            assert (at_second < at_first) if delta else (at_second == at_first)
            assert at_first < (4*p+Q(1,4*p))/2
        upper = Q(3*p,2)
        assert (p+Q(1,p))/2 + Q(p,6) <= (upper+1/upper)/2
    assert 2*sum(per_sign.values()) == 26
    # A two-state example with holding odds 1/2 and 1/3.
    holds = [Q(1,2), Q(1,3)]
    stationary = [Q(2,5), Q(3,5)]
    mean = sum(x*y for x,y in zip(holds,stationary))
    excess = sum(x*x*y for x,y in zip(holds,stationary)) - mean**2
    assert excess == Q(1,150)
    # Uniform conditional marginals in a two-state tilted edge measure.
    weights = [Q(1,4), Q(1,16), Q(1,16), Q(1,16)]
    coupling = [Q(1,3), Q(1,6), Q(1,6), Q(1,3)]
    assert coupling[0]+coupling[1] == coupling[2]+coupling[3] == Q(1,2)
    assert prod(coupling[::3])*prod(weights[1:3]) == prod(coupling[1:3])*prod(weights[::3])
    return {"signed_window_count":26, "equal_width_prime_ratios_per_sign":[3,4,6],
            "two_state_zero_excess":str(excess), "two_state_entropy_coupling":list(map(str,coupling))}


if __name__ == "__main__":
    result = {"log_series_terms":16, "outward_decimal_intervals":secants(),
              "finite_examples":finite_checks()}
    output = json.dumps(result, indent=2) + "\n"
    reference = Path(__file__).with_name("results.json")
    if reference.exists() and json.loads(reference.read_text(encoding="utf-8")) != result:
        raise SystemExit("Stored result disagrees with rational recomputation")
    print(output, end="")
