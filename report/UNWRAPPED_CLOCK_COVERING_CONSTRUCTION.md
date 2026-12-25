# A lifted clock from a periodic drift

## Theorem: closed edge clocks become exact on the universal cover

Let `X` be a connected finite cubical complex, let `c` be a real cellular
1-cochain, and suppose its oriented sum around every 2-cell is zero.  Let
`pi: X_tilde -> X` be the universal cover.  Then there is a function
`T_tilde` on the vertices of `X_tilde` such that on every lifted oriented
edge `e=(x,y)`,

`T_tilde(y)-T_tilde(x)=c(pi(e))`.

For a deck transformation `gamma`, the increment

`chi_c(gamma)=T_tilde(gamma x)-T_tilde(x)`

is independent of `x` and defines a homomorphism
`chi_c: pi_1(X)->(R,+)`.  The lift descends to a single-valued function on
`X` if and only if every period `chi_c(gamma)` is zero.

## Proof

Fix a lifted base vertex `x_0` and set `T_tilde(x_0)=0`.  For any lifted
vertex `x`, choose an edge path `gamma_x` from `x_0` to `x` and define
`T_tilde(x)` as the signed sum of `c` along the projected path.  If two
paths are chosen, their concatenation with opposite orientation is a
closed path in the simply connected complex `X_tilde`.  A cellular
1-cochain whose sum around every 2-cell is zero has zero integral around
every null-homotopic closed path: a null-homotopy is a finite sum of
oriented 2-cells, and the boundary sums cancel on paired interior edges.
Thus the path sum is independent of the chosen path.  Appending one edge
to a path proves the edge-difference identity.

The pullback cochain is deck-invariant.  Hence
`T_tilde(gamma x)-T_tilde(x)` has zero difference across every edge and is
constant on connected `X_tilde`; call this constant `chi_c(gamma)`.  For
deck transformations `gamma_1,gamma_2`,

`chi_c(gamma_1 gamma_2)=chi_c(gamma_1)+chi_c(gamma_2)`,

so `chi_c` is a homomorphism.  If all periods vanish, `T_tilde` is deck-
invariant and descends to `X`.  Conversely, a descended function has zero
increment around every deck transformation, so all periods vanish.

## Periodic four-torus example

Take the cubical torus `X=(Z/LZ)^4` and the constant oriented edge
cochain

`c_{x,1}=b`,  `c_{x,j}=0` for `j=2,3,4`.

Its sum around every plaquette is zero.  On the universal cover `Z^4`,

`T_tilde(x)=b x_1`

has exactly this edge gradient.  For the first deck generator
`gamma_1(x)=x+Le_1`,

`chi_c(gamma_1)=bL`.

If `b != 0`, the potential cannot descend to the periodic torus.  This
recovers the finite obstruction: for a periodic scalar clock,
`D^*c=0`, `P_grad c=0`, and the clock minimizer is zero; on the cover,
the same drift is an exact gradient with zero residual `D T_tilde-c`.

## What this construction establishes

It gives a precise kinematic route by which a periodic source drift can be
read as monotone time on an unwrapped covering space.  The sign of `b`
orients the lifted coordinate, and the nonzero period records the winding
per torus traversal.  The obstruction is therefore topological: no
single-valued real clock exists on the periodic base, while one exists on
its cover.

The construction does not derive the covering space as the physical
spacetime.  That is a model choice requiring an independent argument from
the source dynamics.  The lifted height is unbounded and is not a
stationary, square-integrable scalar field; a probability law must be put
on its increments or anchored height differences.  The theorem proves
neither reflection positivity, Lorentzian signature, a finite propagation
speed, the value of the speed of light, nor survival of the winding drift
under renormalisation or a continuum limit.  These remain separate
obligations.  One normalized Gaussian law on affine-periodic increments,
its local four-dimensional limit, and the failure of strict pathwise
monotonicity are proved in `TWISTED_CLOCK_GAUSSIAN_MEASURE.md`.

For the finite `beta=1` source-drift statement to instantiate this theorem,
one must still construct a source-to-edge map `c(Pi)` and prove three facts:

1. its lifted edge field is closed on every elementary 2-cell;
2. its period on the distinguished torus cycle is nonzero and has a sign
   fixed by the source law, rather than by a later coordinate convention;
3. the physical reconstruction uses the corresponding unwrapped cover (or
   an equivalent affine clock bundle).

The finite axis and eigenvalue-ratio calculation establishes none of these
three facts by itself.  Once they hold, the theorem above supplies the
single-valued lifted clock and its monodromy exactly; it does not supply a
probability law for that clock.
