# Periodic scalar comparison: provenance and scope

The source record of this item is not distributed with the archive.
Its SHA-256 values are the result description =
`7494094C04D84033CC97772935AD8F7150D857A3460E2875A25C26B7D7C2BFDB`,
the state record =
`B22D615F2B6F7DE6C2A9581D6EAF2ED3C87CFD49C6ECAC8ADA02D0E2E5E8F04D`,
the manuscript excerpt =
`9F6E07C3EAEAC7CAC9013199091628CA07984B9140CF12F1360207B21F9EDC94`,
and `verify_spectrum.py` =
`AE9167AE96C2586B014A176774BA6FD18F4DE60A3B342CF5718362AE9F88BDCF`.

For the declared cubic comparison operator on
\((\mathbb Z/L\mathbb Z)^4\), the nonzero-momentum symbol is
\[
 \lambda(k)=4\sum_{\mu=1}^{4}\sin^2(k_\mu/2),
 \qquad
 \lambda_{\min}^{\rm comparison}(L)=4\sin^2(\pi/L).
\]
Consequently, \(L^2\lambda_{\min}^{\rm comparison}(L)\to4\pi^2\).
This scalar comparison is not the coexact spectrum of the actual
12-direction periodic \(D_4\) root-link complex. An exact Laurent-polynomial
calculation in certificates/periodic_d4_coercivity/verify_d4_symbol_counterexample.py
gives a coexact eigenvalue \(6-2\sqrt 3<3\) at an \(L=3\) axis momentum,
whereas the comparison minimum is \(3\). Thus the displayed formula is not
even a lower bound for the actual coexact operator. A separate all-volume coercivity proof for the actual root-link operator
gives the weaker lower bound sin^2(pi/L)/192; its exact incidence checks are
in certificates/periodic_d4_coercivity/verify_all_volume_bound.py.
The recomputation script and its output log are stored alongside this record.
This result applies only to the stated scalar comparison operator; it does not
prove coercivity for random Poisson geometry or an interacting continuum measure.

The recomputation files are
`supplement/reproducibility/diagnostics/periodic_d4_hodge_check.py` (SHA-256
`17753A3D72D65E82BD87DAEE9A991196107E6118C36478FB0E49E77D1D815347`) and
`supplement/reproducibility/diagnostics/periodic_d4_hodge_check.txt` (SHA-256
`72B002374E38EEBA0C2E12CF40F5C6927F221432D08CE9FBA24A9FA6F5179318`).  The
same output is retained as `periodic_d4_hodge_check.log` with the same hash.

