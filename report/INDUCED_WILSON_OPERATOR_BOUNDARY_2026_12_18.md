# Induced closed-walk action and the uniform Wilson operator

This note checks the exact finite operator comparison needed before the
random-complex renormalisation argument can use the uniform Wilson hub.
The physical measure is the configuration-wise normalised Poisson law O1
(U423). No manuscript update is modified here.

## Finite comparison on a degree-capped complex

Let `d1` be the edge-to-triangle coboundary on a finite complex. Let the
quadratic part of the induced action be `H_ind = d1^T K d1`, where
`K = sum_omega c_omega sigma_omega sigma_omega^T`. Assume that every
oriented elementary triangle and its reverse occur with coefficient

`c_t = kappa_ij kappa_jk kappa_ki / product_{v in t}(m^2 + D_v)`.

All closed-walk terms are positive semidefinite. If, on the tested finite
complex, `kappa_ij >= kappa_min > 0` on triangle edges and `D_v <= D_max`,
then

`K >= 2 c_min I_tri`, where
`c_min = kappa_min^3 / (m^2 + D_max)^3`.

Indeed, the two elementary orientations contribute `2 c_t` to the
diagonal triangle form; each longer-walk summand is positive semidefinite.
Thus for every edge cochain `a`,

`<a,H_ind a> >= 2 c_min ||d1 a||^2`.

This is a finite, conditional quadratic-form inequality, with no Gaussian
or continuum assumption. It compares only the coexact curvature energy.
The gradient kernel is common because `d1 d0 = 0`. The reverse inequality
would need a bound on the total weighted walk incidence
`sup_{||z||=1} sum_omega c_omega |<sigma_omega,z>|^2`; it does not follow
from positivity or a degree cap alone when the set of walks is unrestricted.

## Why this does not close the physical bridge

The coefficient `c_min` deteriorates as `D_max` grows. The available O1
Poisson estimates control geometric defects probabilistically, not by a
sample-uniform degree cap. Consequently this finite inequality cannot be
inserted as a cutoff-uniform ellipticity constant in the hub estimates.
Nor does it control the nonlocal walk part or its scale-dependent polymer
norm. These are the separate induced-action premise OP-K in 1810C.

For the uniform Wilson triangle action, 1810C V1 proves the exact Hodge
splitting `H = d1^T d1 + d0 d0^T`: the coexact gluon sector is the hub
Maxwell operator; the exact gluon and ghost sectors reduce to the scalar
Delaunay Laplacian. That splitting is not an operator identity for
`d1^T K d1` with general `K`.

The later 1807C correction to 1810C also matters: a quotient-norm estimate
does not imply the pointwise coexact potential bound needed for MSB. A scalar
large-scale regularity premise LS0 or second-order corrector control is
still required. The perturbative bridge is conditional on that premise and
on the listed kernel/vertex transfers; the nonperturbative random-complex
Stage I of WRG-w remains open. A Yang--Mills mass-gap claim does not follow
from the finite comparison.

## Evidence and decision

- `updates/1810C_2026-12-18_wilson_WRGw_G5/RESULT.md`, V1, V2, W3--W5.
- Internal updates U426--U428: U427 corrects the coexact pointwise
  inference, and U428 removes LOC-Phi/H3 from the `b0` premise list while
  leaving LS0 and stated analytic remainders.
- `check_nogo.py` was called for the induced-to-Wilson comparison. It printed
  unrelated NG-L14/NG-S6/NG-M6 matches, then terminated with a CP949
  UnicodeEncodeError; no matching closed class was inferred from that
  interrupted output. This note is a review, not a new numbered RUN.

Verdict: the degree-capped finite lower form comparison is established.
The induced physical action to Wilson RG bridge remains conditional on
OP-K, LS0 and the random-complex Stage I estimates; no four-dimensional
continuum Yang--Mills mass gap is established.
