"""Check free periodic lattice Maxwell Fourier identities.

This is a floating-point diagnostic for finite volumes, not a proof of the
interacting Wilson photon criterion or an H^{-s} tightness certificate.
"""

import json

import numpy as np


records = []
for L in (2, 3, 4, 6, 8, 12, 16):
    kgrid = 2.0 * np.pi * np.arange(L) / L
    scalar_zero_momenta = 0
    inverse_sum = 0.0
    ward_residual = 0.0
    projector_residual = 0.0
    symbol_residual = 0.0
    for n0 in range(L):
        for n1 in range(L):
            for n2 in range(L):
                for n3 in range(L):
                    k = np.array([kgrid[n0], kgrid[n1], kgrid[n2], kgrid[n3]])
                    symbol = 4.0 * np.sum(np.sin(k / 2.0) ** 2)
                    if symbol < 1e-14:
                        scalar_zero_momenta += 1
                        continue

                    # The forward link difference is q_mu = exp(i k_mu) - 1.
                    # Its plaquette form is symbol*I - q q^*, so the
                    # transverse projector must annihilate q, not k.
                    q = np.expm1(1j * k)
                    q_norm_sq = float(np.vdot(q, q).real)
                    symbol_residual = max(
                        symbol_residual, abs(q_norm_sq - symbol)
                    )
                    projector = np.eye(4) - np.outer(q, q.conj()) / q_norm_sq
                    ward_residual = max(
                        ward_residual,
                        float(np.max(np.abs(q.conj() @ projector))),
                    )
                    projector_residual = max(
                        projector_residual,
                        float(np.max(np.abs(projector @ projector - projector))),
                        float(np.max(np.abs(projector - projector.conj().T))),
                    )
                    inverse_sum += 1.0 / symbol

    scalar_inverse_sum = inverse_sum / float(L**4)
    assert scalar_zero_momenta == 1
    assert np.isfinite(scalar_inverse_sum) and scalar_inverse_sum > 0
    assert symbol_residual < 1e-12
    assert ward_residual < 1e-12
    assert projector_residual < 1e-12
    records.append({
        "L": L,
        "scalar_zero_momenta": scalar_zero_momenta,
        "constant_link_modes_removed": 4,
        "normalized_scalar_inverse_sum": scalar_inverse_sum,
        "normalized_transverse_covariance_trace": 3.0 * scalar_inverse_sum,
        "symbol_residual": symbol_residual,
        "ward_residual": ward_residual,
        "projector_residual": projector_residual,
    })

print(json.dumps({
    "records": records,
    "zero_mode_convention": "zero-mean link field; four constant components removed",
    "mass_term_at_zero": 0.0,
    "interacting_polymer_bound": "open",
}, indent=2))