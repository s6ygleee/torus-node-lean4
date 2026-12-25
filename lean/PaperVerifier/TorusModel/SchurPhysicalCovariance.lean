import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Algebra.Order.Star.Real

namespace TorusModel

open Matrix

section SchurReduction

variable {m n r : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

omit [DecidableEq m] in
/-- The Schur complement is the attained minimum of the block quadratic form
over the metric variable, for each fixed physical vector. -/
theorem finite_schur_minimum (H : Matrix m m ℝ) (K : Matrix n n ℝ)
    (C : Matrix m n ℝ) (hK : K.PosDef) (x : m → ℝ) :
    IsLeast (Set.range (fun y : n → ℝ =>
      (star (x ⊕ᵥ y)) ᵥ* (fromBlocks H C Cᴴ K) ⬝ᵥ (x ⊕ᵥ y)))
      ((star x) ᵥ* (H - C * K⁻¹ * Cᴴ) ⬝ᵥ x) := by
  letI := hK.isUnit.invertible
  constructor
  · refine ⟨-((K⁻¹ * Cᴴ) *ᵥ x), ?_⟩
    dsimp only
    rw [schur_complement_eq₂₂ H C x _ hK.1]
    simp
  · rintro _ ⟨y, rfl⟩
    dsimp only
    rw [schur_complement_eq₂₂ H C x y hK.1]
    apply le_add_of_nonneg_left
    rw [← dotProduct_mulVec]
    exact hK.posSemidef.dotProduct_mulVec_nonneg _

omit [DecidableEq n] in
/-- For a positive definite weight, a rectangular matrix has zero weighted
Gram matrix precisely when every column vanishes. -/
private theorem weighted_gram_zero_iff (D : Matrix n n ℝ) (R : Matrix n r ℝ)
    (hD : D.PosDef) : Rᴴ * D * R = 0 ↔ R = 0 := by
  constructor
  · intro hz
    ext i j
    have hcol : R.col j = 0 := by
      by_contra hn
      have hp := hD.dotProduct_mulVec_pos hn
      have he : star (R.col j) ⬝ᵥ (D *ᵥ R.col j) = (Rᴴ * D * R) j j := by
        rw [dotProduct_mulVec]
        rfl
      exact (ne_of_gt hp) (he.trans (by rw [hz]; rfl))
    exact congrFun hcol i
  · rintro rfl
    simp

omit [DecidableEq n] in
/-- Positivity of the whole Hessian supplies the other Schur weight used to
compare covariances. Choose the minimizing first component for each test vector. -/
private theorem metric_schur_posDef (H : Matrix m m ℝ) (K : Matrix n n ℝ)
    (C : Matrix m n ℝ) (hH : H.PosDef) (hBlock : (fromBlocks H C Cᴴ K).PosDef) :
    (K - Cᴴ * H⁻¹ * C).PosDef := by
  letI := hH.isUnit.invertible
  apply Matrix.PosDef.of_dotProduct_mulVec_pos
    ((Matrix.IsHermitian.fromBlocks₁₁ C K hH.1).mp hBlock.1)
  intro y hy
  let x := -((H⁻¹ * C) *ᵥ y)
  have hxy : (x ⊕ᵥ y) ≠ 0 := by
    intro hz
    apply hy
    funext j
    exact congrFun hz (Sum.inr j)
  have hp := hBlock.dotProduct_mulVec_pos hxy
  rw [dotProduct_mulVec, schur_complement_eq₁₁ C K x y hH.1] at hp
  simpa [x, dotProduct_mulVec] using hp

/-- The change in compressed covariance is a positive weighted Gram matrix.
The observation map P can be rectangular. -/
theorem schur_compressed_inverse_difference (H : Matrix m m ℝ) (K : Matrix n n ℝ)
    (C : Matrix m n ℝ) (P : Matrix m r ℝ) (hH : H.PosDef) (hK : K.PosDef)
    (hBlock : (fromBlocks H C Cᴴ K).PosDef) :
    Pᴴ * (H - C * K⁻¹ * Cᴴ)⁻¹ * P - Pᴴ * H⁻¹ * P =
      (Cᴴ * H⁻¹ * P)ᴴ * (K - Cᴴ * H⁻¹ * C)⁻¹ * (Cᴴ * H⁻¹ * P) := by
  letI := hK.isUnit.invertible
  have hD := metric_schur_posDef H K C hH hBlock
  have hW := Matrix.add_mul_mul_inv_eq_sub H C K⁻¹ (-Cᴴ) hH.isUnit
    (Matrix.isUnit_nonsing_inv_iff.mpr hK.isUnit) (by
      simpa only [Matrix.inv_inv_of_invertible, Matrix.neg_mul, ← sub_eq_add_neg]
        using hD.isUnit)
  have hInv : (H - C * K⁻¹ * Cᴴ)⁻¹ = H⁻¹ +
      H⁻¹ * C * (K - Cᴴ * H⁻¹ * C)⁻¹ * Cᴴ * H⁻¹ := by
    simpa only [Matrix.inv_inv_of_invertible, Matrix.neg_mul, Matrix.mul_neg,
      ← sub_eq_add_neg, sub_neg_eq_add] using hW
  rw [hInv, Matrix.mul_add, Matrix.add_mul, add_sub_cancel_left]
  simp only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
    hH.inv.1.eq, Matrix.mul_assoc]

/-- A coupling preserves the full covariance of all observed vectors exactly
when its adjoint annihilates their uncoupled responses. -/
theorem schur_covariance_preserved_iff (H : Matrix m m ℝ) (K : Matrix n n ℝ)
    (C : Matrix m n ℝ) (P : Matrix m r ℝ) (hH : H.PosDef) (hK : K.PosDef)
    (hBlock : (fromBlocks H C Cᴴ K).PosDef) :
    Pᴴ * (H - C * K⁻¹ * Cᴴ)⁻¹ * P = Pᴴ * H⁻¹ * P ↔ Cᴴ * H⁻¹ * P = 0 := by
  have hD := metric_schur_posDef H K C hH hBlock
  calc
    _ ↔ Pᴴ * (H - C * K⁻¹ * Cᴴ)⁻¹ * P - Pᴴ * H⁻¹ * P = 0 := sub_eq_zero.symm
    _ ↔ _ := by
      rw [schur_compressed_inverse_difference H K C P hH hK hBlock]
      exact weighted_gram_zero_iff _ _ hD.inv

/-- Under the reducing-subspace and normalization assumptions of the common
physical block proposition, the projected coupled covariance equals P. -/
theorem schur_common_physical_covariance (H : Matrix m m ℝ) (K : Matrix n n ℝ)
    (C : Matrix m n ℝ) (P : Matrix m m ℝ) (hH : H.PosDef) (hK : K.PosDef)
    (hBlock : (fromBlocks H C Cᴴ K).PosDef) (hP : P.IsHermitian)
    (hReduce : P * H = H * P) (hSupport : P * (C * K⁻¹ * Cᴴ) * P = 0)
    (hNorm : P * H⁻¹ * P = P) :
    P * (H - C * K⁻¹ * Cᴴ)⁻¹ * P = P := by
  letI := hH.isUnit.invertible
  have hCP : Cᴴ * P = 0 := by
    apply (weighted_gram_zero_iff K⁻¹ (Cᴴ * P) hK.inv).mp
    simpa only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
      hP.eq, Matrix.mul_assoc] using hSupport
  have hComm : H⁻¹ * P = P * H⁻¹ := calc
    H⁻¹ * P = (H⁻¹ * P) * (H * H⁻¹) := by simp
    _ = H⁻¹ * (P * H) * H⁻¹ := by simp only [Matrix.mul_assoc]
    _ = H⁻¹ * (H * P) * H⁻¹ := by rw [hReduce]
    _ = (H⁻¹ * H) * P * H⁻¹ := by simp only [Matrix.mul_assoc]
    _ = P * H⁻¹ := by simp
  have hResponse : Cᴴ * H⁻¹ * P = 0 := by
    rw [Matrix.mul_assoc, hComm, ← Matrix.mul_assoc, hCP, Matrix.zero_mul]
  have equal := (schur_covariance_preserved_iff H K C P hH hK hBlock).mpr hResponse
  simpa only [hP.eq, hNorm] using equal

end SchurReduction

end TorusModel
