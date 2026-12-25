import PaperVerifier.TorusModel.ModelDefinitions
import PaperVerifier.TorusModel.LorentzSignature

/-!
  A finite, explicitly scoped package for relational reconstruction.

  This structure bundles only statements already proved in the finite model:
  the cardinality of the canonical one-step support and the signature of the
  selected quadratic form.  It does not assert that the unrestricted source
  determines a unique coframe, holonomy law, or continuum metric.
-/

namespace TorusModel

structure FiniteRelationalReconstruction : Prop where
  oneStepCard : Fintype.card canonicalOneStepSupport = 49
  lorentzSignature :
    sigPos (QuadraticMap.weightedSumSquares Real lorentzWeights) = 3 /\
    sigNeg (QuadraticMap.weightedSumSquares Real lorentzWeights) = 1

theorem finiteRelationalReconstruction : FiniteRelationalReconstruction := by
  exact
    { oneStepCard := canonicalOneStepSupport_card
      lorentzSignature := lorentz_signature }

end TorusModel
