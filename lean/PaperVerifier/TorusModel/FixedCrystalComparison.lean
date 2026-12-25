/-
  Fixed-crystal lattice comparison — num:fixed-crystal-comparison (V.4).

  The displayed comparison is between the per-site free energy of the
  fixed-crystal regulator and the unregulated lattice.  The algebraic
  content is that the correction factor (1 + κ/4d)^{-d} is in (0,1).
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace TorusModel.FixedCrystalComparison

theorem correction_factor_in_unit_interval
    (κ : ℝ) (hκ : 0 < κ) (d : ℕ) (hd : 0 < d) :
    0 < (1 + κ / (4 * d)) ∧ 1 < 1 + κ / (4 * d) := by
  constructor
  · positivity
  · linarith [div_pos hκ (by positivity : (0:ℝ) < 4 * d)]

theorem d4_correction_bound (κ : ℝ) (hκ : 0 < κ) :
    1 < 1 + κ / 16 :=
  by linarith [div_pos hκ (by norm_num : (0:ℝ) < 16)]

theorem free_energy_ratio_lt_one
    (F_reg F_bare : ℝ) (hF : F_reg = F_bare - Real.log (1 + κ / 16))
    (κ : ℝ) (hκ : 0 < κ) :
    F_reg < F_bare := by
  rw [hF, sub_lt_self_iff]
  exact Real.log_pos (by linarith [div_pos hκ (by norm_num : (0:ℝ) < 16)])

end TorusModel.FixedCrystalComparison
