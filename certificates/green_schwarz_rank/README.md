# Exact rank certificate for selected wrapped vacua

This package verifies an exact rational statement about the 76 vacuum rows
selected by the supplied finite scanner. It uses only Node.js and Python
standard libraries.

Run from this directory:

1. node extract_selected_rows.cjs
2. python verify_exact_rank.py
3. Compare the files with SHA256SUMS.

The extractor reproduces the published scanner's finite selection through
the two-loop matching predicate. The first two hashes in source_hashes.json
identify the source scanner and its cycle validator used to prepare this
extractor. The relative scanner paths in source_hashes.json identify the original
files under numerics/scripts_and_inputs. The verifier checks those hashes
when installed inside that repository. The remaining hashes bind the
extractor, local validator and selected row list in this package. The selected wrapping parameters are
encoded with exact rational strings for b1, b2 and r.

For each row the certificate gives an integer-scaled Green--Schwarz matrix,
its scale denominator, the zero hypercharge product and a nonzero 3-by-3
minor. The independent verifier reconstructs the matrix from the wrapping
parameters. With stack order (a,b,c,d), the matrix is

    [0, 0, 0, 0]
    [0, -2 e b1/b2, 0, 0]
    [3 e b2/(b1 r), 0, 0, -e b2/(b1 r)]
    [3 na2/(2 b1), 3 r nb1/b2, nc1/b2, 3 r nd2/(2 b1)].

The universal minor using rows (1,2,3) and columns (a,b,c) is
6 nc1/(r b2). Every selected row has nonzero nc1, so rank is three.
The hypercharge vector (1/6,0,-1/2,1/2) is exactly in the kernel and
spans it.

Scope: row selection uses floating observational matching and an approximate
two-loop integration. Its numerical accuracy and completeness are outside
this certificate. This package does not verify Green--Schwarz anomaly
factorisation, additional light states, or the source derivation of the
wrapped-vacuum family.
