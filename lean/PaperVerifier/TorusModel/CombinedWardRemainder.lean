/-
  Combined finite gravity--Yang--Mills Ward remainder.

  The two sector remainders obey the double-exponential bounds of the
  manuscript with declared constants.  The triangle inequality gives the
  bound for their sum, and every positive power of it is summable with the
  stated weighted bound.  The outward-rounded decimal values of the scalar
  sums are interval inputs and are not computed here.
-/
import PaperVerifier.TorusModel.WardRemainder

namespace TorusModel

theorem ward_decay_le_one (n : ℕ) : wardDecay n ≤ 1 := by
  unfold wardDecay
  exact pow_le_one₀ (by norm_num) (by norm_num)

theorem ward_decay_nonneg (n : ℕ) : 0 ≤ wardDecay n := by
  unfold wardDecay
  exact pow_nonneg (by norm_num) _

theorem ward_decay_pow_summable (r : ℕ) (hr : 1 ≤ r) :
    Summable (fun n => wardDecay n ^ r) := by
  refine Summable.of_nonneg_of_le (fun n => pow_nonneg (ward_decay_nonneg n) r)
    (fun n => ?_) ward_decay_summable
  exact pow_le_of_le_one (ward_decay_nonneg n) (ward_decay_le_one n) (by omega)

theorem combined_ward_tail
    {E : Type*} [NormedAddCommGroup E]
    (Rg Ry : ℕ → E) (Cg Cy : ℝ)
    (hRg : ∀ n, ‖Rg n‖ ≤ Cg * wardDecay n)
    (hRy : ∀ n, ‖Ry n‖ ≤ Cy * wardDecay n)
    (r : ℕ) (hr : 1 ≤ r) :
    Summable (fun n => ‖Rg n + Ry n‖ ^ r) ∧
      ∑' n, ‖Rg n + Ry n‖ ^ r ≤ (Cg + Cy) ^ r * ∑' n, wardDecay n ^ r := by
  have hpt : ∀ n, ‖Rg n + Ry n‖ ≤ (Cg + Cy) * wardDecay n := fun n => by
    calc ‖Rg n + Ry n‖ ≤ ‖Rg n‖ + ‖Ry n‖ := norm_add_le _ _
      _ ≤ Cg * wardDecay n + Cy * wardDecay n := add_le_add (hRg n) (hRy n)
      _ = (Cg + Cy) * wardDecay n := by ring
  have hpow : ∀ n, ‖Rg n + Ry n‖ ^ r ≤ (Cg + Cy) ^ r * wardDecay n ^ r := fun n => by
    rw [← mul_pow]
    exact pow_le_pow_left₀ (norm_nonneg _) (hpt n) r
  have hsum : Summable (fun n => (Cg + Cy) ^ r * wardDecay n ^ r) :=
    (ward_decay_pow_summable r hr).mul_left _
  have hnorm : Summable (fun n => ‖Rg n + Ry n‖ ^ r) :=
    Summable.of_nonneg_of_le (fun n => pow_nonneg (norm_nonneg _) r) hpow hsum
  refine ⟨hnorm, ?_⟩
  calc ∑' n, ‖Rg n + Ry n‖ ^ r ≤ ∑' n, (Cg + Cy) ^ r * wardDecay n ^ r :=
        hnorm.tsum_le_tsum hpow hsum
    _ = (Cg + Cy) ^ r * ∑' n, wardDecay n ^ r :=
        (ward_decay_pow_summable r hr).tsum_mul_left _

/-- Combined Ward remainder: L¹ bound (r = 1). -/
theorem combined_ward_tail_L1
    {E : Type*} [NormedAddCommGroup E]
    (Rg Ry : ℕ → E) (Cg Cy : ℝ)
    (hRg : ∀ n, ‖Rg n‖ ≤ Cg * wardDecay n)
    (hRy : ∀ n, ‖Ry n‖ ≤ Cy * wardDecay n) :
    Summable (fun n => ‖Rg n + Ry n‖) ∧
      ∑' n, ‖Rg n + Ry n‖ ≤ (Cg + Cy) * ∑' n, wardDecay n := by
  have h := combined_ward_tail Rg Ry Cg Cy hRg hRy 1 le_rfl
  simp only [pow_one] at h
  exact h

/-- Combined Ward remainder: L² bound (r = 2). -/
theorem combined_ward_tail_L2
    {E : Type*} [NormedAddCommGroup E]
    (Rg Ry : ℕ → E) (Cg Cy : ℝ)
    (hRg : ∀ n, ‖Rg n‖ ≤ Cg * wardDecay n)
    (hRy : ∀ n, ‖Ry n‖ ≤ Cy * wardDecay n) :
    Summable (fun n => ‖Rg n + Ry n‖ ^ 2) ∧
      ∑' n, ‖Rg n + Ry n‖ ^ 2 ≤ (Cg + Cy) ^ 2 * ∑' n, wardDecay n ^ 2 := by
  exact combined_ward_tail Rg Ry Cg Cy hRg hRy 2 (by omega)

/-- Combined Ward remainder: L³ bound (r = 3). -/
theorem combined_ward_tail_L3
    {E : Type*} [NormedAddCommGroup E]
    (Rg Ry : ℕ → E) (Cg Cy : ℝ)
    (hRg : ∀ n, ‖Rg n‖ ≤ Cg * wardDecay n)
    (hRy : ∀ n, ‖Ry n‖ ≤ Cy * wardDecay n) :
    Summable (fun n => ‖Rg n + Ry n‖ ^ 3) ∧
      ∑' n, ‖Rg n + Ry n‖ ^ 3 ≤ (Cg + Cy) ^ 3 * ∑' n, wardDecay n ^ 3 := by
  exact combined_ward_tail Rg Ry Cg Cy hRg hRy 3 (by omega)

/-- The combined bound implies a uniform tail: for any ε > 0, there
exists N such that the tail beyond N is less than ε. -/
theorem combined_ward_vanishing_tail
    {E : Type*} [NormedAddCommGroup E]
    (Rg Ry : ℕ → E) (Cg Cy : ℝ)
    (hRg : ∀ n, ‖Rg n‖ ≤ Cg * wardDecay n)
    (hRy : ∀ n, ‖Ry n‖ ≤ Cy * wardDecay n) :
    Filter.Tendsto (fun N => ∑' n, ‖Rg (n + N) + Ry (n + N)‖) Filter.atTop
      (nhds 0) := by
  have hsum := (combined_ward_tail_L1 Rg Ry Cg Cy hRg hRy).1
  exact tendsto_sum_nat_add (fun n => ‖Rg n + Ry n‖)

end TorusModel
