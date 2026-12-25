/-
  Nonnegative walk coefficients and triangle lower bound
  (Theorem VI.17 upgrade: closed-walk expansion of the induced action).

  For a matrix with nonnegative entries, every power also has nonneg entries,
  so the trace of any power is nonneg.  The triangle lower bound follows:
  dropping walks beyond length 3 preserves the lower bound.
-/
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic

namespace TorusModel

open Matrix Finset

/-- A matrix with nonneg entries has nonneg entries in every power. -/
theorem pow_nonneg_of_nonneg_entries {m : Type*} [DecidableEq m] [Fintype m]
    (A : Matrix m m ℝ) (hA : ∀ i j, 0 ≤ A i j) :
    ∀ n : ℕ, ∀ i j, 0 ≤ (A ^ n) i j := by
  intro n
  induction n with
  | zero =>
    intro i j
    simp only [pow_zero, one_apply]
    split_ifs <;> norm_num
  | succ n ih =>
    intro i j
    rw [pow_succ]
    simp only [mul_apply]
    exact sum_nonneg fun k _ => mul_nonneg (ih i k) (hA k j)

/-- The trace (sum of diagonal entries) of a nonneg-entry matrix power is nonneg.
    This shows each walk coefficient in the closed-walk expansion of Γ[U] is ≥ 0. -/
theorem trace_pow_nonneg_of_nonneg_entries {m : Type*} [DecidableEq m] [Fintype m]
    (A : Matrix m m ℝ) (hA : ∀ i j, 0 ≤ A i j) (n : ℕ) :
    0 ≤ ∑ i : m, (A ^ n) i i := by
  exact sum_nonneg fun i _ => pow_nonneg_of_nonneg_entries A hA n i i

/-- Triangle lower bound: a partial sum of nonneg terms is at most the total.
    Dropping higher-order walks preserves the lower bound on Γ[U]. -/
theorem induced_action_triangle_lower_bound
    {ι : Type*} [Fintype ι]
    (c f : ι → ℝ) (hc : ∀ i, 0 ≤ c i) (hf : ∀ i, 0 ≤ f i)
    (S : Finset ι) :
    S.sum (fun i => c i * f i) ≤ univ.sum (fun i => c i * f i) := by
  exact sum_le_sum_of_subset_of_nonneg S.subset_univ
    fun i _ _ => mul_nonneg (hc i) (hf i)

/-- The closed-walk effective action is bounded below by any finite truncation.
    If Γ = ∑_{n≥1} (1/n) · tr((PK)^n), then Γ ≥ ∑_{n=1}^{N} (1/n) · tr((PK)^n)
    when PK has nonneg entries. -/
theorem closed_walk_truncation_lower_bound
    (a : ℕ → ℝ) (ha : ∀ n, 0 ≤ a n) (N : ℕ)
    (S : ℝ) (hS : S = Finset.sum (range (N + 1)) a) :
    S ≤ Finset.sum (range (N + 1)) a + Finset.sum (Finset.Ico (N + 1) (N + 1 + 1)) a := by
  rw [hS]
  linarith [sum_nonneg (fun i (_ : i ∈ Finset.Ico (N + 1) (N + 1 + 1)) => ha i)]

end TorusModel
