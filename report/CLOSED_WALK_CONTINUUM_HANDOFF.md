# Closed-walk continuum work: continuation record

Latest consolidated result: FIXED_MASS_COMPLETION_STATUS.md. It records
the independent review, the existing-Wilson extension, free/full-degree
boundary-specification equivalence, measurable Gibbs selection, O1
Poisson averaging, and response-moment convergence. Some earlier open
items below are resolved only in that document's fixed-mass scope;
no complete continuum claim is implied.

Private research record, 2026-12-18. No manuscript or public release
was changed. No commit, push, or additional Lean build was performed.

## Latest completed step: fixed-mass Gibbs existence

### Further progress: intrinsic and physical locality

- CLOSED_WALK_INTRINSIC_LOCALITY_PROOF.md matches the bosonic operator
  in manuscript 06_gauge.tex to eta=m^2, r=N, b=n_s. It derives a
  background-uniform resolvent bound with rate
  alpha=arcosh(1+eta/2), and a two-edge mixed-action derivative bound.
- check_intrinsic_locality.py: PASS, 18 rational matrix cases and
  108 disjoint-edge mixed derivatives. Adjacent JSON stores results.
- DELAUNAY_FIXED_MASS_PHYSICAL_LOCALITY.md derives high-probability
  maximum edge/degree bounds directly from Poisson empty-ball and
  count bounds. For eta>=eta_0>0 and t_e<=T, the summed mixed action
  response of regions at fixed physical separation tends to zero
  in probability. This is physical quasi-locality for the stated
  sector, not OP-K homogenization or a continuum field theory.
- The manuscript's induced-action subsection does not fix eta(a).
  eta=a^2 m_phys^2 in earlier notes is a studied scenario. The
  favorable fixed-eta and bounded-conductance scope is not adopted
  as a new model choice, and not assumed for the full source.

CLOSED_WALK_INFINITE_VOLUME_GIBBS_PROOF.md removes the maximum-degree
restriction for local loop summability. Cyclic edge marking and the
positive-mass resolvent give, for each finite set F of edges,

    sum_(w hits F) ||Phi_w|| <= (4r/eta) sum_(e in F)t_e.

For a countable locally finite weighted graph, compact unitary links,
product Haar reference measure and fixed eta>0, this proves continuous
local specifications and existence of an infinite-volume Gibbs state.
Dirichlet finite-domain determinant measures have Gibbs subsequential
limits for the same loop interaction. This applies samplewise to
Delaunay realizations and does not require Poisson degree tails.

The new check_local_loop_resolvent.py passed 18 rational matrix cases,
each checking 12 walk lengths, with and without boundary grounding.
Its JSON is adjacent. These checks verify finite identities; the
infinite-volume proof is analytic and has not been independently
formalized. Uniqueness, reflection positivity, annealed measurable
selection and the simultaneous continuum limit are not established.
The 1/eta bound is not uniform when eta=a^2 m_phys^2 tends to zero.

## Completed derivations

- INDUCED_ACTION_HESSIAN_TAIL_PROOF.md: finite Hessian expansion,
  triangle lower bound, explicit tail, and separated-edge bound.
- POISSON_CLOSED_WALK_LOCAL_TAIL_PROOF.md: fixed positive mass and
  fixed-radius Poisson graph; local nonlinear thermodynamic limit
  with every fixed derivative order, in the stated Palm norms.
- CLOSED_WALK_MASSLESS_SCHUR_PROOF.md: exact local Schur formula;
  conditional transient-network massless limit; capacity moments
  needed for averaging; isolated-triangle fixed-flux obstruction.
- CLOSED_WALK_FINITE_COMPONENT_SCALING.md: in the specified scalar
  all-components Rips model, an a^-2 lower bound on the unrenormalized
  mean action difference at a nonzero constant-curvature background.
- CLOSED_WALK_GIBBS_TRUNCATION_PROOF.md: arbitrary finite weighted
  graph and compact unitary links; uniform nonlinear action cutoff
  error, partition-function bounds and total-variation control of
  the normalized measures. This is an actual finite-measure result,
  not just a Hessian comparison.

## Executed exact-arithmetic checks

- check_closed_walk_triangle.py: PASS, lengths 1-12; Hessian 1/8
  and fourth derivative -11/64.
- check_massless_schur.py: PASS at four rational masses.
- check_triangle_scaling.py: PASS at 27 rational parameter triples.
- Adjacent JSON files contain the outputs. Infinite-volume analytic
  arguments and the new Gibbs bound are not Lean/kernel verified.

## Critical scope correction from run 1810C

1810C_2026-12-18_wilson_WRGw_G5/RESULT.md explicitly treats the
Poisson-Delaunay complex under per-configuration normalization O1.
It distinguishes uniform Wilson triangles from the induced closed-walk
action; the latter needs the additional operator comparison OP-K.

The isolated finite-component obstruction above concerns the Rips
comparison model and MUST NOT be attributed to that Delaunay model.
The fixed-radius Poisson survival estimate also needs a new argument
for Delaunay edges. The finite-graph Hessian and Gibbs-truncation
identities are applicable to both, subject to their stated data.

## Remaining mathematical step

The cutoff bound controls finite-measure approximation, but its
sufficient cutoff grows too fast to establish physical locality in
the continuum scaling. To advance OP-K for the actual Delaunay
induced action, derive loop estimates using geometry and gauge
invariance, with constants uniform in the chosen mass/spacing
scaling; then prove homogenization and convergence of the relevant
vertices for that operator. Uniform Wilson results cannot simply
be substituted. The determinant multiplicities and any cancellations
must be taken from the actual action, not chosen to erase a divergence.

No full interacting continuum limit, Wilson photon theorem,
gravitational Ward theorem, or Yang-Mills mass gap is claimed here.
