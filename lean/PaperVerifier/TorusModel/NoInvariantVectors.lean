/-
  Algebraic core of lem:no-invariant (B.3).  A shift-invariant vector
  in ℓ²(ℤ⁴) has ‖y‖² = |ℤ⁴| · ‖Y‖², infinite unless Y = 0.  The
  finite version records the norm-cardinality identity and its positivity
  consequence.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Positivity

namespace TorusModel

/-- A constant vector over a finite index set has squared norm equal to
    the cardinality times the value's squared norm. -/
theorem shift_invariant_norm_sq
    {ι : Type*} [Fintype ι]
    (c : ℝ) :
    ∑ _i : ι, c ^ 2 = (Fintype.card ι : ℝ) * c ^ 2 := by
  simp [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

/-- A nonzero constant vector has strictly positive total squared norm. -/
theorem shift_invariant_norm_pos
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (c : ℝ) (hc : c ≠ 0) :
    0 < ∑ _i : ι, c ^ 2 := by
  rw [shift_invariant_norm_sq]
  have h1 : (0 : ℝ) < Fintype.card ι := Nat.cast_pos.mpr Fintype.card_pos
  have h2 : (0 : ℝ) < c ^ 2 := by positivity
  exact mul_pos h1 h2

/-- The total squared norm of a constant vector grows with the number of
    summands.  For countably many sites this diverges to infinity unless
    the common component vanishes. -/
theorem shift_invariant_norm_monotone
    {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (c : ℝ) (hcard : Fintype.card ι₁ ≤ Fintype.card ι₂) :
    ∑ _i : ι₁, c ^ 2 ≤ ∑ _i : ι₂, c ^ 2 := by
  rw [shift_invariant_norm_sq, shift_invariant_norm_sq]
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hcard) (sq_nonneg c)

end TorusModel
