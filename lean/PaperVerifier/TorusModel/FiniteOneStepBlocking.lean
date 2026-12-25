import PaperVerifier.TorusModel.FiniteOneStepMeasure

namespace TorusModel.FiniteOneStepBlocking

open MeasureTheory TorusModel TorusModel.FiniteGibbs
open TorusModel.FiniteOneStepMeasure

abbrev Support := canonicalOneStepSupport

/-- Every measurable finite blocking of the selected 49-state law remains a
    probability measure. This is the exact finite RG push-forward statement. -/
theorem blocked_uniform_probability {Y : Type*} [MeasurableSpace Y]
    (b : Support -> Y) (hb : Measurable b) :
    IsProbabilityMeasure (blockMeasure zeroAction b) := by
  exact blockMeasure_isProbability zeroAction b hb

/-- Two successive finite blockings equal the push-forward under their
    composite map. -/
theorem successive_blocking_probability {Y Z : Type*}
    [MeasurableSpace Y] [MeasurableSpace Z]
    (b : Support -> Y) (c : Y -> Z)
    (hb : Measurable b) (hc : Measurable c) :
    Measure.map c (blockMeasure zeroAction b) =
      blockMeasure zeroAction (c ∘ b) := by
  exact blockMeasure_comp zeroAction b c hb hc

end TorusModel.FiniteOneStepBlocking
