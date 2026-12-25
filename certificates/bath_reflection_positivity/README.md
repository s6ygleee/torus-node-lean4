# Positivity of the declared finite bath and D4 kernels

The input file `source_config.json` specifies \(\epsilon=0.07\), five
positive bath frequencies \(\Omega_b\), and a \(5\times5\) real coupling
matrix \(G=(g_{ib})\). The program `combined_source_rp_check.py` generates
the 24 roots \(R=\{\pm e_i\pm e_j:1\le i<j\le4\}\), uses one root from
each antipodal pair, and evaluates the kernels below.

For every real frequency \(\omega\), the bath matrix is
\[
 J(\omega)=\epsilon^2G\,
 \operatorname{diag}\!\left(
   \frac{\Omega_b}{\Omega_b^2+\omega^2}
 \right)G^{\mathsf T}.
\]
Each diagonal weight is positive. The decimal entries of \(G\) in the input
are exact rationals with denominator 100. Direct integer evaluation gives
\(\det(100G)=72\,835\,457\), so \(G\) has full rank. Consequently, for every
nonzero real vector \(x\),
\[
 x^{\mathsf T}J(\omega)x
 =\epsilon^2\sum_b
   \frac{\Omega_b}{\Omega_b^2+\omega^2}
   ((G^{\mathsf T}x)_b)^2>0 .
\]
This proves positivity of the declared bath matrix for every finite real
\(\omega\), independently of the floating-point eigenvalue table.

The massive \(D_4\) scalar symbol used in the check is
\[
 K_{D_4}(k)=0.15+
 2\sum_{r\in R_+}(1-\cos(k\cdot r))\ge0.15
\]
for every real \(k\). Thus the direct sum of these two declared kernels
is positive. This statement concerns the specified finite bath and
massive \(D_4\) symbol; it is not a reflection-positivity theorem for
the unrestricted Poisson source.

From this directory, run:

```text
python combined_source_rp_check.py
```

The script reads `source_config.json` and prints the numerical output
stored in `combined_source_rp_check_output.txt`. It evaluates the
\(D_4\) symbol on a \(9^4\) momentum grid and the bath eigenvalues at
\(\omega=0,0.2,0.5,1,2\) using NumPy floating-point arithmetic.
`stored_output.json` is a condensed record of the same selected inputs
and values, not the byte-for-byte output of this script. The sampled
eigenvalues and the `pass` flag are numerical diagnostics without an
interval error bound; the analytic inequalities above establish the
positivity statement.

The input bath law and the \(D_4\) lift are declared finite-model data.
These calculations do not identify them with the unrestricted
Poisson-Rips source, establish the physical history-observable
normalisation, or prove the reflection positivity of an interacting
continuum measure.