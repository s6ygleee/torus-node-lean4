# Fixed-domain discrete Rellich lemma for a periodic comparison operator

Fix the unit four-torus and discretise it by
\(\Lambda_L=(\mathbb Z/L\mathbb Z)^4\) with mesh \(a=L^{-1}\).
Use the normalised counting inner product \(L^{-4}\sum_x\), and choose
Fourier representatives \(n\in I_L\subset\mathbb Z^4\) with
\(-\lfloor(L-1)/2\rfloor\le n_\mu\le\lfloor L/2\rfloor\).
For the coordinate-neighbour cubic comparison operator, prescribe the
following nonzero Fourier symbol. The script in
certificates/periodic_d4_coercivity/ evaluates this formula; it does not
derive a symbol for the D4 root-move cochain complex:

\[
\lambda_L(n)=4\sum_{\mu=1}^4\sin^2(\pi n_\mu/L),
\qquad
\lambda_{\min}(L)=4\sin^2(\pi/L).
\]

Let \(u_L\) be mean-zero lattice fields with values in a fixed
finite-dimensional space, and assume the scaled comparison energy is
uniformly bounded:

\[
E_L=L^2\sum_{n\in I_L\setminus\{0\}}
\lambda_L(n)|\widehat u_L(n)|^2\le C.
\]

The trigonometric Fourier interpolant is
\(\mathcal I_Lu_L(x)=\sum_{n\in I_L}\widehat u_L(n)e^{2\pi i n\cdot x}\)
on the same unit torus for every \(L\). Since
\(\sin(\pi|n_\mu|/L)\ge 2|n_\mu|/L\) for
\(|n_\mu|\le L/2\), the energy bound gives

\[
L^2\lambda_L(n)\ge16|n|^2,
\qquad
\sum_{|n|>K}|\widehat u_L(n)|^2\le\frac{C}{16K^2}
\quad(K\ge1).
\]

For fixed \(K\), the low modes occupy one finite-dimensional space and
their coefficients are bounded. A diagonal subsequence converges on every
finite set of modes, while the displayed tail tends to zero uniformly.
Consequently the interpolants have a strongly convergent subsequence in
\(L^2(\mathbb T^4)\).

This lemma concerns fixed-volume mesh refinement under the stated cubic
comparison energy bound. It applies to coexact forms only when that bound
has been established for their actual cochain operator. It does not give global
\(L^2\) compactness on expanding
tori, tightness of an interacting Poisson measure, or a source-derived
continuum theory.
