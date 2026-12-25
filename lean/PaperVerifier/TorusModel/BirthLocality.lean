/-
  Algebraic core of the locality-of-births lemma (lem:birth, A.2).

  When a vertex is added to a complex, new H_1 classes arise only from
  components of the link that are disconnected in the existing complex.
  Each such class has a representative supported in a ball of radius
  equal to the reconnection radius.  The probabilistic tail bound
  (Penrose--Pisztora) is an input, not proved here.
-/
import Mathlib.Algebra.Exact.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Dimension.Finrank

namespace TorusModel.BirthLocality

/-- When the connecting map δ : H̃₀(lk) → H̃₀(K) is injective,
no new kernel generators appear and dim H₁(K') is determined by
dim H₁(K) minus the rank of the inclusion α.  This is the case
where the link is connected in K, so no new H₁ classes are born. -/
theorem no_new_classes_when_link_connected
    {R : Type*} [DivisionRing R]
    {H1lk H1K H1K' H0lk H0K : Type*}
    [AddCommGroup H1lk] [Module R H1lk]
    [AddCommGroup H1K] [Module R H1K]
    [AddCommGroup H1K'] [Module R H1K']
    [AddCommGroup H0lk] [Module R H0lk]
    [AddCommGroup H0K] [Module R H0K]
    [FiniteDimensional R H1lk] [FiniteDimensional R H1K]
    [FiniteDimensional R H1K'] [FiniteDimensional R H0lk]
    [FiniteDimensional R H0K]
    (α : H1lk →ₗ[R] H1K) (β : H1K →ₗ[R] H1K') (γ : H1K' →ₗ[R] H0lk) (δ : H0lk →ₗ[R] H0K)
    (hαβ : Function.Exact α β)
    (hβγ : Function.Exact β γ)
    (hγδ : Function.Exact γ δ)
    (hδ_inj : LinearMap.ker δ = ⊥) :
    Module.finrank R H1K' + Module.finrank R (LinearMap.range α) =
      Module.finrank R H1K := by
  have hγδ' : LinearMap.ker δ = LinearMap.range γ :=
    LinearMap.exact_iff.mp hγδ
  rw [hδ_inj] at hγδ'
  have hβγ' : LinearMap.ker γ = LinearMap.range β :=
    LinearMap.exact_iff.mp hβγ
  have hαβ' : LinearMap.ker β = LinearMap.range α :=
    LinearMap.exact_iff.mp hαβ
  have hγ_zero : LinearMap.range γ = ⊥ := hγδ'.symm
  have hγ_eq_zero : γ = 0 := LinearMap.range_eq_bot.mp hγ_zero
  have hγ_ker_top : LinearMap.ker γ = ⊤ := by
    rw [LinearMap.ker_eq_top]
    exact hγ_eq_zero
  rw [hβγ'] at hγ_ker_top
  have hβ_dim := β.finrank_range_add_finrank_ker
  rw [hαβ'] at hβ_dim
  have hβ_range : Module.finrank R (LinearMap.range β) = Module.finrank R H1K' := by
    rw [hγ_ker_top, finrank_top]
  omega

/-- The general case: new classes are bounded by the kernel dimension.
This formalises that dim H₁(K') ≤ dim H₁(K) - dim(range α) + dim(ker δ)
when the Mayer--Vietoris sequence is exact.  The reconnection radius
controls the support of representatives through the kernel of δ. -/
theorem new_classes_bounded_by_link_kernel
    {R : Type*} [DivisionRing R]
    {H1lk H1K H1K' H0lk H0K : Type*}
    [AddCommGroup H1lk] [Module R H1lk]
    [AddCommGroup H1K] [Module R H1K]
    [AddCommGroup H1K'] [Module R H1K']
    [AddCommGroup H0lk] [Module R H0lk]
    [AddCommGroup H0K] [Module R H0K]
    [FiniteDimensional R H1lk] [FiniteDimensional R H1K]
    [FiniteDimensional R H1K'] [FiniteDimensional R H0lk]
    [FiniteDimensional R H0K]
    (α : H1lk →ₗ[R] H1K) (β : H1K →ₗ[R] H1K') (γ : H1K' →ₗ[R] H0lk) (δ : H0lk →ₗ[R] H0K)
    (hαβ : Function.Exact α β)
    (hβγ : Function.Exact β γ)
    (hγδ : Function.Exact γ δ) :
    Module.finrank R H1K' ≤
      Module.finrank R H1K - Module.finrank R (LinearMap.range α) +
        Module.finrank R (LinearMap.ker δ) := by
  have hαβ' : LinearMap.ker β = LinearMap.range α :=
    LinearMap.exact_iff.mp hαβ
  have hβγ' : LinearMap.ker γ = LinearMap.range β :=
    LinearMap.exact_iff.mp hβγ
  have hγδ' : LinearMap.ker δ = LinearMap.range γ :=
    LinearMap.exact_iff.mp hγδ
  have hβ_dim := β.finrank_range_add_finrank_ker
  rw [hαβ'] at hβ_dim
  have hγ_dim := γ.finrank_range_add_finrank_ker
  rw [hβγ'] at hγ_dim
  have hα_range_le : Module.finrank R (LinearMap.range α) ≤
      Module.finrank R H1K := Submodule.finrank_le _
  rw [hγδ']
  omega

end TorusModel.BirthLocality
