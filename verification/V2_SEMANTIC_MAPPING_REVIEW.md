# PRD v2 paper--Lean semantic review

## Result

The current map assigns Lean keys to 126 of the 187 numbered statements: 8 exact finite counterparts, 43 finite or conditional principal subclaims, and 75 supporting declarations. Fifty-four statements have no direct Lean key, and seven remain explicitly open hypotheses.

The rows are classified by the proposition actually elaborated, not by declaration names. An exact row has the same finite mathematical content. A core row proves a stated principal subclaim under visible premises. A supporting row supplies a limited algebraic, analytic, or computational step and does not prove the full paper statement.

## Review conclusions

1. The eight exact rows are finite definitions or algebraic identities. In particular, `beta_one_exact` checks the chosen beta-one law; it does not derive beta=1 from the unrestricted source.
2. The 43 finite or conditional core rows retain their stated boundaries. The largest remaining boundaries concern the marked-cover interpretation of the four coordinates, source selection of gauge and matter data, interacting electroweak control, common-measure renormalisation, and continuum reconstruction.
3. The 75 supporting rows are not promoted to full proofs. Scope differences remain recorded in `report/FORMAL_SCOPE_DIFFERENCES.md` and `report/SEMANTIC_SCOPE_NOTES.md`.
4. Seven hypotheses remain open: Wilson photon masslessness, the electroweak gap, the Yang--Mills mass gap, reflection positivity for the unrestricted source, neutral response, the quantitative cell Poincare estimate, and local attachment.
5. Recent finite algebraic supports cover chirality pairing, representation stabilizers, scalar-to-spin-2 intertwiners, triality, partition-function alternatives, a two-site finite-moment nonclosure witness, and the variational minimum-order step for the Rayleigh comparison, and the abstract path-gluing step for buffered components. These do not discharge the source-level, probability, or continuum premises associated with their paper labels.
6. TorusModel.SourceCompletion.pushWeight_identifiable_iff_observation_injective proves that finite push-forward is faithful on all real source weights exactly when the observation map is injective. This closes the finite information-loss criterion, not the selection of a physical Poisson law.

## Statements that must not be described as fully formalised

- `thm:gravity` and `thm:dynGR`: Lean proves only pointwise algebra after geometric premises. Axiom M, a local covariant continuum limit, positive Einstein coefficient, common metric coupling, and Lorentzian reconstruction remain outside the formal type.
- `thm:source-continuum`: Lean proves a tight reflection-positive subsequence implication and a summable Ward-remainder implication. The eight source-specific conditions are not discharged.
- `prop:d4-coexact-symbol-counterexample`: Lean formalises the scalar inequality after the finite incidence block is certified; the incidence construction remains certificate evidence.
- `lem:periodic-transverse-rank`: Lean checks global arithmetic from the per-momentum rank census; the Fourier block-rank argument remains a paper proof.
- `prop:source-polar-links`: the numerical matrices are indexed, but the full polar-decomposition covariance theorem has no Lean counterpart.
- `prop:finite-poisson-ward-nonclosure`: Lean proves a two-site algebraic witness that the second power sum is not a function of the first. The Poisson almost-sure conditional-law assertion still depends on the paper's positive-density and local-coordinate argument.
- `lem:buffered-components`: Lean proves path-gluing after adjacent distinguished components are known to overlap. The paper's diameter-to-component argument and random-box probability bounds are not formalised.

## Release condition

This semantic review is not an independent-kernel pass. The manuscript lookup macros and theorem surface must be regenerated together, followed by the full axiom and source checks and the strict Linux verification pipeline. Until then, the v1.2 development remains incomplete.