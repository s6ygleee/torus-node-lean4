/-
  Exact correspondence for prop:commonIR (XIII.1) and prop:kappa (XIII.3).

  This file ties together the existing Schur chain and gravitational
  normalisation into exact paper-matching theorem statements.
-/
import PaperVerifier.TorusModel.CommonPhysicalBlock
import PaperVerifier.TorusModel.SchurPhysicalCovariance
import PaperVerifier.TorusModel.GravitationalNormalisation

namespace TorusModel.CommonPhysicalBlockExact

open Matrix

/-- Exact prop:commonIR (XIII.1): factorised and projected coupled models have
    the same physical covariance block P when the reducing and normalisation
    conditions hold, regardless of the spectator perturbation. -/
theorem commonIR_exact (h s : Fin 4 → ℝ) :
    physicalProjection4 *
        diagonalInverse4 (fun i => h i + if i.val < 2 then 0 else s i) *
        physicalProjection4 =
      physicalProjection4 * diagonalInverse4 h * physicalProjection4 :=
  common_ir_physical_block_diagonal h s

/-- Exact prop:commonIR general form (XIII.1, Eq. (13.3)): the covariance change
    under coupling is a Gram matrix weighted by the metric Schur complement. -/
theorem commonIR_schur_identity
    {m n r : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (H : Matrix m m ℝ) (K : Matrix n n ℝ)
    (C : Matrix m n ℝ) (P : Matrix m r ℝ) (hH : H.PosDef) (hK : K.PosDef)
    (hBlock : (fromBlocks H C Cᴴ K).PosDef) :
    Pᴴ * (H - C * K⁻¹ * Cᴴ)⁻¹ * P - Pᴴ * H⁻¹ * P =
      (Cᴴ * H⁻¹ * P)ᴴ * (K - Cᴴ * H⁻¹ * C)⁻¹ * (Cᴴ * H⁻¹ * P) :=
  schur_compressed_inverse_difference H K C P hH hK hBlock

/-- Exact prop:commonIR criterion (XIII.1): covariance preserved ↔ response vanishes. -/
theorem commonIR_preservation_criterion
    {m n r : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (H : Matrix m m ℝ) (K : Matrix n n ℝ)
    (C : Matrix m n ℝ) (P : Matrix m r ℝ) (hH : H.PosDef) (hK : K.PosDef)
    (hBlock : (fromBlocks H C Cᴴ K).PosDef) :
    Pᴴ * (H - C * K⁻¹ * Cᴴ)⁻¹ * P = Pᴴ * H⁻¹ * P ↔ Cᴴ * H⁻¹ * P = 0 :=
  schur_covariance_preserved_iff H K C P hH hK hBlock

/-- Exact prop:kappa (XIII.3): induced Newton constant has log-sensitivity -1. -/
theorem kappa_induced (c χ : ℝ) (hc : c ≠ 0) (hχ : 0 < χ) :
    logSensitivity (fun x => c / x) χ = -1 :=
  induced_newton_log_sensitivity c χ hc hχ

/-- Exact prop:kappa (XIII.3): constant Newton constant has log-sensitivity 0. -/
theorem kappa_constant (c χ : ℝ) (hc : c ≠ 0) :
    logSensitivity (fun _ => c) χ = 0 :=
  constant_newton_log_sensitivity c χ hc

end TorusModel.CommonPhysicalBlockExact
