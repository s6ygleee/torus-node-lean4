# Cubic comparison spectrum and the periodic D4 coexact symbol

The script `verify_spectrum.py` evaluates a prescribed comparison
formula. Let \(L\ge2\), let \(k_\mu=2\pi n_\mu/L\), and consider the
nearest-neighbour scalar Laplacian on \((\mathbb Z/L\mathbb Z)^4\).
Its Fourier symbol is
\[
\lambda_{\rm cube}(k)
 =\sum_{\mu=1}^{4}|e^{ik_\mu}-1|^2
 =4\sum_{\mu=1}^{4}\sin^2(k_\mu/2).
\]
For \(k\ne0\), at least one \(n_\mu\) is nonzero modulo \(L\).
The smallest nonzero summand is \(4\sin^2(\pi/L)\), and a momentum
with one nonzero coordinate attains it. Thus the exact scalar
comparison minimum is
\[
\min_{k\ne0}\lambda_{\rm cube}(k)
 =4\sin^2(\pi/L),\qquad
L^2\min_{k\ne0}\lambda_{\rm cube}(k)\longrightarrow4\pi^2.
\]
The last limit follows from \(\sin x/x\to1\).

From this directory, run:

```text
python verify_spectrum.py
```

The script evaluates this formula in ordinary floating-point arithmetic
for \(L=2,3,4,5,6,8,12,16,24,32,64\). For example, it prints
\(\lambda_{\min}=2\) at \(L=4\),
\(0.585786437627\) at \(L=8\), and
\(0.038429439194\) at \(L=32\). These values are numerical
illustrations of the formula, not interval-certified spectral bounds.

This comparison uses the coordinate-neighbour cubic Laplacian. The
script neither constructs a \(D_4\) root-move cochain complex nor
diagonalizes its Hodge Laplacian on coexact one- or two-forms. A
coexact coercivity statement for a specified \(D_4\) operator needs
that operator's cochain matrices or symbol and a proof of its
nonzero-mode spectrum. This comparison alone does not imply a
coercivity estimate for the unrestricted Poisson-Rips source or an
interacting continuum compactness theorem.

## Exact root-link counterexample to the comparison bound

The separate script `verify_d4_symbol_counterexample.py` constructs the
12-direction one-cochain symbol of the periodic D4 root-link complex from
its 32 local triangle templates. It performs arithmetic in integer Laurent
polynomials in \(z=e^{i\theta}\), with no floating-point tolerance. Run:

```text
python verify_d4_symbol_counterexample.py
```

The certificate script has SHA-256 5CF11D66232BAFE2E3E28784CFEC3E631A91C3CC973D68B9EABBEE2B9634F06D; its stored output has SHA-256 FD5535E7115E8946EE44DB6C6B03E561FBBFF283ACF87BCFD17DE142AE6AC42B.
The corresponding standard output is stored in
`verify_d4_symbol_counterexample_output.txt`.

For axis momentum \(k=(\theta,0,0,0)\), let \(e_j\) denote the link-direction
basis in the script's positive-root order and set
\(u=e_0-e_1\), \(v=e_6+e_7+e_8+e_9\). Both vectors are orthogonal to
the exact-gradient vector, whose first six entries equal \(z-1\) and whose
remaining entries vanish. The exact incidence sum gives

\[
A(z)u=8u-2(1+z^{-1})v,
\qquad
A(z)v=-4(1+z)u+4v.
\]

The invariant block therefore has eigenvalues
\(6\pm2\sqrt{5+4\cos\theta}\). At \(L=3\), \(\theta=2\pi/3\), its lower
eigenvalue is \(6-2\sqrt3<3=4\sin^2(\pi/3)\).
For \(0<\theta<\pi\) both eigenvalues are positive. The gradient term
vanishes on the invariant block, so invertibility of the restriction of
\(A=d_1^*d_1\) places the block in \(\operatorname{im}d_1^*\), the coexact
space. More generally, writing
\(t=\sin^2(\theta/2)\in(0,1)\), the identity
\((9-8t)-(3-2t)^2=4t(1-t)>0\) gives
\(6-2\sqrt{9-8t}<4t\). Thus the cubic comparison formula is neither
the actual D4 coexact eigenvalue formula nor a lower bound for the full
coexact spectrum at these momenta. The script also checks exactly that at
zero momentum \(A_{0,2}=-2\), \(A^2=12A\), and \(\operatorname{tr}A=96\).

The counterexample rules out the cubic constant, but the actual local
operator has a weaker positive all-volume bound proved below.

## Coexact coercivity for every periodic volume

The analytic argument below applies to the **32-local-triangle** root-link
complex, not the quotient-first complex obtained by adding every
three-clique after taking a small periodic quotient. On a Bloch character
\(\chi(x)=e^{ik\cdot x}\), write \(g_r=\chi(r)-1\) for each of the 24 roots.
Use one oriented amplitude for each of the 12 positive roots and extend it
to negative roots by
\[
 f_{-r}=-\chi(r)^{-1}f_r.
\]
Then \(g_{-r}=-\chi(r)^{-1}g_r\). The triangle coboundary for adjacent roots
\(r\cdot s=-1\) is
\[
 F(r,s)=f_r+\chi(r)f_s-f_{r+s}.
\]
Each such defect is an entry of \(d_1(k)f\), up to translation phase and
orientation. Put \(D=\|d_1(k)f\|\) and
\(C_{rs}=g_r f_s-g_s f_r\). The two oriented triangles across the
\(r,s\) rhombus give
\[
 C_{rs}=F(r,s)-F(s,r),\qquad |C_{rs}|\le2D.
\]
For \(r\cdot s=1\), replace \(s\) by \(-s\); the negative-root convention
preserves \(|C_{rs}|\). Thus the same bound applies whenever
\(|r\cdot s|=1\). Equal or opposite pairs have \(C_{rs}=0\).

For orthogonal roots, write \(r=\sigma_i e_i+\sigma_j e_j\). Choose an
index \(k\notin\{i,j\}\), taking \(k\) in the support of \(s\) if the
supports of \(r,s\) are disjoint. Set
\[
 a=\sigma_i e_i+e_k,\qquad b=\sigma_j e_j-e_k.
\]
Then \(r=a+b\), and both \(a,b\) are adjacent to \(r\) and to \(s\).
For \(G=\max_t|g_t|\), choose \(r\) with \(|g_r|=G\). Since
\(g_r=g_a+\chi(a)g_b\), one of \(a,b\), say \(t\), satisfies
\(|g_t|\ge G/2\). The identity
\[
 g_tC_{rs}=g_rC_{ts}-g_sC_{tr}
\]
and the adjacent-pair bound imply \(|C_{rs}|\le8D\). This covers all
ordered root pairs, as checked by verify_all_volume_bound.py.

If \(G>0\), put \(h=f_r/g_r\) for this pivot. Every positive-root
component then satisfies
\[
 |f_s-hg_s|=\frac{|C_{rs}|}{G}\le\frac{8D}{G}.
\]
There are 12 components. Hence
\(\operatorname{dist}(f,\mathbb Cg)^2\le768D^2/G^2\).
In particular, for \(f\perp g\), the coexact subspace, one has
\[
 \|d_1(k)f\|^2\ge\frac{G^2}{768}\|f\|^2.
\]
This inequality also shows that \(\ker d_1(k)=\mathbb Cg\) whenever
\(G>0\); no other harmonic Bloch modes occur there. A nontrivial
\(L\)-periodic root character has at least one \(g_r\ne0\), with
\(G^2\ge4\sin^2(\pi/L)\). For a root-trivial character \(G=0\), the exact
zero-phase incidence matrix instead obeys \(A^2=12A\) and
\(\operatorname{tr}A=96\), so its eight coexact eigenvalues are 12. The
root-trivial characters are \(k=0\) and, for even \(L\), also
\(k=(\pi,\pi,\pi,\pi)\). Therefore the actual local operator satisfies
\[
 \boxed{\lambda_{\min}^{\rm coexact}(L)
       \ge\frac{\sin^2(\pi/L)}{192}\quad(L\ge2).}
\]
Using \(\sin(\pi/L)\ge2/L\) gives the scaled lower bound
\(L^2\lambda_{\min}^{\rm coexact}(L)\ge1/48\). These constants are
conservative. The proof does not transfer the estimate to the random
Poisson source or establish a continuum field limit. For even \(L\),
the two root-parity sectors must be treated separately in any
interpolation or compactness argument.

Run python verify_all_volume_bound.py to check the exact finite
incidence premises. The script checks all 32 local triangles, the
Laurent identity \(d_1(k)d_0(k)=0\), the 192 ordered pairs with
\(r\cdot s=-1\), the 144 ordered orthogonal pairs and their common-root
decompositions, and the root-trivial projector polynomial. The analytic
inequalities above carry the all-\(L\) argument; the script does not
enumerate arbitrary volumes or replace them with sampled tests.

SHA-256: verify_all_volume_bound.py
E190C9763BC6BC458876B055A7ED1DDEC3F83FE9D692EBC51008E00614253B10;
verify_all_volume_bound_output.txt
15C9A7DEB2004A9C7F8BA9F0340BF5A083FDD5681FF2CB1BAEE7239269B9887F.