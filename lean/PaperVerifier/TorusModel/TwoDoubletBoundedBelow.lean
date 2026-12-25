import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

/-!
Two-doublet quartic potential with `λ₅ = 0` in the orbit variables
`x = |Φ₁|²`, `y = |Φ₂|²`, `z = |Φ₁†Φ₂|²` (so `x, y ≥ 0` and `0 ≤ z ≤ x y`):
`V = λ₁/2 x² + λ₂/2 y² + λ₃ x y + λ₄ z`.
It is non-negative on the whole orbit domain exactly when
`λ₁ ≥ 0`, `λ₂ ≥ 0`, `λ₃ + √(λ₁λ₂) ≥ 0` and `λ₃ + λ₄ + √(λ₁λ₂) ≥ 0`.
-/

namespace TorusModel.TwoDoublet

noncomputable def V (l1 l2 l3 l4 x y z : ℝ) : ℝ :=
  l1 / 2 * x ^ 2 + l2 / 2 * y ^ 2 + l3 * x * y + l4 * z

/-- Copositivity of a symmetric 2×2 quadratic form `l1/2 x² + l2/2 y² + c x y`. -/
theorem copositive_iff (l1 l2 c : ℝ) :
    (∀ x y : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ l1 / 2 * x ^ 2 + l2 / 2 * y ^ 2 + c * x * y) ↔
      0 ≤ l1 ∧ 0 ≤ l2 ∧ 0 ≤ c + Real.sqrt (l1 * l2) := by
  constructor
  · intro h
    have h1 : 0 ≤ l1 := by have := h 1 0 (by norm_num) le_rfl; nlinarith
    have h2 : 0 ≤ l2 := by have := h 0 1 le_rfl (by norm_num); nlinarith
    refine ⟨h1, h2, ?_⟩
    by_contra hc
    push Not at hc
    rcases (eq_or_lt_of_le h1) with h1z | h1p
    · -- l1 = 0: take y = 1, x = t large
      subst h1z
      simp at hc
      have hc' : c < 0 := hc
      have := h ((l2 + 1) / (-c)) 1 (by
        apply div_nonneg <;> linarith) (by norm_num)
      have hc0 : -c ≠ 0 := by linarith
      have hx : c * ((l2 + 1) / (-c)) = -(l2 + 1) := by
        rw [mul_div_assoc', div_eq_iff hc0]; ring
      nlinarith [hx]
    rcases (eq_or_lt_of_le h2) with h2z | h2p
    · subst h2z
      simp at hc
      have hc' : c < 0 := hc
      have := h 1 ((l1 + 1) / (-c)) (by norm_num) (by
        apply div_nonneg <;> linarith)
      have hc0 : -c ≠ 0 := by linarith
      have hx : c * 1 * ((l1 + 1) / (-c)) = -(l1 + 1) := by
        rw [mul_one, mul_div_assoc', div_eq_iff hc0]; ring
      nlinarith [hx]
    · -- both positive: x = √l2, y = √l1
      have s1 := Real.sq_sqrt h1; have s2 := Real.sq_sqrt h2
      have hs : Real.sqrt (l1 * l2) = Real.sqrt l1 * Real.sqrt l2 := Real.sqrt_mul h1 l2
      have p1 : 0 < Real.sqrt l1 := Real.sqrt_pos.mpr h1p
      have p2 : 0 < Real.sqrt l2 := Real.sqrt_pos.mpr h2p
      have := h (Real.sqrt l2) (Real.sqrt l1) p2.le p1.le
      have key : l1 / 2 * Real.sqrt l2 ^ 2 + l2 / 2 * Real.sqrt l1 ^ 2
          + c * Real.sqrt l2 * Real.sqrt l1
          = Real.sqrt l1 * Real.sqrt l2 * (c + Real.sqrt l1 * Real.sqrt l2) := by
        rw [s1, s2]; nlinarith [s1, s2]
      rw [key] at this
      rw [hs] at hc
      have hp := mul_pos p1 p2
      nlinarith [mul_lt_mul_of_pos_left hc hp]
  · rintro ⟨h1, h2, hc⟩ x y hx hy
    have s1 := Real.sq_sqrt h1; have s2 := Real.sq_sqrt h2
    have hs : Real.sqrt (l1 * l2) = Real.sqrt l1 * Real.sqrt l2 := Real.sqrt_mul h1 l2
    rw [hs] at hc
    have amgm : Real.sqrt l1 * Real.sqrt l2 * (x * y) ≤ l1 / 2 * x ^ 2 + l2 / 2 * y ^ 2 := by
      nlinarith [sq_nonneg (Real.sqrt l1 * x - Real.sqrt l2 * y), s1, s2]
    nlinarith [mul_nonneg hx hy]

/-- Boundedness below of the two-doublet D-term-type potential on the orbit domain. -/
theorem boundedBelow_iff (l1 l2 l3 l4 : ℝ) :
    (∀ x y z : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ z → z ≤ x * y → 0 ≤ V l1 l2 l3 l4 x y z) ↔
      0 ≤ l1 ∧ 0 ≤ l2 ∧ 0 ≤ l3 + Real.sqrt (l1 * l2) ∧
        0 ≤ l3 + l4 + Real.sqrt (l1 * l2) := by
  constructor
  · intro h
    obtain ⟨a, b, c⟩ := (copositive_iff l1 l2 l3).mp (fun x y hx hy => by
      have := h x y 0 hx hy le_rfl (mul_nonneg hx hy); simpa [V] using this)
    obtain ⟨-, -, d⟩ := (copositive_iff l1 l2 (l3 + l4)).mp (fun x y hx hy => by
      have := h x y (x * y) hx hy (mul_nonneg hx hy) le_rfl; simp only [V] at this; nlinarith)
    exact ⟨a, b, c, by linarith⟩
  · rintro ⟨h1, h2, h3, h4⟩ x y z hx hy hz hzxy
    have A := (copositive_iff l1 l2 l3).mpr ⟨h1, h2, h3⟩ x y hx hy
    have B := (copositive_iff l1 l2 (l3 + l4)).mpr ⟨h1, h2, by linarith⟩ x y hx hy
    -- V is affine in z on [0, x y]: a convex combination of the two endpoint values
    simp only [V]
    rcases le_or_gt 0 l4 with hl | hl
    · nlinarith [mul_nonneg hl hz]
    · nlinarith [mul_le_mul_of_nonpos_left hzxy hl.le]

/-- The tree-level D-term values sit exactly on the D-flat boundary. -/
theorem dterm_on_flat_boundary (g2 gY : ℝ) :
    let l1 := (g2 ^ 2 + gY ^ 2) / 4
    (g2 ^ 2 - gY ^ 2) / 4 + (-(g2 ^ 2) / 2) + Real.sqrt (l1 * l1) = 0 := by
  intro l1
  have hl : 0 ≤ l1 := by positivity
  rw [Real.sqrt_mul_self hl]; ring

end TorusModel.TwoDoublet
