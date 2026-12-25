import PaperVerifier.TorusModel.FiniteOneStepBlocking
import PaperVerifier.TorusModel.FinitePushforwardQuadratic

namespace TorusModel.FiniteOneStepPushforwardReflection

open TorusModel TorusModel.FiniteGibbs
open TorusModel.FiniteOneStepMeasure
open TorusModel.FinitePushforwardQuadratic

abbrev Support := canonicalOneStepSupport

/-- Reflection positivity survives a finite blocking of the selected
    49-state zero-action completion when the blocking map intertwines the
    finite reflections and the observable is symmetric. -/
theorem blocked_reflected_nonnegative
    {Y : Type*} [Fintype Y] [DecidableEq Y]
    (b : Support -> Y) (thetaX : Support -> Support) (thetaY : Y -> Y)
    (F : Y -> ℝ) (hsym : ∀ y, F (thetaY y) = F y)
    (hcompat : ∀ x, b (thetaX x) = thetaY (b x)) :
    0 ≤ ∑ y, pushWeight (weight zeroAction) b y *
      (F (thetaY y) * F y) := by
  apply pushforward_reflected_nonnegative
    (w := weight zeroAction) b thetaX thetaY F
  · intro x
    exact weight_nonneg zeroAction x
  · exact hsym
  · exact hcompat

end TorusModel.FiniteOneStepPushforwardReflection
