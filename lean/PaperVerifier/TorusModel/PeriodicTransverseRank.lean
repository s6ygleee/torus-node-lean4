/-
  Finite arithmetic conclusion of the periodic transverse-rank argument.

  The Fourier analysis in the paper establishes one zero-momentum block and
  rank three at each of the remaining V-1 momenta. This module checks the
  exact global rank and kernel dimensions from those explicit block data. It
  deliberately leaves the Fourier block-rank proof as a visible premise.
-/
import Mathlib.Tactic

namespace TorusModel.PeriodicTransverseRank

/-- Rank and nullity obtained from the Fourier block census. -/
theorem rank_and_kernel_from_blocks
    (V : ℕ) (hV : 1 ≤ V)
    (rankD : ℕ)
    (hrank : rankD = 3 * (V - 1)) :
    rankD = 3 * (V - 1) ∧ 6 * V - rankD = 3 * V + 3 := by
  constructor
  · exact hrank
  · omega

/-- The L=2 four-torus specialization has V=16 and transverse rank 45. -/
theorem volume_two_rank : 3 * ((2 ^ 4 : ℕ) - 1) = 45 := by
  norm_num

/-- The same specialization has plaquette-space nullity 51. -/
theorem volume_two_kernel : 6 * (2 ^ 4 : ℕ) - 45 = 51 := by
  norm_num

end TorusModel.PeriodicTransverseRank
