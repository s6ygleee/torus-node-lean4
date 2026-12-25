import PaperVerifier.TorusModel.D4Roots

namespace TorusModel.FiniteSourceNormalization

open TorusModel.D4

/-- The uniform weight on the 24 oriented D4 roots is a normalized finite
    probability mass.  This is a finite statement; it does not normalize the
    unrestricted Poisson source. -/
theorem uniform_root_mass :
    (∑ _ : D4Root, (1 / 24 : ℝ)) = 1 := by
  classical
  simp [Finset.sum_const, nsmul_eq_mul, Finset.card_univ]

theorem uniform_root_nonnegative :
    0 ≤ (1 / 24 : ℝ) := by
  norm_num

end TorusModel.FiniteSourceNormalization
