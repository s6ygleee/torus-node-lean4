# Reconciliation of the latest finite-bridge updates

This note records how the recent update claims are classified in the Lean
development tree.  It is a research integration note, not a manuscript claim.

## Results that may be used as finite or comparison results

* The 1617--1620 updates give finite walk covariance, the rank-ten covariance
  calculation, the inverse-diffusion metric convention, and the generation--
  colour identity inside the declared wrapped-stack family.  None of these
  results derives the corresponding structure for every raw Poisson
  completion.
* Update 1622C closes the elementary hub-concatenation geometry and the exact
  implication from an infinite comparison-bond path to a connected component
  of the unit-intensity Gilbert graph, using the stated separation margins.
* Update 1623C is represented by
  `TorusModel.PoissonComparisonConcatenation`; it proves reflexive-transitive
  and strictly transitive path concatenation.  It does not prove event
  probabilities, independence, or a continuum limit.
* Update 1624C is represented by
  `TorusModel.SIntervalMargin`; it proves the displayed rational interval
  inequality and its complementary probability inequality.  It treats the
  numerical endpoints as inputs.
* `TorusModel.SComparisonGeometryMargins.geometry_margins` checks the exact
  rational separation margins used in the hub-and-tube construction.  The
  event inclusion, probability certification, and one-dependence argument
  remain separate obligations.
* `TorusModel.SComparisonThreshold.comparison_open_lower_bound_above_bjss`
  checks the final rational comparison with the cited BJSS threshold.  The
  external percolation theorem and physical-source transfer remain outside
  this finite arithmetic result.
* `TorusModel.GoodBoxRenormalizationArithmetic.renormalized_bad_density_below_threshold`
  replays the recorded six-step map (q\mapsto10q^2) below the conservative
  LSS bad-density threshold.  The four-dimensional renormalisation and QIP
  hypotheses remain open.
* `TorusModel.FinitePushforwardQuadratic` now proves preservation of finite
  expectations, total mass, reflection compatibility, and nonnegativity of the
  reflected quadratic form under explicitly stated finite hypotheses.
* `TorusModel.FiniteOneStepPushforwardReflection` instantiates this bridge for
  the selected 49-state zero-action completion, so finite blocking preserves
  the reflected inequality under the stated intertwining and symmetry
  assumptions.
* `TorusModel.SourceCompletionNonIdentifiability` gives a concrete two-state
  witness: a constant raw observation cannot recover a retained state label,
  the two retained states induce distinct Dirac measures, and two distinct
  finite source weights have the same push-forward under that observation.
  This is a formal no-go witness, not a classification of all completions.
* `TorusModel.GoodBoxRenormalizationArithmetic` now checks the exact six-step
  bad-density recursion, its nonnegativity, and its uniform upper bound by the
  initial density, together with positivity and strict decrease at every
  finite step.  The result remains an arithmetic certificate for the
  recorded comparison recursion; it does not supply the LSS, isoperimetry, or
  QIP hypotheses required for the physical source.

## Correct scope of the condition (S) result

The hub-and-tube comparison field can be shown to percolate after invoking the
cited external threshold theorem and the certified finite bounds.  This is a
comparison-model result.  It must not be rewritten as a proof of all of the
following stronger statements:

1. a source-derived good-box estimate for the physical Poisson--Rips walk;
2. the annulus/isoperimetric and volume-regularity estimates needed by a
   corrector or invariance-principle theorem;
3. a homogenised Maxwell or gravitational coefficient;
4. a reflection-positive continuum Gibbs measure.

Consequently, the comparison percolation statement is marked as established
with external input, while the source-to-continuum and homogenisation steps
remain conditional.

## Results that remain conditional or open

The 1618--1619 dynamic-metric chain still assumes the homogenisation input
(`H_hom`) and leaves the continuum normalization and final Einstein residue
open.  The 1620 generation result is a family result, not a universal
selection theorem.  The β=1 and (A^{-2}dA) construction is a selected
completion and is not a uniqueness theorem for the raw source.  The four
physical hypotheses (Wilson photon, electroweak gap, Yang--Mills gap, and
unrestricted-source reflection positivity) remain open.

In Lean, `WrappedStackCharge.vanishing_iff_generation_equals_colour` records
the (g=3) conclusion only under the declared four-stack family hypotheses,
while `WrappedStackCharge.five_family_charge` supplies a concrete (g=5)
nonzero-charge example.  These statements do not exclude other completions.

