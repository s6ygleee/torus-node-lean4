"""Replay the finite Gaussian examples with exact rational arithmetic."""

from fractions import Fraction as Q
from itertools import product
import json


def covariance(a, b, c, k, u, v):
    """Use H=((a,b),(b,c)), K=(k), C=(u,v)^T and observation e1."""
    det_h = a * c - b * b
    if a <= 0 or det_h <= 0 or k <= 0:
        return None

    weight = k - Q(c * u * u - 2 * b * u * v + a * v * v, det_h)
    if weight <= 0:
        return None
    response = Q(c * u - b * v, det_h)
    s11 = a - Q(u * u, k)
    s12 = b - Q(u * v, k)
    s22 = c - Q(v * v, k)
    det_s = s11 * s22 - s12 * s12
    if s11 <= 0 or det_s <= 0:
        raise ArithmeticError("The two positivity checks disagree")

    before, after = Q(c, det_h), s22 / det_s
    if after - before != response * response / weight:
        raise ArithmeticError("The direct inverses disagree with the Gram formula")
    if (after == before) != (response == 0):
        raise ArithmeticError("Covariance preservation and zero response disagree")
    return before, after, response, weight


def main():
    examples = [
        ((2, 1, 1, 3, 0, 1), (1, 2, -1, 1)),
        ((2, 1, 1, 2, 1, 1), (1, 1, 0, 1)),
    ]
    rows = []
    for inputs, expected in examples:
        result = covariance(*inputs)
        if result != expected:
            raise ArithmeticError(f"Unexpected exact example for {inputs}: {result}")
        before, after, response, weight = result
        rows.append(dict(a=inputs[0], b=inputs[1], c=inputs[2], k=inputs[3],
                         u=inputs[4], v=inputs[5], before=str(before),
                         after=str(after), response=str(response), weight=str(weight)))

    admissible = preserved = 0
    for a, c, k in product(range(1, 4), repeat=3):
        for b, u, v in product(range(-2, 3), repeat=3):
            result = covariance(a, b, c, k, u, v)
            if result is not None:
                admissible += 1
                preserved += int(result[0] == result[1])
    print(json.dumps(dict(examples=rows, positive_definite_cases=admissible,
                          preserved_cases=preserved, changed_cases=admissible - preserved),
                     indent=2))


if __name__ == "__main__":
    main()
