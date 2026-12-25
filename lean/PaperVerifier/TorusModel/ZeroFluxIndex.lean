import Mathlib.Data.Int.Basic

namespace TorusModel

/-- Under the stated index formula, zero total flux gives zero net chiral index. -/
theorem net_chiral_index_zero_of_zero_flux
    (index totalFlux : Int)
    (hIndexFormula : index = totalFlux)
    (hZeroFlux : totalFlux = 0) :
    index = 0 :=
  hIndexFormula.trans hZeroFlux

/-- A zero net index alone does not exclude paired zero modes of opposite chirality. -/
theorem zero_index_allows_paired_zero_modes :
    Exists fun nPlus : Nat =>
      Exists fun nMinus : Nat =>
        And (0 < nPlus)
          (And (0 < nMinus)
            (Int.ofNat nPlus - Int.ofNat nMinus = 0)) :=
  Exists.intro 1
    (Exists.intro 1
      (And.intro (by decide)
        (And.intro (by decide) (by decide))))

end TorusModel