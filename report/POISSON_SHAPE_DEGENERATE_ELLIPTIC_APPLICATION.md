# Degenerate elliptic application of the Poisson directional-shape field

## Result and scope

This note checks the moment hypotheses of Bella, Fehrman, and Otto for the
Euclidean divergence-form coefficient field built from the eight nearest
Poisson directions. It therefore supplies a rigorous continuum PDE result
for that auxiliary coefficient field. It does not identify the coefficient
field with the model's Rips graph, source action, gauge links, or Lorentzian
coframe.

Let \(\Pi\) be a homogeneous Poisson process of intensity \(\rho>0\) on
\(\mathbb R^4\). At each query point \(x\), let \(U_1(x),\ldots,U_8(x)\)
be the directions to its eight nearest points and put

\[
 C_8(x)=\sum_{i=1}^8 U_i(x)U_i(x)^T,
 \qquad a(x)=Q_8(x)=\frac12 C_8(x).
\]

At locations where a tie or rank defect occurs, set \(a(x)=I\). Almost
surely these exceptional locations have Lebesgue measure zero: at each fixed
\(x\), the eight directions are in general position with probability one,
and Fubini's theorem transfers this statement to almost every \(x\).
Thus \(a\) is a measurable, symmetric, positive-definite matrix field almost
everywhere. It is a translation-covariant measurable factor of the
homogeneous Poisson process, so its law is stationary and ergodic under
translations.

For a symmetric positive-definite matrix field define

\[
 \lambda(x)=\inf_{|\xi|=1}\xi^T a(x)\xi,
 \qquad
 \mu(x)=\sup_{|\xi|=1}\frac{|a(x)\xi|^2}{\xi^T a(x)\xi}.
\]

The eigenvalues of \(a(x)\) lie in \((0,4]\), hence
\(\mu(x)=\lambda_{\max}(a(x))\leq4\). The previously proved
small-eigenvalue estimate gives
\(\mathbb E[\lambda(x)^{-q}]<\infty\) for every \(q<5/2\); multiplication
of \(C_8\) by \(1/2\) does not change the threshold. Choose

\[
 p=20,\qquad q=\frac94.
\]

Then \(\mathbb E[\mu^p]\leq4^{20}<\infty\),
\(\mathbb E[\lambda^{-q}]<\infty\), and the strict four-dimensional
moment inequality required in the cited theorem holds exactly:

\[
 \frac1p+\frac1q=\frac1{20}+\frac49=\frac{89}{180}
 <\frac12=\frac2{4}.
\]

Consequently the hypotheses of Theorem 1 and Lemma 1 of Bella, Fehrman,
and Otto are satisfied for this coefficient ensemble. Their result yields,
for almost every environment, stationary mean-zero corrector gradients and
flux corrections with the stated finite moments, a uniformly elliptic
homogenized matrix, and the first-order Liouville property for subquadratic
entire solutions of \(-\nabla\cdot a\nabla u=0\). Their large-scale
regularity result also applies in its stated random-scale form. These are
external theorems; the present note verifies the model-specific hypotheses,
not a replacement proof of those theorems.

The homogenized matrix has a more specific form here. The law of the full
field a(.) is invariant under every orthogonal transformation: the Poisson
law is invariant, and the nearest-direction construction is orthogonally
covariant. Ergodicity makes a_hom deterministic. Rotating the coefficient
field rotates its homogenized matrix, so invariance of the law implies
R a_hom R^T = a_hom for every R in O(4). A matrix commuting with every
orthogonal transformation is scalar; hence a_hom = c_hom I_4. Lemma 1 of
Bella, Fehrman, and Otto gives the quantitative lower bound

    c_hom >= 1/K,
    K=(E[mu^20])^(1/20)+(E[lambda^(-9/4)])^(4/9)<infinity.

The constant is explicit as a finite moment expression determined by the
Poisson directional-shape law; this note proves its finiteness, but does
not numerically evaluate it.

There is also the exact upper bound c_hom <= 1. For any constant vector xi,
let g = grad(phi_xi) be its stationary corrector gradient. It has zero mean
and satisfies the weak corrector orthogonality E[g . a(xi+g)] = 0.
Expanding the quadratic form gives

    xi . a_hom xi = E[(xi+g) . a(xi+g)]
                  = E[xi . a xi] - E[g . a g]
                  <= E[xi . a xi] = |xi|^2,

where E[a]=I_4 follows from Poisson isotropy. Thus
1/K <= c_hom <= 1. This argument does not determine the numerical value of
c_hom.

## Minimal neighbor count for this theorem criterion

Within the family C_k=sum_(i=1)^k U_i U_i^T, the smallest k for which the
strict moment condition above can be met in dimension four is k=8. The
inverse-eigenvalue theorem gives finite negative moments only for
q<(k-3)/2. The elliptic criterion requires 1/p+1/q<1/2 with p finite, so
necessarily q>2. If k<=7, then (k-3)/2<=2 and no admissible q can exceed 2;
the criterion is impossible. If k=8, choose q=9/4 and p=20 as above, which
does satisfy it. Every k>8 also admits such exponents. This is a minimality
statement for invoking this particular degenerate-elliptic theorem on this
candidate family. It is not a physical principle selecting eight neighbors
in the torus-node model.

## What this closes

For the directional-shape coefficient \(a=Q_8\), the lack of a deterministic
lower ellipticity bound does not prevent the cited degenerate-elliptic theory
from applying. The exact inverse-moment threshold, stationarity, ergodicity,
symmetry, and upper coefficient bound together meet its hypotheses. This
closes the qualitative corrector, effective-coefficient, Liouville, and
large-scale regularity steps for a concrete Poisson-derived Euclidean matrix
field, and proves that its effective coefficient is a positive isotropic
scalar between the stated positive moment bound and its mean coefficient.
It does not compute that scalar or provide quantitative convergence rates.

## What it does not close

The coefficient \(Q_8\) uses all eight nearest directions; its stabilization
radius is unbounded. It is therefore not a fixed-radius Poisson--Rips
coefficient and does not prove the Rips good-box or percolation estimates.
The equation is Euclidean and scalar in divergence form. It contains no
signed clock, Lorentzian signature, \(D_4\) move transport, \(S_4\) history
fibre, gauge connection, fermions, or gravitational action. In particular,
the result gives neither a physical source-to-continuum theorem nor an
Einstein or Yang--Mills limit. A separate identification theorem would be
needed to transfer this result to any of those sectors.

## Reference

P. Bella, B. Fehrman, and F. Otto, "A Liouville theorem for elliptic systems with degenerate ergodic coefficients," Annals of Applied Probability 28(3) (2018), 1379-1422. https://arxiv.org/abs/1605.00687.
The paper's main moment assumption is <mu^p>^(1/p)+<lambda^(-q)>^(1/q)<infinity with 1/p+1/q<2/d; see equation (1) and Theorem 1. The homogenized matrix and corrector conclusions are given in Lemma 1.
