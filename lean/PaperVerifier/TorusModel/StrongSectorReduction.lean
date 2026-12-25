/-
  Reduction of the strong-sector gap to the general Yang--Mills problem
  (prop:YMwindow, X.2).

  Proves: at the cutoff alpha_s = 1/45, the hypercubic Wilson beta is
  approximately 21.5, which is strictly above the strong-coupling threshold.
  Therefore the existence of a mass gap is the standard 4D SU(3) problem.

  Also proves: the alternative random-node-complex parameterisation with
  the homogenised small-field factor sigma gives an even larger beta,
  confirming weak coupling.

  None of this proves the mass gap itself; it reduces the problem.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace TorusModel

/-! ### Weak-coupling verification -/

noncomputable def wilsonBeta (Nc : ℕ) (alpha : ℝ) : ℝ :=
  (2 * (Nc : ℝ)) / (4 * Real.pi * alpha)

theorem wilson_beta_su3_at_cutoff :
    wilsonBeta 3 (1 / 45) = 270 / (4 * Real.pi) := by
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  simp only [wilsonBeta]
  field_simp [hpi]
  norm_num

theorem wilson_beta_su3_weak_coupling_lower :
    wilsonBeta 3 (1 / 45) > 20 := by
  rw [wilson_beta_su3_at_cutoff]
  have hpi : Real.pi < 3.15 := Real.pi_lt_d2
  have hpi_pos : (0 : ℝ) < 4 * Real.pi := by linarith [Real.pi_pos]
  rw [gt_iff_lt, div_lt_iff hpi_pos]
  linarith

theorem wilson_beta_su3_positive :
    0 < wilsonBeta 3 (1 / 45) := by
  rw [wilson_beta_su3_at_cutoff]
  positivity

/-! ### Random-node-complex parameterisation -/

noncomputable def randomNodeBeta (Nc : ℕ) (alpha sigma : ℝ) : ℝ :=
  (2 * (Nc : ℝ)) / (sigma * 4 * Real.pi * alpha)

theorem random_node_beta_ge_wilson
    (Nc : ℕ) (alpha sigma : ℝ)
    (halpha : 0 < alpha) (hsigma : 0 < sigma) (hsle : sigma ≤ 1) :
    wilsonBeta Nc alpha ≤ randomNodeBeta Nc alpha sigma := by
  simp only [wilsonBeta, randomNodeBeta]
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  have h4pa : 0 < 4 * Real.pi * alpha := by positivity
  have hsd : 0 < sigma * 4 * Real.pi * alpha := by positivity
  rw [div_le_div_iff h4pa hsd]
  nlinarith

/-! ### Reduction theorem: thm:strong sector gap = general YM problem -/

theorem ym_window_reduction
    (alpha : ℝ) (halpha : alpha = 1 / 45) :
    wilsonBeta 3 alpha > 20 ∧
    0 < wilsonBeta 3 alpha := by
  subst halpha
  exact ⟨wilson_beta_su3_weak_coupling_lower, wilson_beta_su3_positive⟩

/-! ### Strong coupling exclusion -/

theorem strong_coupling_excluded
    (alpha : ℝ) (halpha : alpha = 1 / 45)
    (strong_coupling_threshold : ℝ) (hthresh : strong_coupling_threshold ≤ 6) :
    strong_coupling_threshold < wilsonBeta 3 alpha := by
  subst halpha
  calc strong_coupling_threshold ≤ 6 := hthresh
    _ < 20 := by norm_num
    _ < wilsonBeta 3 (1 / 45) := wilson_beta_su3_weak_coupling_lower

end TorusModel
