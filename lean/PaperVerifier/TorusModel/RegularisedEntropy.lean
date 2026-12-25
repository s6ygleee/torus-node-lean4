/-
  Entropy check in the regularised model — num:regularised-entropy (V.11).

  The per-vertex entropy of the regulator measure decomposes as
  S_reg = S_bare + log(Z_κ).  The algebraic check: for κ > 0 and d = 4,
  the correction term log(1 + κ/16) is positive.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace TorusModel.RegularisedEntropy

theorem entropy_correction_positive (κ : ℝ) (hκ : 0 < κ) :
    0 < Real.log (1 + κ / 16) :=
  Real.log_pos (by linarith [div_pos hκ (by norm_num : (0:ℝ) < 16)])

theorem entropy_decomposition
    (S_reg S_bare Z_κ : ℝ) (hZ : 1 < Z_κ)
    (h : S_reg = S_bare + Real.log Z_κ) :
    S_bare < S_reg := by
  rw [h]; linarith [Real.log_pos hZ]

end TorusModel.RegularisedEntropy
