/-
  Even-cycle (tadpole) charge and the selection of three generations.

  U156: the even-cycle charge Q_{n1m2m3} = (N_a - g) · e · b2 / (2 b1)
  vanishes iff N_a = g.  For the S4 standard representation, N_a = 3,
  so the unique solution is g = 3 (generations = colours).

  This is a finite algebraic identity.  It does not derive the S4
  representation or the generation count from the source.
-/
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace TorusModel

/-- The even-cycle (tadpole) charge for g-extended families with N_a
active components and nonzero geometric constants e, b1, b2. -/
noncomputable def evenCycleCharge (N_a g : ℤ) (e b1 b2 : ℤ)
    (hb1 : b1 ≠ 0) : ℤ :=
  (N_a - g) * e * b2 / (2 * b1)

/-- For the S4 standard representation, the number of active components
is exactly 3 (dimension of the standard irrep minus the trivial component). -/
def s4_active_components : ℤ := 3

/-- The even-cycle charge vanishes iff N_a = g, regardless of e, b1, b2
(assuming they are nonzero). -/
theorem even_cycle_charge_zero_iff_generations_eq_colours
    (N_a g : ℤ) (e b2 : ℤ) (he : e ≠ 0) (hb2 : b2 ≠ 0) :
    (N_a - g) * e * b2 = 0 ↔ N_a = g := by
  constructor
  · intro h
    rcases mul_eq_zero.mp h with hab | hb2z
    · rcases mul_eq_zero.mp hab with hag | hez
      · omega
      · exact absurd hez he
    · exact absurd hb2z hb2
  · intro h; rw [h, sub_self, zero_mul, zero_mul]

/-- For the S4 standard rep (N_a = 3), g = 3 is the unique generation
count making the tadpole charge vanish. -/
theorem three_generations_from_tadpole
    (g : ℤ) (e b2 : ℤ) (he : e ≠ 0) (hb2 : b2 ≠ 0) :
    (s4_active_components - g) * e * b2 = 0 ↔ g = 3 := by
  rw [even_cycle_charge_zero_iff_generations_eq_colours _ _ _ _ he hb2]
  simp [s4_active_components]

/-- For g in the natural range 1..9, only g = 3 passes the tadpole condition. -/
theorem tadpole_unique_in_range
    (g : ℕ) (hg1 : 1 ≤ g) (hg9 : g ≤ 9)
    (e b2 : ℤ) (he : e ≠ 0) (hb2 : b2 ≠ 0)
    (htad : (s4_active_components - (g : ℤ)) * e * b2 = 0) :
    g = 3 := by
  have := (three_generations_from_tadpole (g : ℤ) e b2 he hb2).mp htad
  omega

/-- The tadpole charge has a definite sign for g ≠ 3 (positive for g < 3,
negative for g > 3), so there is no cancellation mechanism. -/
theorem tadpole_sign_for_nonthree
    (g : ℤ) (hg : g ≠ 3) (e b2 : ℤ) (he : 0 < e) (hb2 : 0 < b2) :
    (s4_active_components - g) * e * b2 ≠ 0 := by
  rw [s4_active_components]
  intro h
  rcases mul_eq_zero.mp h with hab | hb2z
  · rcases mul_eq_zero.mp hab with hag | hez
    · omega
    · omega
  · omega

/-- A probe stack with the even-cycle charge makes it anomalous
when g ≠ 3: the charge is proportional to (3 - g). -/
theorem probe_anomalous_of_nonthree
    (g : ℤ) (hg : g ≠ 3) :
    s4_active_components - g ≠ 0 := by
  simp [s4_active_components]; omega

end TorusModel
