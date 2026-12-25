import PaperVerifier.TorusModel.FiniteOneStepMeasure

namespace TorusModel.FiniteOneStepReflection

open MeasureTheory TorusModel TorusModel.FiniteGibbs
open TorusModel.FiniteOneStepMeasure

abbrev Support := canonicalOneStepSupport

def identityReflection : Support -> Support := id

/-- The finite quadratic form is nonnegative for the identity reflection and
    real observables. This is the algebraic RP core of the selected completion;
    it is not reflection positivity of the unrestricted Poisson measure. -/
theorem reflected_quadratic_nonnegative (F : Support -> ℝ) :
    0 ≤ ∑ x, weight zeroAction x *
      (F (identityReflection x) * F x) := by
  simp only [identityReflection, id_eq]
  apply Finset.sum_nonneg
  intro x hx
  exact mul_nonneg (weight_nonneg zeroAction x) (mul_self_nonneg _)

/-- More generally, any finite reflection map gives a nonnegative form on the
    explicitly symmetric observable subspace. -/
theorem reflected_quadratic_nonnegative_of_symmetric
    (theta : Support -> Support) (F : Support -> ℝ)
    (hsym : ∀ x, F (theta x) = F x) :
    0 ≤ ∑ x, weight zeroAction x * (F (theta x) * F x) := by
  apply Finset.sum_nonneg
  intro x hx
  rw [hsym x]
  exact mul_nonneg (weight_nonneg zeroAction x) (mul_self_nonneg _)

end TorusModel.FiniteOneStepReflection
