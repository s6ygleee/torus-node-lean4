# Independent review: fixed-mass Gibbs existence and intrinsic locality

Date: 2026-12-18. This is a separate mathematical review of
`CLOSED_WALK_INFINITE_VOLUME_GIBBS_PROOF.md` and
`CLOSED_WALK_INTRINSIC_LOCALITY_PROOF.md`. Neither source report nor any
manuscript or prior run was modified. No build was run.

## Verdict

**ACCEPT within the stated fixed-graph, positive-mass bosonic scope**, with
the explicit conventions and proof completions below. There is no remaining
mathematical gap in the fixed-mass DLR existence theorem or in the stated
finite-volume intrinsic-distance estimates under these conventions.
This is an independent analytic verification, not a Lean certification.

The first report's phrase "finite Neumann series" should mean a convergent
infinite Neumann series of a finite matrix. In the second report, a variation
within K requires exp(i s H) in K (equivalently iH in its Lie algebra); an
arbitrary Hermitian H only gives a variation in the ambient U(r). A global
infinite-volume log determinant has not been defined: its rigorous
infinite-volume replacements here are local energies and mixed finite
differences. These points do not invalidate the estimates.

The relevant update-index scope warnings are U95 (massless transfer), U303
(Wilson/induced distinction), U426 (OP-K remains open), and U428 (separate
perturbative identification). No theorem from those runs is used as a
premise here, and no acceptance or manuscript-integration claim about those
runs is made. This review opens no numbered RUN.

## 1. Precise conventions

Work on a countable locally finite undirected graph without self-edges;
conductances t_xy=t_yx are finite and nonnegative. Zero-conductance edges
may be retained as independent Haar variables with zero interaction.
Parallel edges, if desired, must instead be individually indexed in every
walk and in T; all proofs then use that edge indexing. Put

    d_x = sum_y t_xy,   A_x = eta+d_x,   P_xy = t_xy/A_x,   eta>0.

One K-valued coordinate belongs to each unoriented edge, K a compact
subgroup of U(r); reverse transport is the adjoint. Haar measure is
normalized. A rooted length-n loop is the ordered tuple
(x_0,...,x_{n-1},x_n=x_0), n>=1. It is NOT a cyclic equivalence class.
Repeated vertices and periodic loops are included. Its weight p(w) is the
product of its n transition weights. Define

    Phi_w = p(w) (r-Re tr U_w)/n.

Every loop energy is nonnegative and at most 2r p(w)/n. The loop family is
countable, so all subsequent nonnegative rearrangements are legitimate.

Finite vertex domains always retain full d_x on their diagonals. For a
field f supported in Lambda, extended by zero outside, the magnetic form is

    <f,M_Lambda(U)f>
      = eta sum_x ||f_x||^2
        + sum_{unoriented e={x,y}} t_e ||f_x-U_xy f_y||^2.

The edge sum includes boundary-crossing edges, with the outside field zero.
Those terms are independent of the outside link value. This proves
M_Lambda(U)>=eta I and fixes the boundary convention completely.

## 2. Resolvent summability and periodic-loop marking

In the scalar trivial background the finite substochastic matrix
P_Lambda has maximum row sum strictly below one. Consequently

    R_Lambda = (I-P_Lambda)^(-1) A_Lambda^(-1),
    sum_{k>=0}(P_Lambda^k)_{vu} = R_Lambda(v,u) A_u.

The series is infinite and convergent. Its terms are nonnegative. Positivity
of the quadratic form gives ||R_Lambda||<=1/eta and hence
0<=R_Lambda(v,u)<=1/eta. Under increasing domains, fixed full degrees make
every already present walk weight unchanged. Monotone convergence yields

    G(v,u):=sum_{k>=0}(P^k)_{vu}=A_u R(v,u)<=A_u/eta.       (2.1)

This argument permits sup_x d_x=infinity and needs no assertion of
stochastic completeness or nonexplosion.

Here is the marking identity including loops with a proper period. Fix an
oriented edge (u,v), and let N_uv(w) count its traversals. For every n,

    sum_{rooted w, |w|=n} p(w) N_uv(w)/n
       = P_uv (P^(n-1))_{vu}.                            (2.2)

Indeed expand N_uv as the sum of the n slot indicators. For each *fixed*
slot j, cyclic rotation by j is a bijection on the ordered tuples and
preserves p(w); it takes the event at slot j to the event at slot zero.
Thus the n slot sums are equal. The slot-zero sum consists of the step
u->v and any (n-1)-step path v->u, proving (2.2). No assertion that each
cyclic orbit has size n is made: a periodic loop can have fewer distinct
rotations and still contributes once to every applicable marked slot.

If F is a finite set of unoriented edges, then
1_{w hits F}<=sum_{(u,v) in F^or}N_uv(w). Summing (2.2) gives

    sum_{w hits F} ||Phi_w||_infinity
      <= 2r sum_{F^or} P_uv G(v,u)
       = 2r sum_{F^or} t_uv R(v,u)
      <= (4r/eta) sum_{e in F}t_e = C_F.                (2.3)

The equality uses A_u, not A_v, in (2.1). Length greater than N replaces
G(v,u) by sum_{k>=N}(P^k)_{vu}, which tends to zero. Thus both the constant
and the tail index in the original report are correct.

## 3. Specifications and an actual conditional DLR identity

Let Omega=K^E with its compact metrizable product topology. Define

    H_F(omega)=sum_{w hits F}Phi_w(omega),
    gamma_F f(omega)
      = [integral f(u_F omega_{F^c}) exp(-b H_F(u_F omega_{F^c})) du_F]
        /[integral exp(-b H_F(u_F omega_{F^c})) du_F],   b>=0.

The denominator is between exp(-b C_F) and 1. Uniform convergence by
(2.3) proves H_F continuous. Integration over compact K^F proves gamma_F f
continuous whenever f is continuous. The kernel is measurable for every
bounded Borel f, depends on omega only outside F, and preserves outside
coordinates.

For F subset B, the absolutely convergent difference H_B-H_F sums exactly
the loops hitting B and missing F and is independent of the variables in F.
Conditioning the finite-dimensional density gamma_B on B\F therefore
gives gamma_F, or gamma_B gamma_F=gamma_B.

Exhaust E by finite B_j and fix any exterior xi. Compactness supplies a
weakly convergent subsequence of nu_j=gamma_{B_j}(.|xi), say nu_j->nu.
For every fixed finite F, nu_j gamma_F=nu_j eventually. Continuity of
gamma_F f yields nu gamma_F f=nu f for every continuous f; equality of
Borel probability measures yields the same identity for every bounded
Borel f. To obtain the conditional-probability statement, let g be any
bounded F-exterior measurable function. Properness gives

    gamma_F(g f)=g gamma_F f,
    integral g f dnu = integral g gamma_F f dnu.

Since gamma_F f is exterior measurable, it is a version of
E_nu[f | sigma(U_e:e notin F)]. This closes the passage from invariant
kernel identities to the actual DLR condition. Countably many finite F
are available, and the same subsequence works for all of them.

## 4. Finite determinant measures really have these limiting kernels

Let E_j contain all edges with both endpoints in the increasing vertex
domain Lambda_j. At fixed full degrees,

    S_j(U)=log det M_Lambda_j(U)-log det M_Lambda_j(1)
          =sum_{w contained in Lambda_j}Phi_w(U).

The convergent logarithm series is justified by the finite row-sum bound;
reversing loops makes the trace sum real. The measure on E_j with density
proportional to exp(-b S_j) has conditional kernel gamma_F^j for F subset
E_j obtained by retaining only the contained loops hitting F. Set

    epsilon_j(F)=sum_{w hits F, w not contained in Lambda_j}
                   ||Phi_w||_infinity.

Every finite loop is eventually contained; domination by (2.3) gives
epsilon_j(F)->0. Uniformly in all exterior configurations,

    0<=H_F-H_F^j<=epsilon_j(F),
    TV(gamma_F^j,gamma_F)<=min(1, exp(b epsilon_j(F))-1).   (4.1)

For completeness, divide the unnormalized density ratio
exp[-b(H_F-H_F^j)] by its expectation under gamma_F^j. Its normalized
ratio lies between exp(-b epsilon_j) and exp(b epsilon_j), proving (4.1).

Extend the determinant measures by arbitrary fixed exterior links and
take any weak subsequential limit mu. For continuous f,

    |mu_j gamma_F f-mu_j f|
       <=2 ||f||_infinity TV(gamma_F^j,gamma_F)->0.

Passing to the limit proves the DLR identity from Section 3 for mu. This
also allows a varying exterior extension. It gives subsequential limits,
not uniqueness or convergence of the entire sequence. Replacing full
degrees by induced-subgraph degrees changes weights and is not covered by
this proof; equivalence of that boundary convention remains unproved here.

## 5. Intrinsic resolvent estimate and the extension at infinity

For positive edges set ell_xy=min(1,d_x^(-1/2),d_y^(-1/2)) and let d_I be
the path metric on each positive-conductance component. A vertex has
finitely many incident positive edges; their positive minimum separates
it from every other vertex, so d_I is a metric. Finite metric balls are not
required. The metric inequality gives

    sum_y t_xy d_I(x,y)^2 <= sum_y t_xy ell_xy^2 <=1.

Different components have zero off-diagonal resolvent blocks and can be
treated separately. In one component take
h(z)=alpha min(d_I(z,y),R), R>=d_I(x,y). For W=diag(exp h), the real part
of the quadratic form of WM_U W^(-1) differs from that of M_U by edge
contributions bounded in absolute value by

    t_uv [cosh(h(u)-h(v))-1](||f_u||^2+||f_v||^2).

The path-metric Lipschitz bound, d_I(u,v)<=1, and
cosh(alpha s)-1<=s^2(cosh alpha-1) for 0<=s<=1 show that the coefficient
sum at a vertex is at most cosh alpha-1. Set
alpha=arcosh(1+eta/2). The real part is then at least eta/2 times ||f||^2.
For a finite matrix this gives inverse norm <=2/eta, hence

    ||R_Lambda(U)_{xy}|| <=(2/eta) exp(-alpha d_I(x,y)).   (5.1)

One need not assume essential self-adjointness to pass this to infinity.
On finitely supported fields define the nonnegative magnetic energy form
q_U by the edge sum in Section 1. It is closable: the edge-difference map
to the weighted edge l2 space is closable, since l2 convergence to zero
implies convergence to zero at each endpoint. Let D_0 be its closure in
the norm (q_U+eta||.||^2)^(1/2). The associated operator is the Friedrichs
operator. For finitely supported g, its resolvent solution u is the unique
element of D_0 with

    q_U(u,v)+eta<u,v>=<g,v>  for all v in D_0.

The zero-extended finite-domain solution u_j is the orthogonal projection
of u in this energy inner product onto fields supported in Lambda_j.
These subspaces have dense union by the definition of D_0. Thus u_j->u
in energy norm and in l2. Uniform inverse norm <=1/eta extends convergence
to all g in l2. Entrywise block convergence transfers (5.1) to this
Friedrichs resolvent. No assertion about other extensions is necessary.

## 6. Nonlinear mixed finite differences, also in infinite volume

Let e and f have disjoint endpoints. For unitary variations generated by
Hermitian H_e,H_f of norm <=1, the finite matrices M_e,M_f have two
off-diagonal blocks each with norms <=t_e,t_f. The mixed matrix derivative
vanishes. Therefore

    partial_s partial_t log det M = -Tr(R M_e R M_f).

The trace expands into four r-dimensional traces. Each contains two
resolvent blocks between the endpoint sets. Using (5.1) proves

    |partial_s partial_t S_j|
      <=16 r t_e t_f eta^(-2) exp[-2 alpha D_I(e,f)].     (6.1)

The bound is uniform in the background and parameters. Reversing an edge
orientation does not change the block norms or the count of four terms.
If the variations are to remain in the Gibbs configuration space K^E,
their generators must satisfy exp(i s H_e),exp(i t H_f) in K. The algebraic
bound otherwise remains true in U(r).

There is also a well-defined infinite-volume statement, without an infinite
determinant. Write Delta_e^s Delta_f^t for the alternating four-term
difference. A loop missing either e or f cancels identically; hence

    Delta_e^s Delta_f^t H_{e,f}
       =sum_{w hits both e and f} Delta_e^s Delta_f^t Phi_w.

This converges uniformly, since each term is bounded by
4||Phi_w||_infinity and (2.3) applies. The finite-domain mixed differences
converge to it uniformly. Integrating (6.1) over the parameter rectangle
and then passing to the limit gives

    |Delta_e^s Delta_f^t H_{e,f}|
      <=16 r t_e t_f eta^(-2) |s t|
          exp[-2 alpha D_I(e,f)].                      (6.2)

Multiplication by b gives the corresponding Gibbs-action bound. This is
an intrinsic-distance locality estimate for the actual infinite-volume
local energy, valid at arbitrary link backgrounds. It does not assert that
the sum of (6.2) over all remote f is finite without additional geometry.

## 7. Remaining gaps and exact closure boundary

The following are closed by the analytic arguments above: local absolute
summability of the specified loop potential; continuous consistent
specifications; at least one quenched fixed-graph Gibbs measure; every
subsequential limit of the specified Dirichlet determinant measures is
DLR; background-uniform intrinsic resolvent locality; nonlinear local
mixed finite-difference locality in finite and infinite volume.

The following are not consequences and remain open in this review:

* Uniqueness, boundary-condition independence of the selected state, or
  convergence without taking subsequences. Local-kernel equivalence to
  diagonals with boundary degrees removed is closed by the subsequently
  reviewed supplement in Section 8 below.
* A covariant measurable choice of Gibbs state on random graphs and any
  associated annealed theorem.
* Uniform estimates as eta tends to zero, a massless Gibbs construction by
  this bound, or a joint graph-spacing/volume/mass limit.
* Euclidean comparison for d_I, bounds on physical-region edge sums, and
  continuum tightness or a controlled local derivative expansion.
* OP-K homogenization of the actual induced action, Wilson universality,
  reflection positivity, a physical mass gap, or inclusion of fermion,
  Higgs and coframe contributions.

Since alpha~sqrt(eta), a conditional comparison d_I(x,y)>=c|X_x-X_y|/a
would give a fixed-eta physical decay length O(a). If instead eta=a^2 m^2,
the bound has physical decay length of order 1/m and a divergent
eta^(-2) prefactor. Neither scenario follows as a source-derived scaling
law from the proofs. No continuum claim is closed by this review.

## 8. Independent cross-check of the new boundary supplement

After completing Sections 1-7, independently read
`ACTION_BOUNDARY_BRIDGE_COMPLETION.md`, especially Section 3.
**ACCEPT its fixed-mass boundary comparison.** This supersedes the
boundary-equivalence limitation of the two original reports and Section 4
above; it does not establish independence of the selected Gibbs phase.

The contradiction proof is sound. Zero-extended inverse columns have a
uniform l2 bound 1/eta. Compactness of the countable product of unitary
groups and weak l2 compactness allow one common subsequence. Every fixed
vertex eventually has its whole star in the finite domain, so all allowed
boundary groundings vanish in that row and local finiteness permits
passage to the limiting equation. If h is a nonzero homogeneous l2
solution, its positive supremum of vertex norms is attained: only finitely
many entries exceed half that supremum. The row equation at the maximum
would imply (eta+d_x)||h_x||<=d_x||h_x||, a contradiction. Thus both column
limits coincide. This proves the claimed uniform local inverse comparison,
even for unbounded nonnegative boundary grounding supported on the moving
inner boundary.

Integrating the trace derivative uses only finitely many endpoint blocks.
The Hermitian logarithm of the ratio of any two unitary matrices has norm
at most pi, giving exactly the stated 2 r pi t_e bound. Interpolation may
leave K but remains in U(r), where the uniform inverse comparison applies.
The resulting oscillation bound is all that normalization needs; no bound
on the absolute difference of the two full determinants is required.
The normalized density ratio and total-variation estimate are correct.

Consequently the free-degree and full-degree determinant kernels approach
the same specification, and their subsequential measures are Gibbs for
the same interaction. The supplement's locally summable Wilson addition
also follows directly from uniform convergence and the consistency proof
in Section 3. Neither extension changes the remaining continuum, full
unbounded-matter, or state-uniqueness limitations.
