# Finite-component contribution in the simultaneous continuum scaling

## Scope

This calculation concerns the unweighted scalar determinant action on the
all-components Poisson Gilbert graph, with physical coordinates ax,
connection radius aR, intensity lambda a^(-4), and dimensionless mass
eta=a^2 m^2, m>0. It does not identify this scalar determinant with the
complete torus-node action. No counterterm or change of point law is made.

## 1. Exact small-triangle limit

For an isolated triangle and a constant Abelian curvature, its holonomy
is s=a^2 f, where f is the curvature flux through its unscaled triangle.
The exact determinant ratio established in CLOSED_WALK_MASSLESS_SCHUR_PROOF.md is

    S_a(f)=log(1+2(1-cos(a^2 f))/(a^2 m^2 (3+a^2 m^2)^2)).

For f in a bounded interval and fixed positive m, Taylor's formula gives,
uniformly in f,

    S_a(f)=a^2 f^2/(9m^2)
           -a^4[2f^2/27+f^4/(162m^4)]+O(a^6).

Proof: the numerator is a^4 f^2+O(a^8). Expand
(3+a^2 m^2)^(-2)=1/9-2a^2 m^2/27+O(a^4), then
log(1+z)=z-z^2/2+O(z^3), with z=O(a^2).
Taylor remainders are uniform on each bounded f interval. In particular,
when 0<f_min<=|f|<=f_max, S_a(f)>=c a^2 for all sufficiently small a,
where c>0 depends only on f_min,f_max,m.

Thus vanishing action per triangle is insufficient for a finite
four-dimensional extensive limit: the number of triangles also grows.

## 2. Positive-density Poisson lower bound

Let Omega be a bounded physical region with nonempty interior. Choose
two disjoint small cells U,V in the unscaled ball B_R(0), so every
triple (0,u,v), u in U,v in V, has all distances less than R.
For any fixed nonzero constant curvature two-form the cells can also
be chosen so its triangle flux satisfies f_min<=|f|<=f_max with
f_min>0: choose two independent vectors on which the two-form is
nonzero, shorten them, and use continuity.

Under the Palm law at a point x require precisely one point in each
of x+U and x+V and no other points in x+B_(2R). Its probability is

    p=lambda^2 |U| |V| exp(-lambda |B_(2R)|)>0.

This event produces an isolated triangle, because every R-neighbour
of any of its vertices lies in x+B_(2R). In physical coordinates use
the scaled cells aU,aV. The probability remains p.

Let Omega_(-2aR) contain points at distance more than 2aR from the
boundary. The Mecke identity gives the expected number of qualifying
root points as lambda a^(-4) p |Omega_(-2aR)|. A triangle is counted
at most three times, so the expected number of qualifying distinct
components is at least one third of this quantity. Independence of
overlapping root events is neither asserted nor needed.

The determinant splits over connected components. Each component's
action difference is nonnegative: its convergent positive-mass walk
expansion is a sum of positive weights times 1-cos(loop flux).
Keeping just qualifying triangles consequently yields

    E S_total >= (lambda p c/3) a^(-2) |Omega_(-2aR)|.

For a fixed region with positive interior volume the right side
diverges. All counts in the finite region have finite expectation;
the bound is a finite-volume statement before taking a->0.

## 2a. Almost-sure divergence under the natural scaling coupling

The same obstruction can be strengthened from divergence of the mean to
almost-sure divergence. Fix a closed cube Q contained in the interior of
Omega, and choose coordinates so Q is centered at the origin; stationarity
of Pi permits this translation. Work in unscaled coordinates y=x/a, so one intensity-lambda
Poisson process Pi is used for every a while the sampled domain expands to
Q/a. This is the natural coupling of the stated intensity-lambda*a^(-4)
physical processes.

Choose three target locations y_0,y_1,y_2 in a ball B(0,r_0) such that
all pairwise distances are strictly below R and the fixed nonzero
two-form has nonzero flux on their triangle. By continuity, choose three
disjoint small balls C_0,C_1,C_2 around these locations so that every
triple with one point in each ball remains an R-connected triangle and
its oriented flux f obeys 0<f_min<=|f|<=f_max. Let
W=B(0,R+r_0), enlarging r_0 slightly if needed to contain the three
small balls. The event that each C_i contains exactly one point and
W\(C_0 union C_1 union C_2) contains no points has probability

    p=lambda^3 |C_0||C_1||C_2| exp(-lambda |W|)>0.

The resulting triangle is an isolated graph component: every point within
R of any of its three vertices lies in the translated W, where the event
allows no fourth point. Translate W over a lattice of spacing L greater
than twice its radius. The events are independent and identically
distributed. The strong law on this lattice implies that, almost surely,
the number of such isolated triangles with centers in Q/a is at least
c_Q a^(-4) for all sufficiently small a, for some deterministic
c_Q>0. The constant can be taken below
`p*|Q|/L^4` to absorb boundary cells.

Each triangle contributes at least c a^2 to the action for small a, with
the same uniform Taylor bound as in Section 1. Since distinct successful
lattice cells give distinct connected components and all other component
contributions are nonnegative,

    S_total(a;F) >= c*c_Q*a^(-2)

almost surely for all sufficiently small a. Thus the unrenormalized action
diverges almost surely, not only in expectation, in this scalar submodel
under the natural common-Poisson scaling coupling. The result still does
not rule out a justified counterterm or cancellations in a different,
fully specified field content.

## 2b. Exact local subtraction for the isolated-triangle sector

The isolated-triangle contribution itself admits a sharper statement.
For bounded unscaled flux `|f|<=f_max`, the exact component formula in
Section 1 has the uniform expansion

    S_a(f)=a^2*f^2/(9*m^2)
           +a^4*h(f)+O(a^6),
    h(f)=-2*f^2/27-f^4/(162*m^4).

Let `T_iso` be the stationary point process of isolated triangle
components of the unscaled intensity-lambda radius-R graph. Its intensity
is finite: by the Campbell-Mecke formula, the intensity of all unordered
triangles with edges of length at most `R` is at most
`lambda^3*|B_R(0)|^2/6`. The marked process carrying `f_T` is stationary and
ergodic, and `h(f_T)` is bounded because all triangle edges have length
at most `R`. Therefore its spatial ergodic theorem gives a deterministic
finite density

    nu_h = lim_(L->infinity) |Q_L|^(-1)
              sum_(T in T_iso intersect Q_L) h(f_T)

almost surely, for expanding cubes `Q_L`. The same theorem bounds the
triangle count per volume almost surely. For a fixed physical cube `Q`,
use the same scaling coupling as in Section 2a and subtract the exact
leading local term from this sector:

    CT_iso(a)=a^2/(9*m^2)
                 sum_(T in T_iso intersect Q/a) f_T^2.

Then

    sum_(T in T_iso intersect Q/a) S_a(f_T) - CT_iso(a)
       -> |Q|*nu_h

almost surely as `a->0`. Indeed, the uniform remainder contributes
`O(a^6)` per triangle and there are `O(a^(-4))` triangles, so its total is
`O(a^2)`; the `a^4*h(f_T)` sum converges by the spatial ergodic theorem.

Campbell-Mecke also gives an explicit integral for this density. Write
`F(u,v)` for the value of the constant curvature two-form on `(u,v)`, and
`|A(u,v)|` for the volume of
`B(0,R) union B(u,R) union B(v,R)`. Then

    nu_h = lambda^3/6 * integral_(|u|<=R, |v|<=R, |u-v|<=R)
             exp(-lambda*|A(u,v)|)
             h(F(u,v)/2) du dv.

The union-volume factor is exactly the probability that no fourth Poisson
point lies within R of any of the three prescribed vertices. The integral
is finite because its domain is bounded and `h` is bounded. For any
nonzero constant two-form it is strictly negative: `h(f)<0` whenever
`f!=0`, and the admissible pairs with `F(u,v)!=0` have positive
eight-dimensional Lebesgue measure in `(u,v)`. Thus the finite residual
density after the isolated-sector subtraction is not only well-defined but
has a determined sign. This formula is an exact quadrature specification; no
numerical value is asserted here.

The leading subtraction has a parallel positive density

    nu_2(F)=lambda^3/6 * integral_(|u|<=R, |v|<=R, |u-v|<=R)
               exp(-lambda*|A(u,v)|) * (F(u,v)/2)^2 du dv > 0.

The spatial ergodic theorem gives
`a^4 sum_(T in T_iso intersect Q/a) f_T^2 -> |Q|*nu_2(F)` almost surely.
Accordingly,

    CT_iso(a) = |Q|*nu_2(F)/(9*m^2*a^2) + o(a^(-2))

almost surely, and its expectation has the same leading coefficient.
This computes the divergence coefficient as an exact finite integral. It
does not show that replacing the sample-dependent subtraction by only its
deterministic mean leaves a finite remainder: the fluctuations of the
triangle sum have not been estimated at order one.

The fluctuations can, however, be bounded at that order. Partition
unscaled space into unit cubes `C_z`, `z in Z^4`, and let
`X_z=sum f_T^2` over isolated triangle components whose barycentres lie in
`C_z`. To determine `X_z`, it suffices to inspect the Poisson process in
the `5R/3` enlargement of `C_z`: the vertices of a diameter-`R` triangle
lie within `2R/3` of its barycentre, and its isolation is decided by the
radius-`R` neighbourhoods of those vertices. Thus the field `X_z` is
stationary and finite-range dependent. It has finite second moment because
it is bounded by a constant times the cube of the Poisson count in a fixed
bounded enlargement. Summing covariances over the finitely many dependent
offsets gives

    Var(sum_(T in T_iso intersect D) f_T^2) <= C*|D|

for large cubes `D`, with `C` depending on `lambda,R,F`. For
`D=Q/a`, this yields

    Var(CT_iso(a)) <= C*|Q|/(81*m^4),

uniformly for small `a`. Since `E[CT_iso(a)]` equals
`|Q|*nu_2(F)/(9*m^2*a^2)`, the centered counterterm has uniformly bounded
second moment. Combining this with the almost-sure convergence of the
`h`-remainder proves that subtraction of the deterministic mean divergence
leaves a tight isolated-sector action. The finite-range central limit
argument below sharpens tightness to a limiting distribution.

In fact, the limiting law can be classified by one finite covariance sum.
Let

    sigma_iso^2 = sum_(z in Z^4) Cov(X_0,X_z).

This is a finite sum because `X_z` is finite-range dependent, and it is
nonnegative because it is the limit of normalized variances over expanding
cubes. The full-cell lattice sums satisfy a central limit theorem when
`sigma_iso^2>0`. To check the hypotheses directly, regard the Poisson
restrictions to unit cubes as iid inputs `epsilon_z`. Each `X_z` is a
measurable function of finitely many neighboring `epsilon` variables. Its
second moment is finite, and replacing a single input changes only
finitely many `X_z`; hence the physical-dependence sum
`Delta_2=sum_z ||X_z-X_z^*||_2` is finite. The theorem of El Machkouri,
Volny, and Wu therefore applies to the centered sums over the expanding
full-cell boxes. Boundary-cell centered sums are negligible after
normalization because there are `O(a^(-3))` such cells and the dependence
range is finite. If `sigma_iso^2=0`, the covariance formula instead gives
vanishing normalized variance, so the centered counterterm tends to zero
in `L^2`. In either case, Slutsky's theorem yields

    S_iso(a;F) - E[CT_iso(a)]
       -> Normal(|Q|*nu_h, |Q|*sigma_iso^2/(81*m^4))

in distribution, where variance zero denotes the point mass at the mean.
The variance is an explicit finite covariance sum of the Poisson local
score field. Its strict positivity follows from a block-variance argument.

Here is an explicit choice, which makes the strict-positivity bound
quantitative. Write `F_ij=F(e_i,e_j)` in an orthonormal basis and
`||F||_E=(sum_(i<j) F_ij^2)^(1/2)`. Choose a pair `(i,j)` with
`|F_ij|>=||F||_E/sqrt(6)`, put `r=R/2`, and set

    eps=min(R/100, |F_ij| r/(32 ||F||_E)),
    C=[-R,2R]^4,  U_0=B_eps(0),
    U_1=B_eps(r e_i),  U_2=B_eps(r e_j).

The balls have disjoint closures in `C`. Every selected triple has all
pairwise distances below `R`. Bilinearity and `||F||_op<=||F||_E` give
`|F(x_1-x_0,x_2-x_0)-r^2 F_ij|<=4||F||_E(eps*r+eps^2)`; the chosen `eps`
makes the right side at most
`(1/8+1/256)|F_ij|r^2<|F_ij|r^2/4`: use
`eps/r<=|F_ij|/(32||F||_E)` for both terms, together with
`|F_ij|<=||F||_E` for the second. Hence its flux satisfies
`|f|=|F(x_1-x_0,x_2-x_0)|/2>=f_0`, where
`f_0=|F_ij|r^2/4>0`.

Let `G=(C+B_R)\\C`, where `B_R` is the closed radius-`R` ball, and place
translates of `C+B_R` on the lattice `6R Z^4`. These enlarged cores are
disjoint because each lies in a translated cube of side `5R`. The guard is
empty with probability `q=exp(-lambda*|G|)>0`; since `|G|<=544 R^4`, also
`q>=exp(-544 lambda R^4)`. Conditional on an empty guard, the independent
Poisson configuration in the core has probability
`p_0=exp(-lambda*|C|)` of being empty and probability
`p_1=lambda^3*(pi^2 eps^4/2)^3*exp(-lambda*|C|)` of containing exactly one
point in each `U_i` and no others. In the first event the core score is zero;
in the second it is at least `f_0^2`.

The guard makes this score genuinely local. Any triangle whose status can be
changed by the core configuration must contain a core vertex. Its other
vertices are within distance `R` of that vertex, hence lie in `C+B_R`; an
empty guard forces them to lie in `C` as well. The triangle barycentre is then
in `C`, since the cube is convex. Conversely, every triangle with barycentre
in `C` has its vertices in `C+B_R` (indeed within `2R/3` of the barycentre),
so an empty guard forces all of its vertices into `C`. Therefore no score
assigned to a barycentre outside the core can change when the core varies.
For a nonnegative score, the two events above imply conditional variance at
least `p_0*p_1*f_0^4` whenever the guard is empty.

For a large cube `D`, retain only lattice cores whose enlarged regions lie
inside `D` and reveal all guard configurations. Also reveal the core
configurations of cores with nonempty guards and all Poisson data outside
the remaining cores. Given this information, the unexposed cores have
independent Poisson laws, and their score contributions are independent;
the preceding locality argument ensures that the remaining part of `M(D)`
is fixed. The number of retained cores is `|D|/S^4+O(|D|^{3/4})`, and the
expected number with empty guards is therefore
`q*|D|/S^4+O(|D|^{3/4})`. The law of total variance consequently gives

    liminf_(D expands) |D|^(-1) Var(M(D))
       >= q*p_0*p_1*f_0^4/(6R)^4 > 0,

where `M(D)=sum_(T_iso: barycentre(T) in D) f_T^2`. Hence
`sigma_iso^2>0`, and the limiting Gaussian law above is nondegenerate for
every nonzero constant curvature two-form. Substituting
`|G|<=544R^4`, `|C|=81R^4`, and the four-ball volume gives the fully explicit
bound

    sigma_iso^2 >= lambda^3 (pi^2 eps^4/2)^3 f_0^4
                    * exp(-706 lambda R^4)/(6R)^4 > 0.

The number is conservative, but it depends only on `lambda`, `R`, and the
displayed component of `F`; it is not a numerical evaluation of the exact
covariance sum.

The covariance terms themselves have a direct integral representation.
Write a triangle by its barycentre `c` and two edge vectors `u,v`; its three
vertices are `c-(u+v)/3`, `c+(2u-v)/3`, and `c+(-u+2v)/3`. Put
`T_R={(u,v): |u|,|v|,|u-v|<=R}`,
`w_F(u,v)=(F(u,v)/2)^2`, and let `A(c,u,v)` be the union of the three
radius-`R` balls about these vertices. For a second triangle
`(c',u',v')`, let `chi` be one if all nine cross-distances between the two
vertex triples exceed `R`, and zero otherwise. With `C_z=z+[0,1)^4`, the
Poisson Mecke formula gives

    E[X_0 X_z] = 1_(z=0) * lambda^3/6
                   * integral_(c in C_0, (u,v) in T_R)
                       w_F(u,v)^2 exp(-lambda |A(c,u,v)|) dc du dv
                 + lambda^6/36
                    * integral_(c in C_0, c' in C_z,
                               (u,v),(u',v') in T_R)
                       w_F(u,v) w_F(u',v') chi
                       exp(-lambda |A(c,u,v) union A(c',u',v')|)
                       dc dc' du dv du' dv'.

The change of variables from three vertex positions to `(c,u,v)` has
Jacobian one in each coordinate direction (the associated `3 by 3`
determinant is one); the factors `1/6` and `1/36` are the unordered-triple
Mecke factors.
The first term is the diagonal contribution from the same isolated
triangle. The second counts ordered pairs of distinct isolated triangles;
the factor `chi` excludes any edge joining the two triples, and the
exponential is the probability that the remaining Poisson process avoids
both isolation regions. Subtracting `E[X_0]E[X_z]` gives each covariance in
`sigma_iso^2`. Only finitely many `z` can contribute, since the determining
neighbourhoods of `X_0` and `X_z` are disjoint once the cubes are separated
by more than `10R/3`. This gives a finite, explicit quadrature formula for
the asymptotic variance. Its numerical evaluation is still outstanding;
the strict-positive block bound already proves that the resulting Gaussian
is nondegenerate.

Equivalently, stationarity integrates out the common barycentre and writes
the variance density as

    sigma_iso^2 = lambda^3/6 * integral_(T_R)
                       w_F(u,v)^2 exp(-lambda |A(0,u,v)|) du dv
                 + lambda^6/36 * integral_(T_R x T_R)
                       w_F(u,v)w_F(u',v')
                       * integral_(h in R^4)
                           [chi_h exp(-lambda |A(0,u,v) union A(h,u',v')|)
                            - exp(-lambda |A(0,u,v)|)
                              exp(-lambda |A(h,u',v')|)] dh
                       du dv du' dv'.

Here `chi_h` imposes the same nine cross-distance exclusions. For
`|h|>10R/3`, the two score neighborhoods are disjoint, `chi_h=1`, and the
bracket vanishes exactly. This form makes the finite support of the
covariance correction explicit.

For completeness, the exact covariance formula also gives a controlled
low-density expansion. Put `v_4=pi^2/2`, the volume of the unit ball in
four dimensions, and `||F||_E^2=I_1(F)`. Then

    | sigma_iso^2(F)
        - lambda^3/96 * integral_(T_R) F(u,v)^4 du dv |
       <= (v_4^3/32) lambda^4 R^20 ||F||_E^4
          + (v_4^5 (10/3)^4/288) lambda^6 R^28 ||F||_E^4.

Indeed, the diagonal term differs from its zero-density value by at most
`lambda |A|<=3 lambda v_4 R^4`; also `|T_R|<=v_4^2 R^8` and
`(F(u,v)/2)^4<=||F||_E^4 R^8/16`. These give the first constant. In the
distinct-pair covariance, the integrand vanishes when the barycentres are
more than `10R/3` apart, and its absolute value is at most twice the product
of the two weights. Bounding each `T_R` by `B_R x B_R` and the relative
barycentre by `B_(10R/3)` gives the second constant. In particular, for
`lambda R^4<=1`, the variance is the diagonal term plus an error of order
`lambda^4 R^20 ||F||_E^4`. This is a rigorous dilute-regime expansion, not
an approximation asserted at the percolating intensity.

The leading integral can itself be reduced to one explicit radial integral.
Define the orthogonal invariants

    I_1(F)=sum_(i<j) F_ij^2,
    Pf(F)=F_12 F_34-F_13 F_24+F_14 F_23,

and set

    J_0=(8 pi^3/15) * integral_0^1 integral_0^1 r^7 s^7
             * integral_(max(-1,(r^2+s^2-1)/(2rs)))^1
                   (1-t^2)^(5/2) dt ds dr.

Then

    integral_(T_R) F(u,v)^4 du dv
       = R^16 J_0 [I_1(F)^2-Pf(F)^2].

To derive the angular factor, write `u=r n`, `v=s m`, and `t=n dot m`.
For fixed `n`, the coordinate `t` of uniform `m` on `S^3` has density
`(2/pi)sqrt(1-t^2)`. Conditional on `t`, write
`m=t n+sqrt(1-t^2)q`; the oriented plane bivector `xi=n wedge q` is
uniform. In four dimensions its self-dual and anti-self-dual projections,
after multiplication by `sqrt(2)`, are independent uniform unit vectors
`S,T` on two spheres. This follows from the orthogonal decomposition
`so(4)=so(3)_+ + so(3)_-`, whose two rotation factors act independently.
In orthogonal normal form `F=a e_1 wedge e_2+b e_3 wedge e_4`,
`F(xi)=((a+b)S_1+(a-b)T_1)/2`; the independent coordinates `S_1,T_1`
are uniform on `[-1,1]`. Using `E[S_1^2]=1/3` and `E[S_1^4]=1/5` gives
`E[F(xi)^4]=(I_1(F)^2-Pf(F)^2)/15`. The factor
`(1-t^2)^2` from `n wedge m` and the `S^3` density yield the displayed
radial integral. The lower endpoint is the Rips condition
`|u-v|<=R`; the other two edge constraints are `r,s<=1` after scaling.

Consequently the two isotropic coefficients in the variance satisfy, as
`rho=lambda R^4` tends to zero,
`A(rho)=J_0/96+O(rho)` and `B(rho)=-J_0/96+O(rho)`. This identifies the
leading dilute coefficient without numerically evaluating the eight-
dimensional displacement integral. Two independent quadrature schemes give
`J_0 ~= 0.04463573849110`; the script and machine-readable output are
`compute_isolated_triangle_J0.py` and `isolated_triangle_J0_numerical.json`.
Their agreement is a numerical diagnostic, not a rigorous interval
certificate.

At arbitrary density, the full variance has an isotropic reduction. It is a
homogeneous quartic polynomial in the six components of `F`,
because every score is quadratic in `F`. The Poisson law, the connection
rule, and the continuum variance density are invariant under `O(4)`. Hence
the quartic can depend only on the two degree-four orthogonal invariants of
a two-form. To see this directly, put `F` in orthogonal normal form
`a e_1 wedge e_2+b e_3 wedge e_4`. Reflections change either block sign and
an orthogonal exchange swaps the blocks, so an invariant quartic is a
linear combination of `a^4+b^4` and `a^2 b^2`. These are equivalently
generated by the squares of the norm and the Pfaffian. There are
dimensionless functions `A` and `B` of `rho=lambda R^4` such that

    sigma_iso^2(F)=lambda^3 R^16
                    [ A(rho) I_1(F)^2+B(rho) Pf(F)^2 ].

For the scale factor, stationarity removes the common barycentre. In the
diagonal integral, `du dv` contributes `R^8` and `w_F^2` contributes
`R^8 F^4`, giving `lambda^3 R^16 F^4`. In the pair integral, the relative
barycentre contributes `R^4`, the four displacement vectors contribute
`R^16`, and the two weights contribute `R^8 F^4`; its factor is therefore
`lambda^6 R^28 F^4=lambda^3 R^16 F^4 (lambda R^4)^3`. Here `F^4` denotes
any homogeneous quartic in the components of `F`. The large-volume
covariance density is rotation invariant because the score has finite
range, so rotating the averaging cubes changes only a boundary-order term.
Thus two evaluations determine the full dependence: `F=e_1 wedge e_2`
gives `A`, and `F=e_1 wedge e_2+e_3 wedge e_4` gives `4A+B`. The positive
block bound proves `A>0` and `4A+B>0`; it does not determine either
coefficient numerically. This reduces, but does not perform, the remaining
quadrature computation.

Thus deterministic mean subtraction leaves a nondegenerate Gaussian
limit for the isolated-triangle sector. This conclusion still says nothing
about the other components of the determinant.

The external input is Theorem 1 of M. El Machkouri, D. Volny, and W. B. Wu,
"A central limit theorem for stationary random fields," Stochastic
Processes and their Applications 123 (2013), 1-14,
https://doi.org/10.1016/j.spa.2012.08.014. Its iid-input condition and
finite physical-dependence sum are verified above. The paper allows
arbitrary growing finite index sets when the variance diverges; the
zero-asymptotic-variance case here is handled directly by the variance
bound rather than by that CLT.

In physical flux variables `Phi_T=a^2 f_T`, the subtracted term is
`(9*m^2*a^2)^(-1) sum_T Phi_T^2`. This identifies the precise divergent
curvature-squared subtraction for the isolated-triangle sector. It is a
component-selected, geometry-dependent subtraction; it is not shown to be
the correct counterterm for the full determinant. Non-isolated components,
their longer walks, positivity of the subtracted full measure, and matching
to the declared bare action remain separate questions.

## 3. Interpretation and remaining proof obligation

The unrenormalized all-components scalar determinant does not have a
finite mean action difference for this fixed smooth nonzero background
under the stated scaling. The leading triangle term is positive and
quadratic in curvature. This is a concrete coupling-renormalization
obligation, not a proof against a renormalized interacting continuum.

The conclusion is unchanged if one adds a bare Wilson plaquette action
with nonnegative coupling: every such plaquette term is itself
nonnegative, so it cannot cancel the positive isolated-triangle lower
bound. Cancellation would require a counterterm with a negative
curvature-squared contribution, or contributions from additional sectors
whose sign and multiplicity produce a proved cancellation. Neither follows
from the scalar determinant calculation.

Subtracting that term would modify the bare action and must be justified
by the chosen renormalization conditions. Ignoring finite components
would change the model. Neither modification is performed here.
The complete model must track its determinant signs, field contents,
and any cancellations before inheriting this conclusion. Even a
cancellation of this scalar contribution would not establish tightness,
the limiting vertices, or reflection positivity of the full measure.

This lower bound strengthens the earlier observation that an extensive
a^(-2) contribution was merely possible: it is necessary in the stated
unmodified scalar submodel and constant-curvature test.
