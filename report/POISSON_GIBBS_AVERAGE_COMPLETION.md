# Measurable fixed-mass Gibbs selection and the O1 Poisson average

Date: 2026-12-18. Analytic completion, in the positive bosonic closed-walk
sector of CLOSED_WALK_INFINITE_VOLUME_GIBBS_PROOF.md. This is not a
continuum-limit theorem or a construction for unspecified additional fields.

## 1. Precise conclusion and hypotheses

Fix eta > 0, b >= 0 and a compact metrizable matrix group K <= U(r).
Let (Omega, P) be a standard Borel probability space of environments.
Suppose the following data are Borel functions of the environment:

* a finite or countably infinite enumeration of distinct vertices;
* the undirected edge indicators, with a locally finite graph almost surely;
* finite, reciprocal, nonnegative conductances t_ij on these edges.

Zero conductances are permitted. Missing edges have conductance zero.
Consequently d_i = sum_j t_ij is finite almost surely. Restrict first to
the Borel full-measure set Omega_good on which these conditions hold.
The conditions of local finiteness and finite weighted degree can be
written using countable unions/intersections and are Borel.

There exists a Borel probability kernel omega -> mu_omega such that,
for every omega in Omega_good, mu_omega is an infinite-volume DLR state
for the exact rooted closed-walk interaction

    Phi_w = p(w) [r - Re tr U_w] / |w|,
    p(w) = product_(ij in w) t_ij / (eta + d_i).

Moreover mu_omega can be chosen as a subsequential limit of normalized
finite-vertex Dirichlet determinant measures using the FULL degrees d_i.
The subsequence is allowed to depend measurably on omega.

The probability law

    Q(domega, dU) = P(domega) mu_omega(dU)                    (1)

has node marginal exactly P. In particular P may be the specified Poisson
law: normalization is performed separately on each node configuration,
as required by O1. There is no factor Z(omega) reweighting the node law.

The deterministic existence, summability and continuity input is proved
in CLOSED_WALK_INFINITE_VOLUME_GIBBS_PROOF.md, Sections 1-4. The new
point here is a constructive measurable choice; no measurable-selection
theorem is imported or left as an unverified hypothesis.

## 2. A common compact state space

Let J be the countable set of unordered pairs of positive integers and
let X = K^J, with any compatible compact product metric. A coordinate
{i,j}, i < j, represents U_ij; the reverse link is U_ij^*. For a finite
vertex set, pad the unused labels by dummy vertices with no incident edges.
For each environment put

    X_omega = {U in X : U_ij = identity on every missing edge}.

This is closed in X, and {(omega,U): U in X_omega} is Borel. The dummy
coordinates are only an encoding; they add no physical variables or
action. Finite-edge specifications act on actual edges and leave all
other coordinates unchanged. On X_omega they are exactly the original
specifications. If needed they extend continuously to all of X by the
same formula, ignoring nonedge coordinates in the Hamiltonian.

For any finite F subset J, the local energy is a Borel function of
(omega,U): enumerate all finite rooted vertex words and sum the
nonnegative Borel contributions of those words that are closed walks
and traverse F. Repeated vertices/edges are counted with the original
rooted-walk multiplicity. On each fixed environment the estimate

    sum_(w hits F) ||Phi_w||_infinity
       <= (4r/eta) sum_(e in F intersect E_omega) t_e < infinity

makes this energy continuous in U. Its normalized finite-coordinate
Haar integral is Borel in omega and continuous in U, with positive
denominator. For environments having different patterns of actual
edges in F, split into the finitely many Borel edge-pattern events;
on each event the Haar integration is over a fixed finite product.
Thus gamma_F^omega is a Borel kernel and gamma_F^omega f is continuous
in U for continuous f. These observations require no continuity of the
graph or of its conductances as the environment varies.

## 3. Borel finite determinant kernels

Take Lambda_n = the first n actual vertex labels (all available labels
if fewer exist). On its internal actual edges use product Haar measure,
and fix every other coordinate to the identity. Define the finite block
matrix

    M_n(U)_ii = (eta + d_i) I_r,
    M_n(U)_ij = -t_ij U_ij  (i != j, both in Lambda_n).

Full degrees include edges leaving Lambda_n. The quadratic-form bound
M_n(U) >= eta I holds for every U, by the edge square identity and
nonnegative boundary diagonal terms. Therefore det M_n(U) > 0.
For an empty domain use determinant one. Define nu_n^omega by the
normalized density

    [det M_n(U) / det M_n(identity)]^(-b).             (2)

The ratio has logarithm equal to the finite-domain sum of Phi_w,
so (2) uses precisely the chosen interaction and sign. Each entry of
M_n is Borel, including d_i as a countable sum. Finite-dimensional
Haar integration, after the edge-pattern split above, proves that
omega -> nu_n^omega is Borel as a map into Y = Prob(X) with the weak
topology. For example evaluate against a countable uniformly dense
subset of C(X); these integrals generate the Borel sigma algebra of Y.
No uniform-in-omega lower bound on the normalizing denominator is needed.

The space Y is compact metrizable: probabilities on a compact metric
space are sequentially weakly compact. One elementary proof extracts
convergence on a countable dense set of continuous functions, extends
the positive normalized limiting functional by uniform approximation,
and represents it by its unique Borel probability measure.

## 4. Explicit Borel subsequence rule

Here is a general construction for ANY Borel sequence y_n: Omega -> Y
with Y compact metric. Choose a fixed countable dense set (c_j) in Y.
Start with A_0(omega) = the positive integers and n_0 = 0. Recursively
choose j_k(omega) to be the least j such that

    A_(k-1)(omega) intersect {n: dist(y_n(omega),c_j) < 2^(-k)}

is infinite, and call this intersection A_k(omega). Such j exists:
compactness gives a finite subcover by these balls, and an infinite
set of indices cannot be a union of finitely many finite sets. Let
n_k(omega) be the least member of A_k(omega) exceeding n_(k-1)(omega).

All these choices are Borel. Inductively, membership of each fixed
integer in A_k is Borel; infinitude means

    for every M there exists n >= M with the stated membership,

a countable intersection of countable unions of Borel events. Taking
the least successful integer preserves measurability. The same argument
handles n_k by splitting over the possible values of n_(k-1).

For l,m >= k, both n_l and n_m belong to A_k, hence

    dist(y_(n_l), y_(n_m)) < 2^(1-k).

Completeness gives a limit y(omega), and the pointwise limit of these
Borel maps into a metric space is Borel. Apply this rule to
y_n(omega) = nu_n^omega and define mu_omega = y(omega).
On the null complement of Omega_good set mu_omega = delta_identity;
this gives a Borel kernel on the entire environment space.

## 5. The selected limit satisfies the actual DLR equations

Fix omega in Omega_good and finite F subset J. All actual edges in F
are internal to Lambda_n for sufficiently large n. Denote by
gamma_(F,n)^omega their finite determinant conditional kernel. The
finite measure satisfies exactly

    nu_n^omega gamma_(F,n)^omega = nu_n^omega.

The only difference between this energy and the infinite-volume local
energy is the collection of loops hitting F and leaving Lambda_n.
Its uniform norm tends to zero: it is a decreasing remainder of the
summable loop series, and each individual finite walk is eventually
contained in Lambda_n. Normalizing the bounded densities then gives
uniform total-variation convergence gamma_(F,n)^omega -> gamma_F^omega.

For f in C(X), the finite conditional identity, that uniform kernel
convergence, and continuity of gamma_F^omega f imply along n_k(omega)

    integral f dmu_omega = integral gamma_F^omega f dmu_omega.

Continuous functions determine measures, so mu_omega gamma_F^omega
= mu_omega as Borel measures. Since gamma_F preserves exterior links,
this is the DLR conditional identity. There are only countably many
finite F, and the construction works for each F on every good sample.
The support remains in X_omega because it is closed and every nu_n^omega
has that support. Thus no unphysical dummy link survives in the limit.

## 6. Poisson environments and configuration averages

Use the space of simple locally finite counting measures on R^4 with
its usual counting-map sigma algebra, a standard Borel space. Enumerate
half-open unit cubes by a fixed enumeration of Z^4; within each cube
list its finitely many points lexicographically, and concatenate the
nonempty finite lists. This gives a measurable enumeration on the
infinite-configuration set. A finite torus admits a finite enumeration
with padding. The enumeration is an auxiliary coordinate convention;
it is not translation covariant.

For the usual Poisson-Delaunay graph one works on its full-probability
general-position, locally finite event. Measurability of adjacency can
also be seen directly: enumerate candidate (d+1)-tuples, test affine
independence, compute their unique circumsphere, and require every
other enumerated point to be outside its open ball. These are Borel
conditions. Two vertices are adjacent when some such empty simplex
contains them. The statement is restricted to the ordinary nondegenerate
Delaunay triangulation, where this description agrees with adjacency.
More generally the theorem applies to any supplied Borel graph rule
satisfying the local finiteness assumption; no special geometry is used
in the selection proof. Conductance measurability is an explicit input,
satisfied in particular by unit conductances and Borel local geometric
rules with finite values on a locally finite graph.

For every bounded Borel observable h(omega,U), (1) defines its O1 average

    <h>_O1 = integral P(domega) integral mu_omega(dU) h(omega,U).

There is no requirement that E[C_F] or an environment partition function
be finite: each conditional measure is already a probability measure.
For bounded h whose section h(omega,.) is continuous for each good omega,
pointwise weak convergence and dominated convergence give

    integral P(domega) nu_(n_k(omega))^omega(h(omega,.))
       -> <h>_O1.                                      (3)

More generally an integrable environment envelope for |h| suffices.
For arbitrary bounded Borel h the average exists, but (3) is not asserted.
Every approximating joint law in (3) already has node marginal P, even
though its finite domain is chosen in an environment-dependent manner.

One also obtains the joint conditional identity: for bounded Borel h,

    integral h dQ = integral [gamma_F^omega h(omega,.)](U) dQ.

This conditions on the environment and exterior links; it is not a
claim that the field marginal alone has an environment-independent DLR
specification.

## 7. Eligible compact local terms

The same construction also retains any already specified additional
interaction Psi_A on finite link sets A, provided the family is countably
and measurably encoded, each Psi_A is real and continuous in its compact
link variables, and for every finite F and every good sample

    sum_(A intersects F) ||Psi_A||_infinity < infinity.

Add its local sum to the energy, and its finite-volume contained terms
to (2). The energies are now bounded above and below on each local
configuration space; their exponential densities still have positive
finite normalization. The omitted-interaction tails vanish by the same
summability argument, and every step in Sections 3-6 applies unchanged.
Finite real Wilson plaquette couplings on a complex with finitely many
plaquettes incident to each edge satisfy this condition. No uniform
bound over all edges or environments is needed for this existence result.
This is an extension criterion for terms already in the model, not an
instruction to introduce Wilson terms or replace the induced action.
It says nothing about noncompact matter integration or signed weights.

## 8. Closed scope and remaining questions

Closed: samplewise existence in the stated positive-mass loop sector,
a Borel choice arising from finite Dirichlet determinant measures,
and a normalized configuration average preserving the Poisson law O1.
This resolves the measurability obstacle to forming that average.

Not proved: translation/rotation-covariant state selection, invariance
of the joint law under those symmetries, uniqueness, boundary-condition
independence, or convergence along the full deterministic volume sequence.
In particular (3) uses a sample-dependent subsequence and is not a claim
about a common deterministic subsequence of finite-volume averages.
An origin-dependent enumeration does not by itself give an invariant
state, even when the underlying Poisson law is invariant.

Also not proved: a continuum/scaling limit, tightness in a physical
continuum field space, reflection positivity, correlation decay, Wilson
operator matching, or interchange of infinite volume and spacing limits.
The result is at each fixed eta > 0. It applies separately at any positive
eta = a^2 m_phys^2, but supplies no uniform estimate as a -> 0. It does
not extend the compact bosonic-link proof to signed fermion determinants
or other unexamined parts of a full O1 action. The physical-locality
estimate in DELAUNAY_FIXED_MASS_PHYSICAL_LOCALITY.md remains a separate
fixed-dimensionless-mass, bounded-conductance result.

No manuscript, action, mass, microscopic field, or node distribution is
changed by this construction. No simulation or Lean/build claim is made.
