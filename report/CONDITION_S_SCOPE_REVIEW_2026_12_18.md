# Scope review: physical Gilbert supercriticality and subsequent homogenisation

## Verdict

The manuscript's condition (S) is **supercriticality of the unit-intensity
four-dimensional Gilbert graph with connection radius 3/2**. It is not the
good-box, Poincare, corrector, or quantum invariance principle package. The
proof chain recorded in updates 1610C, 1621C, 1622C and in the current PRD v2
manuscript closes (S) at its stated scope, subject to an independent replay of
the finite certificate and review of its code-to-event semantics. The stronger
homogenisation obligations remain open.

## Evidence chain

1. `physics/updates/1548_2026-12-01_S_bond_support_geometry/RESULTS.md`
   proves that comparison bonds with no common endpoint depend on Poisson
   restrictions to supports with zero-volume intersection. This supplies the
   1-independence hypothesis. It also spells out the event inclusion masks;
   exact predicate arithmetic was subsequently implemented in 1549.
2. `physics/updates/1549_2026-12-01_S_tube_interval_geometry/`
   records the exact integer geometry and reachable state graph. The
   completed directed recurrence is copied into
   `physics/updates/1610C_2026-12-11_S_interval_dp_checkpointed/RESULT_interval_tube_fixed.json`:
   9,484 states, 192-bit Arb scalar enclosures, exact integer floor at
   scale 2^64, and tube-failure upper bound 0.11288940189096046.
3. The certified hub-failure upper bound 0.018431004276852795 is in
   `physics/updates/1545_2026-11-30_S_hub_coarse_interval/RESULT_N60_90_240.json`.
   Therefore each bond has failure probability at most
   0.14975141044466606, so its open probability is at least
   0.85024858955533394.
4. Theorem 1.3 of Balister, Johnston, Savery and Scott,
   *Improved bounds for 1-independent percolation on Z^n*, Electronic
   Journal of Probability 30 (2025), DOI 10.1214/25-EJP1341, establishes
   p_max(Z^2) <= 0.8457 for 1-independent bond processes. The required
   strict inequality holds. The comparison bonds therefore percolate.
5. `physics/updates/1622C_2026-12-11_bottlenecks_1_7/PLAN.md` checks the
   common-hub concatenation: a hub event joins any two points of B(w,1)
   within radius 1.6 using graph steps <= 1.5. Adjacent open comparison
   bonds concatenate into a path of the original Gilbert graph. Disjoint
   radius-one hub balls at distinct comparison vertices ensure an infinite
   comparison path contains infinitely many distinct Gilbert vertices.
   Ergodicity upgrades positive probability to almost sure existence.
6. The manuscript presents this chain in
   `paper_v2_work/prd_submission/en/11_unitarity.tex` around lines 419-508,
   including the numerical bound and explicit separation of later estimates.

## Independent-check boundary

This review inspected the arithmetic result and proof records but did not
rerun all 2.76 billion cell scans or independently certify every code-to-event
predicate. The 1621C and 1622C folders contain concise PLAN.md proof records,
not standalone RESULT.md files. The local evidence supports the manuscript's
specific supercriticality claim; an independent verifier should replay the
certificate and check exact graph hashes before treating the computer-assisted
proof as independently reproduced.

## Still open after (S)

- Volume regularity, chemical distance and boundary-hole mass bounds for
  the physical infinite cluster at the uniformity needed downstream.
- A good-box and Poincare/isoperimetric estimate with quantitative tails.
- Corrector sublinearity and the quenched invariance principle for the
  relevant scalar or one-form walk, including the correct operator and
  conductance law.
- Two-scale homogenisation for a spatially varying coframe and identification
  of common continuum coefficients.
- Averaged reflection positivity and the other source-to-continuum
  conditions; they do not follow from supercriticality.

The old label “(S) open” should therefore be replaced by “(S) proved at
supercriticality scope; stronger good-box and homogenisation open,” while
retaining the independent certificate replay as a release verification task.
