# Finite bridge closure record: 1806C, 1809C, and 1811C

This record closes the bookkeeping and finite calculation layer only. It does
not turn the source-to-continuum assumptions into theorems.

## 1806C: Wilson/fermion island diagnostics

The completed numerical files are stored under
`physics/updates/1806C_2026-12-18_ISE_sub_W0_islands/` and are covered by its
`SHA256SUMS.txt`. The recorded jobs are reproducible diagnostics for the fixed
seeds and finite volumes:

- N1 records the IMS quantities for the (L=7) sample.
- N2 records the finite box certificates for (l=2,ldots,6); every tested
  box has `frac_below = 0` in the recorded sample.
- N3 records one connected component at every tested parameter point and the
  finite normalized gaps.
- N4 records the random-Bravais degree and distance diagnostics.
- N6 records the nonzero-determinant witness and its floating-point residual.

These are finite numerical statements. A probability-uniform IMS estimate, a
volume-uniform Wilson gap, the determinant sublevel-set estimate, and the
island-index theorem remain separate analytic obligations.

## 1809C: electroweak finite calculation

The scripts `verify.py` and `verify2.py` were rerun in the update directory.
The replica-tensor contractions have maximum residual (1.82\times10^{-12}),
the two-loop sign test gives a strictly positive quadratic bracket for the
recorded (n)-values, and the no-pole numerical threshold is
\(\overline\Delta_0 < 3.208\times10^{-3}\). These close the stated finite
algebra and numerical checks.

They do not certify the Higgs stability margin: the gauge-seagull contribution
and the Cauchy--Schwarz bound remain too large for that conclusion. The
QH-cov-0 statement still depends on the named homogenisation premise
`G2-hom`.

## 1811C: LOC-\(\Phi\) and (b_0)

The update gives the finite algebraic reduction of the cubic coefficient and
removes `LOC-Phi` and `H3` from the (b_0) premise list only under the stated
hub and transfer assumptions. The remaining bookkeeping gap is `G-LOC3`,
and the continuum (b_0) statement remains conditional on `LS0` and the
listed heat/kernel transfer remainders.

The exact $n=4$ ratio inequality is also represented in Lean by
`TorusModel.ElectroweakTwoLoop.n4_ratio_bracket_pos` and its negative-
discriminant companion. These declarations prove only the displayed finite
quadratic facts; they do not prove the two-loop truncation or the physical RG
flow.

## Closure boundary

The finite calculations and their provenance are now complete for these three
updates. No claim is made here about a physical Wilson photon, a continuum
electroweak gap, or an unconditional source-to-continuum limit.
