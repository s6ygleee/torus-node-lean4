# Free Wilson--Maxwell sector

For a periodic \(L^4\) lattice, use the forward link difference
\(q_\mu(k)=e^{ik_\mu}-1\). The free quadratic plaquette form and scalar symbol
are
\[
A(k)^\dagger(\widehat\Delta_L(k)I-q(k)q(k)^\dagger)A(k),
\qquad
\widehat\Delta_L(k)=\sum_\mu |q_\mu(k)|^2
=4\sum_\mu\sin^2(k_\mu/2).
\]
The scalar symbol has one zero momentum, \(k=0\). At this momentum the link
field has four constant components; the diagnostic uses a zero-mean link
field and removes them before inversion. For \(k\ne0\), the transverse
projector
\[
P^T_{\mu\nu}(k)=\delta_{\mu\nu}
-\frac{q_\mu(k)\overline{q_\nu(k)}}{\widehat\Delta_L(k)}
\]
satisfies \(q(k)^\dagger P^T(k)=0\), \(P^T(k)^2=P^T(k)\), and
\(P^T(k)^\dagger=P^T(k)\). The lattice vector \(q(k)\), rather than the
continuum vector \(k\), is required by this difference convention.

The finite floating-point verifier checks \(L=2,3,4,6,8,12,16\), the
scalar inverse-symbol sum, projector identities, and their numerical
residuals. The volume-uniform \(H^{-s}\) bound for \(s>1\) is a separate
inverse-symbol summation argument. The verifier does not certify that
analytic bound, an interacting Wilson polymer estimate, a source pullback,
or a physical photon pole.

The rerun output is in free_wilson_maxwell_results.json (SHA-256: 0cccd0dd1d7d68830e148a98373b9933c74cbccfa21e80c4f55833a809d8dfac).
