# Continuum topology of the pinned Gaussian clock

Consider one real component of the centred, pinned clock fluctuation on a
four-dimensional periodic lattice with mesh \(a=L^{-1}\), Fourier-interpolated
on the unit torus. With the normalized Fourier coefficient
\(\widehat\eta_L(k)=L^{-4}\sum_x\eta_L(x)e^{-ik\cdot x}\), its
nonzero-mode covariance is
\[
 \mathbb E|\widehat\eta_L(k)|^2
  =\frac{1}{\kappa_t L^2\lambda_a(k)},\qquad
 \lambda_a(k)=4a^{-2}\sum_{\mu=1}^{4}\sin^2(ak_\mu/2).
\]
The factor \(L^{-2}\) reflects the unrenormalised clock action and
the normalized Fourier convention; dropping it would describe a
rescaled field.
On the Brillouin zone, \(\lambda_a(k)\ge c|k|^2\) with \(c>0\)
independent of \(L\). Consequently, for \(s>1\),
\[
 \sup_L\mathbb E\|\eta_L\|_{H^{-s}}^2
 \le \frac{C}{\kappa_t}
 \sum_{k\in2\pi\mathbb Z^4\setminus\{0\}}
 \frac{(1+|k|^2)^{-s}}{|k|^2}<\infty.
\]
A four-dimensional shell contributes \(O(r^{1-2s})\), so the displayed comparison series converges
for \(s>1\). The same estimate gives
\[
 \sup_L\mathbb E\|(1-P_K)\eta_L\|_{H^{-s}}^2
 \le C_{s,\kappa_t}K^{2-2s}\longrightarrow0,
\]
where \(P_K\) retains Fourier modes with \(|k|\le K\).

A single small-tail event does not give a compact subset of
infinite-dimensional \(H^{-s}\). Fix \(\delta>0\) and choose
\(\varepsilon_j\downarrow0\). Increase \(K_j\) so that Markov's inequality
and the tail estimate give
\[
 \sup_L\mathbb P\!\left(
 \|(1-P_{K_j})\eta_L\|_{H^{-s}}>\varepsilon_j\right)
 \le\delta\,2^{-j-2}\qquad(j\ge1).
\]
The finite-dimensional second-moment bound supplies \(R<\infty\) with
\(\sup_L\mathbb P(\|P_{K_1}\eta_L\|_{H^{-s}}>R)\le\delta/2\).
Set
\[
 \mathcal K_\delta=
 \left\{u:\ \|P_{K_1}u\|_{H^{-s}}\le R,\quad
 \|(1-P_{K_j})u\|_{H^{-s}}\le\varepsilon_j
 \text{ for all }j\right\}.
\]
The union bound gives
\(\inf_L\mathbb P(\eta_L\in\mathcal K_\delta)\ge1-\delta\).
The first tail condition bounds the full norm on
\(\mathcal K_\delta\). Given \(\epsilon>0\), choose \(j\) with
\(\varepsilon_j<\epsilon/2\). The bounded finite-dimensional projection
\(P_{K_j}\mathcal K_\delta\) has a finite \(\epsilon/2\)-net, which the
\(j\)-th tail condition extends to a finite \(\epsilon\)-net for
\(\mathcal K_\delta\). This set is closed and totally bounded, hence
compact in \(H^{-s}\). The laws are therefore tight in that space.

The unrenormalised \(H^1\)-scaled Dirichlet energy instead has mean
\((L^4-1)/(\kappa_tL^2)\) and uniformly bounded variance, so it diverges
in probability. Neither conclusion applies to the interacting
gauge--chiral law or identifies its continuum limit with the
unrestricted torus source. The paper gives the corresponding theorem
and proof; this document states its analytic estimate and scope,
not a Lean formalisation.

The comparison above drops the exact L^{-2} covariance factor. Keeping it gives mean-square convergence of the unrenormalised Fourier-interpolated clock to the zero field in every H^{-s}, s>0: the rates are O(L^{-2s}) for 0<s<1, O(L^{-2} log L) for s=1, and O(L^{-2}) for s>1. The s>1 condition is the threshold of the looser comparison and of the candidate rescaled field a^{-1} eta_L, not a necessary threshold for tightness of eta_L. A nonzero stochastic clock limit therefore requires an explicit field rescaling or change of action.
