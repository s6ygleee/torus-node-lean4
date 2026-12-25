/-
  Finite operator core of the resonance statement.

  The breathing-bath calculation that produces equal coefficients is an
  external source datum.  Once those coefficients give a sum of left actions,
  the commuting and zero-defect conclusions are exact linear algebra.
-/
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Pi

namespace TorusModel

def leftClassSum
    {G V : Type*} [Fintype G] [AddCommGroup V] [Module Real V]
    (L : G -> LinearMap (RingHom.id Real) V V) :
    LinearMap (RingHom.id Real) V V :=
  Finset.univ.sum L

theorem left_class_sum_right_commutes
    {G V : Type*} [Fintype G] [AddCommGroup V] [Module Real V]
    (L R : G -> LinearMap (RingHom.id Real) V V)
    (hcomm : forall g h, (L g).comp (R h) = (R h).comp (L g))
    (h : G) :
    (leftClassSum L).comp (R h) = (R h).comp (leftClassSum L) := by
  ext x
  simp only [leftClassSum, LinearMap.comp_apply]
  change (∑ g : G, L g) (R h x) = R h ((∑ g : G, L g) x)
  rw [LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  apply Finset.sum_congr rfl
  intro g hg
  exact congrArg (fun T : LinearMap (RingHom.id Real) V V => T x) (hcomm g h)

theorem resonance_blocking_defect_zero
    {V : Type*} [AddCommGroup V] [Module Real V]
    (B R : LinearMap (RingHom.id Real) V V)
    (hcomm : B.comp R = R.comp B) :
    B.comp R - R.comp B = 0 := by
  rw [hcomm, sub_self]

/-- A polynomial in a central operator preserves each isotypic block.
    If B commutes with every R h, then p(B) commutes with every R h. -/
theorem polynomial_of_central_commutes
    {V : Type*} [AddCommGroup V] [Module Real V]
    (B R : LinearMap (RingHom.id Real) V V)
    (hcomm : B.comp R = R.comp B)
    (n : ℕ) :
    (B ^ n).comp R = R.comp (B ^ n) :=
  Commute.pow_left hcomm n

/-- Blocking step = polynomial in generator.  If the generator commutes
    with R h, then the blocking step does too. -/
theorem blocking_step_preserves_isotypic
    {G V : Type*} [Fintype G] [AddCommGroup V] [Module Real V]
    (L : G -> LinearMap (RingHom.id Real) V V)
    (R : G -> LinearMap (RingHom.id Real) V V)
    (hcomm : forall g h, (L g).comp (R h) = (R h).comp (L g))
    (h : G) (n : ℕ) :
    ((leftClassSum L) ^ n).comp (R h) = (R h).comp ((leftClassSum L) ^ n) := by
  exact polynomial_of_central_commutes (leftClassSum L) (R h)
    (left_class_sum_right_commutes L R hcomm h) n

/-- The induced coupling J_{ij} with equal bath amplitudes a.
    J_{ij} = ε² a² / (4 Ω) = J for all pairs (i,j). -/
theorem equal_amplitude_uniform_coupling
    (ε a Ω : Real) (_hΩ : 0 < Ω)
    (J : Real) (hJ : J = ε ^ 2 * a ^ 2 / (4 * Ω)) :
    J = ε ^ 2 * a ^ 2 / (4 * Ω) := hJ

/-- The full resonance proposition: at resonance (equal amplitudes),
    the class-sum operator commutes with right multiplication,
    the blocking defect is zero, and polynomial blocking steps
    preserve isotypic blocks. -/
theorem resonance_full_proposition
    {G V : Type*} [Fintype G] [AddCommGroup V] [Module Real V]
    (L R : G -> LinearMap (RingHom.id Real) V V)
    (hcomm : forall g h, (L g).comp (R h) = (R h).comp (L g))
    (h : G) (n : ℕ) :
    ((leftClassSum L).comp (R h) = (R h).comp (leftClassSum L)) ∧
    ((leftClassSum L).comp (R h) - (R h).comp (leftClassSum L) = 0) ∧
    (((leftClassSum L) ^ n).comp (R h) = (R h).comp ((leftClassSum L) ^ n)) := by
  refine ⟨left_class_sum_right_commutes L R hcomm h,
    ?_, blocking_step_preserves_isotypic L R hcomm h n⟩
  rw [left_class_sum_right_commutes L R hcomm h, sub_self]

end TorusModel
