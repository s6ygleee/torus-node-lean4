/-
  Algebraic core of Proposition VI.8 (source polar links):
  unitary conjugation preserves unitarity, which is the covariance
  of the polar factor under change of frame.  The source-specific
  overlap data and numerical witnesses are external.
-/
import Mathlib.Algebra.Star.Basic

namespace TorusModel

variable {M : Type*} [Monoid M] [StarMul M] [InvolutiveStar M]

/-- Conjugation of a unitary element by a unitary element is unitary (left).
    For the polar factor U of an invertible matrix A, this gives
    polar(h† A h) = h† U h when h is unitary. -/
theorem polar_link_covariance_left
    {u h : M}
    (hu : star u * u = 1) (hhl : star h * h = 1) (hhr : h * star h = 1) :
    star (star h * u * h) * (star h * u * h) = 1 := by
  rw [star_mul, star_mul, star_star]
  simp only [mul_assoc]
  rw [← mul_assoc h (star h) (u * h), hhr, one_mul,
      ← mul_assoc (star u) u h, hu, one_mul, hhl]

/-- Conjugation of a unitary element by a unitary element is unitary (right). -/
theorem polar_link_covariance_right
    {u h : M}
    (hu : u * star u = 1) (hhl : star h * h = 1) (hhr : h * star h = 1) :
    (star h * u * h) * star (star h * u * h) = 1 := by
  rw [star_mul, star_mul, star_star]
  simp only [mul_assoc]
  rw [← mul_assoc h (star h) (star u * h), hhr, one_mul,
      ← mul_assoc u (star u) h, hu, one_mul, hhl]

/-- Edge reversal: conjugation by a unitary preserves the reversed-edge
    unitarity, since star (star h * u * h) = star h * star u * h. -/
theorem polar_link_edge_reversal_star
    {u h : M} :
    star (star h * u * h) = star h * star u * h := by
  rw [star_mul, star_mul, star_star]
  rfl

end TorusModel
