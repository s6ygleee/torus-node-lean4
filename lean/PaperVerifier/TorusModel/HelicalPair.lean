/-
  Exact algebraic core of the helical-pair statement.

  The rotating-wave interpretation and the adiabatic force law are physical
  inputs.  The two identities below are the finite calculations used in that
  argument: equal squared distances pick out the imaginary axis, and the
  displayed logarithmic derivative vanishes only at the square torus.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace TorusModel

theorem helical_equal_frequency
    (x y : Real) :
    Iff ((x - 1) ^ 2 + y ^ 2 = (x + 1) ^ 2 + y ^ 2) (x = 0) := by
  constructor
  · intro h
    nlinarith
  · intro hx
    nlinarith

theorem helical_square_equilibrium
    (y : Real) (hy : 0 < y) :
    Iff (y ^ 2 / (1 + y ^ 2) - (1 / 2 : Real) = 0) (y = 1) := by
  have hden : 0 < 1 + y ^ 2 := by nlinarith [sq_nonneg y]
  constructor
  · intro h
    field_simp [ne_of_gt hden] at h
    nlinarith
  · intro h
    subst y
    norm_num

/-- The log-force on log y: y²/(1+y²) - 1/2.
    This is positive when y > 1 and negative when 0 < y < 1,
    confirming that y = 1 (square torus) is a stable equilibrium. -/
theorem helical_force_positive_above_square
    (y : Real) (hy : 1 < y) :
    0 < y ^ 2 / (1 + y ^ 2) - (1 / 2 : Real) := by
  have hden : (0 : Real) < 1 + y ^ 2 := by nlinarith [sq_nonneg y]
  have hne : (1 : Real) + y ^ 2 ≠ 0 := ne_of_gt hden
  have hid : y ^ 2 / (1 + y ^ 2) - 1 / 2 = (y ^ 2 - 1) / (2 * (1 + y ^ 2)) := by
    field_simp [hne]; ring
  rw [hid]
  exact div_pos (by nlinarith) (by nlinarith [sq_nonneg y])

theorem helical_force_negative_below_square
    (y : Real) (hy0 : 0 < y) (hy1 : y < 1) :
    y ^ 2 / (1 + y ^ 2) - (1 / 2 : Real) < 0 := by
  have hden : (0 : Real) < 1 + y ^ 2 := by nlinarith [sq_nonneg y]
  have hne : (1 : Real) + y ^ 2 ≠ 0 := ne_of_gt hden
  have hid : y ^ 2 / (1 + y ^ 2) - 1 / 2 = (y ^ 2 - 1) / (2 * (1 + y ^ 2)) := by
    field_simp [hne]; ring
  rw [hid]
  exact div_neg_of_neg_of_pos (by nlinarith) (by nlinarith [sq_nonneg y])

/-- Combined: the helical pair has a unique equilibrium at y=1
    and the force is restoring. -/
theorem helical_pair_stable_equilibrium
    (y : Real) (hy : 0 < y) :
    (y ^ 2 / (1 + y ^ 2) - (1 / 2 : Real) = 0 ↔ y = 1) ∧
    (1 < y → 0 < y ^ 2 / (1 + y ^ 2) - (1 / 2 : Real)) ∧
    (y < 1 → y ^ 2 / (1 + y ^ 2) - (1 / 2 : Real) < 0) := by
  exact ⟨helical_square_equilibrium y hy,
    fun h => helical_force_positive_above_square y h,
    fun h => helical_force_negative_below_square y hy h⟩

/-- Equal frequency characterization: modes (1,1) and (1,-1)
    have equal squared distance iff Re τ = 0. -/
theorem helical_rectangular_characterization (x y : Real) :
    (x - 1) ^ 2 + y ^ 2 = (x + 1) ^ 2 + y ^ 2 ↔ x = 0 :=
  helical_equal_frequency x y

end TorusModel
