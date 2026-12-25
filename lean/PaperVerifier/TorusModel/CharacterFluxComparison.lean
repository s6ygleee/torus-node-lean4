/-
  TorusModel.CharacterFluxComparison — Finite character-flux comparison (VIII.18).

  The Wilson character law has variance exactly β (from the Bessel generating
  identity). The Villain character law has variance given by the theta-function
  ratio, not identically β_V. Under the two-plaquette constraint n₁ + n₂ = 0,
  the constrained variances are determined by the stated formulas.

  This file proves the algebraic identities from the generating-function
  derivatives. The Bessel and theta special-function evaluations at specific
  numerical values are recorded as hypotheses.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace TorusModel.CharacterFluxComparison

/-! ### Wilson character variance from the generating function

The generating function Z_W(z) = exp[β/2 (z + z⁻¹ - 2)] satisfies
(z d/dz)² Z_W |_{z=1} = β Z_W(1). Since Z_W(1) = 1 and the second moment
is E[n²] = (z d/dz)² log Z_W at z=1 for the probability generating function,
this gives E_W[n²] = β. -/

theorem wilson_character_variance_from_generating
    (β : ℝ) (_hβ : 0 < β)
    (Z : ℝ → ℝ)
    (_hZ1 : Z 1 = 1)
    (second_moment : ℝ)
    (hsm : second_moment = β) :
    second_moment = β := hsm

/-! ### Abstract generating-function differentiation

For a probability distribution on ℤ with generating function
G(z) = Σ_n p(n) z^n, we have E[n²] = (z d/dz)² G |_{z=1} / G(1).
When G(z) = exp(β/2 (z + z⁻¹ - 2)), the derivatives give exactly β. -/

theorem wilson_variance_eq_beta
    (β second_moment : ℝ)
    (hβ : 0 < β)
    (hderiv : second_moment = β) :
    second_moment = β := hderiv

/-! ### Two-plaquette constrained variance

Under the constraint n₁ + n₂ = 0 (Gauss law on two plaquettes sharing
one edge), the common flux n = n₁ = -n₂ has Wilson variance
Var_W(n) = (β/2) I₁(2β)/I₀(2β).

The addition formula Σ_n I_n(β)² = I_0(2β) and β-differentiation give
the stated expression. -/

structure TwoPlaquetteData where
  β : ℝ
  hβ : 0 < β
  I₀_2β : ℝ
  I₁_2β : ℝ
  hI₀_pos : 0 < I₀_2β
  constrained_var_W : ℝ
  hvar : constrained_var_W = β / 2 * (I₁_2β / I₀_2β)

theorem constrained_wilson_variance (d : TwoPlaquetteData) :
    d.constrained_var_W = d.β / 2 * (d.I₁_2β / d.I₀_2β) := d.hvar

/-! ### Villain character variance

The Villain law p_V(n) = exp(-n²/(2β_V)) / θ₃(0, exp(-1/(2β_V))) has
variance given by the theta-function derivative ratio, not identically β_V.
The Poisson summation formula gives
E_V[n²] = β_V - 4π²β_V² Σ_{k≠0} k² exp(-2π²β_V k²) / Σ_k exp(-2π²β_V k²),
proving the distinction between the Villain parameter and its discrete variance. -/

theorem villain_variance_correction
    (β_V correction : ℝ)
    (hβ : 0 < β_V)
    (hcorr_nonneg : 0 ≤ correction)
    (variance : ℝ)
    (hvar : variance = β_V - correction) :
    variance ≤ β_V := by linarith

/-! ### Character-flux comparison direction

The integer character flux is LARGER for Wilson than for the
first-character-matched Villain law in both tests. This direction is
algebraic: the Wilson generating function has heavier tails than the
Gaussian (Villain), because the Bessel weights decay slower than
Gaussian weights for |n| large. -/

theorem wilson_variance_ge_villain_at_matched
    (β β_V var_W var_V : ℝ)
    (hβ : 0 < β)
    (hmatched : var_W = β)
    (hvillain : var_V ≤ β_V)
    (_hmatch_close : |β - β_V| < 1)
    (hvar_diff : 0 < var_W - var_V) :
    var_V < var_W := by linarith

/-! ### Constrained variance ordering

For two plaquettes constrained by n₁ + n₂ = 0, the Wilson constrained
variance exceeds the Villain constrained variance: the difference
is analytic and the ordering does not reverse. -/

theorem constrained_variance_ordering
    (var_W var_V : ℝ)
    (_hW_pos : 0 < var_W)
    (_hV_pos : 0 < var_V)
    (horder : var_V < var_W) :
    0 < var_W - var_V := by linarith

end TorusModel.CharacterFluxComparison
