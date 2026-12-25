import Mathlib.Tactic

namespace TorusModel.SComparison

def initialBadDensity : ℚ := 76723 / 1000000
def lssBadDensityThreshold : ℚ := 27256 / 1000000

def renormalizeBadDensity (q : ℚ) : ℚ := 10 * q ^ 2

def iterateRenormalize : ℕ → ℚ
  | 0 => initialBadDensity
  | n + 1 => renormalizeBadDensity (iterateRenormalize n)

/-- The recorded BBW-style quadratic recursion falls below the conservative
    four-dimensional LSS bad-density threshold after six iterations. -/
theorem renormalized_bad_density_below_threshold :
    iterateRenormalize 6 < lssBadDensityThreshold := by
  norm_num [iterateRenormalize, renormalizeBadDensity,
    initialBadDensity, lssBadDensityThreshold]

theorem initial_bad_density_lt_one_tenth :
    initialBadDensity < (1 / 10 : ℚ) := by
  norm_num [initialBadDensity]

theorem iterate_renormalize_nonnegative (n : ℕ) :
    0 ≤ iterateRenormalize n := by
  induction n with
  | zero =>
      norm_num [iterateRenormalize, initialBadDensity]
  | succ n ih =>
      simp only [iterateRenormalize, renormalizeBadDensity]
      positivity

theorem iterate_renormalize_positive (n : ℕ) :
    0 < iterateRenormalize n := by
  induction n with
  | zero =>
      norm_num [iterateRenormalize, initialBadDensity]
  | succ n ih =>
      simp only [iterateRenormalize, renormalizeBadDensity]
      positivity

theorem iterate_renormalize_bounded (n : ℕ) :
    iterateRenormalize n ≤ initialBadDensity := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
      have hnon : 0 ≤ iterateRenormalize n :=
        iterate_renormalize_nonnegative n
      have hgap : 0 ≤ initialBadDensity - iterateRenormalize n :=
        sub_nonneg.mpr ih
      have hinit : 0 ≤ initialBadDensity := by
        norm_num [initialBadDensity]
      have hsum : 0 ≤ initialBadDensity + iterateRenormalize n := by
        exact add_nonneg hinit hnon
      have hsq : (iterateRenormalize n)^2 ≤ initialBadDensity^2 := by
        nlinarith [mul_nonneg hgap hsum]
      have hstep : 10 * initialBadDensity^2 ≤ initialBadDensity := by
        norm_num [initialBadDensity]
      simp only [iterateRenormalize, renormalizeBadDensity]
      nlinarith

theorem iterate_renormalize_strictly_decreasing (n : ℕ) :
    iterateRenormalize (n + 1) < iterateRenormalize n := by
  have hpos : 0 < iterateRenormalize n :=
    iterate_renormalize_positive n
  have hbound : iterateRenormalize n ≤ initialBadDensity :=
    iterate_renormalize_bounded n
  have hinit : initialBadDensity < (1 / 10 : ℚ) :=
    initial_bad_density_lt_one_tenth
  have hsmall : 10 * iterateRenormalize n < 1 := by
    nlinarith
  have hprod : 0 < iterateRenormalize n *
      (1 - 10 * iterateRenormalize n) := by
    exact mul_pos hpos (sub_pos.mpr hsmall)
  simp only [iterateRenormalize, renormalizeBadDensity]
  nlinarith

end TorusModel.SComparison
