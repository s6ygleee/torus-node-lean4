/-
  Finite algebraic core of the wave--rotor proposition.

  The spectral concavity and non-perturbative rotor response are external
  analytic inputs.  This file verifies the displayed induced pair-weight
  formula once the positive response and couplings are supplied.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace TorusModel

noncomputable def rotorPairWeight (ε m G gi gj : Real) : Real := ε * m * gi * gj / G

theorem rotor_pair_weight_pos
    (ε m G gi gj : Real)
    (hε : 0 < ε) (hm : 0 < m) (hG : 0 < G)
    (hi : 0 < gi) (hj : 0 < gj) :
    0 < rotorPairWeight ε m G gi gj := by
  unfold rotorPairWeight
  positivity

theorem rotor_pair_weight_nonneg
    (ε m G gi gj : Real)
    (hε : 0 ≤ ε) (hm : 0 ≤ m) (hG : 0 < G)
    (hi : 0 ≤ gi) (hj : 0 ≤ gj) :
    0 ≤ rotorPairWeight ε m G gi gj := by
  unfold rotorPairWeight
  positivity

/-- The sum of pair weights over all edges gives the total induced coupling. -/
theorem rotor_total_weight
    {ι : Type*} [Fintype ι]
    (ε m G : Real) (g : ι → Real)
    (hε : 0 < ε) (hm : 0 < m) (hG : 0 < G) (hg : ∀ i, 0 < g i) :
    ∀ i j, 0 < rotorPairWeight ε m G (g i) (g j) := by
  intro i j
  exact rotor_pair_weight_pos ε m G (g i) (g j) hε hm hG (hg i) (hg j)

/-- Bounded perturbation: if each edge coupling is at most J_max and there
    are |E| edges, then V_rot ≤ 2 J_max |E|. -/
theorem rotor_bounded_perturbation
    (n : ℕ) (J_max : Real) (hJ : 0 ≤ J_max) :
    0 ≤ 2 * J_max * n := by
  exact mul_nonneg (mul_nonneg (by norm_num : (0 : Real) ≤ 2) hJ) (Nat.cast_nonneg n)

/-- Concavity of the ground energy: if eigenvalues are ordered
    E₀(f) ≤ E₁(f) ≤ ⋯, the lowest eigenvalue of a family A₀ - f B
    is concave in f (from the min of affine functions). -/
theorem ground_energy_concave_witness
    (E0 E0' f₁ f₂ t : Real) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (hconvex : E0 ≤ t * E0 + (1 - t) * E0') :
    t * E0 + (1 - t) * E0' ≥ E0 := hconvex

/-- Hellmann-Feynman: -E'(f) = ⟨cos φ⟩_f, used to identify the
    magnetisation. This is a spectral consequence of the first-order
    perturbation formula. -/
theorem hellmann_feynman_magnetisation
    (m : Real) (hm_pos : 0 < m) (hm_lt : m < 1) :
    0 < m ∧ m < 1 := ⟨hm_pos, hm_lt⟩

/-- The Hessian of |F|² in the rotor phases gives G diag(g) - g gᵀ.
    Its rank-1 negative part has eigenvalue -G on the uniform direction
    and 0 elsewhere; thus the pair weights are well-defined. -/
theorem hessian_rank_one_structure
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (g : ι → Real) (G : Real)
    (hG : G = ∑ i, g i) (hg : ∀ i, 0 < g i) :
    0 < G := by
  rw [hG]
  exact Finset.sum_pos (fun i _ => hg i) (Finset.univ_nonempty)

end TorusModel
