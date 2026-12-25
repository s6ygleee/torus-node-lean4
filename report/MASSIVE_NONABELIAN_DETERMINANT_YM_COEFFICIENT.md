# Positive Yang--Mills stiffness from a massive bosonic determinant

## Theorem

Let `G` be a compact connected simple matrix Lie group and `R` a nontrivial
finite-dimensional unitary representation with Hermitian generators normalized by
`Tr_R(T^a T^b)=T(R) delta^{ab}`.  On the nearest-neighbour lattice `Z^4`, let
a complex bosonic multiplet in `R` have covariant operator

`M_U=m^2 I+Delta_U`,  `m>0`,

where `g` is a fixed nonzero real coupling and the link variable in
representation `R` is
`U_{x,mu}=exp(i g A^a_{x,mu}T^a)`.  Put
`z=8/(m^2+8)` and let
`Gamma(U)=log det M_U-log det M_1`, interpreted through its local
infinite-volume derivatives.

Then the quadratic gauge kernel at zero field is transverse, analytic near
zero momentum, and has no momentum-independent mass term.  Its leading
long-wavelength Yang--Mills coefficient is finite and strictly positive.
For every sufficiently small nonzero momentum and link polarization
`a^a_mu` satisfying `sum_mu conj(hat p_mu) a^a_mu=0` for each color `a`,

`<a,Pi(p)a> >= [g^2 T(R) z^4/2048] |hat p|^2 ||a||^2`.

The bound comes from elementary plaquette loops alone.  It is additive over
independent bosonic multiplets.  The statement concerns the quadratic
response on a regular lattice at fixed positive dimensionless mass; it
proves neither a nonperturbative Yang--Mills mass gap nor confinement nor a
Poisson-source continuum limit.

## Proof

### 1. Closed-walk expansion and positivity

The eight covariant nearest-neighbour shifts are unitary on
`ell^2(Z^4) tensor V_R`.  Their normalized sum `P_U` is self-adjoint and has
operator norm at most one.  Thus

`M_U=(m^2+8)(I-z P_U)`,  `0<z<1`,

and, in finite volume,

`log det M_U=const-sum_{n>=1}(z^n/n) Tr(P_U^n)`.

Each trace is the sum of representation traces of rooted oriented closed
walk holonomies.  Pair a walk with its reversal.  For each unoriented
geometric walk the field-dependent contribution to `Gamma` is a positive
weight times

`dim(R)-Re Tr_R(U_w)`.

This quantity is nonnegative: if the eigenvalues of the unitary holonomy
`U_w` are `exp(i theta_j)`, it equals
`sum_j(1-cos theta_j)`.  At zero field, write the first-order holonomy
variation as `U_w(t)=I+i g t X_w+O(t^2)`, where `X_w` is Hermitian.  Then

`dim(R)-Re Tr_R(U_w(t))
 = (g^2 t^2/2) Tr_R(X_w^2)+O(t^3)`,

and `Tr_R(X_w^2)>=0`.  The full determinant Hessian is therefore a sum of
nonnegative quadratic forms in loop fluxes.  The fixed positive mass gives
`z<1`; a length-`n` loop has at most polynomially growing area, so the
quadratic response and its first two momentum derivatives are summable.
Consequently the infinite-volume quadratic kernel is finite and analytic
near zero momentum.

### 2. Exact plaquette coefficient

An elementary unoriented plaquette occurs in `Tr(P_U^4)` in four starting
positions and two orientations.  Its eight rooted oriented contributions
combine to `8 Re Tr_R(U_plaq)`.  The determinant prefactor is
`-z^4/(4*8^4)`, so after subtracting the zero-field value this plaquette
contributes exactly

`(z^4/2048)[dim(R)-Re Tr_R(U_plaq)]`.

For a small link field, with `e_mu` the unit lattice vector in direction
`mu`, write the linearized lattice plaquette curl as
`Phi^a_{mu nu}=A^a_{x,mu}+A^a_{x+e_mu,nu}-A^a_{x+e_nu,mu}-A^a_{x,nu}`.
Then `U_plaq=I+i g Phi^a_{mu nu} T^a+O(A^2)`.  Expanding the trace,

`dim(R)-Re Tr_R(U_plaq)
 = (g^2/2) T(R) sum_a (Phi^a_{mu nu})^2 + higher orders`.

Thus the quadratic plaquette action is
`(g^2 T(R)z^4/4096) sum_{x,mu<nu,a}(Phi^a_{mu nu}(x))^2`.  With the convention
that a quadratic action is one half the field times its kernel, this gives
the transverse kernel coefficient `g^2 T(R)z^4/2048`.

Every other closed walk adds another nonnegative quadratic form by Step 1,
so none can cancel the plaquette contribution.  The lattice curl identity

`sum_{mu<nu}|hat p_mu a_nu-hat p_nu a_mu|^2
 = |hat p|^2 |a|^2-|sum_mu conj(hat p_mu)a_mu|^2`

turns the plaquette bound into the stated bound on transverse polarizations.

### 3. Ward identity and the massless quadratic pole

The determinant is exactly invariant under vertex gauge transformations
`U_{xy} -> h_x U_{xy} h_y^{-1}` because the covariant Laplacian changes by
unitary conjugation.  Differentiating the invariance identity once with
respect to the gauge parameter and once with respect to the link field at
`U=I` gives
the lattice Ward identity `hat p_mu^* Pi_{mu nu}^{ab}(p)=0`.  Analyticity
then forces the constant Taylor coefficient of `Pi` to vanish: substituting
`p=epsilon v` into the Ward identity shows that its contraction with every
vector `v` is zero.  Hence there is no quadratic gauge-boson mass term.

Combining this with the strictly positive plaquette bound proves a finite,
positive leading transverse `p^2` coefficient.  The determinant adds a
quadratic Yang--Mills kinetic term without generating a quadratic mass.

## Light-mass scaling

The same exact Hessian formula also gives, as the dimensionless mass tends
to zero,

`c_ind^G(m,g,R)
 = [g^2 T(R)/(48 pi^2)] log(m^(-2)) + O(1)`.

Indeed, at second order every pair of gauge vertices carries the color
trace `Tr_R(T^a T^b)=T(R)delta^{ab}`.  The momentum integral is exactly the
charge-one scalar polarization integral from
`MASSLESS_SCALING_DETERMINANT_LOG_DIVERGENCE.md`, with the scalar charge
factor replaced by `g^2 T(R)`.  The same small-momentum error estimate
therefore proves this coefficient, rather than merely suggesting it by a
continuum analogy.  Under `m=a m_phys`, a finite collection of such
multiplets contributes
`sum_j g^2 T(R_j)/(48 pi^2) log(a^(-2))+O(1)` to the quadratic inverse
coupling.  This is the determinant-level logarithmic matching requirement;
it does not determine the running of the full interacting gauge theory.

## Interpretation and limits

For `G=SU(2)` or `SU(3)` and a specified nontrivial representation, the theorem gives
an explicit positive induced contribution to the corresponding finite-
lattice gauge stiffness.  It does not show that the representation or
gauge links are generated by the torus source: both are already present in
`M_U`.  It does not establish universality of a random closed-walk action,
renormalized coupling matching, reflection positivity of a source average,
or a nonperturbative continuum limit.  In particular, it supplies no
Yang--Mills mass gap or area law.
