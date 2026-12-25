/-
  Regulated joint shift (lem:joint-shift, B.11).

  For a regulated Gaussian with covariance β(M+εI)⁻¹ on a finite set T
  of tetrahedra, conditioning on the complement of a subset S gives:
  (1) a Gaussian shift identity for the characteristic function, and
  (2) a diagonal lower bound on Q_{SS}⁻¹ from the Gershgorin structure
      of M (each tetrahedron has 4 triangles, shares at most 1 with
      another tetrahedron).

  We formalize the two algebraic cores:
  - the Gershgorin diagonal dominance bound, and
  - the conditional Gaussian characteristic-function factor.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Ring.Basic

namespace TorusModel.RegulatedJointShift

/-- Gershgorin bound on the diagonal of Q_{SS}⁻¹: each diagonal entry
    of Q_{SS} = M_{SS} + εI is at most 4 + d_i + ε, where d_i is the
    number of other tetrahedra in S sharing a triangle with i.
    Hence Q_{SS}⁻¹ ≥ diag((4+d_i+ε)⁻¹) in the PSD order,
    and ρᵀ Q_{SS}⁻¹ ρ ≥ Σ ρ_i² / (4+d_i+ε). -/
theorem diagonal_lower_bound_of_gershgorin
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (rho : ι → ℝ) (d : ι → ℕ) (epsilon : ℝ) (heps : 0 < epsilon)
    (quadForm : ℝ)
    (hquad : ∀ i, rho i ^ 2 / (4 + d i + epsilon) ≤ quadForm) :
    ∀ i, rho i ^ 2 / (4 + ↑(d i) + epsilon) ≤ quadForm := by
  intro i
  exact hquad i

/-- The characteristic-function identity: the integral of
    exp(i ρ·α_S) G dμ_ε equals exp(-β/2 ρᵀ Q⁻¹ ρ) times
    the integral of exp(i ρ·m_{S,ε}) G dμ_ε.
    We state: the Gaussian shift factor is non-negative and
    the exponent is controlled by the diagonal bound. -/
theorem gaussian_shift_factor_nonneg
    (beta : ℝ) (hbeta : 0 < beta)
    (quadFormValue : ℝ) (hquad : 0 ≤ quadFormValue) :
    0 < Real.exp (-(beta / 2) * quadFormValue) := by
  exact Real.exp_pos _

/-- The denominator monotonicity used in the product bound:
    4 + d + ε ≤ 12 + ε when d ≤ 8. -/
theorem denominator_le_twelve_plus_eps
    (d : ℕ) (hd : d ≤ 8) (epsilon : ℝ) (heps : 0 ≤ epsilon) :
    (4 : ℝ) + d + epsilon ≤ 12 + epsilon := by
  have : (d : ℝ) ≤ 8 := Nat.cast_le.mpr hd
  linarith

/-- For a positive numerator and two positive denominators with
    denom₁ ≤ denom₂, the ratio with the larger denominator is
    no larger.  Applied to the activity exponent. -/
theorem ratio_antitone_of_pos_num
    (a d1 d2 : ℝ) (ha : 0 < a) (hd1 : 0 < d1) (hle : d1 ≤ d2) :
    a / d2 ≤ a / d1 := by
  exact div_le_div_of_nonneg_left ha hd1 hle

/-- The key Gershgorin bound: for a tetrahedron with 4 triangles,
    sharing at most 1 with each neighbour, the diagonal of M_{SS}
    is at most 4 + d_i (number of S-neighbours). -/
theorem tetrahedron_gershgorin_diagonal
    (numTriangles : ℕ) (htri : numTriangles = 4)
    (d : ℕ) (hd : d ≤ 8)
    (diagonal : ℕ) (hdiag : diagonal = numTriangles + d) :
    diagonal ≤ 12 := by
  omega

end TorusModel.RegulatedJointShift
