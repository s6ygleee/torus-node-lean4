# Completion of the tractable fixed-mass tasks

Private research synthesis, updated 2026-12-19. These are scoped analytic
proofs, not a claim that the complete physical theory or its continuum
limit is proved. No manuscript, public repository, release or Lean
project source was changed. No build, commit or push was performed.

## Completed and reviewed

| Task | Exact completed scope | Evidence |
|---|---|---|
| Independent proof review | Loop marking, resolvent summability, DLR condition, finite determinant limits, intrinsic locality; minor wording corrections incorporated | GIBBS_INDEPENDENT_REVIEW.md |
| Actual action correspondence | Positive Gaussian matter determinant uses eta=m^2, r=N, b=n_s; notation and sign checked against manuscript | ACTION_BOUNDARY_BRIDGE_COMPLETION.md, Section 1 |
| Existing Wilson terms | Gibbs existence extends to the already declared locally summable compact Wilson interactions and finitely many positive Gaussian species | ACTION_BOUNDARY_BRIDGE_COMPLETION.md, Section 2 |
| Boundary-convention connection | Free-degree and full-degree Dirichlet finite determinants yield the same limiting local specification at fixed eta>0 | ACTION_BOUNDARY_BRIDGE_COMPLETION.md, Section 3; independent review addendum |
| Measurable state selection | Explicit Borel, environment-dependent subsequence selects a fixed-mass Gibbs kernel | POISSON_GIBBS_AVERAGE_COMPLETION.md, Sections 2-5 |
| O1 configuration average | Selected kernel can be averaged over the unchanged Poisson node law, with no partition-function tilt | POISSON_GIBBS_AVERAGE_COMPLETION.md, Section 6 |
| Locality after Poisson averaging | Separated-region action responses converge in every finite moment in the fixed-dimensionless-mass, bounded-conductance simple periodic Delaunay sector | DELAUNAY_LOCALITY_POISSON_MOMENTS.md |
| Independent locality audit | Periodic-loop edge marking, DLR passage and intrinsic resolvent bounds checked; wording corrections incorporated | GIBBS_INDEPENDENT_REVIEW.md |
| Finite gauge Ward hierarchy | Exact determinant gauge invariance, all-order finite-dimensional Ward identity, and longitudinal Hessian zero mode derived for the induced bosonic sector plus gauge-invariant Wilson terms | FINITE_SOURCE_GAUGE_WARD_IDENTITIES.md |
| Infinite-volume gauge symmetry | Every fixed-mass DLR state is invariant under every finite-support vertex gauge transformation; local expectation Ward identities follow without choosing a symmetric boundary state | INFINITE_VOLUME_LOCAL_GAUGE_INVARIANCE.md |
| Higgs and coframe thermodynamic existence | Existing positive quartic gives a translation-averaged uniform Higgs fourth-moment bound; the already declared massive Gaussian coframe has uniform covariance and fourth-moment bounds. Together with compact links, they give fixed-coupling bosonic gauge-Higgs-coframe subsequential DLR states on periodic regular lattices with independent links | HIGGS_FIXED_COUPLING_GIBBS_EXISTENCE.md |
| Higgs local gauge Ward identity | Every DLR state in that bosonic gauge-Higgs sector is invariant under finite-support gauge transformations; charged Higgs one-point functions vanish when the representation has no invariant vector | HIGGS_ELITZUR_WARD_IDENTITY.md |
| Bare Wilson smooth-field limit | Taylor expansion and Riemann sums give the continuum F^2 terms and exact normalization of the already declared bare U(1), SU(2), SU(3) plaquette actions | BARE_WILSON_CLASSICAL_CONTINUUM_LIMIT.md |
| Bare U(1) tree-level pole | Fourier diagonalization of the declared quadratic Wilson Hessian gives the exact transverse 1/hat(p)^2 pole and longitudinal gauge zero mode | BARE_WILSON_TREE_LEVEL_PHOTON_POLE.md |
| Induced determinant at quadratic order | On regular Z^4 at fixed positive matter mass, exponential resolvent locality plus Ward transversality forces the induced polarization to vanish at p=0; its positive Hessian cannot lift the bare massless quadratic pole | MASSIVE_DETERMINANT_NO_PHOTON_MASS_QUADRATIC.md |
| Induced Maxwell coefficient | The regular-lattice closed-walk Hessian is a positive sum of flux squares; elementary plaquettes give the explicit transverse lower bound `q^2[8/(m^2+8)]^4/2048`; the heavy-mass expansion starts with this exact length-four term and has a nonnegative `O(z^6)` remainder | MASSIVE_DETERMINANT_MAXWELL_COEFFICIENT_LOWER_BOUND.md |
| Scalar finite-component scaling obstruction | In the unweighted all-components Poisson Gilbert submodel with fixed physical mass, isolated flux-carrying triangles have positive density, giving almost-sure `a^(-2)` action divergence with an exact positive Campbell-Mecke coefficient. After deterministic mean subtraction, the isolated-sector action converges to a nondegenerate Gaussian: the variance is a finite covariance sum and is strictly positive by a block-variance bound. A nonnegative bare Wilson term cannot cancel the divergence; other components still need separate renormalization analysis | CLOSED_WALK_FINITE_COMPONENT_SCALING.md |
| Physical light-mass scaling | The regular-lattice determinant's exact quadratic polarization has `c_ind(m,q)=(q^2/(48 pi^2))log(m^(-2))+O(1)` as the lattice mass tends to zero; for finitely many charged scalar species this gives a precise quadratic matching obstruction under nonnegative bare Wilson coefficient | MASSLESS_SCALING_DETERMINANT_LOG_DIVERGENCE.md |
| Non-Abelian quadratic gauge term | On the regular lattice, a massive complex multiplet in a finite-dimensional unitary representation induces a positive transverse Yang--Mills stiffness, bounded below by `g^2 T(R)[8/(m^2+8)]^4/2048`, with no quadratic mass term; its light-mass coefficient grows as `g^2 T(R)/(48 pi^2) log(m^(-2))+O(1)` | MASSIVE_NONABELIAN_DETERMINANT_YM_COEFFICIENT.md |
| Higgs smooth-field matching | The declared covariant hopping and quartic terms have a finite classical continuum action under H_x=a phi(x), v_H^2(a)=a^2v^2; fixed v_H^2 otherwise leaves a field-dependent a^-2 mass term | HIGGS_CLASSICAL_CONTINUUM_SCALING.md |
| Poisson-sample Higgs moments | Samplewise quartic integration-by-parts bound yields a uniform O1 Palm fourth-moment bound and tightness of the Higgs-marked Poisson point process, without graph degree bounds | POISSON_HIGGS_PALM_MOMENT_BOUND.md |
| Pinned clock finite law | The finite root-clock target is orientation-symmetric; Gaussian marks yield an exact torus massless-GFF limit; a bounded exact-gradient example disproves deterministic mean bounds from cycle damping alone; and a uniform periodic drift is proved to be purely cyclic, not a scalar-clock gradient. Deriving the source's asymmetric law and probabilistic long-wave suppression remains open | PINNED_CLOCK_EXACT_GAUSSIAN_DECOMPOSITION.md |
| Lifted source clock | A plaquette-closed periodic drift is proved exact on the universal cover, with deck period `bL`; this resolves the kinematic exactness obstruction only after choosing the cover, not its physical status or probabilistic continuum limit | UNWRAPPED_CLOCK_COVERING_CONSTRUCTION.md |
| Twisted Gaussian clock | The affine-periodic finite law is exactly normalized and has a four-dimensional massless-GFF local limit; positive mean drift still permits negative edge increments, and neither `beta=1` nor the drift fixes a physical speed without a source parameter map and unit calibration | TWISTED_CLOCK_GAUSSIAN_MEASURE.md |
| Infinite-volume clock monotonicity test | In the prescribed affine massless-Gaussian limit, backward first-axis increments have spatial density `Phi(-2 b sqrt(kappa))>0` in growing boxes in mean square; strict monotonicity fails with probability tending to one for this completion | TWISTED_CLOCK_BACKWARD_INCREMENT_DENSITY.md |
| Coframe scale ambiguity | Any full-rank local equivariant coframe law generates an uncountable family of distinct source-induced laws by positive constant rescaling; Gram positivity and Lorentz signature do not select an absolute scale | COFRAME_SCALE_NONIDENTIFIABILITY.md |
| Poisson coframe candidate | The four nearest-neighbour displacement vectors define an orthogonally equivariant full-rank frame almost surely with exact Gamma moments and stabilization tail, but `P(s_min(E)<t) >= c*t^4` at small `t`; inverse moments of order at least 4 (or Gram-eigenvalue inverse moments of order at least 2) diverge. For every fixed Rips radius, isolated vertices occur at positive spatial density almost surely by an independent-box construction. Thus no everywhere full-rank equivariant frame can use only incident edge vectors and scalar marks under the unchanged Poisson law | POISSON_NEAREST_NEIGHBOUR_COFRAME_CANDIDATE.md |
| Directional Poisson shape coframe | For the normalized shape tensor of `k>=4` nearest directions, the minimum-eigenvalue tail is comparable to `t^((k-3)/2)`; inverse moment order `q` is finite exactly when `q<(k-3)/2`. Also `E||Q_k-I||_F^2=12/k`, giving a `12/(k*delta^2)` one-point relative-ellipticity bound and almost-sure isotropisation as `k` grows. At `k=8`, inverse Gram moment `q=9/4` is finite and the one-point probability that all defining neighbors lie within Rips radius 3/2 is about `0.99997678`; dependent good-box percolation, Lorentzian sign, and `D4/S4` identification remain open | POISSON_DIRECTIONAL_SHAPE_COFRAME.md |
| Degenerate-elliptic continuum application | For the auxiliary Euclidean coefficient `Q_8(x)`, the exact moment threshold gives `E[mu^20]<infinity`, `E[lambda^(-9/4)]<infinity`, and `1/20+4/9=89/180<1/2=2/4`. Bella–Fehrman–Otto hypotheses therefore hold; their corrector, uniformly elliptic effective tensor, first-order Liouville, and qualitative large-scale regularity conclusions apply. Rotational covariance forces `a_hom=c_hom I_4`, with `1/K<=c_hom<=1` for the finite moment constant `K`. Within this theorem's moment criterion, `k=8` is the minimal neighbor count; this is not a physical selection principle. The physical Rips, gauge, and gravity model remain outside this result | POISSON_SHAPE_DEGENERATE_ELLIPTIC_APPLICATION.md |
| Macroscopic Poisson shape order | Stabilization-tail truncation gives an integrable covariance envelope for the directional shape field; its volume average converges in mean square to `I_4`, so this geometry-only candidate has no coherent macroscopic preferred axis | POISSON_SHAPE_NO_LONG_RANGE_ORDER.md |

The isolated-triangle variance calculation now includes its exact Mecke
covariance integral, an explicit positive block lower bound, and a dilute
expansion whose leading integral reduces to one radial constant. This
constant is numerically `J_0 ~= 0.04463573849110` by two independent
quadrature schemes. The values and tool error estimates are diagnostics,
not an interval certificate. This remains a statement about one
component-selected scalar submodel; it does not settle the induced action's
full continuum limit.

The first two review reports were produced separately. The boundary
supplement received an additional independent analytic review. The
coordinator read the measurable-selection construction and checked its
common compact state space, Borel finite kernels, nested infinite-hit
subsequence rule, and pointwise DLR limit. No kernel-level certification
or external human approval is represented by these checks.

## Important qualifications

The canonical action has bare Wilson terms; integrating Gaussian matter
ADDS the closed-walk term. It is incorrect to replace the entire canonical
action by that determinant. The canonical lattice, D4 certification graph,
and Poisson-Delaunay graph are distinct constructions. The finite-graph
theorem extends to the latter without identifying their source laws.

Boundary equivalence here means the same specification, not a unique
Gibbs phase or identical boundary-selected states. The average uses a
measurable state selection; it is not proved translation/rotation covariant,
and the selected finite-volume subsequence depends on the environment.

The Poisson response-moment estimate concerns derivatives of the ACTION.
It does not identify derivatives of the normalized free energy with
those action derivatives: covariance terms also occur there.

## Still open, not promoted by these completions

1. The mass-scaling law and quantitative conductance assumptions of the
   actual source, and source push-forward identification of the link law.
2. Symmetry-preserving state selection, uniqueness where desired, and
   deterministic-volume convergence or limit interchange.
3. Full quartic Higgs, fermionic/sign, coframe and clock thermodynamic laws.
4. Locality uniform in a light-mass scaling eta=a^2 m_phys^2; the favorable
   fixed-eta result is not substituted for this regime.
5. OP-K homogenization and identification of local coefficients and
   vertices of the actual induced action.
6. Renormalization, continuum tightness, Wilson universality, OS conditions
   and the unresolved physical mass-gap/gravitation claims.

Earlier documents saying measurable selection or free/full-degree
specification equivalence is open are superseded only within the exact
fixed-mass compact-bosonic scope above. Their broader continuum and
physical-symmetry caveats remain in force.
