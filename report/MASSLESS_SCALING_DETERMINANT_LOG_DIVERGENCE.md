# The light-mass scaling of the induced Maxwell coefficient

## Result

For the complex charged scalar determinant on the four-dimensional nearest-
neighbour lattice, let `m>0` denote the dimensionless lattice mass in
`M_A=m^2+Delta_A`, and let `c_ind(m,q)` be the coefficient of the leading
transverse quadratic kernel at zero external momentum, in the convention
`Pi_mu nu(p)=c_ind (|p|^2 delta_mu nu-p_mu p_nu)+O(|p|^4)`.
For fixed nonzero charge `q`,

`c_ind(m,q) = (q^2/(48 pi^2)) log(m^(-2)) + O(1)` as `m -> 0`.

The bounded term depends on lattice-scale details.  The logarithmic
coefficient is fixed by the continuum small-momentum part of the lattice
dispersion.  In particular, the fixed-positive-mass locality and finite
coefficient result is not uniform in the physical scaling
`m=a m_phys -> 0`: at quadratic order the matter determinant contributes
`(q^2/(48 pi^2)) log(1/(a^2 m_phys^2))` to the inverse Maxwell coefficient,
up to a bounded lattice-dependent term, when the external physical momentum
is taken below `m_phys`.

This identifies the needed cutoff-dependent Maxwell counterterm or coupling
matching.  It is a statement about the exact Gaussian determinant's
quadratic response, not a nonperturbative triviality theorem and not a proof
of the Poisson-source continuum limit.

## Derivation

### 1. Exact lattice polarization formula

Let

`lambda_m(k)=m^2+2 sum_rho (1-cos k_rho)`

on the Brillouin zone `[-pi,pi]^4`.  Differentiating
`log det M_A` twice at `A=0` gives a diamagnetic term and a two-vertex
resolvent term.  With link fields Fourier transformed at link midpoints,
the matrix elements of the first and second link variations are respectively
`-2q sin(k_mu+p_mu/2)` and `2q^2 cos(k_mu)` when the two external momenta
are `p` and `-p`.  The general identity

`D^2 log det M[X,Y] = Tr(M^(-1) D^2 M[X,Y])
 - Tr(M^(-1) DM[X] M^(-1) DM[Y])`

then gives the kernel

`Pi_mu nu(p) = q^2 int_BZ dk/(2pi)^4 [
  2 delta_mu nu cos(k_mu)/lambda_m(k)
  - 4 sin(k_mu+p_mu/2) sin(k_nu+p_nu/2)
      /(lambda_m(k) lambda_m(k+p)) ]`.

For `mu != nu`, the first term is zero; for `mu=nu` it is the second
derivative of the link phase.  The relative minus sign is the
`-Tr(M_0^(-1) M'_mu M_0^(-1) M'_nu)` term in the second derivative of a
log determinant.  The formula is finite for each `m>0` and satisfies the
lattice Ward identity.  Its Taylor coefficient at `p=0` is therefore a
well-defined integral.

### 2. Isolating the only singular region

Fix a small `delta>0`.  On the complement of `|k|<delta`, the denominator
`lambda_m(k)` is bounded away from zero uniformly as `m -> 0`; differentiating
the integrand twice in external momentum gives a uniformly bounded
contribution.  Within `|k|<delta`,

`lambda_m(k)=m^2+|k|^2+O(|k|^4)`,

and the link vertices equal their continuum values plus terms vanishing
quadratically in `|k|+|p|`.  Replacing the lattice dispersion and vertices
there by their leading continuum terms changes the coefficient integral by
`O(1)`: every error has at least one extra factor `|k|^2`, which makes its
four-dimensional radial integral bounded at `k=0`.  Thus only the continuum
scalar polarization integral can produce a logarithm.

### 3. Direct extraction of the logarithmic coefficient

Choose distinct coordinate directions `r != s`, set the external momentum
to `p e_r`, and polarize the link field in direction `s`.  This is a
transverse mode.  In the exact lattice formula, the seagull term is
independent of `p`, so differentiating twice gives

`c_ind(m,q)=q^2 int_BZ dk/(2pi)^4 [
  4 sin^2(k_s) cos(k_r)/lambda_m(k)^3
  -16 sin^2(k_s) sin^2(k_r)/lambda_m(k)^4 ]`,

where `lambda_m(k)=m^2+2 sum_j(1-cos k_j)`.  The factor `1/2` in the
Taylor coefficient is included: `c_ind=(1/2) d^2 Pi_ss(p e_r)/dp^2|_{p=0}`.

Near `k=0`, write `D=m^2+|k|^2`.  The identities
`sin(k_j)=k_j+O(|k|^3)`, `cos(k_j)=1+O(|k|^2)`, and
`lambda_m(k)=D+O(|k|^4)` show that the singular part of the integrand is

`q^2 [4 k_s^2/D^3 -16 k_s^2 k_r^2/D^4]`.

For `r=|k|<delta` and `0<m<delta`, Taylor's formula gives the explicit
integrable estimate

`|F_exact(k,m)-F_sing(k,m)| <= C r^2/(m^2+r^2)^2`,

where `F_exact` is the bracketed integrand in the exact coefficient formula
and `F_sing=4 k_s^2/D^3-16 k_s^2 k_r^2/D^4`.  Indeed, the numerator errors
are `O(r^4)` in the first term and `O(r^6)` in the second, while
`lambda_m-D=O(r^4)`; using `lambda_m,D >= c(m^2+r^2)` bounds every resulting
term by the right side.  Its radial integral is uniformly finite:

`int_0^delta r^3 [r^2/(m^2+r^2)^2] dr <= delta^2/2`.

On the complement of this ball the exact integrand and its external-momentum
derivatives are uniformly bounded as `m -> 0`, so that region contributes
`O(1)` as well.  The singular part on `r<m` also has bounded integral,
because its two terms are bounded by `r^2/m^6` and `r^4/m^8` respectively.

On the unit sphere in four dimensions,
`average(omega_s^2)=1/4` and
`average(omega_s^2 omega_r^2)=1/24` for `r != s`.  The angular average of
the singular part is therefore

`q^2 [4 |k|^2/(4D^3)-16 |k|^4/(24D^4)]`.

For `m << |k| << delta`, this equals
`(q^2/3)|k|^(-4)+O(q^2 m^2 |k|^(-6))`.  Since the radial measure is
`|k|^3 d|k|/(8 pi^2)`, integration from scale `m` to a fixed `delta`
produces

`(q^2/(24 pi^2)) log(delta/m)
 = (q^2/(48 pi^2)) log(m^(-2)) + O(1)`.

This derives the coefficient directly from the lattice Hessian.  The
bounded term includes the choice of `delta` and the rest of the Brillouin
zone, and is therefore lattice dependent.

## Consequence for continuum matching

If `m=a m_phys`, then

`c_ind(a m_phys,q) = (q^2/(48 pi^2)) log(1/(a^2 m_phys^2)) + O(1)`.

Therefore the positive plaquette lower bound at fixed mass and the
light-mass continuum scaling describe different regimes.  The first is
uniform only when `m` stays bounded away from zero; the second has a
logarithmically growing Maxwell coefficient.  Any continuum construction
must specify how the bare Wilson coefficient is matched as `a` changes and
show that the matched coefficient and full measure converge.  This
calculation supplies the required quadratic counterterm scale but does not
establish that matching for the random Poisson-Delaunay model.

## Quadratic matching corollary for finitely many scalar species

For a fixed finite collection of complex scalar species with charges
`q_j != 0` and fixed positive physical masses `m_j`, their independent
Gaussian determinants add.  With lattice spacing `a`, the total quadratic
coefficient is

`c_eff(a)=beta_1(a)+sum_j c_ind(a m_j,q_j)`.

If the bare Wilson coefficient is constrained to be nonnegative, there is a
constant `C` independent of sufficiently small `a` such that

`c_eff(a) >= [sum_j q_j^2/(48 pi^2)] log(a^(-2)) - C`,

where the fixed `m_j` values enter only the bounded term.  Thus this
particular Gaussian matter completion cannot have a finite nonzero quadratic
Maxwell coefficient with nonnegative `beta_1(a)` as `a -> 0`.  A finite
coefficient would require a cutoff-dependent subtraction
`beta_1(a)=-[sum_j q_j^2/(48 pi^2)]log(a^(-2))+O(1)`, which eventually becomes
negative.  This is a precise obstruction for the stated quadratic
completion and positivity convention.  It is not a nonperturbative no-go
for gauge theories: additional ultraviolet fields, interactions, a different
matching prescription, or a different coefficient convention are outside
the theorem.
