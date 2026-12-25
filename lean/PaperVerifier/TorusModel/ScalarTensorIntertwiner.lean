import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Algebra.Module.LinearMap.Basic

namespace TorusModel

variable {G K V W : Type*} [Field K]
  [AddCommGroup V] [Module K V]
  [AddCommGroup W] [Module K W]

/-- A linear map from a trivial representation into a representation with no
invariant vectors must vanish. -/
theorem equivariant_map_from_trivial_representation_eq_zero
    (rho : G → (W →ₗ[K] W)) (F : V →ₗ[K] W)
    (hNoInvariant : forall w, (forall g, rho g w = w) -> w = 0)
    (hEquivariant : forall g v, rho g (F v) = F v) :
    F = 0 := by
  ext v
  apply hNoInvariant
  intro g
  exact hEquivariant g v

end TorusModel