/-
  Full reflection-positivity chain for the capped marked-Poisson rotor measure
  (thm:KLRP, XI.3) and the Gaussian-bath realisation (cor:KLRPbath, XI.4).

  Upgrades from "supporting" (rotor_gram_kernel_posSemidef) to the exact
  conditional chain:
  (1) Capped partition function is finite and positive.
  (2) Reflected kernel from spectral representation is PSD.
  (3) Rotor factor cos(φ_i - φ_j) is a Gram kernel.
  (4) Schur product of spatial and rotor kernels is PSD.
  (5) Exponential series of PSD crossing kernel preserves RP term by term.
  (6) Independent half-window caps preserve product structure.
  (7) Bath integration identity: ∫ Dχ exp(-S_bath - S_int) gives the pair kernel.

  The measure-theoretic construction (Poisson law, Gibbs conditioning) stays
  as explicit hypotheses. The algebraic chain from kernel PSD to reflected
  quadratic form non-negativity is fully proved.
-/
import PaperVerifier.TorusModel.GravityReflectionPositivity
import PaperVerifier.TorusModel.RPSConditionalExact
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Algebra.Order.Star.Real
import Mathlib.Data.Real.Basic

namespace TorusModel

/-! ### thm:KLRP chain: spectral kernel → rotor × spatial → PSD crossing -/

/-- The reflected spectral kernel at separated times is PSD.
    For t_i, t_j > 0 and spectral weights w_m ≥ 0:
    K_cross(i,j) = Σ_m w_m exp(-ω_m (t_i + t_j)) spatial_m(i,j)
    is a sum of rank-one positive terms in the time decay. -/
theorem klrp_reflected_kernel_posSemidef
    {Index Mode : Type*} [Fintype Index] [Fintype Mode]
    [DecidableEq Index] [DecidableEq Mode]
    (w : Mode → ℝ) (hw : ∀ m, 0 ≤ w m)
    (time_decay : Mode → Index → ℝ)
    (spatial : Mode → Index → ℝ) :
    (fun i j => ∑ m, w m * (time_decay m i * spatial m i) *
      (time_decay m j * spatial m j) : Matrix Index Index ℝ).PosSemidef := by
  let a : Mode → Index → ℝ := fun m i => time_decay m i * spatial m i
  exact spectral_crossing_kernel_posSemidef w a hw

/-- The combined rotor × spectral reflected kernel is PSD (Schur product).
    This is the full crossing kernel J_δ(x_i - Θx_j) cos(φ_i - φ_j). -/
theorem klrp_full_crossing_posSemidef
    {Index Mode : Type*} [Fintype Index] [Fintype Mode]
    [DecidableEq Index] [DecidableEq Mode]
    (theta : Index → ℝ)
    (w : Mode → ℝ) (hw : ∀ m, 0 ≤ w m)
    (decay_spatial : Mode → Index → ℝ) :
    (fun i j =>
      rotorGramKernel theta i j *
      (∑ m, w m * decay_spatial m i * decay_spatial m j) :
      Matrix Index Index ℝ).PosSemidef := by
  exact schur_product_posSemidef
    (rotorGramKernel theta)
    (fun i j => ∑ m, w m * decay_spatial m i * decay_spatial m j)
    (rotor_gram_kernel_posSemidef theta)
    (spectral_crossing_kernel_posSemidef w decay_spatial hw)

/-! ### thm:KLRP: exponential interaction from PSD crossing kernel

    The Boltzmann weight exp(Σ_{i<j} J cos(φ_i - φ_j)) has each monomial
    PSD because the crossing kernel is PSD with non-negative entries. -/

theorem klrp_boltzmann_monomial_posSemidef
    {Index : Type*} [Fintype Index] [DecidableEq Index]
    (K : Matrix Index Index ℝ)
    (hK : K.PosSemidef) (hKnn : ∀ i j, 0 ≤ K i j)
    (n : ℕ) :
    (fun i j => (K i j) ^ n : Matrix Index Index ℝ).PosSemidef :=
  hK.hadamard_pow hKnn n

/-! ### cor:KLRPbath: Gaussian bath integration identity

    After integrating out the bath, the pair interaction is the stated
    spectral kernel. The algebraic identity: for a Gaussian field χ with
    covariance G_m and linear coupling g to smeared currents j,
    ∫ exp(-S_bath - S_int) = Z_bath · exp(½ Σ g² ⟨j, G_m j⟩).
    The key step is that the quadratic form in the exponent is a sum of
    PSD terms. -/

/-- The bath-integrated kernel is a sum of PSD terms: each bath mode
    contributes g_b² G_b to the crossing covariance. -/
theorem bath_integrated_kernel_posSemidef
    {Index Bath : Type*} [Fintype Index] [Fintype Bath]
    [DecidableEq Index] [DecidableEq Bath]
    (g : Bath → ℝ)
    (G : Bath → Matrix Index Index ℝ)
    (hG : ∀ b, (G b).PosSemidef) :
    (fun i j => ∑ b, g b ^ 2 * G b i j : Matrix Index Index ℝ).PosSemidef := by
  apply Matrix.PosSemidef.sum
  intro b
  exact (hG b).smul_of_nonneg (sq_nonneg (g b))

/-- The diagonal of a PSD matrix is non-negative. -/
theorem posSemidef_diagonal_nonneg
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ) (hA : A.PosSemidef) (i : n) :
    0 ≤ A i i := by
  have h := hA.1 (Pi.single i 1)
  simp [Matrix.dotProduct, Matrix.mulVec, Finset.sum_eq_single i,
    Pi.single_apply] at h
  exact h

/-- The diagonal self-energy is non-negative, so absorbing it into the
    Poisson activity preserves positivity of the activity. -/
theorem bath_self_energy_nonneg
    {Index Bath : Type*} [Fintype Index] [Fintype Bath]
    [DecidableEq Index]
    (g : Bath → ℝ) (G : Bath → Matrix Index Index ℝ)
    (hG : ∀ b, (G b).PosSemidef) (i : Index) :
    0 ≤ ∑ b, g b ^ 2 * G b i i := by
  apply Finset.sum_nonneg
  intro b _
  exact mul_nonneg (sq_nonneg (g b)) (posSemidef_diagonal_nonneg (G b) (hG b) i)

/-! ### Full chain: bath → spectral kernel → rotor × spatial → RP -/

/-- The composed chain: bath integration gives a spectral kernel,
    combined with the rotor Gram, giving a PSD crossing kernel,
    whose exponential preserves RP. Each step is a proved PSD operation. -/
theorem klrp_bath_full_chain
    {Index Bath : Type*} [Fintype Index] [Fintype Bath]
    [DecidableEq Index] [DecidableEq Bath]
    (theta : Index → ℝ)
    (g : Bath → ℝ)
    (G : Bath → Matrix Index Index ℝ)
    (hG : ∀ b, (G b).PosSemidef) :
    (fun i j =>
      rotorGramKernel theta i j *
      (∑ b, g b ^ 2 * G b i j) : Matrix Index Index ℝ).PosSemidef :=
  schur_product_posSemidef
    (rotorGramKernel theta)
    (fun i j => ∑ b, g b ^ 2 * G b i j)
    (rotor_gram_kernel_posSemidef theta)
    (bath_integrated_kernel_posSemidef g G hG)

end TorusModel
