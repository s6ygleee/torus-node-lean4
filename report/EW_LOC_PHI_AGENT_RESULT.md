# 1809C / 1811C finite closure result

The finite electroweak calculation was rerun from
`physics/updates/1809C_2026-12-18_weak_Delta0_twoloop/verify.py` and
`verify2.py`. The recorded maximum replica-tensor residual is
`1.82e-12`; the (n=4) two-loop ratio bracket is strictly positive; and the
53-step no-pole diagnostic gives
\(\overline{\Delta}_0<3.208\times 10^{-3}\).

The exact algebraic (n=4) bracket is formalised by
`TorusModel.ElectroweakTwoLoop.n4_ratio_bracket_pos` and the discriminant
check by `n4_ratio_discriminant_neg`. The independent axiom printout is in
`verification/generated/ElectroweakTwoLoopAxiomAudit.lean`; both declarations
use only `propext`, `Classical.choice`, and `Quot.sound`.

For 1811C, the finite cubic reduction and the removal of `LOC-Phi` and `H3`
from the (b_0) premise list are retained exactly as stated in the update.
The remaining gap is `G-LOC3`; the continuum (b_0) claim remains conditional
on `LS0` and the heat/kernel transfer remainders.

The Higgs stability margin is not certified by the finite calculation. The
`G2-hom` premise and the physical Wilson/continuum transfer remain open.
