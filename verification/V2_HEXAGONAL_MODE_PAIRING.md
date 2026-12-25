# Finite chirality pairing for the hexagonal-mode argument

The checked finite result is a collection of four algebraic statements:

- `TorusModel.dirac_chirality_flips_eigenvalue`: if linear maps `D` and `Gamma` anticommute, an eigenvector of `D` with eigenvalue `lambda` is sent by `Gamma` to an eigenvector with eigenvalue `-lambda`.
- `TorusModel.chirality_involution_preserves_nonzero`: if `Gamma` squares to the identity, it cannot send a nonzero vector to zero.
- `TorusModel.ChiralModePairing.positive_nonzero_card_eq_negative_nonzero_card`: on a finite mode type carrying a chirality-flipping involution that preserves the nonzero predicate, the counts of positive- and negative-chirality nonzero modes are equal.
- `TorusModel.invariant_subset_eq_univ_of_transitive`: for a transitive family of bijective symmetries, an invariant nonempty subset is the whole orbit.

These statements formalise finite algebraic components of the paper's argument that a threefold degeneracy of nonzero hexagonal modes is not, by itself, a count of unpaired chiral zero modes. The identification of the three lattice momenta, the actual torus Dirac spectrum, and the source derivation of the relevant symmetry action remain outside these declarations.

Lean 4.36.0 reports the following axiom dependencies:

| declaration | axioms |
| --- | --- |
| `TorusModel.dirac_chirality_flips_eigenvalue` | `propext`, `Quot.sound` |
| `TorusModel.chirality_involution_preserves_nonzero` | `propext`, `Quot.sound` |
| `TorusModel.invariant_subset_eq_univ_of_transitive` | `propext`, `Quot.sound` |
| `TorusModel.ChiralModePairing.positive_nonzero_card_eq_negative_nonzero_card` | `propext`, `Classical.choice`, `Quot.sound` |

The dependencies are the standard Lean/Mathlib foundations. They do not assert that the paper's geometric hypotheses have been derived from the Poisson source.