# Contributing to torus-node-lean4

Reproductions, error reports, counterexamples and new formal proofs are all welcome. A failed
run reported with its log is a valid result. The project overview, open problems and starter
tasks are at https://www.levakuda.com/torus-node/for-researchers.html.

## Start here

- Starter tasks with time estimates: https://github.com/s6ygleee/torus-node/issues?q=is%3Aopen+label%3A%22good+first+issue%22
- To take a task, comment "I'll take this" on the issue; it is then labelled `claimed`. If a claimed
  task has no update for 14 days, it is reopened for others.
- Questions: https://github.com/s6ygleee/torus-node/discussions

## Build and check

The current release is **v2.0.0** (Lean 4.36.0). It is on the tag `v2.0.0` and the branch
`release/v2.0.0-lean436`; the default branch `main` still holds release v1.1.0 (Lean 4.32.1).
Base new work on `release/v2.0.0-lean436` unless an issue says otherwise.

```text
git clone --branch v2.0.0 --depth 1 https://github.com/s6ygleee/torus-node-lean4.git
cd torus-node-lean4
./verify_all.sh 2>&1 | tee verify.log      # fail-closed strict verification
lake build -K jobs=1                        # bounded build only
python supplement/reproducibility/reproduce.py --archive-root .
python supplement/reproducibility/run_interval_certificates.py --archive-root .
```

`V2_0_0_FRAMEWORK_STATUS.md` states what is verified and what is still pending.

## Reports

Use the issue forms: **Reproduction report** (pass or fail) or **Error or gap**. Always give the
commit or tag, the toolchain, your OS and the full log.

## Pull requests

- Do not weaken a statement, add an assumption or change a definition to make a proof pass;
  propose a changed statement as a new item.
- No `sorry`, `admit` or new axioms. The axiom audit must admit only `propext`, `Quot.sound` and
  `Classical.choice`.
- Say which paper item the change concerns, using the statement-to-declaration table in `report/`.
- A passing build is necessary but not sufficient; the maintainer also checks that the Lean
  statement matches the paper statement.

## Credit

Every report, including a failed reproduction, is acknowledged by name or GitHub handle in the
next release notes unless you ask otherwise. Contributions that change a result are acknowledged
in the next version of the paper (https://doi.org/10.20944/preprints202611.0941.v3); a substantial part of a new result leads to an offer of
co-authorship, agreed with the contributor. Details: https://www.levakuda.com/torus-node/for-researchers.html#credit

## License

Contributions are accepted under the repository's licenses (code MIT; data and text CC BY 4.0).
