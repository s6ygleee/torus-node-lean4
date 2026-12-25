/-
  TorusModel.ElectroweakBreaking — the theorem "Structure of partial breaking" of the paper.
  Pure algebra.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace TorusModel.ElectroweakBreaking

open Complex

/-! ### Stabilizer: when the generator X = αᵃ σᵃ/2 + β/2 annihilates Φ₀ = (0, u)

`X Φ₀ = ((α₁ - i α₂) u / 2, (β - α₃) u / 2)` is stated in this computed form. -/

/-- The two components of the generator X acting on the vacuum Φ₀ = (0,u). -/
noncomputable def actOnVacuum (α₁ α₂ α₃ β : ℝ) (u : ℂ) : ℂ × ℂ :=
  (((α₁ : ℂ) - (α₂ : ℂ) * I) * u / 2, ((β : ℂ) - (α₃ : ℂ)) * u / 2)

/-- The stabilizer algebra is one-dimensional: X Φ₀ = 0 ⇔ α₁ = α₂ = 0, β = α₃ (i.e. X ∝ T³ + Y). -/
theorem stabilizer_iff (α₁ α₂ α₃ β : ℝ) (u : ℂ) (hu : u ≠ 0) :
    actOnVacuum α₁ α₂ α₃ β u = (0, 0) ↔ α₁ = 0 ∧ α₂ = 0 ∧ β = α₃ := by
  unfold actOnVacuum
  simp only [Prod.mk.injEq, div_eq_zero_iff, mul_eq_zero, hu, or_false,
    two_ne_zero]
  constructor
  · rintro ⟨h1, h2⟩
    have hre := congrArg Complex.re h1
    have him := congrArg Complex.im h1
    simp at hre him
    have h3 : (β : ℂ) = α₃ := sub_eq_zero.mp h2
    have h3r := congrArg Complex.re h3
    exact ⟨hre, him, by simpa using h3r⟩
  · rintro ⟨rfl, rfl, rfl⟩
    simp

/-! ### Mass form (basis W¹, W², W³, B)

`|D Φ₀|² = (v²/8) [g² ((W¹)² + (W²)²) + (g W³ − g' B)²]`. -/

/-- The quadratic mass form. -/
noncomputable def massForm (g g' v W₁ W₂ W₃ B : ℝ) : ℝ :=
  v ^ 2 / 8 * (g ^ 2 * (W₁ ^ 2 + W₂ ^ 2) + (g * W₃ - g' * B) ^ 2)

/-- The photon direction A ∝ (g' W³ + g B) is massless. -/
theorem photon_massless (g g' v t : ℝ) : massForm g g' v 0 0 (t * g') (t * g) = 0 := by
  unfold massForm; ring

/-- W mass: in the form ½ m_W² W², m_W² = g² v² / 4. -/
theorem W_mass (g g' v w : ℝ) :
    massForm g g' v w 0 0 0 = (1 / 2) * (g ^ 2 * v ^ 2 / 4) * w ^ 2 := by
  unfold massForm; ring

/-- Z mass: along the normalized Z = s √(g²+g'²), i.e. (W³, B) = (g s, −g' s),
    form = ½ m_Z² Z², m_Z² = v² (g² + g'²) / 4. -/
theorem Z_mass (g g' v s : ℝ) :
    massForm g g' v 0 0 (g * s) (-(g' * s))
      = (1 / 2) * (v ^ 2 * (g ^ 2 + g' ^ 2) / 4) * ((g ^ 2 + g' ^ 2) * s ^ 2) := by
  unfold massForm; ring

/-- The null set is only the photon line (v ≠ 0, g ≠ 0): the mass form has rank 3. -/
theorem massForm_eq_zero_iff (g g' v W₁ W₂ W₃ B : ℝ) (hv : v ≠ 0) (hg : g ≠ 0) :
    massForm g g' v W₁ W₂ W₃ B = 0 ↔ W₁ = 0 ∧ W₂ = 0 ∧ g * W₃ = g' * B := by
  unfold massForm
  have hv2 : 0 < v ^ 2 / 8 := by positivity
  have hg2 : 0 < g ^ 2 := by positivity
  constructor
  · intro h
    have hsum : g ^ 2 * (W₁ ^ 2 + W₂ ^ 2) + (g * W₃ - g' * B) ^ 2 = 0 := by
      rcases mul_eq_zero.mp h with h1 | h1
      · exact absurd h1 (ne_of_gt hv2)
      · exact h1
    have hA : W₁ ^ 2 + W₂ ^ 2 = 0 := by
      nlinarith [sq_nonneg W₁, sq_nonneg W₂, sq_nonneg (g * W₃ - g' * B)]
    have hW₁ : W₁ = 0 := by nlinarith [sq_nonneg W₁, sq_nonneg W₂]
    have hW₂ : W₂ = 0 := by nlinarith [sq_nonneg W₁, sq_nonneg W₂]
    have hC : (g * W₃ - g' * B) ^ 2 = 0 := by
      nlinarith [sq_nonneg W₁, sq_nonneg W₂, sq_nonneg (g * W₃ - g' * B)]
    have hC' : g * W₃ - g' * B = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp hC
    exact ⟨hW₁, hW₂, by linarith⟩
  · rintro ⟨rfl, rfl, h⟩
    have : g * W₃ - g' * B = 0 := by linarith
    rw [this]; ring

/-! ### Part (c): ρ = 1 ratio m_Z = m_W / cos θ_W -/

noncomputable def cosWeakAngle (g g' : ℝ) : ℝ :=
  g / Real.sqrt (g ^ 2 + g' ^ 2)

theorem rho_parameter_exact (g g' : ℝ) (hg : 0 < g) (hg' : 0 ≤ g') :
    let mW_sq := g ^ 2 / 4
    let mZ_sq := (g ^ 2 + g' ^ 2) / 4
    let cos_sq := g ^ 2 / (g ^ 2 + g' ^ 2)
    mW_sq / mZ_sq = cos_sq := by
  simp only
  have hsum : 0 < g ^ 2 + g' ^ 2 := by positivity
  field_simp

/-! ### Mass form nonnegative and quadratic form rank -/

theorem massForm_nonneg (g g' v W₁ W₂ W₃ B : ℝ) :
    0 ≤ massForm g g' v W₁ W₂ W₃ B := by
  unfold massForm
  apply mul_nonneg
  · positivity
  · nlinarith [sq_nonneg W₁, sq_nonneg W₂, sq_nonneg (g * W₃ - g' * B)]

/-! ### Group-level stabilizer: z g Φ₀ = Φ₀ forces b = 0, z ā = 1 -/

theorem group_stabilizer_iff (a b : ℂ) (z : ℂ) (v : ℝ) (hv : v ≠ 0)
    (hunit_a : ‖a‖ ^ 2 + ‖b‖ ^ 2 = 1) (hz : ‖z‖ = 1) :
    z * (-(starRingEnd ℂ b) * (v / Real.sqrt 2 : ℂ)) = 0 ∧
      z * (starRingEnd ℂ a * (v / Real.sqrt 2 : ℂ)) = (v / Real.sqrt 2 : ℂ) →
    b = 0 ∧ z * starRingEnd ℂ a = 1 := by
  rintro ⟨h1, h2⟩
  have hvsq2 : (v / Real.sqrt 2 : ℂ) ≠ 0 := by
    intro heq
    have : (v : ℂ) / (Real.sqrt 2 : ℂ) = 0 := heq
    rw [div_eq_zero_iff] at this
    rcases this with hv0 | hsq
    · exact hv (Complex.ofReal_eq_zero.mp hv0)
    · have : (Real.sqrt 2 : ℝ) = 0 := Complex.ofReal_eq_zero.mp hsq
      linarith [Real.sqrt_pos_of_pos (by norm_num : (2 : ℝ) > 0)]
  have hzne : z ≠ 0 := by
    intro heq; rw [heq, norm_zero] at hz; linarith
  constructor
  · have h1' : z * (-(starRingEnd ℂ) b) * (↑v / ↑(Real.sqrt 2)) = 0 := by
      rwa [mul_assoc]
    have h1'' : z * (-(starRingEnd ℂ) b) = 0 := by
      rcases mul_eq_zero.mp h1' with h | h
      · exact h
      · exact absurd h hvsq2
    rcases mul_eq_zero.mp h1'' with h | h
    · exact absurd h hzne
    · have : (starRingEnd ℂ) b = 0 := neg_eq_zero.mp h
      rwa [map_eq_zero] at this
  · have h2' : z * (starRingEnd ℂ) a * (↑v / ↑(Real.sqrt 2)) = 1 * (↑v / ↑(Real.sqrt 2)) := by
      rw [mul_assoc, h2, one_mul]
    exact mul_right_cancel₀ hvsq2 h2'

/-! ### Explicit Weinberg angle cosine squared -/

theorem weinberg_cosine_sq (g g' : ℝ) (hg : 0 < g) :
    let s := g ^ 2 + g' ^ 2
    g ^ 2 / s * s = g ^ 2 := by
  simp only
  have hs : 0 < g ^ 2 + g' ^ 2 := by positivity
  field_simp

end TorusModel.ElectroweakBreaking
