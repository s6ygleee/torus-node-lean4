# Electroweak two-loop ratio and stability boundary

This note reconciles the finite calculation in update 1809C with the physical
electroweak gap and Higgs-stability questions. It introduces no new action,
model premise, or claim of nonperturbative mass generation.

## Exact inequality within the stated two-loop truncation

Update 1809C gives, for the replica random-mass model at `n=4`, infrared
flow time `l`, `u(l)>0`, `Delta(l)>=0`, and `r(l)=Delta(l)/u(l)`,

    (d/dl) log r = -4 Delta - 48 u^2 + 72 u Delta - 40 Delta^2.

Completing the square gives the exact identity

    (d/dl) log r = -4 Delta - (78/5) u^2
                   - 40 (Delta - 9u/10)^2.

Consequently, on every interval `[l0,l1]` on which the two-loop truncated
equations are valid and `u>0`, `Delta>0`,

    r(l1) <= r(l0) exp[-integral(l0,l1) (4 Delta + 78u^2/5) dl].

The proof is direct integration of the displayed identity; no small-ratio
assumption is needed for the algebra. If `Delta(l0)=0`, the ratio is zero on
the invariant `Delta=0` surface. This strengthens the sign statement of
1809C B3 to a quantitative bound inside that particular perturbative
truncation. It does not control omitted three-loop terms, the physical
finite-volume measure, or cutoff-uniform polymer norms. The Lean statement
`ElectroweakTwoLoop.n4_ratio_bracket_pos` proves the positive quadratic
piece; it does not formalise the differential equation or this integral
estimate.

## Higgs-stability certificate budget

For the V1 reference-scale proxy in 1809C, the recorded margin is `0.0018`
and the one-loop integrated response coefficient is `K=8.2`. Within that
proxy a sufficient condition for the disorder correction to remain below
the margin is

    Delta_bar_0 < 0.0018 / 8.2 = 9/41000 ~= 2.19512e-4.

The reported gauge-seagull contribution alone is approximately `1.541e-4`,
leaving approximately `6.54e-5` for the combined scalar, Yukawa, exchange,
and cross-covariance contribution under this criterion. The finite-sample
quadratic estimate `6.2e-5--8.5e-5` lies below the threshold, while the
Cauchy--Schwarz estimate `4.0e-4` lies above it. Thus the available upper
bound does not certify stability. These figures use the one-loop Standard
Model flow as a proxy; the declared two-Higgs-doublet flow, common cutoff,
full gauge exchange term, and volume-uniform covariance bounds must be
inserted before a physical certificate can be claimed.

## Physical gap obligation

H2 asks for cutoff-uniform nonperturbative correlation decay in the
interacting SU(2) x U(1) plus Higgs measure. The two-loop ratio bound only
concerns a truncated replica beta system. Neither positivity of its
quadratic bracket nor the 53-step no-pole diagnostic supplies a uniform
polymer norm or a spectral gap for that physical measure. The source-to-
continuum and scalar Green-function homogenisation premises (`G2-hom`)
remain separate.

## Evidence and check

- `physics/updates/1809C_2026-12-18_weak_Delta0_twoloop/RESULT.md`,
  Sections B3 and A6--A9, supplies the coefficient identity and diagnostics.
- `physics/updates/1809C_2026-12-18_weak_Delta0_twoloop/verify.py` and
  `verify2.py` contain the finite replay; the stored output includes a SciPy
  convergence warning in one numerical root solve.
- `physics/updates/1799C_2026-12-17_manuscript_EMcoupling_Higgs/EDITS.md`
  records manuscript edits, not an independent gap theorem.
- `python physics/check_nogo.py` was run for this target with UTF-8 output;
  it returned no matching electroweak closed class.

No manuscript file was edited for this note.
