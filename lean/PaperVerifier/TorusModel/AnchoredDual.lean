/-
  Algebraic core of the anchored-dual lemma (lem:anchored, A.3).

  Over a field, if a vector is not in the image of a linear inclusion,
  then there is a functional vanishing on the image that pairs nontrivially
  with it.  This is the linear-algebraic content of the duality argument:
  the annihilator of im(j_*) ⊂ H_1(K) supplies the relative cocycle.
  The geometric identification of j_* with the inclusion of a complement
  of a ball is a source input.
-/
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Quotient.Defs
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Algebra.Module.Projective

namespace TorusModel.AnchoredDual

open Module

/-- Over a field, if v is not in a subspace W, there exists a linear
functional that vanishes on W but is nonzero on v.  This is the algebraic
heart of the anchored-dual argument: the annihilator of the image of the
inclusion map provides the required relative cocycle. -/
theorem exists_dual_vanishing_on_subspace_nonzero_at
    {K V : Type*} [Field K]
    [AddCommGroup V] [Module K V]
    (W : Subspace K V) (v : V)
    (hv : v ∉ W) :
    ∃ f : Dual K V, (∀ w ∈ W, f w = 0) ∧ f v ≠ 0 := by
  have hq : W.mkQ v ≠ 0 := by
    rwa [ne_eq, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  obtain ⟨g, hg⟩ := Projective.exists_dual_eq_one K hq
  exact ⟨g.comp W.mkQ,
    fun w hw => by simp [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero.mpr hw],
    by simp [Submodule.mkQ_apply, hg]⟩

/-- If v is not in the range of a linear map j, there is a functional
vanishing on im(j) with nonzero pairing against v.  This is the form
used directly in lem:anchored: j is the map H_1(K \ U) → H_1(K). -/
theorem anchored_dual_of_not_in_range
    {K W V : Type*} [Field K]
    [AddCommGroup W] [Module K W]
    [AddCommGroup V] [Module K V]
    (j : W →ₗ[K] V) (v : V)
    (hv : v ∉ LinearMap.range j) :
    ∃ f : Dual K V, (∀ w, f (j w) = 0) ∧ f v ≠ 0 := by
  obtain ⟨f, hfW, hfv⟩ := exists_dual_vanishing_on_subspace_nonzero_at
    (LinearMap.range j) v hv
  exact ⟨f, fun w => hfW (j w) (LinearMap.mem_range_self j w), hfv⟩

/-- Finite-dimensional strengthening: the dual annihilator has
complementary dimension.  This witnesses that the space of functionals
vanishing on W has dimension dim V - dim W. -/
theorem anchored_dual_annihilator_rank
    {K V : Type*} [Field K]
    [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (W : Subspace K V) :
    Module.finrank K W + Module.finrank K W.dualAnnihilator = Module.finrank K V :=
  W.finrank_add_finrank_dualAnnihilator_eq

end TorusModel.AnchoredDual
