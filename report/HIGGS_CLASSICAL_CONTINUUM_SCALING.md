# Classical continuum scaling of the declared Higgs lattice action

## Statement

Let phi_u,phi_d be fixed smooth continuum doublets on a flat four-torus,
and sample them on a regular lattice of spacing a by

 H_{u,x}=a phi_u(x),  H_{d,x}=a phi_d(x).

Let U^H_xy be the parallel transport of a fixed smooth continuum gauge
connection along the link from x to y. Assume kappa_H,lambda_H,lambda_A
are fixed and v_H^2(a)=a^2 v^2 with fixed v^2>=0. Then the declared
Higgs action satisfies

 S_H(a) -> integral d^4x [
   kappa_H/2 sum_mu (|D_mu phi_u|^2+|D_mu phi_d|^2)
   +lambda_H(|phi_u|^2+|phi_d|^2-v^2)^2
   +lambda_A |phi_u^* phi_d|^2 ].                    (1)

This is the classical smooth-field limit on the regular lattice. It
derives the required lattice field and vacuum scaling for this
continuum normalization; it does not show that the Poisson source
selects them or that the fluctuating measure converges.

## Proof of the kinetic term

For a link in direction mu, smoothness and the definition of parallel
transport give, uniformly in x,

 phi(x+a e_mu)=phi(x)+a partial_mu phi(x)+O(a^2),
 U^H_xy=I+i a A_mu^H(x)+O(a^2),

in a Hermitian gauge convention. Hence

 H_y-U^H_xy H_x
  =a[phi(x+a e_mu)-U^H_xy phi(x)]
  =a^2 D_mu phi(x)+O(a^3),

where D_mu=partial_mu-iA_mu^H. Squaring gives
||H_y-U^H_xy H_x||^2=a^4|D_mu phi(x)|^2+O(a^5),
uniformly on the compact torus. There are a^-4 links per unit volume
for each direction. Their Riemann sums converge to the kinetic
integral in (1); the total O(a^5) remainder is O(a).

## Proof of the potential terms

The field scaling gives

 |H_u|^2+|H_d|^2-v_H^2(a)
       =a^2(|phi_u|^2+|phi_d|^2-v^2).

Its square is a^4 times the continuum quartic. Also
|H_u^*H_d|^2=a^4|phi_u^*phi_d|^2. Summing over a^-4 sites and taking
Riemann sums proves convergence of both potential terms.

## What fixed v_H would do

If instead v_H^2 is held fixed and positive while H_x=a phi(x), then

 lambda_H(|H_x|^2-v_H^2)^2
 =lambda_H v_H^4-2lambda_H v_H^2 a^2|phi(x)|^2
       +lambda_H a^4|phi(x)|^4.

The first term is a field-independent vacuum-energy divergence of order
a^-4 and may be removed by a vacuum-energy convention. The quadratic
term is field-dependent and its sum is order a^-2; it does not disappear
with that convention. A finite scalar limit then needs a mass
renormalization/tuning, or the scaling v_H^2(a)=a^2v^2 used above.
The source manuscript treats v_H^2 as a fixed finite-model input and
does not state either continuum prescription. Therefore (1) is a
conditional matching result and exposes a missing scaling datum for
the scalar continuum interface.

## Scope boundary

This derivation uses a regular lattice, smooth prescribed links and
fields, and Riemann sums. It does not establish tightness of the Higgs
measure, quantum renormalization, symmetry breaking, a physical Higgs
mass, or a source-derived value of v. It does not cover the random
Delaunay graph, where edge lengths, degree normalization and metric
homogenization must first be specified. Fermion Yukawa terms are
excluded; their continuum normalization requires the scaling of the
fermion field and the Dirac operator as well.
