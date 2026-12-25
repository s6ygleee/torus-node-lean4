import Mathlib.Data.Set.Basic

namespace TorusModel

/-- A symmetry-invariant subset of a transitive orbit is either empty or the
whole orbit. This states the finite-selection obstruction without identifying
a particular physical orbit. -/
theorem invariant_subset_eq_univ_of_transitive
    {X : Type*} (Sym : Set (X ≃ X)) (S : Set X)
    (hTransitive : ∀ x y, ∃ e ∈ Sym, e x = y)
    (hInvariant : ∀ e ∈ Sym, ∀ x ∈ S, e x ∈ S)
    (hNonempty : S.Nonempty) :
    S = Set.univ := by
  ext y
  constructor
  · intro _
    simp
  · intro _
    obtain ⟨x, hx⟩ := hNonempty
    obtain ⟨e, he, hxy⟩ := hTransitive x y
    have hy : e x ∈ S := hInvariant e he x hx
    simpa [hxy] using hy

end TorusModel