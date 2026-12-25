# Finite moment boundary for the selected Poisson source

## Precise result

Fix an integer `k >= 1`. In an interior coordinate chart of a finite
four-dimensional torus window, let `X` be the positions of a homogeneous
Poisson process of positive intensity. Write

`p_j(X) = sum_{x in X} (x_1)^j`, for `1 <= j <= k`, and retain the point
count `N(X)`. Choose a smooth compactly supported vector field `v` which is
`v(x) = (x_1^2,0,0,0)` on a small interior box. Under its flow, on
configurations whose points lie in that box,

`delta_v p_k(X) = k p_{k+1}(X)`.

**Proposition.** No measurable function of `(N,p_1,...,p_k)` agrees with
`delta_v p_k` almost surely under this finite Poisson law. Thus retaining
only a fixed finite initial list of coordinate power sums does not give an
autonomous nonlinear transformation law for that list. The assertion also
holds for any Gibbs reweighting whose density is positive on the two open
configuration neighborhoods used in the proof.

**Proof.** Work in the positive-probability sector `N=k+1`. Choose `k+1`
distinct first coordinates in the interior box. On the ordered-coordinate
chart, the derivative of

`(p_1,...,p_{k+1}) : (x_1,...,x_{k+1}) -> R^{k+1}`

has entries `j (x_i)^(j-1)`. Its determinant is the nonzero Vandermonde
product times `(k+1)!`. Consequently these power sums are local coordinates
near the chosen configuration. In particular, an open interval of values of
`p_{k+1}` is possible while `(p_1,...,p_k)` is fixed. The Poisson Janossy
density in this sector is strictly positive on distinct tuples in the box.
By the inverse-function theorem and change of variables, the conditional
law of `p_{k+1}` given `(N,p_1,...,p_k)` has a positive density on an interval
for a set of retained values of positive probability. Therefore it cannot
equal a measurable function of the retained values almost surely. Since
`delta_v p_k=k p_{k+1}` on this sector, the asserted autonomous rule is
impossible. Other spatial coordinates and finite marks may be restricted to
small open sets and integrated out; their positive densities do not alter
the argument. QED.

This proposition concerns the **selected finite Poisson source law** and a
specific finite moment encoding. It does not exclude every possible finite
state encoding, and it does not establish a continuum Ward identity.

## Relationship to existing work

- `updates/1534_2026-11-24_B5c_explicit_finite_source_law/RESULTS.md`
  defines the finite marked-Poisson coframe push-forward and proves the
  rank-ten anchor for that declared law.
- `updates/1539_2026-11-28_U135_B5_gram_audit/AUDIT.md` accepts B5a
  concentration and B5b as a finite-cloud covariance estimate.
- `updates/1546_2026-12-01_B5c_finite_poisson_ward_nonclosure/RESULTS.md`
  proves the exact finite configuration-space Ward identity under the
  stated differentiability and domination conditions, and an almost-sure
  obstruction to an `E`-only drift. Its observation that the covariance
  drift depends on a third moment motivates the proposition above.
- `updates/1550_2026-12-01_hecke_history_homomorphism_nogo/RESULTS.md`
  proves that a single-valued rational-relation-to-`S4` history
  homomorphism fails across the index-three correspondence. A
  path-dependent transport variable is extra source data.

The no-go registry was queried for the Poisson source/coframe/clock/gauge
target before this report. It returned the existing joint-law, support,
clock-gradient and gauge-image obstructions. A separate query for finite
moment Ward closure returned the joint-law and reflection-minor entries
before the Windows console's CP949 encoding stopped its output. The result
above is restricted to the polynomial moment encoding and does not reopen
or contradict any registered no-go class.

## Remaining proof obligations

1. Select the finite mark and transport law from the unrestricted torus
   relation source, or state an additional selection principle.
2. Preserve source dependence in the joint law of positions, coframes,
   clocks and links. Independent marginals cannot replace that joint law.
3. Specify an enlarged source state sufficient for the required nonlinear
   transformations. The full marked empirical configuration is sufficient
   at finite volume; minimality is open.
4. Prove the volume-uniform bounds, transported-neighborhood rules,
   reflection positivity and continuum Ward identities for that state.

No paper or public release file was edited in this audit.
