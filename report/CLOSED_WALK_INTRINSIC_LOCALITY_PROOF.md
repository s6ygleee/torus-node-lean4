# Intrinsic-distance locality of the induced action

## Exact match to the manuscript

Read-only comparison: paper_v2_work/prd_submission/en/06_gauge.tex,
the induced-gauge-measure subsection, lines 585-621 as read on 2026-12-18.
Its bosonic operator is exactly M[U]=diag(m^2+D_v)-K_U, with reciprocal
nonnegative conductances and unitary links. Integrating n_s complex
bosons gives exp(-n_s Gamma[U]), up to a link-independent factor.
The earlier fixed-mass Gibbs theorem therefore uses eta=m^2, r=N and
b=n_s for this sector. It does not include the additional Higgs,
fermion or coframe contributions to the full model.

The cited subsection specifies m^2>0, not a continuum scaling m^2(a).
The earlier choice eta=a^2 m_phys^2 is an analyzed scenario, not a
source-derived or manuscript-imposed identity. Both the fixed-eta and
fixed-physical-mass scenarios must be kept distinct.

## 1. A metric adapted to unbounded conductances

Let the graph be locally finite, t_xy=t_yx>=0 and d_x=sum_y t_xy.
For an edge of positive conductance define

 ell_xy=min(1,d_x^(-1/2),d_y^(-1/2)).

Let d_I be its path metric within each component. Across an edge,
d_I(x,y)<=ell_xy<=1 and

 sum_y t_xy d_I(x,y)^2<=sum_y t_xy ell_xy^2<=1.       (1)

Isolated vertices are treated separately. Local finiteness and positive
edge lengths separate distinct vertices: every path leaving x crosses
one of its finitely many incident edges with a positive minimum length.
Metric balls need not be finite; no volume bound is asserted.

## 2. Resolvent locality, uniform in the gauge background

On a finite Dirichlet domain use the FULL graph degrees on the diagonal,
M_U=eta+L_U, eta>0. For every unitary link background,

 ||(M_U^(-1))_(xy)|| <= (2/eta) exp[-alpha d_I(x,y)],
 alpha=arcosh(1+eta/2).                              (2)

Proof. Choose h(z)=alpha min(d_I(z,y),R), with
R>=d_I(x,y), and conjugate by W=diag(exp h).
For a vector f, the real part of <f,WM_U W^(-1)f> differs from
<f,M_U f> only by the off-diagonal cosh terms. Each undirected edge
contributes an error with absolute value at most

 t_uv [cosh(h(u)-h(v))-1](||f_u||^2+||f_v||^2).

For 0<=s<=1 the power series shows
cosh(alpha s)-1<=s^2(cosh alpha-1). From (1), the sum of error
coefficients at each vertex is at most cosh alpha-1=eta/2.
Thus the conjugated matrix has real part at least eta/2 times the
identity. Cauchy-Schwarz gives inverse norm at most 2/eta.
Since W M_U^(-1) W^(-1) is that inverse, its xy block yields (2).
This proof uses no maximum degree or small-background approximation.

The finite-domain estimate also passes to the Dirichlet/Friedrichs
resolvent on the infinite graph by strong resolvent convergence of
increasing finite-domain forms. It is sufficient to use the finite
version below; no choice of another extension at infinity is implied.

## 3. Mixed derivatives of the full nonlinear determinant

Let e={u,v} and f={z,w} be distinct edges with disjoint endpoints.
Vary each link by U_e(s)=exp(i s H_e)U_e and similarly U_f(t),
where H_e,H_f are Hermitian and their norms are at most one.
For a variation within a compact subgroup K, require iH_e,iH_f in
its Lie algebra. Arbitrary Hermitian generators instead give the
valid estimate in the ambient U(r).
Define D_I(e,f)=min_(x in e,y in f)d_I(x,y).
The action Gamma=log det M_U-log det M_1 obeys, at every background,

 |partial_s partial_t Gamma|
 <= (16 r t_e t_f/eta^2) exp[-2 alpha D_I(e,f)].      (3)

Proof. The edge derivatives M_e and M_f each have two off-diagonal
r by r blocks, of norm at most t_e and t_f, respectively. Since the
edges are distinct, M_ef=0. Differentiating the log determinant twice
gives -Tr(R M_e R M_f). Expanding over the two oriented endpoints
of each edge gives four traces. Each trace is bounded by r times
the product of its four block norms. Both resolvent blocks connect
the endpoint sets, and (2) bounds each by
(2/eta)exp(-alpha D_I(e,f)). Summing the four terms proves (3).

Integrating over [0,s] times [0,t] gives the same bound multiplied
by |s t| for the mixed finite difference
Gamma(s,t)-Gamma(s,0)-Gamma(0,t)+Gamma(0,0).
Multiplication by n_s gives the physical bosonic-sector action bound.
Thus this is nonlinear background-uniform quasi-locality, not merely
the Hessian at the trivial connection.

## 4. Consequences and limitations of scaling

The previous worst-case walk truncation used -log rho of order eta/D.
Here alpha is of order sqrt(eta) as eta decreases to zero. This removes
that artificial linear-in-eta decay rate by using the operator energy.

To translate (2)-(3) into Euclidean physical distance one still needs
an estimate d_I(x,y)>=c |X_x-X_y|/a on the region under consideration.
It holds with a suitable c on a regular bounded-degree lattice with
edge length a. It is NOT established here on Poisson-Delaunay samples.
Long edges and high-conductance regions are precisely why (1) does not
by itself imply the Euclidean comparison.

If that comparison is available, fixed eta>0 makes the physical decay
length O(a). If eta=a^2 m_phys^2 instead, alpha/a tends to m_phys,
so the decay length remains of order 1/m_phys. Integrating out matter
of fixed physical mass yields a nonlocal effective action on that
scale; a local derivative expansion requires a separate low-momentum
regime. Merely taking a to zero does not eliminate this scale.

The prefactor eta^-2, the number of links in physical regions and the
size of link variations also matter for continuum estimates. Exponential
decay between each pair is not a summable Euclidean bound until the
geometry and field normalization are controlled.

This advances the induced-action locality estimate without changing
the action. It does not prove OP-K homogenization, Wilson universality,
continuum tightness, reflection positivity or a physical mass gap.

Independent proof details and an infinite-volume local finite-difference
formulation appear in GIBBS_INDEPENDENT_REVIEW.md. That formulation uses
summable local energies, not a global infinite-volume log determinant.
