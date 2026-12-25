# Oriented root laws and clock marks

Run `python verify.py` with Python 3. The expected output is in [counts.json](counts.json). The calculation uses exact fractions and the 24 coordinate vectors with two nonzero entries equal to ±1. The conditional magnitude law is independent of the root. Its three positive labels represent the three distinct clock magnitudes.

The script forms the 49-by-24 matrix from the individual root and magnitude events, computes its rank by elimination, and tests the 36 vertices of the root laws giving the target. It checks all six vertices left after imposing zero mean and isotropic second moment. Adding the two cubic moments or imposing a specified cyclic coordinate permutation gives full rank. Ranks refer to exact linear maps on the real vector space spanned by the 24 root masses.

The displayed example uses magnitude probabilities (1/4, 1/10, 1/4, 2/5) in the order (0, 2, 3, 5). The general law and total-variation formulas in the paper apply to any normalized magnitude weights. The directed and reversible examples use the root probabilities of the corresponding finite sources; their original direct clock rule is a separate observation.

The [formal statements](../../lean/PaperVerifier/TorusModel/SignedRootClock.lean) define the finite push-forward using the same coordinate roots.
