# A positive-mass induced determinant does not generate a photon mass at quadratic order

## Theorem and scope

Consider the infinite regular hypercubic lattice Z^4 with unit nearest-
neighbour conductances. Let a charged bosonic species of integer U(1)
charge q have covariant operator

 M_A=m^2+sum_mu D_mu(A)^*D_mu(A),   m^2>0,

with unitary link U_mu(x)=exp(i q A_mu(x)). Let

 Gamma(A)=log det M_A-log det M_0

be defined through its local finite-volume derivatives, with periodic
boxes tending to infinity. Then its translation-invariant quadratic
kernel Pi_mu nu(p) is analytic near p=0, obeys the lattice Ward identity

 sum_mu hat(p)_mu^* Pi_mu nu(p)=0,

and satisfies Pi_mu nu(0)=0. Reflection symmetry makes Pi(p) even in p,
so Pi(p)=O(|p|^2) near zero. The Hessian is positive semidefinite.
Consequently adding n_s Gamma to the bare U(1) Wilson Hessian cannot
generate a photon mass term; its transverse eigenvalue remains at
least the bare beta_1 hat(p)^2.

This is a deterministic regular-lattice, fixed-positive-mass, quadratic
statement. It does not prove a nonperturbative massless photon in the
interacting Poisson-source measure.

## 1. Locality of the determinant Hessian

At A=0 the matter operator is M_0=m^2+Delta, so M_0>=m^2 I. Its
resolvent R=M_0^(-1) decays exponentially in graph distance. Here is a
direct Combes--Thomas bound. For fixed y let h(x)=alpha min(d(x,y),R_0),
where d is graph distance and R_0>=d(x,y). Conjugating M_0 by e^h
changes its quadratic form on an edge by at most

 2[cosh(alpha)-1](|f_x|^2+|f_z|^2).

Each vertex has degree 8. Choose alpha>0 such that
16[cosh(alpha)-1]<=m^2/2. The conjugated operator then has real part
at least m^2/2. Its inverse norm is at most 2/m^2, and hence

 |R(x,y)|<= (2/m^2) exp[-alpha d(x,y)].               (1)

The same bound is uniform in finite periodic boxes up to the sum over
periodic images, which is bounded by a constant times the right side
for the shortest torus distance.

Write M_e=partial_(A_e)M_A|_0 and M_ef=partial_(A_e)partial_(A_f)M_A|_0.
The first derivative is supported on the endpoints of e; M_ef vanishes
unless e and f have a common endpoint or are the same link. The second
derivative of the log determinant is exactly

 Pi_(e,f)=Tr(R M_ef)-Tr(R M_e R M_f).                (2)

The first term has finite range. In the second term each trace contains
resolvent entries joining the endpoint sets of e and f. By (1),

 |Pi_(e,f)|<=C(m,q,r) exp[-alpha d(e,f)]              (3)

for distinct edges, with a finite adjustment for overlapping edges.
Thus the translation-invariant Hessian coefficients are absolutely
summable with an exponential moment. Their Fourier series converges
analytically in a nonzero complex strip around the real Brillouin zone.

The same Hessian is positive semidefinite: the exact closed-walk
expansion gives, for every finitely supported real link perturbation x,

 D^2 Gamma(0)[x,x]
   =sum_(n>=1) (1/n) sum_(rooted |w|=n)
        p(w) Phi_w(x)^2 >=0.

The series converges at fixed m^2>0 by the geometric walk bound.

## 2. Ward identity and absence of a constant term

Finite-volume determinant gauge invariance is exact. Differentiating
the vertex gauge transformation at A=0 gives the lattice Ward identity

 sum_mu hat(p)_mu^* Pi_mu nu(p)=0.                    (4)

Uniform exponential decay allows the finite-volume identity to pass
to the infinite-lattice Fourier kernel. Analyticity gives a Taylor
expansion Pi(p)=C+O(|p|). Substitute it into (4) and replace p by
epsilon v for arbitrary real v. The coefficient of epsilon is

 sum_mu (i a v_mu) C_mu nu=0 for every v.

Therefore C_mu nu=0. There is no momentum-independent polarization,
which is precisely the quadratic photon mass term.

Under lattice reflection/inversion symmetry the Hessian satisfies
Pi(p)=Pi(-p) componentwise (the two vector indices each acquire a
minus sign). Its analytic Taylor expansion therefore has no odd-degree
terms. Together with C=0 this yields Pi(p)=O(|p|^2).

## 3. Addition to the bare Wilson action

The bare Wilson quadratic kernel is

 K_W(p)=beta_1[hat(p)^2 I-hat(p)hat(p)^*],

and its transverse eigenvalue is beta_1 hat(p)^2. The induced Hessian
is positive semidefinite and annihilates the exact gauge direction by
(4). On every transverse vector its quadratic form is nonnegative.
Hence the sum K_W+n_s Pi has no constant transverse term and satisfies

 <A,(K_W+n_s Pi)A> >= beta_1 hat(p)^2 ||A||^2

on the transverse subspace. In particular the quadratic kernel retains
a massless p^2 zero and a positive coefficient bounded below by the
bare Wilson coefficient. For finitely many positive-mass bosonic
species their Hessians add and the same conclusion holds.

The order of limits matters: on a finite torus the determinant can
depend exponentially weakly on a flat global holonomy through loops
wrapping around the box. Estimate (1) makes this effect vanish as the
box grows at fixed m>0. The theorem concerns the infinite-volume
quadratic kernel.

## 4. What this closes and what it leaves open

Closed: on the regular lattice and at fixed positive matter mass, the
declared bosonic determinant preserves the bare Wilson tree-level
massless photon pole at quadratic order. The proof uses the actual
closed-walk determinant, not a replacement Wilson action.

Open: random Delaunay homogenization of this polarization; the scaling
m^2(a) relevant to a physical continuum; convergence of the full
interacting gauge measure; reflection positivity of the O1 Poisson
average; nonperturbative control of the spectral measure near zero;
and the physical H1 Wilson-photon theorem. No continuum or physical
masslessness claim follows from this quadratic result alone.
