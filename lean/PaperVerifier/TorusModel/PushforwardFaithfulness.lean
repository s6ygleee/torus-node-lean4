import PaperVerifier.TorusModel.SourceCompletionNonIdentifiability

namespace TorusModel.SourceCompletion

section FiniteObservation

variable {X Y : Type*}
variable [Fintype X] [DecidableEq X] [DecidableEq Y]

/-- For finite source weights, push-forward is injective exactly when the
    observation map is injective. The theorem concerns identification from the
    observed finite law; it does not select a physical source law. -/
theorem pushWeight_identifiable_iff_observation_injective (obs : X → Y) :
    Function.Injective
      (fun w : X → ℝ => fun y => FinitePushforwardQuadratic.pushWeight w obs y) ↔
      Function.Injective obs := by
  constructor
  · intro hpush a b hab
    by_contra hne
    have hsep : pointWeightAt a ≠ pointWeightAt b :=
      pointWeightAt_distinct a b hne
    apply hsep
    apply hpush
    funext y
    exact pushWeight_point_of_fibre_all obs a b hne hab y
  · intro hinj w v hweights
    exact FinitePushforwardQuadratic.pushWeight_injective_of_injective_map
      obs hinj w v (fun y => congrFun hweights y)

end FiniteObservation

end TorusModel.SourceCompletion