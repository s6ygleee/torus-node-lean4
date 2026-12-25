import PaperVerifier.TorusModel.ModelDefinitions

namespace TorusModel.FiniteOneStepNormalization

open TorusModel

/-- The uniform law on the 49-element history-clock support is a normalized
    finite probability mass. The choice of this law remains a completion input. -/
theorem uniform_one_step_mass :
    (∑ _ : canonicalOneStepSupport, (1 / 49 : ℝ)) = 1 := by
  classical
  simp [Finset.sum_const, nsmul_eq_mul, Finset.card_univ,
    canonicalOneStepSupport, canonicalHistorySupport, canonicalClockSupport]

theorem uniform_one_step_nonnegative :
    0 ≤ (1 / 49 : ℝ) := by
  norm_num

end TorusModel.FiniteOneStepNormalization
