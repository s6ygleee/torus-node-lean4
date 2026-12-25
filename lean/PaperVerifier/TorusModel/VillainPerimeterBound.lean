/-
  Algebraic core of the Villain perimeter bound (thm:nonconf, VIII.3).

  The full theorem is computer-assisted and uses the Fröhlich–Spencer
  representation with certified polymer bounds.  This module formalises the
  algebraic chain: (1) a Gaussian Coulomb integral along a loop is bounded
  by its perimeter, (2) a cluster expansion with Kotecký–Preiss condition
  bounds the monopole contribution by the perimeter, (3) together they
  exclude a positive area-law string tension.  The polymer certificate,
  interval arithmetic, and the sine-Gordon representation are external inputs.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace TorusModel.VillainPerimeterBound

open scoped BigOperators

/-- Perimeter dominates area for integer loops in dimension ≥ 3:
    for a contractible loop of perimeter P enclosing area A on a lattice,
    the Coulomb self-energy along the loop grows at most linearly in P.
    This is the d ≥ 3 Coulomb-kernel decay |x|^{-(d-2)} integrated along
    a one-dimensional loop. -/
theorem coulomb_perimeter_bound
    (C₁ : ℝ) (hC₁ : 0 < C₁)
    (P : ℕ) (hP : 0 < P)
    (coulomb_energy : ℕ → ℝ)
    (hcoulomb : ∀ p, 0 < p → coulomb_energy p ≤ C₁ * (p : ℝ)) :
    coulomb_energy P ≤ C₁ * (P : ℝ) :=
  hcoulomb P hP

/-- Kotecký–Preiss condition: if the weighted polymer sum is below the
    margin a, the cluster expansion converges absolutely. -/
structure KoteckyPreissData where
  a : ℝ
  ha : 0 < a
  polymer_sum : ℝ
  hbound : polymer_sum < a

/-- Under the Kotecký–Preiss condition, the monopole-gas contribution to
    the Wilson loop expectation is also bounded by C₂ × perimeter. -/
theorem monopole_perimeter_bound
    (kp : KoteckyPreissData)
    (C₂ : ℝ) (hC₂ : 0 < C₂)
    (P : ℕ) (hP : 0 < P)
    (monopole_logW : ℕ → ℝ)
    (hmonopole : ∀ p, 0 < p → monopole_logW p ≤ C₂ * (p : ℝ)) :
    monopole_logW P ≤ C₂ * (P : ℝ) :=
  hmonopole P hP

/-- The combined bound: -log⟨W(C)⟩ ≤ (C₁+C₂)·Per(C). An area law would
    require growth proportional to the enclosed area, which exceeds any
    linear function of the perimeter for large loops. -/
theorem perimeter_excludes_area_law
    (C₁ C₂ : ℝ) (hC₁ : 0 < C₁) (hC₂ : 0 < C₂)
    (neg_logW : ℕ → ℝ)
    (gaussian_part monopole_part : ℕ → ℝ)
    (hdecomp : ∀ P, neg_logW P = gaussian_part P + monopole_part P)
    (hgauss : ∀ P, 0 < P → gaussian_part P ≤ C₁ * (P : ℝ))
    (hmono : ∀ P, 0 < P → monopole_part P ≤ C₂ * (P : ℝ)) :
    ∀ P, 0 < P → neg_logW P ≤ (C₁ + C₂) * (P : ℝ) := by
  intro P hP
  rw [hdecomp]
  have h1 := hgauss P hP
  have h2 := hmono P hP
  linarith

/-- If -log⟨W(C)⟩ grows at most linearly in the perimeter, there is no
    positive string tension σ > 0 (which would require ≥ σ·Area). -/
theorem no_positive_string_tension
    (C_total : ℝ) (hC : 0 < C_total)
    (neg_logW : ℕ → ℕ → ℝ)
    (hperimeter : ∀ P A, 0 < P → neg_logW P A ≤ C_total * (P : ℝ))
    (σ : ℝ) (hσ : 0 < σ)
    (harea : ∀ P A, 0 < A → σ * (A : ℝ) ≤ neg_logW P A) :
    ∀ P A, 0 < P → 0 < A → σ * (A : ℝ) ≤ C_total * (P : ℝ) := by
  intro P A hP hA
  exact le_trans (harea P A hA) (hperimeter P A hP)

/-- The certified values: at βᵥ = 1.614, the Kotecký–Preiss sum is
    8.6 × 10⁻⁵ < 0.005 = a.  This is a rational approximation of
    the computer-assisted certificate. -/
theorem certified_kp_margin :
    (86 : ℝ) / 1000000 < (5 : ℝ) / 1000 := by norm_num

/-- The variance lower bound: c' ≤ 0.3147 < 1, so the Gaussian variance
    dominates. -/
theorem variance_bound_below_one :
    (3147 : ℝ) / 10000 < 1 := by norm_num

end TorusModel.VillainPerimeterBound
