/-
  Parameter reduction of the declared disk rule on the misaligned quark
  family torus.

  For a triangle of lines `a, x, y` on a two-torus with direction vectors
  `v`, base points `p` and Wilson-line phases `θ`, the declared rule assigns
  the Gaussian width, the relative offset and the phase
    `λ = K |v_a × v_x| |v_a × v_y| / (2 |v_x × v_y| χ)`,
    `d = t(y) - t(x)` with `t(y) = ((p_y - p_a) × v_y) / (v_a × v_y)`,
    `ω = θ_a + θ_y (v_a × v_x)/(v_x × v_y) - θ_x (v_a × v_y)/(v_x × v_y)`.
  An orientifold image reflects `v` and `p` and reverses `θ`.

  For winding vectors `v = (n, m χ)` the cross products are `χ` times the
  integer intersection numbers, so `χ` cancels from `λ` and `ω`.  For the
  windings `a = (-1, -3/2)`, `b = (-1, -1/2)`, `c = (2, 0)` of the misaligned
  class, with arbitrary base points, shape `χ > 0`, Wilson lines and `K`, the
  four up- and down-type sectors depend only on the five numbers
  `K, P, C, W = θ_a - 3 θ_b, γ = θ_c`, and the down-type data are the
  up-type data with `(C, γ)` replaced by `(-C, -γ)`.  For every amplitude
  function of `(λ, d, ω)` the down-type Yukawa matrix is therefore the up-type
  matrix with the signs of `C` and `γ` reversed.

  The derivation of the area and phase formulas from the disk instanton, the
  theta-sum form of the amplitude and the identification of this class are
  inputs stated in the paper.  Intersection points along `a` are taken
  without reduction modulo one; the theta-sum amplitude is periodic in `d`.
-/
import Mathlib.Tactic

namespace TorusModel.QuarkDiskReduction

/-- Planar cross product. -/
def cross (u w : ℝ × ℝ) : ℝ := u.1 * w.2 - u.2 * w.1

/-- Orientifold reflection `(x, y) ↦ (x, -y)`. -/
def refl (u : ℝ × ℝ) : ℝ × ℝ := (u.1, -u.2)

/-- Direction vector of the winding `(n, m)` on a torus of shape `χ`. -/
def windingVec (χ n m : ℝ) : ℝ × ℝ := (n, m * χ)

theorem cross_windingVec (χ n m n' m' : ℝ) :
    cross (windingVec χ n m) (windingVec χ n' m') = χ * (n * m' - m * n') := by
  simp [cross, windingVec]; ring

theorem cross_refl (u w : ℝ × ℝ) : cross (refl u) (refl w) = - cross u w := by
  simp [cross, refl]; ring

/-- Gaussian width of the triangle `(a, x, y)`. -/
noncomputable def width (K χ : ℝ) (va vx vy : ℝ × ℝ) : ℝ :=
  K * |cross va vx| * |cross va vy| / (2 * |cross vx vy|) / χ

/-- Intersection parameter of `y` along `a`. -/
noncomputable def along (pa va py vy : ℝ × ℝ) : ℝ := cross (py - pa) vy / cross va vy

/-- Phase coefficient of the triangle `(a, x, y)`. -/
noncomputable def phase (θa θx θy : ℝ) (va vx vy : ℝ × ℝ) : ℝ :=
  θa + θy * cross va vx / cross vx vy - θx * cross va vy / cross vx vy

/-- The shape cancels from the width for winding vectors. -/
theorem width_windingVec (K χ : ℝ) (hχ : 0 < χ) (na ma nx mx ny my : ℝ) :
    width K χ (windingVec χ na ma) (windingVec χ nx mx) (windingVec χ ny my) =
      K * |na * mx - ma * nx| * |na * my - ma * ny| / (2 * |nx * my - mx * ny|) := by
  simp only [width, cross_windingVec, abs_mul, abs_of_pos hχ]
  by_cases h : nx * my - mx * ny = 0
  · simp [h]
  · have : |nx * my - mx * ny| ≠ 0 := abs_ne_zero.mpr h
    field_simp

/-- The shape cancels from the phase for winding vectors. -/
theorem phase_windingVec (θa θx θy χ : ℝ) (hχ : χ ≠ 0) (na ma nx mx ny my : ℝ) :
    phase θa θx θy (windingVec χ na ma) (windingVec χ nx mx) (windingVec χ ny my) =
      θa + θy * (na * mx - ma * nx) / (nx * my - mx * ny)
        - θx * (na * my - ma * ny) / (nx * my - mx * ny) := by
  simp only [phase, cross_windingVec]
  by_cases h : nx * my - mx * ny = 0
  · simp [h]
  · field_simp

/-! ### The misaligned class -/

/-- Raw data on the family torus: shape, Kähler factor, base points of the
three stacks and their Wilson-line phases. -/
structure RawData where
  χ : ℝ
  K : ℝ
  pa : ℝ × ℝ
  pb : ℝ × ℝ
  pc : ℝ × ℝ
  θa : ℝ
  θb : ℝ
  θc : ℝ

namespace RawData

variable (r : RawData)

noncomputable def va : ℝ × ℝ := windingVec r.χ (-1) (-3/2)
noncomputable def vb : ℝ × ℝ := windingVec r.χ (-1) (-1/2)
noncomputable def vc : ℝ × ℝ := windingVec r.χ 2 0

/-- Sector data `(λ, d, ω)` of the triangle `(a, x, y)`. -/
noncomputable def sector (vx px : ℝ × ℝ) (θx : ℝ) (vy py : ℝ × ℝ) (θy : ℝ) : ℝ × ℝ × ℝ :=
  (width r.K r.χ r.va vx vy, along r.pa r.va py vy - along r.pa r.va px vx,
    phase r.θa θx θy r.va vx vy)

/-- Up-type sectors `(b, c)` and `(b*, c)`, down-type sectors `(b, c*)` and `(b*, c*)`. -/
noncomputable def upAB : ℝ × ℝ × ℝ := r.sector r.vb r.pb r.θb r.vc r.pc r.θc
noncomputable def upABs : ℝ × ℝ × ℝ :=
  r.sector (refl r.vb) (refl r.pb) (-r.θb) r.vc r.pc r.θc
noncomputable def downAB : ℝ × ℝ × ℝ :=
  r.sector r.vb r.pb r.θb (refl r.vc) (refl r.pc) (-r.θc)
noncomputable def downABs : ℝ × ℝ × ℝ :=
  r.sector (refl r.vb) (refl r.pb) (-r.θb) (refl r.vc) (refl r.pc) (-r.θc)

/-- The five invariants. -/
noncomputable def P : ℝ :=
  - cross r.pa r.vc / cross r.va r.vc - along r.pa r.va r.pb r.vb
noncomputable def C : ℝ := - cross r.pc r.vc / cross r.va r.vc
def W : ℝ := r.θa - 3 * r.θb
def γ : ℝ := r.θc

end RawData

theorem cross_sub_left (u w v : ℝ × ℝ) : cross (u - w) v = cross u v - cross w v := by
  simp [cross]; ring

/-- Exact five-number form of the four sectors. -/
theorem sectors_five_numbers (r : RawData) (hχ : 0 < r.χ) :
    r.upAB = (3 * r.K / 2, r.P - r.C, r.W - r.γ) ∧
    r.upABs = (3 * r.K, -r.P / 2 - r.C, r.W + 2 * r.γ) ∧
    r.downAB = (3 * r.K / 2, r.P + r.C, r.W + r.γ) ∧
    r.downABs = (3 * r.K, -r.P / 2 + r.C, r.W - 2 * r.γ) := by
  have hχ' : r.χ ≠ 0 := ne_of_gt hχ
  have c1 : cross r.va r.vb = -r.χ := by
    simp [cross, RawData.va, RawData.vb, windingVec]; ring
  have c2 : cross r.va (refl r.vb) = -(2 * r.χ) := by
    simp [cross, refl, RawData.va, RawData.vb, windingVec]; ring
  have c3 : cross r.va r.vc = 3 * r.χ := by
    simp [cross, RawData.va, RawData.vc, windingVec]; ring
  have c4 : cross r.vb r.vc = r.χ := by
    simp [cross, RawData.vb, RawData.vc, windingVec]; ring
  have c5 : cross (refl r.vb) r.vc = -r.χ := by
    simp [cross, refl, RawData.vb, RawData.vc, windingVec]; ring
  have rc : refl r.vc = r.vc := by
    simp [refl, RawData.vc, windingVec]
  have cpc : cross (refl r.pc) r.vc = - cross r.pc r.vc := by
    simp [cross, refl, RawData.vc, windingVec]
  have cpb : cross (refl r.pb) (refl r.vb) = - cross r.pb r.vb := cross_refl _ _
  have hrel : cross r.pa (refl r.vb) = - cross r.pa r.vb - cross r.pa r.vc := by
    simp [cross, refl, RawData.vb, RawData.vc, windingVec]; ring
  have a1 : |(-r.χ)| = r.χ := by rw [abs_neg, abs_of_pos hχ]
  have a2 : |(-(2 * r.χ))| = 2 * r.χ := by rw [abs_neg, abs_of_pos (by linarith)]
  have a3 : |3 * r.χ| = 3 * r.χ := abs_of_pos (by linarith)
  have a4 : |r.χ| = r.χ := abs_of_pos hχ
  simp only [RawData.upAB, RawData.upABs, RawData.downAB, RawData.downABs, RawData.sector,
    RawData.P, RawData.C, RawData.W, RawData.γ, width, along, phase, rc, cross_sub_left,
    cpc, cpb, hrel, c1, c2, c3, c4, c5, a1, a2, a3, a4, Prod.mk.injEq]
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;>
    field_simp <;> ring

/-- Yukawa matrix of the declared rule for an amplitude function `F (λ, d, ω)`:
row `0` is the single `Q_ab` point, rows `1, 2` are the two `Q_ab*` points
(spacing `1/2`), and the columns are the three right-handed points (spacing
`1/3`). -/
noncomputable def yukawa (F : ℝ → ℝ → ℝ → ℂ) (s₁ s₂ : ℝ × ℝ × ℝ) : Matrix (Fin 3) (Fin 3) ℂ :=
  fun i k =>
    if i = 0 then F s₁.1 (s₁.2.1 + ((k : ℕ) : ℝ) / 3) s₁.2.2
    else F s₂.1 (s₂.2.1 + ((k : ℕ) : ℝ) / 3 - (((i : ℕ) : ℝ) - 1) / 2) s₂.2.2

/-- The five-number matrix. -/
noncomputable def fiveNumberYukawa (F : ℝ → ℝ → ℝ → ℂ) (K P C W γ : ℝ) :
    Matrix (Fin 3) (Fin 3) ℂ :=
  yukawa F (3 * K / 2, P - C, W - γ) (3 * K, -P / 2 - C, W + 2 * γ)

/-- For every amplitude function, the up- and down-type Yukawa matrices are the
five-number matrix, and the down-type one is obtained by reversing the signs
of `C` and `γ`. -/
theorem yukawa_mirror (F : ℝ → ℝ → ℝ → ℂ) (r : RawData) (hχ : 0 < r.χ) :
    yukawa F r.upAB r.upABs = fiveNumberYukawa F r.K r.P r.C r.W r.γ ∧
    yukawa F r.downAB r.downABs = fiveNumberYukawa F r.K r.P (-r.C) r.W (-r.γ) := by
  obtain ⟨h1, h2, h3, h4⟩ := sectors_five_numbers r hχ
  refine ⟨?_, ?_⟩
  · rw [h1, h2]; rfl
  · rw [h3, h4, fiveNumberYukawa]
    congr 1 <;> refine Prod.ext rfl (Prod.ext ?_ ?_) <;> simp only <;> ring

/-- With `C = γ = 0` the up- and down-type matrices coincide (mirror classes). -/
theorem yukawa_mirror_class (F : ℝ → ℝ → ℝ → ℂ) (r : RawData) (hχ : 0 < r.χ)
    (hC : r.C = 0) (hγ : r.γ = 0) :
    yukawa F r.downAB r.downABs = yukawa F r.upAB r.upABs := by
  obtain ⟨hu, hd⟩ := yukawa_mirror F r hχ
  rw [hu, hd, hC, hγ, neg_zero]

end TorusModel.QuarkDiskReduction
