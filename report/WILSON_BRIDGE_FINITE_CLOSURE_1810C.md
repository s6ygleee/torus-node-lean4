# Wilson bridge: finite closure and remaining hypotheses

This note records the part of 1810C that is closed at the finite operator
level. It does not claim a Wilson-to-continuum theorem.

## Closed finite statements

1. For the uniform Wilson triangle action with unit edge and vertex inner
   products and Feynman gauge, the quadratic operator splits into the coexact
   Maxwell operator, the exact scalar Delaunay operator, and the scalar ghost
   operator.
2. The positive resolvent slice
   [
   \phi_j(\lambda)=\lambda^{-1}\big[(1+\lambda/\mu_{j+1})^{-k}
   -(1+\lambda/\mu_j)^{-k}\big]
   ]
   has the stated integral representation, positivity, telescoping identity,
   and finite resolvent-power decomposition for positive spectral values.
3. The coexact on-diagonal estimate follows from the recorded hub estimate
   under its stated local-tail premise.
4. The uniform Wilson action is therefore reduced to the hub coexact sector
   plus a scalar Delaunay sector; no claim is made that the scalar sector has
   already been homogenised.

The source files and hashes are in
`physics/updates/1810C_2026-12-18_wilson_WRGw_G5/`.

## Remaining obligations

- `G-OD`: off-diagonal resolvent decay with unbounded local weights;
- `PT-1`: Palm versions of the stabilisation and minimal-scale tails;
- `G-HR2`: second-order correctors and large-scale (C^{1,1})/(C^{2,1});
- `G-K2s` and `G-mass`: kernel-level resolvent homogenisation and mass
  normalisation;
- `G-g`: the full scalar Delaunay sector;
- `W5`: random-complex Stage-I renormalisation;
- `OP-K`: extension from the uniform Wilson action to the induced closed-walk
  action with degenerate, non-local coefficients.

The finite operator matching is thus closed, while the physical Wilson bridge
remains conditional on the listed analytic premises. This distinction is
required before any statement about photon masslessness or Yang--Mills
continuum behaviour can be promoted.
