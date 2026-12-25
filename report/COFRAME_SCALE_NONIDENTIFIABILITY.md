# Coframe scale is not fixed by symmetry, locality, or rank

## Theorem

Let `(Omega,P)` be a probability space of source configurations. Suppose a
measurable coframe assignment

`E_0 : Omega -> Mat(4,4,R)`

has full rank almost surely. Suppose it is local (its value at a site uses
only the source in a fixed finite neighbourhood) and equivariant under a
group action on source and frame indices. For each constant `r>0`, define

`E_r(omega)=r E_0(omega)`.

Then every `E_r` has the same locality, the same equivariance, and the same
rank as `E_0`. Its Euclidean Gram matrix and, for any fixed nonsingular
signature matrix `J`, its induced metric are

`C_r=E_r^T E_r=r^2 C_0`,
`g_r=E_r^T J E_r=r^2 g_0`.

Thus positivity and signature are unchanged. Moreover, if `r != s`, the
source-induced probability laws of `E_r` and `E_s` are distinct. There are
therefore uncountably many coframe laws satisfying these structural
requirements whenever one full-rank assignment exists.

## Proof

Multiplication by a nonzero scalar is invertible, so it preserves matrix
rank. It is a pointwise operation on `E_0(omega)` and introduces no new
dependence on the source; hence it preserves the stated locality. If the
equivariance law is

`E_0(g.omega)=A_g E_0(omega) B_g`,

then

`E_r(g.omega)=r A_g E_0(omega)B_g=A_g E_r(omega)B_g`,

so equivariance is preserved. Direct multiplication gives the two displayed
quadratic-form identities. Multiplication of a real symmetric form by
`r^2>0` preserves all signs of its eigenvalues, so the positive index,
negative index, and nondegeneracy are unchanged.

It remains to show that the laws are distinct. Let
`X(omega)=||E_0(omega)||_F`, the Frobenius norm. Full rank implies
`0<X<infinity` almost surely. If the laws of `E_r` and `E_s` were equal,
their norm laws would be equal, so the law of `X` would be invariant under
multiplication by `c=r/s`. Assume `c>1`; the case `0<c<1` follows by
interchanging `r` and `s`. The disjoint half-open intervals

`I_n=[c^n,c^(n+1))`, `n in Z`,

partition `(0,infinity)` and multiplication by `c` maps `I_n` onto
`I_(n+1)`. Invariance makes `P(X in I_n)` the same number for every `n`.
If that number is positive, the sum over all integers is infinite; if it is
zero, the total probability on `(0,infinity)` is zero. Both conclusions
contradict `P(0<X<infinity)=1`. Hence the laws are distinct. Varying `r`
over the positive reals gives an uncountable family.

## What additional input would remove this ambiguity?

A fixed volume normalization such as `|det E|=v_*` can remove the global
scale freedom when it is imposed consistently on the reference coframe.
Alternatively, a source action may dynamically select a scale through a
proved minimization or limiting law. Either route is additional information:
the raw symmetry, locality, rank, Gram positivity, and signature conditions
alone do not provide it. This theorem does not assert that all scaled
coframes minimize a separately specified action, nor that they share the
same dimensionful observables.

For the torus-node construction, the result isolates one precise part of
the source-to-coframe gap. Even after a candidate coframe law is found, its
absolute metric scale is not selected by the usual structural constraints.
The physical source law or an explicit normalization must fix that scale
before lengths, masses, or a propagation speed can be predicted.
