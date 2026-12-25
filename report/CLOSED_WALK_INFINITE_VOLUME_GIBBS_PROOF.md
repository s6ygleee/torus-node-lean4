# Fixed-mass infinite-volume Gibbs existence without a degree bound

## Statement and scope

Let G=(V,E) be a countable locally finite graph, with finite symmetric
nonnegative conductances t_xy and d_x=sum_y t_xy<infinity at every vertex.
Fix eta>0, an integer r>=1, a compact metrizable matrix group K<=U(r),
and b>=0. One oriented variable U_e in K is assigned to each unoriented
edge, with reversal U_yx=U_xy^*. The reference measure is product Haar.

Put A_x=eta+d_x and P_xy=t_xy/A_x. Define a rooted-loop interaction by

 Phi_w(U)=p(w)[r-Re tr U_w]/|w|,
 p(w)=product_(xy in w) P_xy.

Then the interaction is uniformly summable around every finite edge set.
It defines continuous, consistent local conditional probabilities.
At least one infinite-volume Gibbs measure for this SAME loop interaction
exists. No maximum-degree bound, percolation assumption, transience,
high-temperature assumption, or uniqueness assertion is used.

This theorem is at fixed positive eta. It is a Gibbs/DLR existence result,
not a construction of the continuum theory or a unique thermodynamic state.

## 1. A resolvent bound for all loops hitting a local set

Let Lambda be a finite vertex set. Keep the FULL degrees d_x in the
diagonal and retain only edges within Lambda in the off-diagonal:

 M_Lambda=diag(eta+d_x)_(Lambda)-T_Lambda.

This is the Dirichlet restriction of the graph Laplacian plus eta.
Its quadratic form is at least eta ||z||_2^2. Consequently
R_Lambda=M_Lambda^(-1) is nonnegative entrywise and
0<=R_Lambda(v,u)<=1/eta. Entrywise nonnegativity follows from its convergent
Neumann series on the finite domain, since the row sums of P_Lambda
are strictly less than 1.
The upper bound follows from the operator norm bound ||R_Lambda||<=1/eta.
Here the Neumann series is an infinite convergent series of a finite
matrix, not a terminating polynomial.

Factoring M_Lambda=A_Lambda(I-P_Lambda) gives the exact identity

 sum_(k>=0)(P_Lambda^k)_(vu)=R_Lambda(v,u) A_u.        (1)

On increasing Lambda, each entry of the left side increases: its
walk weights use the fixed FULL degrees and no existing walk changes
weight. Therefore R_Lambda(v,u) increases to R(v,u)<=1/eta, and (1)
passes to the limit. This defines the minimal resolvent used here;
no assumption about nonexplosion of a continuous-time walk is needed.

Let F be finitely many unoriented edges and F^or their two orientations.
Unitarity gives ||Phi_w||_infinity<=2r p(w)/|w|. Bound the indicator
that a loop hits F by its number of traversals of F. Cyclic marking
of a traversal cancels the factor 1/|w| exactly, including repeated
vertices and edges. Thus

 sum_(w hits F) ||Phi_w||_infinity
 <=2r sum_((u,v) in F^or) P_uv sum_(k>=0)(P^k)_vu
 =2r sum_((u,v) in F^or) t_uv R(v,u)
 <=(4r/eta) sum_(e in F)t_e =: C_F.                 (2)

This replaces the previous volume factor and maximum-degree bound by
a local conductance sum. The actual loop interaction, not a replacement
Wilson action, occurs throughout.

For the part of length greater than N the same proof yields

 tau_F(N)=2r sum_(F^or) P_uv sum_(k>=N)(P^k)_vu ->0.  (3)

The convergence is for each fixed graph, F and eta. Each series in (3)
is the tail of a finite nonnegative sum established in (1)-(2).
It supplies no spacing-uniform rate as eta tends to zero.

## 2. Local specifications and their consistency

For fixed outside links xi, define

 H_F(U_F|xi)=sum_(w hits F) Phi_w(U_F xi),
 gamma_F(dU_F|xi)=Z_F(xi)^(-1) exp(-b H_F(U_F|xi)) dHaar_F.

By (2), 0<=H_F<=C_F uniformly, and
exp(-b C_F)<=Z_F<=1. Every loop depends on finitely many links.
The Weierstrass uniform convergence criterion therefore makes H_F
continuous on the compact product configuration space. The partition
function and the conditional expectation of every continuous function
are continuous as well, by bounded integration over finitely many links.

For F subset B, H_B-H_F consists precisely of the loops that hit B
and miss F; it is independent of U_F. Conditioning gamma_B on the
links outside F thus gives gamma_F. This proves consistency directly.
The same definition leaves outside links unchanged.

## 3. Existence of an infinite-volume measure

Exhaust E by finite sets B_j, fix an arbitrary exterior configuration
xi, and let nu_j be gamma_(B_j)(.|xi), extended by xi outside B_j.
The configuration space K^E is compact metrizable. Its probability
measures have weakly convergent subsequences: equivalently, extract
successive convergent finite-coordinate marginals and use their
consistency on this compact countable product. Write nu for a limit.

For fixed finite F and all sufficiently large j, consistency gives
nu_j gamma_F=nu_j. For a continuous test f, gamma_F f is continuous
by Section 2, so weak convergence gives

 int gamma_F f dnu = int f dnu.

Continuous functions determine Borel measures on the compact space;
thus nu gamma_F=nu. Together with the fact that gamma_F preserves
exterior links, this is the DLR conditional-probability identity.
It holds for every finite F, proving existence. No uniqueness or
boundary-condition independence is inferred from compactness.

## 4. Relation to finite determinant measures

On finite vertex domains Lambda use M_Lambda(U) with the same full
degrees (Dirichlet boundary convention). Its log determinant ratio
has exactly the loop expansion over loops contained in Lambda.
For a fixed F the norm sum of omitted loops hitting F tends to zero:
these form a decreasing remainder of the summable series (2).
Consequently its local specifications converge uniformly to gamma_F.
The normalized density-ratio estimate in
CLOSED_WALK_GIBBS_TRUNCATION_PROOF.md turns this action-oscillation
bound into uniform total-variation convergence of the local kernels.

Extend finite-domain determinant measures outside their domains by
fixed links and take a weak subsequential limit. Their exact finite
conditional identities, uniform convergence of these kernels, and
Section 3 imply the same DLR identity. This connects the existence
result to determinant measures, not just to abstract loop potentials.

Deleting boundary conductances from the diagonal is a different
finite-volume convention. The later ACTION_BOUNDARY_BRIDGE_COMPLETION.md,
Section 3, proves that its local conditional kernels converge to the
same specification at fixed eta>0. This does not identify a unique
infinite-volume Gibbs phase.

## 5. What is closed and what remains

For every locally finite realization, including a locally finite
Poisson-Delaunay realization, the specified positive-mass bosonic
closed-walk action now has an infinite-volume Gibbs subsequential limit.
For a random graph this is a samplewise result; a covariant measurable
selection and an annealed scaling limit are separate questions.

The result does NOT give uniqueness, decay of correlations, reflection
positivity, homogenization, or matching to Wilson continuum vertices.
If eta=a^2 m_phys^2, the bound C_F grows like a^-2 for fixed local
conductances. Therefore neither continuum tightness nor spatial
locality uniform in physical units follows. Non-bosonic determinant
signs or additional fields must be examined in the actual full action.

No term has been subtracted, no component discarded, and no new mass
or microscopic field introduced by this theorem.
