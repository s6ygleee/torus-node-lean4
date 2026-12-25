import PaperVerifier.TorusModel.SourceCompletionWitnesses
import PaperVerifier.TorusModel.SourceNoGo
import PaperVerifier.TorusModel.FinitePushforwardQuadratic

namespace TorusModel.SourceCompletion

open MeasureTheory

/-- A deliberately minimal raw observation that records no state information. -/
def constantObservation : Bool → Unit := fun _ => ()

/-- The retained state label distinguishes the two completions. -/
def retainedState : Bool → Bool := id

/-- If the raw observation is constant, no rule of the observation alone can
    recover the retained state on both states.  This is the finite core of the
    source-to-completion non-identifiability obstruction. -/
theorem constant_observation_no_recovery :
    ¬ ∃ rule : Unit → Bool, ∀ c, rule (constantObservation c) = retainedState c := by
  exact SourceWitness.no_recovery_on_fibre constantObservation retainedState
    (a := false) (b := true) (by rfl) (by decide)

/-- The same raw observation supports two distinct state measures. -/
theorem constant_observation_distinct_dirac_measures :
    Measure.dirac false ≠ Measure.dirac true := by
  exact SourceNoGo.distinct_dirac_state_measures
    (Ω := Bool) (ψ₀ := false) (ψ₁ := true) (by decide)

def pointWeight (a : Bool) : Bool → ℝ := fun c => if c = a then 1 else 0

section PointWeights

variable {X : Type*} [DecidableEq X]

def pointWeightAt (a : X) : X → ℝ := fun x => if x = a then 1 else 0

theorem pointWeightAt_distinct (a b : X) (hab : a ≠ b) :
    pointWeightAt a ≠ pointWeightAt b := by
  intro h
  have hvalue := congrFun h a
  simp [pointWeightAt, hab] at hvalue

end PointWeights

theorem no_state_rule_on_noninjective_fibre
    {X Y Z : Type*} (obs : X → Y) (state : X → Z) (a b : X)
    (hobs : obs a = obs b) (hstate : state a ≠ state b) :
    ¬ ∃ rule : Y → Z, ∀ x, rule (obs x) = state x := by
  rintro ⟨rule, hrule⟩
  apply hstate
  calc
    state a = rule (obs a) := (hrule a).symm
    _ = rule (obs b) := by rw [hobs]
    _ = state b := hrule b

theorem state_rule_exists_of_injective
    {X Y Z : Type*} [Inhabited Z]
    (obs : X → Y) (state : X → Z)
    (hinj : Function.Injective obs) :
    ∃ rule : Y → Z, ∀ x, rule (obs x) = state x := by
  classical
  let rule : Y → Z := fun y =>
    if h : ∃ x, obs x = y then state (Classical.choose h) else default
  refine ⟨rule, ?_⟩
  intro x
  have hx : ∃ z, obs z = obs x := ⟨x, rfl⟩
  have hchoose : Classical.choose hx = x := by
    apply hinj
    exact Classical.choose_spec hx
  simp [rule, hx, hchoose]

section GeneralFibre

variable {X Y : Type*} [Fintype X] [DecidableEq X] [DecidableEq Y]

theorem pointWeight_pushWeight (obs : X → Y) (a : X) (y : Y) :
    FinitePushforwardQuadratic.pushWeight (pointWeightAt a) obs y =
      if obs a = y then 1 else 0 := by
  unfold FinitePushforwardQuadratic.pushWeight pointWeightAt
  by_cases h : obs a = y
  · rw [Finset.sum_eq_single a]
    · simp [h]
    · intro x hx hxa
      simp [hxa]
    · simp
  · simp [h]
    apply Finset.sum_eq_zero
    intro x hx
    by_cases hxa : x = a
    · subst x
      simp [h]
    · simp [hxa]

/-- Any two distinct source points in one observation fibre induce the same
    unit point mass after push-forward.  Thus a non-injective observation map
    cannot identify the retained source point from its push-forward law. -/
theorem pushWeight_point_of_fibre (obs : X → Y) (a b : X)
    (_hab : a ≠ b) (hobs : obs a = obs b) :
    FinitePushforwardQuadratic.pushWeight (pointWeightAt a) obs (obs a) =
      FinitePushforwardQuadratic.pushWeight (pointWeightAt b) obs (obs a) := by
  classical
  unfold FinitePushforwardQuadratic.pushWeight pointWeightAt
  rw [hobs]
  have ha : (∑ x, if obs x = obs b then if x = a then (1 : ℝ) else 0 else 0) = 1 := by
    rw [Finset.sum_eq_single a]
    · simp [hobs]
    · intro x hx hxa
      simp [hxa]
    · simp
  have hb : (∑ x, if obs x = obs b then if x = b then (1 : ℝ) else 0 else 0) = 1 := by
    rw [Finset.sum_eq_single b]
    · simp
    · intro x hx hxb
      simp [hxb]
    · simp
  exact ha.trans hb.symm

theorem pushWeight_point_of_fibre_all (obs : X → Y) (a b : X)
    (_hab : a ≠ b) (hobs : obs a = obs b) :
    ∀ y, FinitePushforwardQuadratic.pushWeight (pointWeightAt a) obs y =
      FinitePushforwardQuadratic.pushWeight (pointWeightAt b) obs y := by
  intro y
  rw [pointWeight_pushWeight, pointWeight_pushWeight]
  rw [hobs]

end GeneralFibre

/-- Two distinct finite source weights become the same law after forgetting the
    state through a constant observation map. -/
theorem constant_observation_pushforward_equal :
    FinitePushforwardQuadratic.pushWeight (pointWeight false) constantObservation () =
      FinitePushforwardQuadratic.pushWeight (pointWeight true) constantObservation () := by
  simp [FinitePushforwardQuadratic.pushWeight, pointWeight, constantObservation]

theorem point_weights_distinct : pointWeight false ≠ pointWeight true := by
  intro h
  have h0 := congrFun h false
  simp [pointWeight] at h0

/-- A state is recoverable from an observation exactly when it is constant
on every fibre of the observation map. -/
theorem state_rule_exists_iff_fibre_constant
    {X Y Z : Type*} [Inhabited Z]
    (obs : X -> Y) (state : X -> Z) :
    (Exists fun rule : Y -> Z => forall x, rule (obs x) = state x) <->
      forall a b, obs a = obs b -> state a = state b := by
  constructor
  · rintro ⟨rule, hrule⟩ a b hab
    calc
      state a = rule (obs a) := (hrule a).symm
      _ = rule (obs b) := congrArg rule hab
      _ = state b := hrule b
  · intro hfibre
    classical
    let rule : Y -> Z := fun y =>
      if h : Exists fun x => obs x = y then state (Classical.choose h) else default
    refine ⟨rule, ?_⟩
    intro x
    have hx : Exists fun z => obs z = obs x := ⟨x, rfl⟩
    have hstate : state (Classical.choose hx) = state x :=
      hfibre (Classical.choose hx) x (Classical.choose_spec hx)
    simp [rule, hx, hstate]
/-- Any two rules that factor the same state through an observation map agree
on every observed value; their values outside the image are unconstrained. -/
theorem factor_rules_agree_on_observation_image
    {X Y Z : Type*} (obs : X -> Y) (state : X -> Z)
    (ruleA ruleB : Y -> Z)
    (hA : forall x, ruleA (obs x) = state x)
    (hB : forall x, ruleB (obs x) = state x) :
    forall y, (Exists fun x => obs x = y) -> ruleA y = ruleB y := by
  intro y hy
  cases hy with
  | intro x hx =>
    subst y
    exact (hA x).trans (hB x).symm
end TorusModel.SourceCompletion
