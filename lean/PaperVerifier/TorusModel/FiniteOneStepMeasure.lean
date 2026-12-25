import PaperVerifier.TorusModel.FiniteGibbsModel
import PaperVerifier.TorusModel.ModelDefinitions

namespace TorusModel.FiniteOneStepMeasure

open MeasureTheory TorusModel TorusModel.FiniteGibbs

abbrev Support := canonicalOneStepSupport

def zeroAction : Support -> ℝ := fun _ => 0

/-- The zero-action Gibbs law assigns the uniform weight 1/49 to each declared
    history--clock state. The law is a finite completion datum, not a law
    derived from the unrestricted Poisson source. -/
theorem zero_action_weight (x : Support) :
    weight zeroAction x = (1 / 49 : ℝ) := by
  simp [weight, partition, zeroAction, Support, canonicalOneStepSupport,
    canonicalHistorySupport, canonicalClockSupport, Finset.sum_const,
    nsmul_eq_mul, Finset.card_univ]

theorem uniform_measure_probability :
    IsProbabilityMeasure (measure zeroAction) := by
  exact measure_isProbability zeroAction

end TorusModel.FiniteOneStepMeasure
