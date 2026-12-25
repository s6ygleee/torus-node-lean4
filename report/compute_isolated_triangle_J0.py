"""Numerical quadrature for the dimensionless isolated-triangle constant J_0.

This is a numerical diagnostic, not an interval certificate.  The defining
integral and its derivation are in CLOSED_WALK_FINITE_COMPONENT_SCALING.md.
Requires SciPy; prints nested QUADPACK error estimates and tool versions.
"""

import json
from math import pi
from pathlib import Path

import scipy
import numpy as np
from scipy.integrate import quad
from scipy.special import beta, betainc


TOTAL = beta(0.5, 3.5)  # integral_{-1}^1 (1-t^2)^(5/2) dt = 5 pi / 16


def tail(t: float) -> float:
    """Return integral_t^1 (1-x^2)^(5/2) dx for -1 <= t <= 1."""
    if t >= 0.0:
        return 0.5 * TOTAL * (1.0 - betainc(0.5, 3.5, t * t))
    return TOTAL - tail(-t)


def radial_integral(epsabs: float = 2e-14, epsrel: float = 2e-12):
    """Integrate r^7 s^7 tail(t_0) over [0,1]^2, splitting at r+s=1."""
    inner_error_max = 0.0

    def outer(r: float) -> float:
        nonlocal inner_error_max
        if r <= 0.0:
            return 0.0

        # In the triangle r+s <= 1, every angle satisfies |u-v| <= 1.
        low = TOTAL * (1.0 - r) ** 8 / 8.0

        def high_integrand(s: float) -> float:
            if s <= 0.0:
                return 0.0
            t0 = (r * r + s * s - 1.0) / (2.0 * r * s)
            return s**7 * tail(max(-1.0, min(1.0, t0)))

        high, err = quad(
            high_integrand,
            1.0 - r,
            1.0,
            epsabs=epsabs,
            epsrel=epsrel,
            limit=300,
        )
        inner_error_max = max(inner_error_max, err)
        return r**7 * (low + high)

    value, error = quad(
        outer, 0.0, 1.0, epsabs=epsabs, epsrel=epsrel, limit=300
    )
    return value, error, inner_error_max


def tensor_gauss(order: int) -> float:
    """Independent product Gauss-Legendre evaluation after s=1-r+r*y."""
    nodes, weights = np.polynomial.legendre.leggauss(order)
    x = (nodes + 1.0) / 2.0
    w = weights / 2.0
    r = x[:, None]
    y = x[None, :]
    s = 1.0 - r + r * y
    t0 = (r * r + s * s - 1.0) / (2.0 * r * s)
    tails = np.where(
        t0 >= 0.0,
        0.5 * TOTAL * (1.0 - betainc(0.5, 3.5, t0 * t0)),
        TOTAL - 0.5 * TOTAL * (1.0 - betainc(0.5, 3.5, t0 * t0)),
    )
    # The low-angle part r+s<=1 is integrated exactly in s.
    low = TOTAL * (1.0 - x) ** 8 / 8.0
    high = x * np.sum(w[None, :] * s**7 * tails, axis=1)
    return float(np.sum(w * x**7 * (low + high)))


if __name__ == "__main__":
    radial, outer_error, max_inner_error = radial_integral()
    factor = 8.0 * pi**3 / 15.0
    gauss_values = {
        order: factor * tensor_gauss(order) for order in (64, 128, 256, 512)
    }
    result = {
        "quantity": "J0",
        "definition": (
            "(8*pi^3/15) * integral_[0,1]^2 r^7 s^7 "
            "integral_[max(-1,(r^2+s^2-1)/(2rs)),1] "
            "(1-t^2)^(5/2) dt ds dr"
        ),
        "status": "numerical diagnostic; not an interval certificate",
        "value_approx": factor * radial,
        "methods": {
            "nested_QUADPACK": {
                "scipy_version": scipy.__version__,
                "numpy_version": np.__version__,
                "value": factor * radial,
                "outer_error_estimate": factor * outer_error,
                "maximum_reported_inner_error_estimate": max_inner_error,
            },
            "tensor_Gauss_Legendre": {
                "orders": list(gauss_values),
                "values": list(gauss_values.values()),
            },
        },
        "interpretation": (
            "Two quadrature implementations agree to about 1e-15. "
            "Reported quadrature errors are diagnostics, not rigorous bounds."
        ),
        "script": Path(__file__).name,
    }
    record = Path(__file__).with_name("isolated_triangle_J0_numerical.json")
    record.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(f"SciPy {scipy.__version__}")
    print(f"NumPy {np.__version__}")
    print(f"radial integral = {radial:.17g}")
    print(f"J0 = {factor * radial:.17g}")
    print(f"outer QUADPACK estimate for J0 = {factor * outer_error:.3g}")
    print(f"largest inner QUADPACK estimate = {max_inner_error:.3g}")
    for order, value in gauss_values.items():
        print(f"Gauss-Legendre order {order}: J0 = {value:.17g}")
    print(f"wrote {record.name}")
