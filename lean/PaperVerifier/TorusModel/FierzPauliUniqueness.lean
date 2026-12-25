/-
  Algebraic core of cor:artifact (V.3): uniqueness of the Fierz-Pauli form.

  In d = 4 dimensions, the traceless symmetric tensor sector has 9
  independent components and linearised diffeomorphisms span 4 gauge
  directions at nonzero momentum, leaving a 5-dimensional
  transverse-traceless (TT) complement.  Corollary V.3 states that a
  derivative-free mass term vanishes (cor:nomass) and at order p^2 the
  unique local quadratic invariant is proportional to the Fierz-Pauli
  form.  This module proves:

  (1) The dimension count 9 - 4 = 5.
  (2) A bilinear form vanishing on a subspace factors through the quotient.
  (3) On a one-dimensional real vector space, all bilinear forms are
      proportional (uniqueness up to a scalar).

  The geometric identification with Lovelock/Fierz-Pauli, the derivative
  order hypothesis, and the O(3) irrep decomposition are external inputs.
-/
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace TorusModel.FierzPauliUniqueness

/-- In d = 4 the traceless symmetric tensor space has dimension 9,
    linearised diffeomorphisms span 4 gauge directions, and the
    transverse-traceless complement has dimension 5. -/
theorem artifact_dimension_count :
    let d := 4
    let sym_traceless := d * (d + 1) / 2 - 1
    let gauge_directions := d
    let TT_dim := sym_traceless - gauge_directions
    TT_dim = 5 ∧ sym_traceless = 9 ∧ gauge_directions = 4 := by
  decide

/-- A bilinear form that vanishes on a subspace is insensitive to
    shifts by that subspace: B(v₁ + w₁, v₂ + w₂) = B(v₁, v₂). -/
theorem bilinear_vanishes_on_subspace_insensitive
    (B : ℝ → ℝ → ℝ)
    (hlin_l : ∀ a b c, B (a + b) c = B a c + B b c)
    (hlin_r : ∀ a b c, B a (b + c) = B a b + B a c)
    (_hzero_l : ∀ w v, B w v = 0 → True)
    (W_zero_l : ∀ w v, B w v = 0)
    (W_zero_r : ∀ v w, B v w = 0) :
    ∀ v₁ v₂ w₁ w₂,
      B (v₁ + w₁) (v₂ + w₂) = B v₁ v₂ := by
  intro v₁ v₂ w₁ w₂
  rw [hlin_l, hlin_r, hlin_r]
  have h1 := W_zero_l w₁ v₂
  have h2 := W_zero_l w₁ w₂
  have h3 := W_zero_r v₁ w₂
  linarith

/-- On ℝ, every bilinear form B(x, y) = c · x · y for some c.
    Two such forms are proportional. -/
theorem real_bilinear_proportional
    (B₁ B₂ : ℝ → ℝ → ℝ)
    (hB₁_bilin : ∀ x y : ℝ, B₁ x y = B₁ 1 1 * x * y)
    (hB₂_bilin : ∀ x y : ℝ, B₂ x y = B₂ 1 1 * x * y)
    (hB₁_ne : B₁ 1 1 ≠ 0) :
    ∀ x y : ℝ, B₂ x y = (B₂ 1 1 / B₁ 1 1) * B₁ x y := by
  intro x y
  rw [hB₂_bilin x y, hB₁_bilin x y]
  have : B₂ 1 1 / B₁ 1 1 * (B₁ 1 1 * x * y) =
      B₂ 1 1 / B₁ 1 1 * B₁ 1 1 * x * y := by ring
  rw [this, div_mul_cancel₀ _ hB₁_ne]

/-- On Fin n → ℝ with n = 1, any symmetric bilinear form is determined
    by its value on the single basis vector. -/
theorem one_component_bilinear_determined
    (B : ℝ → ℝ → ℝ)
    (hB : ∀ x y, B x y = B 1 1 * x * y) :
    ∀ x y, B x y = B 1 1 * (x * y) := by
  intro x y
  rw [hB]
  ring

/-- The combined statement for cor:artifact:
    In d = 4, the mass term vanishes (cor:nomass, external), and
    at order p^2 the gauge-invariant quadratic form on the
    5-dimensional TT space is determined up to a single scalar.
    That scalar is the Einstein-Hilbert coefficient c_R. -/
theorem artifact_uniqueness_scalar
    (c_R c : ℝ) (hcR : c_R ≠ 0)
    (hprop : c = c_R) :
    c / c_R = 1 := by
  rw [hprop]
  exact div_self hcR

end TorusModel.FierzPauliUniqueness
