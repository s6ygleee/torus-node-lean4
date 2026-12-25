# Classical continuum expansion of the declared bare Wilson terms

## Statement

Let a periodic four-dimensional lattice of spacing a fill a fixed flat
torus of side L. Let A_mu be a fixed C^2 connection, with compact gauge
group U(1) or SU(r). Define each oriented link U_mu(x) as the parallel
transport of A along that edge. For every plaquette p in the mu-nu plane,

 U_p(x)=exp(i a^2 F_{mu nu}(x)+O(a^3)),                  (1)

uniformly in x, with Hermitian curvature convention; for U(1), F is
real, and for SU(r), F is traceless Hermitian. Then the declared bare
Wilson action has the limit

 S_W(a) -> integral_(T^4) d^4x sum_(mu<nu) [
    beta_1/2 (F^1_{mu nu})^2
   +sum_(r=2,3) beta_r/(2r) Tr(F^r_{mu nu} F^r_{mu nu}) ]. (2)

The parameters beta_r are held fixed in this classical smooth-field
statement. In the convention S_YM=(1/(2g_r^2)) integral sum Tr(F^2),
this corresponds to g_r^(-2)=beta_r/r for SU(r); the U(1) coefficient
is beta_1/2. This is a derivation of the continuum form of the already
declared bare terms. It says nothing about the induced closed-walk
determinant contribution.

## Proof

For U(1), write U_p=e^{i theta_p}. Equation (1) gives
theta_p=a^2F^1_{mu nu}(x)+O(a^3), uniformly. Taylor's theorem with
remainder gives 1-cos theta=theta^2/2+O(theta^4). Therefore

 1-Re U_p = a^4 (F^1_{mu nu}(x))^2/2+O(a^5),

uniformly over all plaquettes. The O(a^5) term includes the cross term
between a²F and the O(a³) error in theta.

For SU(r), put X_p=a²F^r_{mu nu}(x)+O(a³), so U_p=e^{iX_p} and
Tr X_p=O(a³) since F is traceless. Expanding the matrix exponential,

 Re Tr e^{iX_p}
   = r-Tr(X_p²)/2+O(||X_p||^3).

The linear term has zero real trace for Hermitian X_p; the traceless
condition removes its leading curvature contribution in any case.
Since X_p²=a^4 F²+O(a^5),

 1-(1/r)Re Tr U_p
      =a^4/(2r)Tr(F^r_{mu nu}(x)^2)+O(a^5),

uniformly. On a fixed torus there are O(a^-4) plaquettes per orientation.
Summing the uniform remainder gives O(a), which tends to zero. The
leading sums are Riemann sums for the integrals in (2), proving the
limit.

## Coefficient accounting

The factors have different origins and should not be merged:

* U(1): 1-cos theta contributes the Taylor factor 1/2.
* SU(r): the normalized trace in the manuscript contributes 1/r, and
  the quadratic exponential contributes 1/2.
* The six orientations in four dimensions are represented once each by
  mu<nu, exactly as in the plaquette sum.

Thus the displayed normalization follows from the manuscript's Wilson
terms without a field-content or determinant assumption.

## Exact scope boundary

Equation (2) is a classical evaluation on sampled smooth backgrounds.
It is not a limit of the normalized lattice probability measures and
does not prove correlation-function convergence, reflection positivity,
or a massless photon. It assumes the smooth connection is supplied and
does not derive it from Poisson nodes.

The full gauge action also contains n_s Gamma[U] from Gaussian matter.
Its coefficient can modify (2), and possible counterterms or
cancellations must be computed from the actual determinant. No such
term was silently absorbed into beta_r here. Establishing its limit is
the open OP-K problem.
