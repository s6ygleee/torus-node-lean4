import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Algebra.Module.LinearMap.Basic

namespace TorusModel

/-- Opposite actions of one symmetry element forbid a nonzero intertwiner,
provided the target has no 2-torsion. -/
theorem intertwiner_zero_of_opposite_fixed_actions
    {R V W : Type*} [Semiring R]
    [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W]
    (cellAction : V →ₗ[R] V) (spinAction : W →ₗ[R] W)
    (T : V →ₗ[R] W)
    (hCell : cellAction = LinearMap.id)
    (hSpin : spinAction = -LinearMap.id)
    (hIntertwines : spinAction.comp T = T.comp cellAction)
    (hNoTwoTorsion : forall w : W, w + w = 0 -> w = 0) :
    T = 0 := by
  have hSign : -T = T := by
    simpa [hCell, hSpin] using hIntertwines
  ext v
  have hv := congrArg (fun L : V →ₗ[R] W => L v) hSign
  have hv' : -(T v) = T v := by simpa using hv
  have hsum : T v + T v = 0 := by
    nth_rw 2 [← hv']
    simp
  exact hNoTwoTorsion (T v) hsum

end TorusModel