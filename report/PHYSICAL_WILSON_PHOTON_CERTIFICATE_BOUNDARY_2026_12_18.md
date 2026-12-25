# Physical Wilson photon certificate: current boundary

This note reconciles the D4 coupling normalisation, the archived Villain
certificate, and the still-open transfer to the physical Wilson measure.
The cited updates are `1765C`, `1769C`, `1775C`, `1803C`, and `1812C` under
`physics/updates/`. The latter currently contains `PLAN.md` but no final
`RESULT.md`. The no-go query for the target found `NG-C4`, which concerns a
positive-Sobolev moment bound for independent pair marks and does not rule out
the Wilson/Villain certificate considered here.

## The coupling being tested

The exact D4 triangle isotropy computation in `1769C/RESULT.md` gives
`1/e^2 = 2 beta_t` for the standard Wilson triangle action. Consequently the
matched value `1/e^2 = 8.84` corresponds to the **per-triangle** coupling
`beta_t = 4.42`, assuming the stated EM matching. The number `8.84` is not
an admissible per-triangle substitution on the D4 honeycomb. The canonical
hypercubic action has a different normalisation.

## What is proved and what is not

The manuscript theorem `thm:villain` in `en/08_em.tex` proves a conditional
zero-flux **Villain comparison** statement when its certified polymer
premises hold. It does not by itself establish photon masslessness for the
Wilson measure at `beta_t = 4.42`. `1775C` reproduces the undressed
certificate at `beta_V = 1.614` with `c' <= 0.314661` and finds the original
constant certifies dressing only to approximately `eps <= 0.0228`.

`1803C` sharpens the constant conditionally to

    c'_sharp = 4 pi^2 beta_V eps_F / (3 e b).

Its interval-input runs reach `eps <= 0.0687` (`0.0658` with margin), whereas
the physical Hartman--Watson route gives `eps` about `0.18`. At the latter
value the size-3--12 exact polymer part contributes about `0.0086` to
`eps_F`, while the stored size-13-and-higher tail bound is about `3.85`.
The currently certified upper bound therefore fails. The `1803C` lower
bound for the *existing* constant is already `c' >= 4.80` at `eps = 0.18`,
even if the tail were zero. The sharper constant gives only `c' >= 0.589`:
the method is not excluded, but it still lacks the necessary upper bound.
At `eps = 0.36` the sharper exact-part lower bound is `40.4` at the recorded
parameter `s = 0.1075`; this excludes that point within the given proof
framework regardless of tail improvements.

## Normalisation of the improved constant

The manuscript proof displays `2 pi^2 beta_V eps_F/(3 e b)` while its stored
certificate evaluates the more conservative `4 pi^2 beta_V eps_F/b`.
`1803C` derives the factor `1/(3e)` relative to that stored constant from
minimum polymer size three and `x <= exp(bx)/(e b)`, but does not derive the
manuscript's additional factor `1/2`. Its copied implementation
`cert/cert_sharp.cjs` explicitly computes `4 pi^2 beta_V eps_F/(3 e b)`.
The missing factor must be justified in the variance/flux normalisation or
the displayed manuscript inequality must be weakened. It cannot be used as
a physical certificate without that derivation. This is a proof-audit
finding, not a proof that the factor is mathematically false.

## Exact obligations for a physical H1 result

1. Give an exact positive Villain-mixture representation of the Wilson
   weight at `beta_t = 4.42`, and prove a dressing expectation small enough
   for the chosen polymer bound (`MIX-eps`).
2. Prove the per-triangle quadratic norm estimate defining `eps_F` from the
   actual polymer enumeration (`EPS-NORM`), including all rooted-walk and
   filling multiplicities.
3. Replace or sharpen the size-13-and-higher tail by a valid directed
   certificate at the physical dressing (`TAIL-PD`), or establish another
   Wilson argument with the same physical measure.
4. Verify the finite-volume-to-infinite-volume transfer and the residual
   `FS-Dq` and `KG-S` requirements for the exact mixture.

These are separate obligations. Neither the Villain comparison result nor
the sampled mixture LP solves them. H1 remains open at the physical Wilson
measure until a complete chain is exhibited.
