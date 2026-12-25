/-
  Conditional analytic core for the finite Ward-remainder estimate in the paper.

  The source supplies the scalar interval bounds for the double-exponential
  sequence.  This module proves the Banach-valued summability and norm/tail
  consequences from those explicit inputs; it does not hide the interval
  computation in an axiom.
-/
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace TorusModel

noncomputable def wardDecay (n : Nat) : Real := (2 / 3 : Real) ^ (2 ^ n)

noncomputable def wardDecaySq (n : Nat) : Real := wardDecay (n + 1)

theorem ward_decay_summable : Summable wardDecay := by
  have hgeom : Summable (fun n : Nat => (2 / 3 : Real) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  apply Summable.of_nonneg_of_le (fun n => by
    exact pow_nonneg (by norm_num) _) (fun n => ?_) hgeom
  unfold wardDecay
  apply pow_le_pow_of_le_one (by norm_num) (by norm_num)
  exact Nat.le_of_lt Nat.lt_two_pow_self

theorem ward_decay_sq_summable : Summable wardDecaySq := by
  unfold wardDecaySq
  exact (summable_nat_add_iff 1).2 ward_decay_summable

theorem ward_tail_norm
    {E : Type*} [NormedAddCommGroup E] [NormedSpace Real E]
    [CompleteSpace E]
    (R : Nat -> E) (C : Real)
    (hC : 0 <= C)
    (hR : forall n, norm (R n) <= C * wardDecay n)
    (hscalar_bound : tsum wardDecay <= (1.34918517428501 : Real))
    (hscalar_sq_bound : tsum wardDecaySq <= (0.682518507618342 : Real)) :
    And (Summable R)
      (And (tsum (fun n => norm (R n)) <= C * (1.34918517428501 : Real))
        (tsum (fun n => norm (R n) ^ 2) <= C ^ 2 * (0.682518507618342 : Real))) := by
  have hscalar : Summable wardDecay := ward_decay_summable
  have hscalar_sq : Summable wardDecaySq := ward_decay_sq_summable
  have hweighted : Summable (fun n => C * wardDecay n) :=
    hscalar.mul_left C
  have hnorm : Summable (fun n => norm (R n)) := by
    apply Summable.of_nonneg_of_le (fun n => norm_nonneg (R n)) hR
    exact hweighted
  have hRsum : tsum (fun n => norm (R n)) <= C * (1.34918517428501 : Real) := by
    calc
      tsum (fun n => norm (R n)) <= tsum (fun n => C * wardDecay n) :=
        hnorm.tsum_le_tsum hR hweighted
      _ = C * tsum wardDecay := hscalar.tsum_mul_left C
      _ <= C * (1.34918517428501 : Real) := by
        exact mul_le_mul_of_nonneg_left hscalar_bound hC
  have hsq_bound : forall n, norm (R n) ^ 2 <= C ^ 2 * wardDecaySq n := by
    intro n
    have hdecay_nonneg : 0 <= wardDecay n := by
      exact pow_nonneg (by norm_num) _
    have hupper_nonneg : 0 <= C * wardDecay n :=
      mul_nonneg hC hdecay_nonneg
    have habs : |norm (R n)| <= |C * wardDecay n| := by
      simpa [abs_of_nonneg (norm_nonneg (R n)), abs_of_nonneg hupper_nonneg] using hR n
    calc
      norm (R n) ^ 2 <= (C * wardDecay n) ^ 2 := sq_le_sq.mpr habs
      _ = C ^ 2 * wardDecaySq n := by
        simp only [wardDecay, wardDecaySq, Nat.pow_succ]
        rw [mul_pow, ← pow_mul, pow_mul]
  have hsq_weighted : Summable (fun n => C ^ 2 * wardDecaySq n) :=
    hscalar_sq.mul_left (C ^ 2)
  have hnorm_sq : Summable (fun n => norm (R n) ^ 2) := by
    apply Summable.of_nonneg_of_le (fun n => sq_nonneg _) hsq_bound
    exact hsq_weighted
  have hsq_sum : tsum (fun n => norm (R n) ^ 2) <=
      C ^ 2 * (0.682518507618342 : Real) := by
    calc
      tsum (fun n => norm (R n) ^ 2) <= tsum (fun n => C ^ 2 * wardDecaySq n) :=
        hnorm_sq.tsum_le_tsum hsq_bound hsq_weighted
      _ = C ^ 2 * tsum wardDecaySq := hscalar_sq.tsum_mul_left (C ^ 2)
      _ <= C ^ 2 * (0.682518507618342 : Real) := by
        exact mul_le_mul_of_nonneg_left hscalar_sq_bound (sq_nonneg C)
  refine ⟨?_, hRsum, hsq_sum⟩
  apply Summable.of_norm
  exact hnorm

/-- The ward decay at step 0 is exactly 2/3 (base case). -/
theorem wardDecay_zero : wardDecay 0 = 2 / 3 := by
  simp [wardDecay, pow_zero, pow_one]

/-- The ward decay at step 1 is (2/3)² = 4/9. -/
theorem wardDecay_one : wardDecay 1 = 4 / 9 := by
  simp [wardDecay]; norm_num

/-- The ward decay sequence is strictly decreasing. -/
theorem wardDecay_strictMono : StrictAnti wardDecay := by
  intro m n hmn
  unfold wardDecay
  exact (pow_right_strictAnti₀ (by norm_num : (0 : ℝ) < 2 / 3) (by norm_num : (2 : ℝ) / 3 < 1))
    (Nat.pow_lt_pow_right (by omega) hmn)

/-- Each term is at most the first: wardDecay n ≤ 2/3 for all n. -/
theorem wardDecay_le_two_thirds (n : ℕ) : wardDecay n ≤ 2 / 3 := by
  unfold wardDecay
  conv_rhs => rw [show (2 : ℝ) / 3 = (2 / 3) ^ 1 from (pow_one _).symm]
  exact pow_le_pow_of_le_one (by norm_num) (by norm_num) Nat.one_le_two_pow

/-- Finite partial sum bound: the first N terms of the ward series. -/
theorem ward_partial_sum_le (N : ℕ) :
    Finset.sum (Finset.range N) wardDecay ≤ 3 := by
  have hgeom : Summable (fun n : ℕ => (2 / 3 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  calc Finset.sum (Finset.range N) wardDecay
      ≤ Finset.sum (Finset.range N) (fun n => (2 / 3 : ℝ) ^ n) := by
        apply Finset.sum_le_sum
        intro n _
        unfold wardDecay
        exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_of_lt Nat.lt_two_pow_self)
    _ ≤ ∑' n, (2 / 3 : ℝ) ^ n :=
        hgeom.sum_le_tsum _ (fun n _ => pow_nonneg (by norm_num) _)
    _ = (1 - 2 / 3)⁻¹ := tsum_geometric_of_lt_one (by norm_num) (by norm_num)
    _ = 3 := by norm_num

/-- The full ward series is bounded by the geometric series sum = 3. -/
theorem ward_tsum_le_three : ∑' n, wardDecay n ≤ 3 := by
  have hgeom : Summable (fun n : ℕ => (2 / 3 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hle : ∀ n, wardDecay n ≤ (2 / 3 : ℝ) ^ n := fun n => by
    unfold wardDecay
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (Nat.le_of_lt Nat.lt_two_pow_self)
  calc ∑' n, wardDecay n
      ≤ ∑' n, (2 / 3 : ℝ) ^ n := ward_decay_summable.tsum_le_tsum hle hgeom
    _ = (1 - 2 / 3)⁻¹ := tsum_geometric_of_lt_one (by norm_num) (by norm_num)
    _ = 3 := by norm_num

end TorusModel
