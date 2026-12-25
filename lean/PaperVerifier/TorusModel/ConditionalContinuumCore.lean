/-
  Two proved analytic implications used inside the conditional
  source-to-continuum theorem: Prokhorov extraction with preservation of
  bounded-continuous reflection positivity, and summability of the specified
  Ward remainder. Source-specific tightness, graded OS axioms, common-measure
  RG, spectral convergence, and target pole/vertex limits remain hypotheses of
  the paper and are not asserted here.
-/
import PaperVerifier.TorusModel.ProkhorovOSLimit
import PaperVerifier.TorusModel.WardRemainder

open MeasureTheory Filter Set Topology
open scoped BoundedContinuousFunction

namespace TorusModel.ConditionalContinuumCore

variable {E V : Type*}
  [PseudoMetricSpace E] [T2Space E] [MeasurableSpace E]
  [BorelSpace E] [SecondCountableTopology E]
  [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]

/-- The exact conjunction currently checked for the analytic core. Every
    source-dependent premise is displayed in the theorem signature. -/
theorem rp_subsequence_and_summable_ward_remainder
    (mu : ℕ → ProbabilityMeasure E)
    (reflection : E → E) (hreflection : Continuous reflection)
    (PositiveTime : (E →ᵇ ℝ) → Prop)
    (htight : IsTightMeasureSet
      {((p : ProbabilityMeasure E) : Measure E) | p ∈ Set.range mu})
    (hfiniteRP : ∀ n, OS.BCReflectionPositive (mu n) reflection PositiveTime)
    (R : ℕ → V) (C : ℝ) (hC : 0 ≤ C)
    (hR : ∀ n, ‖R n‖ ≤ C * wardDecay n)
    (hscalar : tsum wardDecay ≤ (1.34918517428501 : ℝ))
    (hscalarSq : tsum wardDecaySq ≤ (0.682518507618342 : ℝ)) :
    ∃ (limit : ProbabilityMeasure E) (subseq : ℕ → ℕ),
      StrictMono subseq ∧
      Tendsto (fun n => mu (subseq n)) atTop (nhds limit) ∧
      OS.BCReflectionPositive limit reflection PositiveTime ∧
      Summable R ∧
      tsum (fun n => ‖R n‖) ≤ C * (1.34918517428501 : ℝ) ∧
      tsum (fun n => ‖R n‖ ^ 2) ≤ C ^ 2 * (0.682518507618342 : ℝ) := by
  obtain ⟨limit, subseq, hmono, hconv, hRP⟩ :=
    OS.tight_rp_sequence_has_rp_subsequence
      mu reflection hreflection PositiveTime htight hfiniteRP
  obtain ⟨hSummable, hNorm, hSq⟩ :=
    ward_tail_norm R C hC hR hscalar hscalarSq
  exact ⟨limit, subseq, hmono, hconv, hRP, hSummable, hNorm, hSq⟩

end TorusModel.ConditionalContinuumCore
