# Poisson--Rips good-box and homogenisation boundary

This note separates the physical Poisson--Rips obligations from the finite
comparison certificates. It does not certify a source-to-continuum limit.

## 1. Event inclusion

The finite comparison geometry proves the exact rational separation margins for
the hub-and-tube construction. The remaining statement is an implication of
events on the same Poisson sample:

\[
  \text{all local source predicates in a block hold}
  \Longrightarrow
  \text{the comparison bonds are present in the Poisson--Rips graph}.
\]

This requires a deterministic check of every mask, boundary convention, and
Rips edge predicate. The current Lean declarations cover the rational margins
only; they do not encode the full event inclusion.

## 2. Probability estimate

The comparison recursion

\[
q_{k+1}=10q_k^2, \qquad q_0=0.076723,
\]

falls below the recorded LSS threshold after six steps. This is exact finite
arithmetic. To obtain a physical good-box estimate one must prove the initial
bad-event bound for the Poisson--Rips block, including point counts, local
degree bounds, geometric regularity, and the Wilson/fermion local predicates.
The current 1806C outputs are finite-sample diagnostics, not this probability
bound.

## 3. Independence or domination

The comparison argument needs either finite-range independence of separated
block events or an explicit one-dependent domination theorem. The source
events overlap through stabilisation regions, so the required proof must state
the enlarged dependency neighbourhood and verify the hypotheses of the cited
domination theorem. The arithmetic threshold alone does not establish this.

## 4. QIP and homogenisation

After good boxes, one still needs volume regularity, chemical-distance bounds,
Poincare/isoperimetric inequalities, corrector sublinearity, tightness, and
identification of the effective diffusion/Maxwell coefficients. These are the
analytic hypotheses behind the QIP and homogenisation steps. The 1807C CMP and
G-L1 results are comparison/hub results and do not supply the full physical
Poisson--Rips corrector theorem.

## What is closed

- exact hub/tube separation arithmetic;
- finite comparison-bond threshold arithmetic;
- the six-step bad-density recursion and its monotonicity;
- finite graph-path concatenation;
- finite comparison implications once the external percolation theorem is
  invoked.

## What remains open

Event inclusion, the physical Poisson bad-box probability, dependency
domination, volume regularity, corrector/QIP estimates, and the transfer of
the resulting effective operator to the continuum remain open. Consequently
condition (S) and the source-to-continuum theorem must remain conditional.
