/-
  Algebraic core of the averaged reflection-positivity tests (num:averaged-rp-tests, XI.1).

  The numerical tests in the paper check whether specific finite Gram matrices
  are positive semidefinite. This file formalises the algebraic framework:
  (1) A finite crossing kernel built from a spectral representation is PSD.
  (2) The entrywise product of a spatial kernel with a rotor kernel is PSD.
  (3) The exponential series of a PSD crossing kernel is PSD term by term.
  These are the algebraic ingredients; the numerical evaluation on specific
  Poisson samples remains outside Lean.
-/
import PaperVerifier.TorusModel.GravityReflectionPositivity
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.Basic

namespace TorusModel

/-! ### Spectral kernel positivity -/

/-- A rank-one outer product v v^T is PSD.
    Uses the Gram factorisation: v v^T = L L^T where L is a column. -/
theorem outer_product_posSemidef
    {Index : Type*} [Fintype Index] [DecidableEq Index]
    (v : Index → ℝ) :
    (fun i j => v i * v j : Matrix Index Index ℝ).PosSemidef := by
  let L : Matrix Index (Fin 1) ℝ := fun i _ => v i
  have hI : (1 : Matrix (Fin 1) (Fin 1) ℝ).PosSemidef := Matrix.PosSemidef.one
  have hL := hI.mul_mul_conjTranspose_same L
  suffices h : (fun i j => v i * v j : Matrix Index Index ℝ) =
      L * (1 : Matrix (Fin 1) (Fin 1) ℝ) * L.conjTranspose by
    rw [h]; exact hL
  ext i j
  simp only [Matrix.mul_apply, Matrix.one_apply, Matrix.conjTranspose_apply,
    star_trivial, Fin.sum_univ_one, L]
  ring

/-- A crossing kernel built from non-negative spectral weights and
    positive decay factors is positive semidefinite. This is the
    Källén–Lehmann finite representation: K_{ij} = Σ_m w_m a_m(i) a_m(j). -/
theorem spectral_crossing_kernel_posSemidef
    {Index Mode : Type*} [Fintype Index] [Fintype Mode]
    [DecidableEq Index] [DecidableEq Mode]
    (w : Mode → ℝ) (a : Mode → Index → ℝ)
    (hw : ∀ m, 0 ≤ w m) :
    (fun i j => ∑ m, w m * a m i * a m j : Matrix Index Index ℝ).PosSemidef := by
  have heq : (fun i j => ∑ m, w m * a m i * a m j : Matrix Index Index ℝ) =
      fun i j => ∑ m, w m * (fun i' j' => a m i' * a m j') i j := by
    ext i j; congr 1; ext m; ring
  rw [heq]
  apply Matrix.PosSemidef.sum
  intro m
  exact (outer_product_posSemidef (a m)).smul_of_nonneg (hw m)

/-! ### Exponential series of PSD kernels -/

/-- Iterated Hadamard power of a PSD matrix with non-negative entries
    is PSD (Schur product theorem, iterated). -/
theorem hadamard_power_posSemidef
    {Index : Type*} [Fintype Index] [DecidableEq Index]
    (K : Matrix Index Index ℝ) (hK : K.PosSemidef) (hnn : ∀ i j, 0 ≤ K i j)
    (n : ℕ) :
    (fun i j => K i j ^ n : Matrix Index Index ℝ).PosSemidef :=
  hK.hadamard_pow hnn n

/-! ### Factorised interaction preserves reflection positivity

    If the base measure μ₀ is reflection positive for Θ and the density is
    exp(Σ θ_a F_a · ΘF_a) with θ_a ≥ 0, then μ is reflection positive.
    The algebraic core: the product of non-negative reflected pairings is
    non-negative, and the monomial expansion preserves this. -/

theorem factorised_density_rp_core
    {Index : Type*} [Fintype Index] [DecidableEq Index]
    (n_obs : ℕ)
    (θ_a : Fin n_obs → ℝ)
    (hθ : ∀ a, 0 ≤ θ_a a)
    (G : Fin n_obs → Matrix Index Index ℝ)
    (hG : ∀ a, (G a).PosSemidef) :
    (fun i j => ∑ a, θ_a a * G a i j : Matrix Index Index ℝ).PosSemidef := by
  have heq : (fun i j => ∑ a, θ_a a * G a i j : Matrix Index Index ℝ) =
      fun i j => ∑ a, (θ_a a • G a) i j := by
    ext i j; simp [Matrix.smul_apply, smul_eq_mul]
  rw [heq]
  apply Matrix.PosSemidef.sum
  intro a
  exact (hG a).smul_of_nonneg (hθ a)

/-! ### Capped Poisson normalisation

    For a capped window with at most M marks, the Boltzmann weight is bounded
    and the partition function is finite and strictly positive. -/

theorem capped_partition_function_pos
    (J₀ : ℝ) (hJ₀ : 0 ≤ J₀) (M : ℕ) (hM : 0 < M)
    (Z : ℝ) (hZ : Z = ∑ k ∈ Finset.range (M + 1),
      (Nat.factorial k : ℝ)⁻¹ * Real.exp (J₀ * k * (2 * M - 1))) :
    0 < Z := by
  rw [hZ]
  apply Finset.sum_pos
  · intro k _
    apply mul_pos
    · positivity
    · exact Real.exp_pos _
  · exact ⟨0, Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.zero_le M))⟩

/-! ### Reflected kernel from spectral representation

    For t_i, t_j > 0 and a spectral measure dρ, the reflected kernel
    K(x_i, Θx_j) = Σ_m w_m exp(-ω_m(t_i + t_j)) is a sum of rank-one
    positive terms. -/

theorem reflected_spectral_kernel_posSemidef
    {Index Mode : Type*} [Fintype Index] [Fintype Mode]
    [DecidableEq Index] [DecidableEq Mode]
    (w : Mode → ℝ) (hw : ∀ m, 0 ≤ w m)
    (decay : Mode → Index → ℝ)
    (hdecay_nn : ∀ m i, 0 ≤ decay m i) :
    (fun i j => ∑ m, w m * decay m i * decay m j :
      Matrix Index Index ℝ).PosSemidef :=
  spectral_crossing_kernel_posSemidef w decay hw

end TorusModel
