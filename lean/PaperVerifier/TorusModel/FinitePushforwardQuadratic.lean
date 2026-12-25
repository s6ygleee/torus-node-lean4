import PaperVerifier.TorusModel.FiniteOneStepReflection

namespace TorusModel.FinitePushforwardQuadratic

open MeasureTheory

variable {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]

def pushWeight (w : X -> ℝ) (b : X -> Y) (y : Y) : ℝ :=
  ∑ x, if b x = y then w x else 0

/-- Finite push-forward weights preserve expectations exactly. -/
theorem pushWeight_expectation (w : X -> ℝ) (b : X -> Y) (G : Y -> ℝ) :
    ∑ y, pushWeight w b y * G y = ∑ x, w x * G (b x) := by
  classical
  unfold pushWeight
  calc
    (∑ y, (∑ x, if b x = y then w x else 0) * G y) =
        ∑ y, ∑ x, (if b x = y then w x else 0) * G y := by
          apply Finset.sum_congr rfl
          intro y hy
          rw [Finset.sum_mul]
    _ = ∑ x, ∑ y, (if b x = y then w x else 0) * G y := by
          rw [Finset.sum_comm]
    _ = ∑ x, w x * G (b x) := by
          apply Finset.sum_congr rfl
          intro x hx
          simp [eq_comm]

omit [Fintype Y] in
theorem pushWeight_nonnegative (w : X -> ℝ) (b : X -> Y)
    (hw : ∀ x, 0 ≤ w x) (y : Y) : 0 ≤ pushWeight w b y := by
  unfold pushWeight
  apply Finset.sum_nonneg
  intro x hx
  split_ifs
  · exact hw x
  · exact le_rfl

theorem pushWeight_total_mass (w : X -> ℝ) (b : X -> Y) :
    ∑ y, pushWeight w b y = ∑ x, w x := by
  simpa using (pushWeight_expectation w b (fun _ => (1 : ℝ)))

omit [Fintype Y] in
theorem pushWeight_at_injective_image (w : X -> ℝ) (b : X -> Y)
    (hinj : Function.Injective b) (x : X) :
    pushWeight w b (b x) = w x := by
  unfold pushWeight
  rw [Finset.sum_eq_single x]
  · simp
  · intro z hz hzx
    have hne : b z ≠ b x := by
      intro h
      exact hzx (hinj h)
    simp [hne]
  · simp

omit [Fintype Y] in
theorem pushWeight_injective_of_injective_map (b : X -> Y)
    (hinj : Function.Injective b) (w v : X -> ℝ)
    (hpush : ∀ y, pushWeight w b y = pushWeight v b y) :
    w = v := by
  funext x
  have hx := hpush (b x)
  rw [pushWeight_at_injective_image w b hinj x,
    pushWeight_at_injective_image v b hinj x] at hx
  exact hx

/-- Compatibility of a blocking map with reflections identifies the reflected
    quadratic form after blocking with the pulled-back finite form. -/
theorem pushforward_reflected_form
    (w : X -> ℝ) (b : X -> Y) (thetaX : X -> X) (thetaY : Y -> Y)
    (F : Y -> ℝ)
    (hcompat : ∀ x, b (thetaX x) = thetaY (b x)) :
    (∑ y, pushWeight w b y * (F (thetaY y) * F y)) =
      ∑ x, w x * (F (b (thetaX x)) * F (b x)) := by
  rw [pushWeight_expectation]
  apply Finset.sum_congr rfl
  intro x hx
  rw [hcompat]

theorem pushforward_reflected_nonnegative
    (w : X -> ℝ) (b : X -> Y) (thetaX : X -> X) (thetaY : Y -> Y)
    (F : Y -> ℝ) (hw : ∀ x, 0 ≤ w x)
    (hsym : ∀ y, F (thetaY y) = F y)
    (hcompat : ∀ x, b (thetaX x) = thetaY (b x)) :
    0 ≤ ∑ y, pushWeight w b y * (F (thetaY y) * F y) := by
  rw [pushforward_reflected_form w b thetaX thetaY F hcompat]
  apply Finset.sum_nonneg
  intro x hx
  have hFx : F (b (thetaX x)) = F (b x) := by
    rw [hcompat, hsym]
  rw [hFx]
  exact mul_nonneg (hw x) (mul_self_nonneg _)

end TorusModel.FinitePushforwardQuadratic
