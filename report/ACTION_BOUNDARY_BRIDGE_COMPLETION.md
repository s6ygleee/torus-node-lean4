# Action and boundary bridge: completed fixed-mass results

Private research report, 2026-12-18. Manuscripts were read only. No build,
commit, push, action substitution, or continuum claim is made here.

## 1. Exact manuscript dictionary

Sources read: `paper_v2_work/prd_submission/en/06_gauge.tex`, subsection
“The induced gauge measure” (starting at line 584), and
`03b_canonical_model.tex`, Definitions `def:canonical-fields` and
`def:canonical-action`, and paragraph “Gauge kinetic terms”.

| Proof datum | Manuscript datum | Scope |
|---|---|---|
| eta > 0 | m^2 > 0 | Gaussian matter mass in 06_gauge; not the coframe m_e^2 |
| t_xy = t_yx >= 0 | kappa_uv = kappa_vu >= 0 | Reciprocal scalar conductances |
| d_x = sum_y t_xy | D_v | Degree of the graph on which that finite operator is defined |
| r | N | Dimension of the unitary matter representation |
| U_yx = U_xy^* | U_vu = U_uv^dagger | Hermitian positive magnetic Laplacian |
| b | n_s | Number of complex Gaussian boson species; a nonnegative real b also defines the link model mathematically |
| b Gamma | n_s(log det M[U] - log det M[1]) | Link-dependent part of det M[U]^(-n_s) |
| Compact-link reference | Normalized product Haar in canonical action | Correct for independent canonical gauge coordinates; not automatically the push-forward law of composite source links |

The quadratic form is eta sum_x ||phi_x||^2 + sum_{xy} t_xy
||phi_x-U_xy phi_y||^2. Its positive Gaussian integral is proportional
to det M[U]^(-1), not det M[U]. Rooted walks of length n have coefficient
(1/n) product_(xy in w) t_xy/(eta+d_x). The manuscript's symbol
P=A^(-1) is diagonal; the previous reports' P=A^(-1)T is the scalar
transition matrix. These are different notational conventions, not
different operators.

The canonical action explicitly contains independent bare Wilson terms
beta_1 sum_p(1-Re F_p^1) and beta_r sum_p(1-Re Tr F_p^r/r), r=2,3.
Its gauge-kinetic paragraph explicitly says that integrating Gaussian
matter of the displayed operator ADDS n_s Gamma. Therefore the preceding
determinant-only theorem is a sector theorem. Adding those already
declared Wilson terms is justified by Section 2 below; replacing the
whole canonical action by the determinant is not justified.

The canonical Higgs field has a coercive quartic potential and a
covariant edge kinetic term. Its integral is not the Gaussian determinant
above. The coframe is a separate massive Gaussian field in the displayed
bosonic action, with mass m_e^2; the clock is globally pinned and coupled
to finite marks. Their finite integrability does not identify either
field with the charged Gaussian matter of 06_gauge. The finite chiral
matrix depends on e,u,V,H; the manuscript explicitly does NOT assume
positivity or nonvanishing of its determinant. Its normalized functional
requires Z != 0. None of those full-matter claims is supplied here.

The canonical graph is a periodic hypercubic lattice, while the
256-site D4 certification graph is explicitly a separate representative.
The induced theorem itself is a finite simple reciprocal-graph statement.
Its use on an infinite Poisson-Delaunay realization is a samplewise
extension conditional on the specified graph/conductances, not an
identification of the canonical lattice with a Poisson-source law.

No m^2(a) is prescribed by this induced-measure subsection. Fixed eta
and eta=a^2 m_phys^2 are distinct regimes; the second remains a scenario,
not a manuscript premise. Multiple blocks may have different masses,
conductances and multiplicities. Their finite sum is permitted without
assuming universal hopping or choosing cancellations.

## 2. Extension by declared local Wilson interactions

Let Omega=K^E with K compact metrizable, represented unitarily, on a
countable locally finite graph. Include finitely many positive-mass
Gaussian species j, with their own reciprocal conductances, masses
eta_j>0, dimensions r_j and multiplicities b_j>=0. Assume their link
matrices are continuous functions of the corresponding compact link
coordinate (a fixed continuous unitary representation suffices).

Add continuous real finite-support potentials Psi_c such that, for each
finite edge set F,

    J_F = sum_(c: supp Psi_c intersects F) ||Psi_c||_infinity < infinity.

Then the total local Hamiltonian is a uniformly convergent continuous
series and has a continuous consistent Gibbs specification. Indeed its
loop part has norm sum at most

    sum_j (4 b_j r_j/eta_j) sum_(e in F) t_e^(j),

by CLOSED_WALK_INFINITE_VOLUME_GIBBS_PROOF.md. The added part contributes
at most J_F. Its exponential has a strictly positive finite normalizer
on compact Haar coordinates. For F subset B, H_B-H_F is independent
of coordinates in F, proving consistency. Compactness of Omega and
continuity of the kernels then give a Gibbs subsequential limit exactly
as in that report. No small-coupling hypothesis is needed for existence.

In particular Psi_p=beta_p(1-Re Tr rho(U_p)/r) has norm at most
2|beta_p|. On the canonical lattice every edge lies in finitely many
plaquettes; on any locally finite graph every edge lies in finitely
many cycles of a fixed bounded length. Thus finite Wilson couplings
satisfy the condition, even when degrees or coefficients have no global
uniform bound. A cell complex with infinitely many faces through one
edge instead needs the displayed summability condition explicitly.

This proves fixed-mass existence for Gaussian induced action PLUS the
declared local Wilson terms. It does not prove reflection positivity,
uniqueness, confinement, a mass gap, or the full unbounded-field DLR law.

## 3. Free-degree and full-degree boundaries: exact local equivalence

The finite matrices are generally different. Nevertheless their local
conditional probabilities have the same limit at every fixed eta>0.
This holds on any countable locally finite weighted graph, without a
maximum-degree bound or a nonexplosion assumption.

Let Lambda_n increase to V. Define, on Lambda_n,

    M_n^q(U) = eta I + L_(Lambda_n),U + diag(q_n),

where L_(Lambda_n),U uses only internal edges and their internal degree,
q_n(x)>=0 is scalar, and q_n(x)=0 whenever all neighbors of x belong
to Lambda_n. Free boundary is q_n=0. Full-degree Dirichlet boundary is
q_n(x)=sum_(y outside Lambda_n)t_xy. Both matrices are >=eta I.
The theorem also permits any other finite nonnegative boundary grounding
supported on this inner boundary, with no uniform bound on its size.

**Claim.** For every fixed finite vertex set S,

    sup_(U,q_n) max_(x,y in S)
    || (M_n^q(U)^(-1))_xy - (M_n^D(U)^(-1))_xy || -> 0.       (1)

Here the supremum is over ALL unitary edge backgrounds and the stated
groundings. Thus it also applies to any compact subgroup.

**Proof.** Every inverse column, extended by zero off Lambda_n, has
l2(V;C^r) norm <=1/eta. Suppose (1) fails. Extract a subsequence with
a fixed offending pair and column component. Compactness of the
countable product of U(r)'s gives coordinatewise convergence of its
backgrounds to U*. Extract weak l2 subsequences of both inverse
columns; denote their limits f and g. For any fixed vertex x, local
finiteness ensures its entire star is inside Lambda_n eventually.
The boundary grounding there is then zero. Passing to the finite row
equation gives, pointwise,

    (eta+d_x) f_x - sum_y t_xy U*_xy f_y = delta_xy v,

and the same equation for g, with the fixed unit component v. Weak l2
convergence gives coordinate convergence in these finite-dimensional
fibres, so this passage requires no infinite-sum interchange.

An l2 solution of the homogeneous equation is zero. Otherwise the
positive supremum of ||h_x|| is attained at some vertex x: an l2
sequence has only finitely many terms above any positive threshold.
At that maximum the homogeneous row equation and unitarity give

    (eta+d_x)||h_x|| <= sum_y t_xy ||h_y|| <= d_x||h_x||,

contradicting eta>0. Hence f=g, contradicting the nonzero limiting
coordinate difference. This proves (1), including its uniformity.
The same argument shows unique local resolvent limits, agreeing with
the Dirichlet limit; no assertion about stochastic completeness was used.

### From inverse entries to determinant conditional probabilities

Fix a finite edge set F and take n large enough to contain its endpoints.
For a single link variation U_e(s)=exp(i s H)U_e, 0<=s<=1,
choose a Hermitian logarithm with ||H||<=pi to connect ANY two unitary
link values. The interpolation may leave K, but stays in U(r), where
all the positivity estimates and (1) hold. There are two differentiated
off-diagonal blocks, each of norm <=pi t_e. Therefore

    |d/ds [log det M_n^q - log det M_n^D]|
      <= 2 r pi t_e max_(x,y endpoints of e)
                     ||(R_n^q-R_n^D)_xy||.                 (2)

Update the finitely many links of F successively and integrate (2).
Uniformly over the exterior and over both interior configurations,

    osc_(U_F) [log det M_n^q - log det M_n^D] -> 0.         (3)

Link-independent reference determinants cancel in this oscillation.
For multiple species add (3), multiplied by b_j. Local Wilson terms
are identical in the comparison and cancel; if finite volumes omit
Wilson loops meeting the exterior, their local remainder tends to zero
by J_F summability (eventually exactly zero for finitely many incident
plaquettes).

If two normalized densities have a difference of negative-log weights
with oscillation <=epsilon, their density ratio lies in
[exp(-epsilon),exp(epsilon)], and their total-variation distance is
at most exp(epsilon)-1. Applying this to (3) shows uniform local-kernel
equivalence. Dirichlet local kernels already converge uniformly to the
full-degree infinite-loop specification by absolute local summability.
Therefore FREE-DEGREE determinant measures have subsequential Gibbs
limits for precisely that SAME infinite-volume interaction, also with
the Wilson terms from Section 2. The conditional identities pass to
weak limits by uniform kernel convergence and continuity.

This fills the boundary-convention gap explicitly left open in
CLOSED_WALK_INFINITE_VOLUME_GIBBS_PROOF.md. It asserts neither equality
of the finite determinants nor equality of the selected infinite-volume
states: different boundary sequences may still select different Gibbs
phases. Arbitrary exterior link conditions are also not identified as
one unique thermodynamic state.

## 4. Remaining scope and verification status

The proofs above are analytic and not Lean-formalized. The boundary
argument is qualitative: it supplies no volume rate and no uniformity
as eta decreases to zero. At eta=0 both the inverse bound and the
maximum-principle contradiction used here fail. No continuum mass
scaling, cutoff-uniform locality or homogenization follows.

The only full-action extension closed here is the compact gauge law
with positive Gaussian determinants and locally summable Wilson terms.
The actual quartic Higgs marginal, chiral determinant positivity,
nonvanishing Z, unbounded coframe/Higgs/clock thermodynamic laws,
source push-forward identification, annealed random-geometry law,
reflection positivity and interacting continuum limit remain separate.
No additional matter species or Wilson coupling has been introduced
as a claimed source-derived parameter.
