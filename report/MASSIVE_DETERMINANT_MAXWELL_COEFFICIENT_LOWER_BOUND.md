# A positive lower bound for the induced Maxwell coefficient

## Theorem

Let the graph be the nearest-neighbour lattice `Z^4`, with degree eight,
and let one complex bosonic species of integer charge `q != 0` have operator

`M_A = m^2 I + Delta_A`,  `m^2 > 0`,

where each oriented link carries the unitary phase `exp(i q A_e)`.  Set

`Gamma(A) = log det M_A - log det M_0`.

In the infinite-volume local limit, the quadratic form of `Gamma` is a
convergent sum of nonnegative squared loop fluxes.  Its long-wavelength
transverse Maxwell coefficient is strictly positive.  More precisely, with

`z = 8/(m^2+8)`,

the quadratic kernel obeys, for every sufficiently small nonzero momentum
`p` and every transverse polarization `a` (`hat p . a = 0`),

`a* Pi(p) a >= (q^2 z^4 / 2048) |hat p|^2 |a|^2`.

Here `hat p_mu = exp(i p_mu)-1`; changing the Fourier phase convention leaves
`|hat p|` unchanged.  Thus the induced determinant not only leaves the
quadratic photon mass zero: it adds a strictly positive, finite Maxwell
stiffness.  The numerical constant is a lower bound from the elementary
oriented plaquette loops alone; longer loops can increase it.

This is a theorem for the regular lattice and fixed positive dimensionless
mass.  It is not a statement about the Poisson-Delaunay source, a light-mass
scaling limit, reflection positivity of the averaged measure, or a
nonperturbative photon state.

## Proof

### 1. Positive loop expansion

Write the magnetic nearest-neighbour adjacency as `8 P_A`.  The operator
`P_A` is self-adjoint and has norm at most one, since it is the average of
eight unitary shifts.  Hence

`M_A = (m^2+8)(I-z P_A)`, with `0 < z < 1`.

On a finite periodic box, the norm-convergent logarithm series gives

`log det M_A = const - sum_{n>=1} (z^n/n) Tr(P_A^n)`.

The trace is the sum over rooted oriented length-`n` closed walks.  A walk
`w` contributes its positive weight `z^n/(n 8^n)` times
`1-cos(q Phi_w(A))` to `Gamma(A)`, after pairing it with its reversed walk;
`Phi_w(A)` is its signed link flux.  Consequently

`D^2 Gamma(0)[A,A] = sum_w c_w q^2 Phi_w(A)^2`, with `c_w > 0`.

The sum per unit volume converges absolutely, including its two momentum
derivatives near zero: a length-`n` walk has at most polynomially growing
area response (bounded by a constant times `n^2`), whereas its total weight
is bounded by a polynomial in `n` times `z^n`.  Since `z<1`, these bounds are
summable.  This also justifies taking the infinite-volume local limit and
expanding the quadratic kernel at small momentum.

### 2. The plaquette contribution and its normalization

Fix an unoriented elementary square in the `mu,nu` coordinate plane.  In
`Tr(P_A^4)` it occurs in four starting positions and two orientations, hence
eight rooted oriented walks.  Their combined coefficient in
`-z^4 Tr(P_A^4)/4` is

`- z^4 * 8/(4 * 8^4) = -z^4/2048`.

Subtracting the zero-field value turns this into the nonnegative plaquette
term

`(z^4/2048) [1-cos(q Phi_{mu nu}(A))]`.

Its quadratic part is

`(q^2 z^4/4096) Phi_{mu nu}(A)^2`.

All other closed walks contribute further nonnegative flux squares; none can
cancel this term.  For a Fourier mode, the plaquette flux is

`Phi_{mu nu}(p) = hat p_mu a_nu - hat p_nu a_mu`.

The identity

`sum_{mu<nu} |hat p_mu a_nu-hat p_nu a_mu|^2
 = |hat p|^2 |a|^2 - |sum_mu conj(hat p_mu) a_mu|^2`

shows that on the transverse subspace the plaquette sum is exactly
`|hat p|^2 |a|^2`.  Writing a quadratic action as
`(1/2) a* Pi(p) a`, the plaquette lower bound therefore gives

`a* Pi(p) a >= (q^2 z^4/2048)|hat p|^2|a|^2`,

as asserted.  Because `hat p_mu = i p_mu + O(|p|^2)`, this is a strictly
positive lower bound on the coefficient of the continuum quadratic
transverse `p^2` term.

### 3. Finiteness and absence of a mass term

The exponential resolvent estimate in
`MASSIVE_DETERMINANT_NO_PHOTON_MASS_QUADRATIC.md` implies absolute
exponential decay of the link Hessian.  Its Fourier transform is therefore
analytic near `p=0`.  Gauge invariance gives the lattice Ward identity, which
forces the constant Taylor coefficient to vanish.  Reflection symmetry
removes odd powers.  Thus the transverse kernel has a finite expansion

`Pi_T(p) = c_ind(m,q) |p|^2 + O(|p|^4)`

in the rotationally invariant leading term (hypercubic symmetry allows only
the same quadratic gauge-invariant tensor at this derivative order).  The
plaquette estimate proves

`c_ind(m,q) >= q^2 z^4/2048 > 0`.

The upper finiteness follows from the summable exponential Hessian bound.
This proves both strict positivity and finiteness of the induced quadratic
Maxwell coefficient.

### 4. Heavy-mass leading term

The walk expansion also gives a controlled asymptotic when `z` is small,
equivalently when `m` is large.  The lattice is bipartite, so odd closed
walks do not occur.  Length-two closed walks enclose zero area.  At length
four, the only walks with nonzero area are elementary plaquettes; the other
length-four walks backtrack and have zero flux response at first order.
Thus the complete length-four contribution to `c_ind` is exactly
`q^2 z^4/2048`.

For a length-`n` walk, the derivative at zero momentum of its Fourier flux
is bounded by `C n^2 |a|`, with a dimension-dependent constant `C`: set the
starting vertex to the origin, note that every visited vertex lies within
distance `n`, and sum at most `n` unit link increments.  After squaring and
including the determinant factor `1/n`, the normalized sum over rooted
walks of length `n` is bounded by a constant times `n^3 z^n`.  Therefore,
for every fixed `z_0<1`, the contribution from all lengths `n>=6`, uniformly
for `0<=z<=z_0`, is bounded by

`C(z_0) q^2 z^6`,  with  `C(z_0)<infinity`.

Consequently

`c_ind(m,q) = q^2 z^4/2048 + O(q^2 z^6)` as `z -> 0`.

The remainder is nonnegative, since every closed walk contributes a
nonnegative flux square.  This is a controlled heavy-mass expansion; the
lower bound is not uniform as `m -> 0`.

## Consequence for the bare Wilson term

If the bare U(1) Wilson action has transverse kernel
`beta_1 |hat p|^2`, then adding any finite number `n_s` of these charged
positive-mass determinants yields

`Pi_total,T(p) >= [beta_1 + n_s q^2 z^4/2048] |hat p|^2`.

No zero-momentum transverse mass is generated, and the induced matter
sector strengthens the quadratic Maxwell stiffness by an explicitly
positive amount.

## Boundary of the result

The bound degenerates as `m -> 0`, since `z -> 1`; this proof supplies no
uniform light-mass estimate.  It uses translation invariance and the exact
regular-lattice plaquette walk count.  Establishing a comparable lower and
upper bound for the Poisson-Delaunay induced action, proving homogenization
of its random coefficient, controlling the full interacting measure, and
deriving the required reflection-positivity and continuum spectral
statements remain open.
