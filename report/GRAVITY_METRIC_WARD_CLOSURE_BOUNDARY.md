# Dynamic metric, gravitational Ward identity, and spin-2 boundary

This report separates the finite algebraic results from the hypotheses needed
for a dynamical continuum gravitational theory.

## Finite algebraic results

1. `TorusModel.MetricFluctuationRank.covariance_mul_inverse` proves that the
   displayed (10\times10) rational covariance matrix has the displayed
   inverse.
2. `covariance_nonsingular` and `covariance_mulVec_eq_zero_iff` prove the
   absence of a null direction in the finite symmetric-matrix fluctuation
   space. This is the rank-ten finite coframe certificate.
3. `TorusModel.GravityTracefreeEinstein.einstein_component_of_tracefree`
   performs the exact algebraic rearrangement from a trace-free field equation
   plus an integrated trace relation to the Einstein equation.
4. `effective_coupling_positive` proves that the effective coupling is
   positive once (c_R>0) is supplied.
5. `TorusModel.no_mass_from_shift_invariance` proves the finite scalar Ward
   obstruction to a derivative-free mass term under the stated shift
   invariance.

These results do not prove that a metric is dynamically generated, that a
continuum Ward identity exists, or that a spin-two pole propagates.

## Selected-action conditional chain

The 1807C/1811C bridge reduces the perturbative (b_0) calculation for the
uniform Wilson action to the named hub estimates and transfer remainders. The
1811C analysis removes `LOC-Phi` and `H3` from that particular premise list,
but leaves `G-LOC3`, `LS0`, and heat/kernel transfer conditions. The induced
closed-walk action is not covered by the same hub because its coefficients are
nonlocal and lack a sample-uniform lower ellipticity bound.

Consequently the selected-action statement is conditional on the explicit
homogenisation and transfer premises. It is not a derivation from the raw
Poisson relation kernel.

## Einstein coefficient and spin-two pole

The sign statement (c_R>0) is a field-content- and regularisation-dependent
selected-action result. The finite Lean declaration proves only the implication
(c_R>0\Rightarrow(2c_R)^{-1}>0). It does not compute (c_R) from the raw
source and does not establish regulator independence.

The finite no-mass Ward lemma excludes a derivative-free mass coefficient under
an explicitly assumed shift symmetry. A massless spin-two pole additionally
requires a continuum two-point function, a nonzero transverse-traceless
residue, positivity of the kinetic term, and control of extra gapless modes.
None of these analytic statements is currently proved.

## Remaining source-level obligations

- derive the coframe/metric probability law from the unrestricted Poisson
  source rather than declaring it in Axiom M;
- prove nonlinear diffeomorphism Ward identities and closure of the constraint
  algebra in the continuum limit;
- establish tightness, homogenisation, spectral convergence, and pole/residue
  convergence for the same measure;
- show that the selected (c_R) and spin-two sector survive that limit.

Thus the finite metric algebra and the conditional Einstein rearrangement are
closed, while dynamical gravity and a physical massless graviton remain open.
