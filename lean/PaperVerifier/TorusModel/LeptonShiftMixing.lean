/-
  Finite linear algebra of the lepton shift symmetry.

  * Covariance: if `Sᴴ Y S_f = φ Y` with `S S ᴴ = 1`, `S_f S_fᴴ = 1` and
    `φ φ̄ = 1`, then `Y Yᴴ` commutes with `S`.
  * In an eigenbasis of `S` with distinct eigenvalues, a matrix commuting with
    `S` is diagonal.
  * A unitary that diagonalises a diagonal matrix with distinct entries has
    at most one nonzero entry in every column, and the product `Uᴴ V` of two
    such unitaries has the same property.  Hence the mixing matrix is a
    permutation matrix up to phases.
  * A matrix commutes with the cyclic shift exactly when it is circulant, and
    the discrete Fourier vectors are eigenvectors of the cyclic shift of
    order three.

  The existence of the shift symmetry, its covariance on the lepton
  Yukawa matrices, the distinctness of its eigenvalues and the
  nondegeneracy of the charged-lepton and neutrino spectra are inputs
  stated in the paper.
-/
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Data.Matrix.Basis

namespace TorusModel.LeptonShiftMixing

open Matrix

variable {n : ℕ}

/-- Covariance of `Y` under `S` implies that `Y Yᴴ` commutes with `S`. -/
theorem gram_commutes_of_covariant (S Sf Y : Matrix (Fin n) (Fin n) ℂ) (φ : ℂ)
    (hS : S * Sᴴ = 1) (hSf : Sf * Sfᴴ = 1) (hφ : φ * star φ = 1)
    (hcov : Sᴴ * Y * Sf = φ • Y) :
    (Y * Yᴴ) * S = S * (Y * Yᴴ) := by
  have h1 : Sᴴ * (Y * Yᴴ) * S = Y * Yᴴ := by
    have e1 : (Sᴴ * Y * Sf) * (Sᴴ * Y * Sf)ᴴ = Sᴴ * (Y * Yᴴ) * S := by
      simp only [conjTranspose_mul, conjTranspose_conjTranspose]
      calc Sᴴ * Y * Sf * (Sfᴴ * (Yᴴ * S)) = Sᴴ * Y * (Sf * Sfᴴ) * Yᴴ * S := by
            simp only [Matrix.mul_assoc]
        _ = Sᴴ * (Y * Yᴴ) * S := by rw [hSf]; simp only [Matrix.mul_one, Matrix.mul_assoc]
    have e2 : (φ • Y) * (φ • Y)ᴴ = Y * Yᴴ := by
      rw [conjTranspose_smul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, hφ, one_smul]
    rw [← e1, hcov, e2]
  calc (Y * Yᴴ) * S = (S * Sᴴ) * (Y * Yᴴ) * S := by rw [hS, Matrix.one_mul]
    _ = S * (Sᴴ * (Y * Yᴴ) * S) := by simp only [Matrix.mul_assoc]
    _ = S * (Y * Yᴴ) := by rw [h1]

/-- A matrix commuting with a diagonal matrix with distinct entries is diagonal. -/
theorem offDiag_eq_zero_of_commute_diagonal (s : Fin n → ℂ) (hs : Function.Injective s)
    (H : Matrix (Fin n) (Fin n) ℂ) (h : H * diagonal s = diagonal s * H) :
    ∀ i j, i ≠ j → H i j = 0 := by
  intro i j hij
  have hij' := congrFun (congrFun h i) j
  rw [mul_diagonal, diagonal_mul] at hij'
  have hne : s j - s i ≠ 0 := sub_ne_zero.mpr (fun e => hij (hs e).symm)
  have : H i j * (s j - s i) = 0 := by rw [mul_sub]; rw [hij']; ring
  exact (mul_eq_zero.mp this).resolve_right hne

/-- A matrix with at most one nonzero entry in each column. -/
def ColumnMonomial (U : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ∀ j i i', U i j ≠ 0 → U i' j ≠ 0 → i = i'

/-- The columns of a matrix that diagonalises a diagonal matrix with distinct
entries have at most one nonzero entry. -/
theorem columnMonomial_of_diagonalises (h : Fin n → ℂ) (hh : Function.Injective h)
    (U : Matrix (Fin n) (Fin n) ℂ) (d : Fin n → ℂ)
    (hU : diagonal h * U = U * diagonal d) : ColumnMonomial U := by
  intro j i i' hi hi'
  have e : ∀ k, h k * U k j = U k j * d j := by
    intro k
    have := congrFun (congrFun hU k) j
    rwa [diagonal_mul, mul_diagonal] at this
  have ei : h i = d j := by
    have := e i
    exact mul_right_cancel₀ hi (by rw [this, mul_comm])
  have ei' : h i' = d j := by
    have := e i'
    exact mul_right_cancel₀ hi' (by rw [this, mul_comm])
  exact hh (ei.trans ei'.symm)

/-- The product `Uᴴ V` of a unitary `U` and a matrix `V` whose columns have at
most one nonzero entry, with `U` of the same kind, again has this property. -/
theorem columnMonomial_mixing (U V : Matrix (Fin n) (Fin n) ℂ) (hU : Uᴴ * U = 1)
    (cU : ColumnMonomial U) (cV : ColumnMonomial V) : ColumnMonomial (Uᴴ * V) := by
  intro j i i' hi hi'
  -- the entry `(Uᴴ V) i j` reduces to a single term
  have single : ∀ k0, V k0 j ≠ 0 → ∀ a, (Uᴴ * V) a j = star (U k0 a) * V k0 j := by
    intro k0 hk0 a
    rw [Matrix.mul_apply]
    refine Finset.sum_eq_single k0 ?_ (by simp)
    intro k _ hk
    have : V k j = 0 := by
      by_contra hne
      exact hk (cV j k k0 hne hk0)
    simp [this]
  obtain ⟨k0, hk0⟩ : ∃ k0, V k0 j ≠ 0 := by
    by_contra hall
    push Not at hall
    apply hi
    rw [Matrix.mul_apply]
    exact Finset.sum_eq_zero (fun k _ => by simp [hall k])
  have ui : U k0 i ≠ 0 := by
    intro h0; apply hi; rw [single k0 hk0 i, h0]; simp
  have ui' : U k0 i' ≠ 0 := by
    intro h0; apply hi'; rw [single k0 hk0 i', h0]; simp
  by_contra hne
  have orth := congrFun (congrFun hU i) i'
  rw [Matrix.mul_apply, one_apply_ne hne] at orth
  have : ∑ k, Uᴴ i k * U k i' = star (U k0 i) * U k0 i' := by
    refine Finset.sum_eq_single k0 ?_ (by simp)
    intro k _ hk
    have : U k i' = 0 := by
      by_contra hne'
      exact hk (cU i' k k0 hne' ui')
    simp [this]
  rw [this] at orth
  exact (mul_ne_zero (star_ne_zero.mpr ui) ui') orth

/-- Assembled statement in an eigenbasis `S = diagonal s` of the shift with
distinct eigenvalues: if both Yukawa matrices are covariant and their
Gram matrices have nondegenerate spectra, the mixing matrix `U_eᴴ U_ν` has at
most one nonzero entry in each column, i.e. it is a permutation matrix up to
phases. -/
theorem mixing_is_monomial (s : Fin n → ℂ) (hs : Function.Injective s)
    (hS : diagonal s * (diagonal s)ᴴ = 1)
    (Ye Yn Se Sn Ue Un : Matrix (Fin n) (Fin n) ℂ) (φe φn : ℂ)
    (hSe : Se * Seᴴ = 1) (hSn : Sn * Snᴴ = 1)
    (hφe : φe * star φe = 1) (hφn : φn * star φn = 1)
    (hce : (diagonal s)ᴴ * Ye * Se = φe • Ye) (hcn : (diagonal s)ᴴ * Yn * Sn = φn • Yn)
    (de dn : Fin n → ℂ)
    (hde : Function.Injective (fun i => (Ye * Yeᴴ) i i))
    (hdn : Function.Injective (fun i => (Yn * Ynᴴ) i i))
    (hUe : (Ye * Yeᴴ) * Ue = Ue * diagonal de) (hUn : (Yn * Ynᴴ) * Un = Un * diagonal dn)
    (hUeu : Ueᴴ * Ue = 1) :
    ColumnMonomial (Ueᴴ * Un) := by
  have diag_of : ∀ (Y Sf : Matrix (Fin n) (Fin n) ℂ) (φ : ℂ), Sf * Sfᴴ = 1 →
      φ * star φ = 1 → (diagonal s)ᴴ * Y * Sf = φ • Y →
      Y * Yᴴ = diagonal (fun i => (Y * Yᴴ) i i) := by
    intro Y Sf φ h1 h2 h3
    have hc := gram_commutes_of_covariant (diagonal s) Sf Y φ hS h1 h2 h3
    have hz := offDiag_eq_zero_of_commute_diagonal s hs (Y * Yᴴ) hc
    ext i j
    by_cases hij : i = j
    · subst hij; simp
    · rw [hz i j hij, diagonal_apply_ne _ hij]
  have ce : ColumnMonomial Ue := by
    refine columnMonomial_of_diagonalises _ hde Ue de ?_
    rw [← diag_of Ye Se φe hSe hφe hce]; exact hUe
  have cn : ColumnMonomial Un := by
    refine columnMonomial_of_diagonalises _ hdn Un dn ?_
    rw [← diag_of Yn Sn φn hSn hφn hcn]; exact hUn
  exact columnMonomial_mixing Ue Un hUeu ce cn

/-! ### Circulant matrices and the cyclic shift -/

/-- The cyclic shift `e_i ↦ e_{i-1}`: `(P)_{ij} = 1` exactly when `j = i + 1`. -/
def cyclicShift (n : ℕ) [NeZero n] : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.of fun i j => if j = i + 1 then 1 else 0

/-- A matrix commutes with the cyclic shift exactly when it is circulant. -/
theorem commute_cyclicShift_iff [NeZero n] (M : Matrix (Fin n) (Fin n) ℂ) :
    M * cyclicShift n = cyclicShift n * M ↔ ∀ i j, M (i + 1) (j + 1) = M i j := by
  have hl : ∀ i j, (M * cyclicShift n) i j = M i (j - 1) := by
    intro i j
    rw [Matrix.mul_apply]
    simp only [cyclicShift, Matrix.of_apply, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_eq_single (j - 1)]
    · simp
    · intro k _ hk
      have : j ≠ k + 1 := by
        intro h; apply hk; rw [h, add_sub_cancel_right]
      simp [this]
    · simp
  have hr : ∀ i j, (cyclicShift n * M) i j = M (i + 1) j := by
    intro i j
    rw [Matrix.mul_apply]
    simp only [cyclicShift, Matrix.of_apply, ite_mul, one_mul, zero_mul]
    rw [Finset.sum_eq_single (i + 1)]
    · simp
    · intro k _ hk; simp [hk]
    · simp
  constructor
  · intro h i j
    have := congrFun (congrFun h i) (j + 1)
    rw [hl, hr] at this
    simpa using this.symm
  · intro h
    ext i j
    rw [hl, hr]
    have := h i (j - 1)
    simpa using this.symm

/-- The three Fourier vectors are eigenvectors of the cyclic shift of order three,
with eigenvalues `1, ω, ω²`. -/
theorem fourier_eigenvector_three (ω : ℂ) (hω : ω ^ 3 = 1) (k : ℕ) :
    cyclicShift 3 *ᵥ ![1, ω ^ k, ω ^ (2 * k)] = ω ^ k • ![1, ω ^ k, ω ^ (2 * k)] := by
  have h3 : ω ^ (3 * k) = 1 := by rw [pow_mul, hω, one_pow]
  have h3' : ω ^ (k * 3) = 1 := by rw [Nat.mul_comm]; exact h3
  have h2 : ω ^ (2 * k) = ω ^ k * ω ^ k := by rw [two_mul, pow_add]
  have h1 : ω ^ k * ω ^ (2 * k) = 1 := by rw [← pow_add]; rw [show k + 2 * k = 3 * k by ring]; exact h3
  ext i
  fin_cases i <;> simp [cyclicShift, Matrix.mulVec, dotProduct] <;>
    first
    | rfl
    | exact h3'.symm
    | exact h2
    | exact h1.symm

end TorusModel.LeptonShiftMixing
