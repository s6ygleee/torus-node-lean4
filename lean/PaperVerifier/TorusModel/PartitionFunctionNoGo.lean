namespace TorusModel

/-- The two transfer realisations distinguished in the tested candidate family. -/
inductive TestedTransferRealisation
  | hermitianSymmetrisation
  | exactOrderedAppend
  deriving DecidableEq

/-- The four optional factors do not change the transfer realisation label. -/
structure TestedPartitionCandidate where
  transfer : TestedTransferRealisation
  thetaFactor : Bool
  haarFactor : Bool
  gaussianFactor : Bool
  breathingFactor : Bool

def testedReflectionPositive (c : TestedPartitionCandidate) : Prop :=
  c.transfer = TestedTransferRealisation.hermitianSymmetrisation

def testedRetainsExactOrder (c : TestedPartitionCandidate) : Prop :=
  c.transfer = TestedTransferRealisation.exactOrderedAppend

/-- In the stated two-branch encoding, reflection positivity and exact ordered
append retention cannot both hold. -/
theorem tested_partition_candidate_tradeoff (c : TestedPartitionCandidate) :
    ¬ (testedReflectionPositive c ∧ testedRetainsExactOrder c) := by
  cases c with
  | mk transfer theta haar gaussian breathing =>
    cases transfer <;> simp [testedReflectionPositive, testedRetainsExactOrder]
end TorusModel