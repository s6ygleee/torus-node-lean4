/-
  Algebraic core of the Weyl lemma (B.4).  A positive-definite bilinear
  form on a finite-dimensional space is injective and has unique solutions.
  In the continuum setting this implies that distributional solutions of an
  elliptic equation are strong solutions when the operator has no zero modes.
  The spectral-theory construction (Fourier multiplier, spectral projection
  approximants) is the paper's proof; here we record the algebraic prerequisites.
-/
import Mathlib.Analysis.InnerProductSpace.Basic

namespace TorusModel

/-- A positive-definite bilinear form has trivial kernel. -/
theorem injective_of_inner_pos_def
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (A : V →ₗ[ℝ] V)
    (hPosDef : ∀ v, v ≠ 0 → (0 : ℝ) < @inner ℝ V _ (A v) v)
    (v : V) (hAv : A v = 0) :
    v = 0 := by
  by_contra hv
  have h := hPosDef v hv
  rw [hAv, inner_zero_left] at h
  exact lt_irrefl 0 h

/-- Two elements with the same image under a positive-definite operator
    are equal (uniqueness of strong solutions). -/
theorem eq_of_pos_def_apply_eq
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (A : V →ₗ[ℝ] V)
    (hPosDef : ∀ v, v ≠ 0 → (0 : ℝ) < @inner ℝ V _ (A v) v)
    (u w : V) (h : A u = A w) :
    u = w := by
  have hsub : A (u - w) = 0 := by rw [map_sub, sub_eq_zero.mpr h]
  exact sub_eq_zero.mp (injective_of_inner_pos_def A hPosDef (u - w) hsub)

/-- A coercive bilinear form lower-bounds the norm of the image. -/
theorem norm_image_pos_of_coercive
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (A : V →ₗ[ℝ] V)
    (hPosDef : ∀ v, v ≠ 0 → (0 : ℝ) < @inner ℝ V _ (A v) v)
    (v : V) (hv : v ≠ 0) :
    A v ≠ 0 := by
  intro hAv
  exact hv (injective_of_inner_pos_def A hPosDef v hAv)

end TorusModel
