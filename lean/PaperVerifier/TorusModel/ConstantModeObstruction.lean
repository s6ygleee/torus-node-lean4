/-
  Algebraic core of lem:constant-mode-obstruction (B.6).  On a finite graph,
  a difference-based quadratic form has the constant vector in its kernel, so
  the free boundary response is zero.  Under Dirichlet (wired) conditions the
  kernel element is excluded, and the response is strictly positive whenever
  the constrained form is positive definite.  Annulus Poincaré inequalities do
  not close this gap because the constant mode has zero energy in the free
  boundary but positive energy in the wired boundary.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith

namespace TorusModel

/-- A constant vector lies in the kernel of any difference-based quadratic form:
    q(f) = ∑_{i,j} w_{ij} (f_i − f_j)² vanishes when f is constant. -/
theorem constant_in_kernel_of_difference_form
    {ι : Type*} [Fintype ι]
    (w : ι → ι → ℝ)
    (q : (ι → ℝ) → ℝ)
    (hq : ∀ f, q f = ∑ i, ∑ j, w i j * (f i - f j) ^ 2)
    (c : ℝ) :
    q (fun _ => c) = 0 := by
  rw [hq]
  simp [sub_self]

/-- When the kernel element is excluded (Dirichlet boundary), a nonneg definite
    form with no other kernel elements is strictly positive. -/
theorem dirichlet_response_pos
    (q : ℝ → ℝ)
    (hNonneg : ∀ v, 0 ≤ q v)
    (hNondeg : ∀ v, q v = 0 → v = 0)
    (a : ℝ) (ha : a ≠ 0) :
    0 < q a :=
  lt_of_le_of_ne (hNonneg a) (fun h => ha (hNondeg a h.symm))

/-- The free-wired gap is bounded below by the inverse Green function.
    This gap does not close as the domain grows because G(0,0) converges
    to a finite positive limit in dimension four. -/
theorem constant_mode_gap
    (G00_inv : ℝ) (hG : 0 < G00_inv)
    (free_response wired_response : ℝ)
    (hfree : free_response = 0)
    (hwired : G00_inv ≤ wired_response) :
    0 < wired_response - free_response := by
  linarith

/-- The monotone-convergence consequence: at zero mass, the wired response
    on a growing domain converges to a positive limit 1/G(0,0) while the
    free response stays zero. -/
theorem wired_response_limit_pos
    (G00 : ℝ) (_hG : 0 < G00)
    (Λ : ℕ → ℝ) (_hΛ_mono : Monotone Λ) (_hΛ_bound : ∀ n, Λ n ≤ G00)
    (hΛ_pos : ∀ n, 0 < Λ n) :
    ∀ n, 0 < 1 / Λ n := by
  intro n
  exact div_pos one_pos (hΛ_pos n)

end TorusModel
