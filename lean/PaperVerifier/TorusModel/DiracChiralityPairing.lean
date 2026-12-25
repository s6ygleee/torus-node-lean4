import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.LinearMap.Basic

namespace TorusModel

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- Anticommutation with chirality sends a Dirac eigenvector of eigenvalue
`lambda` to an eigenvector of eigenvalue `-lambda`. -/
theorem dirac_chirality_flips_eigenvalue
    (D Gamma : V →ₗ[K] V) (v : V) (lambda : K)
    (hAnti : D.comp Gamma = -(Gamma.comp D))
    (hEigen : D v = lambda • v) :
    D (Gamma v) = (-lambda) • Gamma v := by
  calc
    D (Gamma v) = -(Gamma (D v)) := by
      have h := congrArg (fun L : V →ₗ[K] V => L v) hAnti
      simpa using h
    _ = (-lambda) • Gamma v := by
      rw [hEigen]
      simp

/-- An involutive chirality operator cannot annihilate a nonzero vector. -/
theorem chirality_involution_preserves_nonzero
    (Gamma : V →ₗ[K] V) (v : V)
    (hInvolutive : Gamma.comp Gamma = LinearMap.id)
    (hNonzero : v ≠ 0) : Gamma v ≠ 0 := by
  intro hZero
  apply hNonzero
  calc
    v = Gamma (Gamma v) := by
      have h := congrArg (fun L : V →ₗ[K] V => L v) hInvolutive
      simpa using h.symm
    _ = 0 := by rw [hZero]; simp

end TorusModel