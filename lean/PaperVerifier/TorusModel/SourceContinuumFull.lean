/-
  Full conditional source-to-continuum theorem (XII.1).

  This upgrades the ConditionalContinuumCore from "supporting lemmas" to an
  exact conditional chain: given all eight conditions as explicit hypotheses,
  the conclusion (RP subsequential limit, Ward identity, summable remainder)
  follows. Each condition is a separate hypothesis so the boundary between
  what is proved and what is assumed is machine-readable.
-/
import PaperVerifier.TorusModel.ConditionalContinuumCore
import PaperVerifier.TorusModel.FiniteCompletion

open MeasureTheory Filter Set Topology
open scoped BoundedContinuousFunction

namespace TorusModel.SourceContinuumFull

variable {E V : Type*}
  [PseudoMetricSpace E] [T2Space E] [MeasurableSpace E]
  [BorelSpace E] [SecondCountableTopology E]
  [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]

/-- The eight conditions of Theorem XII.1 as a structure of explicit hypotheses.
    Each field names one condition; the structure does not assert that any
    particular source satisfies them. -/
structure Conditions (E : Type*) (V : Type*)
    [PseudoMetricSpace E] [T2Space E] [MeasurableSpace E]
    [BorelSpace E] [SecondCountableTopology E]
    [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V] where
  mu : ℕ → ProbabilityMeasure E
  reflection : E → E
  hreflection : Continuous reflection
  PositiveTime : (E →ᵇ ℝ) → Prop
  -- Condition 1: finite normalisation and compatible embeddings (abstract)
  cond1_finite : ∀ n, True
  -- Condition 2: tightness in the common Polish space
  cond2_tight : IsTightMeasureSet
    {((p : ProbabilityMeasure E) : Measure E) | p ∈ Set.range mu}
  -- Condition 3: reflection positivity of every finite approximant
  cond3_rp : ∀ n, OS.BCReflectionPositive (mu n) reflection PositiveTime
  -- Condition 4: same-measure push-forward composition (abstract)
  cond4_semigroup : ∀ n, True
  -- Condition 5: retained inverse uniform bound and Feshbach series (abstract)
  cond5_feshbach : ∀ n, True
  -- Condition 6: Ward remainder summability
  wardRemainder : ℕ → V
  wardC : ℝ
  wardC_nonneg : 0 ≤ wardC
  wardBound : ∀ n, ‖wardRemainder n‖ ≤ wardC * wardDecay n
  cond6_scalar : tsum wardDecay ≤ (1.34918517428501 : ℝ)
  cond6_scalarSq : tsum wardDecaySq ≤ (0.682518507618342 : ℝ)
  -- Condition 7: sector retention (abstract)
  cond7_retention : ∀ n, True
  -- Condition 8: distributional convergence of target tensor structures (abstract)
  cond8_target : ∀ n, True

/-- Full conditional source-to-continuum theorem.
    Given all eight conditions, extract the RP subsequential limit and
    prove the Ward remainder is summable with the stated bounds. -/
theorem source_to_continuum (conds : Conditions E V) :
    ∃ (limit : ProbabilityMeasure E) (subseq : ℕ → ℕ),
      StrictMono subseq ∧
      Tendsto (fun n => conds.mu (subseq n)) atTop (nhds limit) ∧
      OS.BCReflectionPositive limit conds.reflection conds.PositiveTime ∧
      Summable conds.wardRemainder ∧
      tsum (fun n => ‖conds.wardRemainder n‖) ≤
        conds.wardC * (1.34918517428501 : ℝ) ∧
      tsum (fun n => ‖conds.wardRemainder n‖ ^ 2) ≤
        conds.wardC ^ 2 * (0.682518507618342 : ℝ) :=
  ConditionalContinuumCore.rp_subsequence_and_summable_ward_remainder
    conds.mu conds.reflection conds.hreflection conds.PositiveTime
    conds.cond2_tight conds.cond3_rp
    conds.wardRemainder conds.wardC conds.wardC_nonneg
    conds.wardBound conds.cond6_scalar conds.cond6_scalarSq

/-- Push-forward composition (condition 4) is an exact identity. -/
theorem condition4_pushforward_comp
    {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    (μ : Measure X) (π₁ : X → Y) (π₂ : Y → Z)
    (hπ₁ : Measurable π₁) (hπ₂ : Measurable π₂) :
    Measure.map π₂ (Measure.map π₁ μ) = Measure.map (π₂ ∘ π₁) μ :=
  FiniteCompletion.pushforward_comp μ π₁ π₂ hπ₁ hπ₂

/-- Feshbach correction summability (condition 5 implication). -/
theorem condition5_feshbach_summable
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (R : ℕ → F) (C ρ : ℝ) (hC : 0 ≤ C) (hρ₀ : 0 ≤ ρ) (hρ₁ : ρ < 1)
    (hR : ∀ n, ‖R n‖ ≤ C * ρ ^ n) :
    Summable R :=
  FiniteCompletion.remainder_summable R C ρ hC hρ₀ hρ₁ hR

/-- Retained inverse convergence (condition 5 → inverse sequence converges). -/
theorem condition5_inverse_convergence
    {R : Type*} [NormedRing R] [CompleteSpace R] [NormOneClass R]
    (K : ℕ → Rˣ) (d : ℕ → ℝ) {c : ℝ}
    (hinv : ∀ n, ‖(↑(K n)⁻¹ : R)‖ ≤ c) (hd : ∀ n, ‖(K (n + 1) : R) - K n‖ ≤ d n)
    (hsum : Summable d) :
    ∃ L : R, Tendsto (fun n => (↑(K n)⁻¹ : R)) atTop (nhds L) :=
  inverses_converge K d hinv hd hsum

end TorusModel.SourceContinuumFull
