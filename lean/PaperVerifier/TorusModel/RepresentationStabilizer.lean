import Mathlib.Data.Set.Basic

namespace TorusModel

/-- Transformations that leave one field value fixed. -/
def pointwiseFixer {G V : Type*} (act : G -> V -> V) (v : V) : Set G :=
  {g | act g v = v}

/-- A value in a trivial representation is fixed by every transformation. -/
theorem pointwiseFixer_eq_univ_of_trivial
    {G V : Type*} (act : G -> V -> V)
    (hTrivial : forall g v, act g v = v) (v : V) :
    pointwiseFixer act v = Set.univ := by
  ext g
  simp [pointwiseFixer, hTrivial]

/-- If one transformation moves a value, its fixer is a proper subset. -/
theorem pointwiseFixer_ne_univ_of_moved
    {G V : Type*} (act : G -> V -> V) (v : V)
    (hMoved : exists g, act g v ≠ v) :
    pointwiseFixer act v ≠ Set.univ := by
  intro hEq
  obtain ⟨g, hg⟩ := hMoved
  have hFix : g ∈ pointwiseFixer act v := by
    rw [hEq]
    simp
  exact hg hFix

end TorusModel