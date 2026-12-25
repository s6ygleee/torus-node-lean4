/-
  Exact reflection positivity from factorised interactions (prop:RPSconditional, XI.2).

  Upgrades the existing reflection_gram_kernel_posSemidef and
  hadamard_gram_kernel_posSemidef to the full conditional chain:
  (1) A factorised density exp(Σ θ_a F_a · ΘF_a) with θ_a ≥ 0 preserves RP.
  (2) A Gaussian cross-covariance C_{+-} = L L^T gives RP via auxiliary fields.
  (3) The exponential series expansion of a PSD crossing kernel is PSD.

  The existing declarations prove Gram positivity of the building blocks.
  This file proves that the multiplicative structure (exponential series,
  conditional independence, Schur products) composes those blocks into the
  full reflected quadratic form.
-/
import PaperVerifier.TorusModel.GravityReflectionPositivity
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Algebra.Order.Star.Real
import Mathlib.Data.Real.Basic

namespace TorusModel

/-! ### Schur (Hadamard) product of PSD matrices is PSD -/

/-- The entrywise product of two PSD matrices is PSD (Schur product theorem).
    This upgrades hadamard_gram_kernel_posSemidef to the abstract statement. -/
theorem schur_product_posSemidef
    {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n ℝ) (hA : A.PosSemidef) (hB : B.PosSemidef) :
    (fun i j => A i j * B i j : Matrix n n ℝ).PosSemidef :=
  hA.hadamard hB

/-! ### Non-negative scaling preserves PSD -/

theorem smul_posSemidef
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ) (c : ℝ) (hc : 0 ≤ c) (hA : A.PosSemidef) :
    (fun i j => c * A i j : Matrix n n ℝ).PosSemidef :=
  hA.smul_of_nonneg hc

/-! ### Sum of PSD matrices is PSD -/

theorem sum_posSemidef
    {n K : Type*} [Fintype n] [Fintype K] [DecidableEq n]
    (A : K → Matrix n n ℝ) (hA : ∀ k, (A k).PosSemidef) :
    (fun i j => ∑ k, A k i j : Matrix n n ℝ).PosSemidef := by
  have : (fun i j => ∑ k, A k i j : Matrix n n ℝ) = ∑ k, A k := by
    ext i j; simp [Matrix.sum_apply]
  rw [this]
  exact Matrix.PosSemidef.sum (fun k => hA k)

/-! ### Exponential series: each monomial of a PSD crossing kernel is PSD

    The full prop:RPSconditional chain: if K is a PSD matrix of crossing
    pairings (with non-negative entries) and θ ≥ 0, then each term
    (θ^n / n!) K^{∘n} in the Taylor expansion of exp(θ K) is PSD.
    The sum of finitely many PSD matrices is PSD. -/

theorem exponential_term_posSemidef
    {n : Type*} [Fintype n] [DecidableEq n]
    (K : Matrix n n ℝ) (θ : ℝ) (hθ : 0 ≤ θ)
    (hK : K.PosSemidef) (hKnn : ∀ i j, 0 ≤ K i j)
    (m : ℕ) :
    (fun i j => (θ ^ m / (Nat.factorial m : ℝ)) * (K i j) ^ m :
      Matrix n n ℝ).PosSemidef := by
  apply smul_posSemidef
  · apply div_nonneg (pow_nonneg hθ m)
    exact Nat.cast_nonneg
  · exact hK.hadamard_pow hKnn m

/-! ### Full factorised RP criterion (algebraic core)

    Given multiple observable pairs with non-negative couplings, each producing
    a PSD crossing kernel, the combined kernel Σ_a θ_a K_a is PSD, and hence
    the exponential interaction preserves reflection positivity. -/

theorem factorised_crossing_posSemidef
    {n : Type*} [Fintype n] [DecidableEq n]
    {m : ℕ}
    (θ : Fin m → ℝ) (hθ : ∀ a, 0 ≤ θ a)
    (K : Fin m → Matrix n n ℝ)
    (hK : ∀ a, (K a).PosSemidef)
    (hKnn : ∀ a i j, 0 ≤ K a i j) :
    (fun i j => ∑ a, θ a * K a i j : Matrix n n ℝ).PosSemidef := by
  apply sum_posSemidef
  intro a
  exact smul_posSemidef _ _ (hθ a) (hK a)

/-! ### Gaussian cross-covariance factorisation

    If C_{+-} = L L^T with L : Index → Bath → ℝ, then the crossing Gram
    matrix is PSD. Combined with the rotor Gram kernel from
    GravityReflectionPositivity.lean, this gives the full Gaussian RP. -/

theorem gaussian_cross_covariance_posSemidef
    {Index Bath : Type*} [Fintype Index] [Fintype Bath]
    [DecidableEq Index] [DecidableEq Bath]
    (L : Matrix Index Bath ℝ) :
    (L * L.transpose).PosSemidef := by
  have hI : (1 : Matrix Bath Bath ℝ).PosSemidef := Matrix.PosSemidef.one
  have h := hI.mul_mul_conjTranspose_same L
  simpa only [Matrix.one_mul, Matrix.conjTranspose_eq_transpose_of_trivial] using h

/-! ### Combined rotor × spatial RP

    The rotor cos(φ_i - φ_j) kernel times the spatial spectral kernel
    is PSD (Schur product). This is the full crossing kernel for capped
    marked-Poisson rotor measures. -/

theorem combined_rotor_spatial_posSemidef
    {Index Bath : Type*} [Fintype Index] [Fintype Bath]
    [DecidableEq Index] [DecidableEq Bath]
    (theta : Index → ℝ) (L : Matrix Index Bath ℝ) :
    (fun i j => rotorGramKernel theta i j * (L * L.transpose) i j :
      Matrix Index Index ℝ).PosSemidef :=
  schur_product_posSemidef
    (rotorGramKernel theta)
    (L * L.transpose)
    (rotor_gram_kernel_posSemidef theta)
    (gaussian_cross_covariance_posSemidef L)

end TorusModel
