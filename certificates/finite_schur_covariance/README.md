# Exact examples for the observed Gaussian covariance

For a physical Hessian `H = [[a,b],[b,c]]`, a scalar metric Hessian `K = [k]` and a coupling column `C = [u,v]ᵀ`, the observable is the first physical coordinate. Its variance before coupling is the first diagonal entry of `H⁻¹`. Integrating the metric coordinate gives the reduced Hessian `S = H − C K⁻¹ Cᵀ` and variance `(S⁻¹)₁₁`.

Run `python verify_examples.py` with Python 3. The script uses the standard library. It compares the direct inverse with the response formula in Proposition XIII.1 and prints the two examples in the manuscript. It also enumerates `a, c, k ∈ {1,2,3}` and `b, u, v ∈ {−2,−1,0,1,2}`, retaining the positive definite block Hessians. The expected output is in [examples.json](examples.json).

The general result for arbitrary finite dimensions and observation maps is in [SchurPhysicalCovariance.lean](../../lean/PaperVerifier/TorusModel/SchurPhysicalCovariance.lean).
