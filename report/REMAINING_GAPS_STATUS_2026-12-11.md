# Remaining gap status

This status separates finite formal results from claims that require a source law,
a continuum limit, or a physical gauge measure. It is a research record for the
Lean development tree; it is not a claim that the full physical theory is proved.

## Finite statements that are close to closed

The following are established for the declared finite completion or comparison
operator, subject to the hypotheses stated with each result:

- the finite D4 move algebra and S4 ordered-history algebra;
- the explicit ten-dimensional covariance/Gram matrix and its nonsingularity;
- the corresponding zero-kernel (injectivity) theorem for the finite covariance;
- finite rank-ten coframe candidates and the signature count after supplying
  Js = diag(-1,1,1,1);
- finite gauge/matter charge algebra, selected anomaly traces, and the stated
  generation--colour identity under the even-cycle hypothesis;
- `WrappedStackCharge.vanishing_iff_generation_equals_colour`, which gives
  (g=3) when the declared colour multiplicity is three and the stated
  four-stack family assumptions hold;
- `WrappedStackCharge.five_family_charge`, which is an explicit nonzero-charge
  counterexample at (g=5) for the displayed parameter choice.  Neither
  theorem is a universal vacuum-selection theorem outside that family;
- finite reflection positivity for the selected comparison completion;
- finite ordered-product blocking and graph-path concatenation;
- periodic D4 Hodge and Rellich comparison estimates;
- exhaustive finite scans on the declared numerical grid.
- normalization and nonnegativity of the uniform (1/24) mass on the 24
  oriented (D_4) roots.
- normalization and nonnegativity of the uniform (1/49) mass on the declared
  49-element history--clock support.
- construction of the corresponding finite zero-action Gibbs measure, with
  each state having weight (1/49) and total mass one.
- preservation of probability under every measurable finite blocking of that
  measure, together with the exact composition law for two successive
  push-forwards.
- nonnegativity of the finite reflected quadratic form for the identity
  reflection and real observables.
- the corresponding finite reflection statement on any explicitly symmetric
  observable subspace for an arbitrary reflection map.
- the finite push-forward expectation identity and reflection-compatible
  quadratic-form identity for a blocking map.
- nonnegativity and exact total-mass preservation of the finite push-forward
  weights.

These results do not by themselves prove a law for the unrestricted Poisson
source or a continuum quantum field theory.

## Closed only inside a selected model

The following can be proved after choosing the corresponding completion or
additional input, but are not forced by the raw torus relation data:

- the beta=1 source weight and the A^{-2} dA area measure;
- the inverse-diffusion finite metric and the associated finite signed clock;
- positivity of c_R in the selected induced-field interpretation;
- the finite thermodynamic-arrow construction;
- the selected Wilson-like action and finite link-blocking laws;
- the finite hub/corridor interval comparison used for the S test.
- the exact hub/tube separation margins in
  `SComparisonGeometryMargins.geometry_margins`.
- the comparison open-bond lower bound above the external BJSS threshold in
  `SComparisonThreshold.comparison_open_lower_bound_above_bjss`.
- the finite six-step quadratic bad-density recursion in
  `GoodBoxRenormalizationArithmetic.renormalized_bad_density_below_threshold`.

The one-hub interval replay gives the certified upper endpoint
`0.018431004276852795` at 192-bit Arb precision. It does not certify the
corridor/tube event, adaptive-event independence, Rips inclusion, or full
source-graph supercriticality.

The missing step in each case is a derivation from the unrestricted microscopic
source, or a theorem showing that all admissible completions lie in the same
universality class.

The most recent comparison-bond review (update 1622C) closes the finite
hub-concatenation geometry and the implication from an infinite comparison
bond path to an infinite component of the stated unit-intensity Gilbert graph,
provided the cited Balister--Johnston--Savery--Scott threshold theorem is used.
This is a comparison-model result with an external percolation input; it is not
the missing good-box/isoperimetric estimate or the corrector and homogenisation
theorem for the physical Poisson--Rips walk.  Those continuum steps remain
conditional below.

## Conditional results

The following remain valid only under explicit analytic or physical premises:

- source-to-coframe and coframe-to-metric push-forward;
- recovery of a 3+1-dimensional continuum and a physical Lorentz axis;
- source-derived gauge links, holonomies, and uniqueness of the low-energy gauge
  group;
- independent derivation of chiral matter, Higgs representations and Yukawa
  ranks;
- Einstein--Hilbert form, dynamical spin-two propagation and a continuum sign
  for the Einstein coefficient;
- nonlinear gravitational Ward identities;
- a common RG measure producing gravity, gauge and matter sectors;
- the eight source-to-continuum hypotheses, including tightness, homogenisation,
  spectral convergence and pole/vertex convergence;
- physical reflection positivity and Osterwalder--Schrader reconstruction;
- Poisson--Rips condition (S) and transfer of finite comparison bounds to the
  physical source;
- transfer of finite Wilson/Villain, electroweak and current-sector estimates to
  the unregulated measures.

## Open physical problems

The following are not closed by the current finite certificates:

1. H1: masslessness of the photon for the integer Wilson measure;
2. H2: a cutoff-uniform nonperturbative electroweak gap;
3. H3: the four-dimensional SU(3) Yang--Mills mass gap and Wilson universality
   bridge;
4. H4: reflection positivity of the unrestricted Poisson-source measure;
5. uniqueness (or a complete classification) of the microscopic completion;
6. a nonlinear continuum diffeomorphism constraint algebra;
7. a unique physical continuum limit from one microscopic source law.

## Verification boundary

The Lean 4.36 tree has a successful local Lake build (7,957 jobs on
2026-12-11) and finite module checks.
The local axiom audit reported all 203 mapped declarations with no missing
records and no dependency outside the permitted set
`{propext, Classical.choice, Quot.sound}`.  This is a local audit of the
declared finite statements, not an independent-kernel proof of the physical
claims.
The framework-consistency checker also passes (7 challenge statements, 9
requirements, and the same permitted axiom set); this is a metadata and scope
check, not a proof of the open analytic statements.
An explicit `#print axioms` check of the newly added finite declarations
(`blocked_reflected_nonnegative`,
`constant_observation_pushforward_equal`, `geometry_margins`, and
`comparison_open_lower_bound_above_bjss`) reports only
`{propext, Classical.choice, Quot.sound}`.
The four arithmetic recursion declarations
(`renormalized_bad_density_below_threshold`,
`initial_bad_density_lt_one_tenth`, `iterate_renormalize_nonnegative`, and
`iterate_renormalize_bounded`) have the same permitted axiom set.
The positivity and monotonicity declarations
(`iterate_renormalize_positive` and
`iterate_renormalize_strictly_decreasing`) were checked separately and have
the same permitted axiom set.
The regenerated module inventory contains 124 Lean modules, including the
finite push-forward, reflection, source-completion, and finite blocked-
reflection modules added here.  In
particular,
`pushforward_reflected_nonnegative` proves that a finite push-forward of
nonnegative weights has a nonnegative reflected quadratic form whenever the
blocking map intertwines the two reflections and the observable is invariant
under the target reflection.  This is a finite algebraic bridge; it does not
establish reflection positivity for the unrestricted Poisson source.
The `geometry_margins` theorem checks the exact rational hub/tube margins used
by the comparison construction.  It proves only those arithmetic inequalities;
it does not prove the geometric event inclusion or the probability and
independence estimates.
The `comparison_open_lower_bound_above_bjss` theorem checks that the resulting
open-bond lower bound exceeds the cited external threshold.  It does not prove
the threshold theorem itself or transfer its conclusion to the physical
continuum model.
The six-step bad-density recursion is an exact arithmetic replay of the
recorded renormalisation inputs.  It is not a proof of the four-dimensional
renormalisation, LSS domination, Barlow isoperimetry, or the corrector QIP.
The accompanying finite lemmas now also prove that the recursion remains
nonnegative and bounded above by its initial rational density at every finite
step, is strictly decreasing, and has a positive value at every finite step;
the sixth iterate is below the recorded LSS threshold.  These are exact
arithmetic statements about the declared recursion, not the missing
probabilistic good-box or continuum estimates.
The concrete theorem `constant_observation_no_recovery` gives a two-state
finite witness that a constant raw observation cannot determine a retained
state label, and `constant_observation_distinct_dirac_measures` records the
corresponding distinct Dirac measures.  This formalises the non-identifiability
obstruction; `constant_observation_pushforward_equal` additionally shows that
two distinct finite source weights have the same push-forward under the
constant observation.  These results do not classify all microscopic
completions.
The generic theorem `pushWeight_point_of_fibre` strengthens this witness:
whenever an observation map has two distinct points in one fibre, their point
weights have the same push-forward mass on that fibre.  Thus injectivity (or an
extra selection law) is a necessary condition for source identification; it is
not supplied by the raw relation data alone.
The companion theorem `pointWeightAt_distinct` proves that the two point
weights are genuinely different source laws before push-forward.
The identity `pointWeight_pushWeight` gives the exact fibre indicator for one
point mass, and `pushWeight_point_of_fibre_all` upgrades the earlier one-fibre
statement to equality for every observable value.  The non-identifiability
counterexample is therefore a full equality of finite push-forward laws, not
only equality at one selected output.
The generic state-map theorem `no_state_rule_on_noninjective_fibre` gives the
corresponding obstruction for any retained state: if two source points share
an observation but have different states, no state-valued function of the
observation can reproduce both states.
Conversely, `state_rule_exists_of_injective` constructs a state rule whenever
the observation map is injective (with an arbitrary default state outside the
image).  The finite formal boundary is therefore exact: injectivity is
necessary for unrestricted state recovery and sufficient once a harmless
off-image convention is supplied.
At the measure level, `pushWeight_at_injective_image` and
`pushWeight_injective_of_injective_map` give the matching converse: an
injective finite observation map recovers every source weight from its
push-forward law.  The remaining source-completion gap is therefore precisely
the proof that the physical observation map is injective, or the explicit
addition of enough observables to make it injective.
The selected 49-state completion also satisfies
`blocked_reflected_nonnegative`: finite blocking preserves the reflected
quadratic-form inequality when the blocking map intertwines the reflections
and the target observable is symmetric.  This remains a finite completion
statement, not an unrestricted-source or continuum RP theorem.
Those newly added helper declarations are not yet manuscript labels in the
paper--Lean crosswalk; they are retained as development-level finite bridges
until the manuscript is frozen. They must not be counted as new physical
claims.
The recorded nanoda result covers only its checked module batches, not a clean
full-project independent-kernel release. The release-scope and manuscript
freeze gates therefore remain open. No item in this document should be cited
as a completed proof of the continuum theory.
