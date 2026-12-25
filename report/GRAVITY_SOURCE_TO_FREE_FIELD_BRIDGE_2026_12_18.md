# Source to free spin-2 field: exact remaining bridge

This private note reviews the gravity chain through updates 1546, 1749C,
1760C, 1780C, 1781C, and 1804C. The no-go registry query for
`source averaged Weyl Schwinger convergence to free helicity-2 spin-2 and
nonlinear Ward` returned NG-S7 and NG-C4; neither is a no-go for the
conditional Gaussian convergence statement below. NG-S7 forbids replacing
the actual source/coframe joint law by independent marginals. NG-C4 forbids a
particular positive-Sobolev regularity shortcut for independent marks.

## Results already established in the declared free field

The 1781C construction gives reflection positivity and a free massless
helicity-two Fock space for the *chosen* Weyl covariance
`Z P^(2)(p)/|p|^2`, provided `Z>0`. Update 1804C supplies the missing
Poincare representation, boost generators, covariance of the Weyl field,
and locality. These results establish the free target theory. They do not
identify the averaged source theory with that target.

The coefficient `c_R>0` and TT stability H5-TT are classified as selected,
regulator-dependent input in U389. Update 1760C shows that changing the
regulator or treating vectors as fundamental can change the sign. Update
1780C proves the fixed-mass scalar second variation; the massless scalar
step remains conditional on EHI-VG and uniform-integrability estimates,
and corresponding massless Dirac/vector estimates are not supplied.

## A sufficient quantitative convergence lemma

Let `a` be a cutoff and let the averaged *Gaussian* TT kernel on nonzero
Euclidean momenta have the form

`K_a(p) = Z^(-1) |p|^2 (1+r_a(p))`, with `Z>0`.

Assume (i) `1+r_a(p) >= c > 0` for all `a,p`; (ii) for almost every fixed
`p != 0`, `r_a(p) -> 0`; and (iii) the Weyl-source polynomial `T_f(p)` is
quadratic in `p` and Schwartz for each Weyl test tensor `f`. Then the
Gaussian two-point forms converge to the free Weyl two-point form:

`C_a(f,g) = integral conjugate(T_f) P^(2) T_g / K_a(p) dp`
`         -> Z integral conjugate(T_f) P^(2) T_g / |p|^2 dp`.

Proof. The integrand converges pointwise away from zero. Cauchy-Schwarz and
the lower bound on `1+r_a` dominate its absolute value by
`(Z/c)|T_f(p)| |T_g(p)|/|p|^2`. Near zero each numerator is `O(|p|^2)`,
so the majorant is `O(|p|^2)` and is integrable in four dimensions. At large
momentum it decays faster than every power. Dominated convergence proves the
claim. Gaussian Wick's rule expresses every higher Schwinger function as a
finite sum of products of the two-point forms, so all fixed-order Weyl
Schwinger functions converge. The limit is the free field constructed in
1781C and 1804C. This lemma does not assert Gaussianity of a non-Gaussian
source theory; proving that would require vanishing or controlled connected
higher cumulants.

The premise `r_a(p)->0` with a uniform lower bound is the actual kernel
content required for this Gaussian bridge. The fixed-mass scalar estimates
in 1780C contribute to it in a restricted species/scale regime. They do not
establish it for the full source theory.

## Exact counterexample to a coefficient-only inference

Let `K_a(p)=c |p|^2 + a^(-2)|p|^4` with `c>0`. Every cutoff has the same
strictly positive low-momentum `|p|^2` coefficient `c`, the same vanishing
mass term, and a positive local quadratic form. For any fixed `p != 0`,
however, `K_a(p)^(-1)->0` as `a->0`. Choose a nonzero smooth test function
whose Fourier transform is supported in a compact annulus; dominated
convergence gives a zero two-point limit on that test, not the propagator
`(c |p|^2)^(-1)`. Thus a positive `c_R`, finite TT rank, and absence of a
mass term alone cannot imply the source-to-free-field continuum statement.
One also needs a cutoff-uniform remainder estimate in the physical momentum
window, or an equivalent spectral/tightness estimate.

## Precise open obligations

1. Prove the kernel convergence and lower bound of the sufficient lemma for
   the actual averaged source action, including the massless species and
   the source/coframe joint law. This is the A2u/TT remainder bridge.
2. Control connected higher source cumulants or state explicitly that the
   conclusion is only the tree-level Gaussian sector.
3. For interacting gravity, derive the nonlinear Ward identity and the
   constraint algebra from the same source measure. The finite
   change-of-variables identity in 1546 is not this continuum identity.
4. Keep `c_R>0` and H5-TT as declared regulator-dependent inputs unless a
   new computation establishes them for a specified source regulator.

The free target theory is mathematically constructed. The implication from
the torus-node source to that target is conditional on the obligations above.
