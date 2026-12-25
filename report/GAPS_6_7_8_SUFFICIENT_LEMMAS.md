# Three sufficient estimates for the remaining physical bridges

These elementary results are proved below. Their hypotheses have not been
established for the full torus-node source. They are proof targets, not a
closure of the electroweak gap, physical reflection positivity, or matter
selection. They do not introduce a new action or source law.

## 6. Stability of a Poincare gap under bounded reweighting

Let nu be a probability law satisfying
Var_nu(f) <= lambda^(-1) integral Gamma(f) dnu,
where lambda > 0 and Gamma is the same nonnegative gradient form used below.
Let dmu = w dnu with 0 < m <= w <= M < infinity. Then

    Var_mu(f) <= M/(m lambda) integral Gamma(f) dmu.

Proof. Variance is inf_c integral (f-c)^2 dmu. Choose c = E_nu f.
The upper density bound gives Var_mu(f) <= M Var_nu(f). Apply the
nu Poincare inequality and then dnu <= m^(-1) dmu. This proves the
claim, first on the common form domain and then on its closure whenever
that domain is a core for both forms.

For a normalized tilt w = exp(-V)/E_nu exp(-V), one has
M/m <= exp(sup V - inf V). After finitely many reweightings using the
same state space and gradient form, the lower gap bound is

    lambda_final >= lambda_initial exp(-sum_j osc(V_j)).

Consequently a cutoff-uniform initial gap and a cutoff-uniform bound on
the sum of oscillations suffice for a uniform Poincare gap. An extensive
interaction generally has volume-growing oscillation, so this elementary
estimate does not establish the physical electroweak claim. A genuine
RG push-forward also changes the state space and gradient form; a
separate form comparison is needed at each such step. A Poincare gap for
a sampling generator is not, without a transfer-operator identification,
a particle mass gap or an exponential spatial clustering theorem.

## 7. Reflection positivity of an averaged law

Fix a common measurable configuration space X, one involution theta,
and one positive-time observable algebra A_plus. Let omega index
probability laws mu_omega measurably, with index probability P.
Assume for P-almost every omega and every F in A_plus that

    Q_omega(F) = integral conjugate(F(theta x)) F(x) dmu_omega(x) >= 0,

and assume absolute integrability of this integrand for the joint law.
Then mu = integral mu_omega dP(omega) is reflection positive on A_plus.

Proof. Fubini gives Q_mu(F) = integral Q_omega(F) dP >= 0.
Applying this to every finite linear combination of observables proves
positive semidefiniteness of the entire reflected matrix, not merely
nonnegativity of its diagonal for a selected collection of tests.

For a sequence of such averaged laws, if every reflected product
expectation converges on the specified test algebra, its limiting
quadratic form remains nonnegative. Weak convergence alone suffices
for bounded continuous reflected products; unbounded products require
additional uniform integrability or another moment convergence theorem.

The common reflection and common positive-time algebra are essential
premises. Positivity under an identity reflection, under a different
reflection for each sample, or only for reflection-invariant observables
does not establish this hypothesis. For Poisson geometries one must
identify the joint geometry-field reflection and prove the required
conditional quadratic forms or an alternative joint factorization.
This lemma alone supplies none of the other OS reconstruction axioms.

## 8. Quantitative obstruction to a small repair of rank-one Yukawas

Let Y_0 be a complex 3 by 3 matrix of rank at most one and Y = Y_0 + E.
Order singular values s_1 >= s_2 >= s_3. Then

    s_2(Y) <= norm(E),    s_3(Y) <= norm(E),

where norm is the operator norm.

Proof. The kernel of Y_0 has dimension at least two. On that subspace,
norm(Yx) = norm(Ex) <= norm(E) norm(x). The min-max characterization
of the second singular value, using this two-dimensional subspace,
gives s_2(Y) <= norm(E). The ordering gives the bound for s_3.

If physical masses at a specified common matching scale are
m_i = v s_i(Y)/sqrt(2), obtaining a nonzero second mass requires

    norm(E) >= sqrt(2) m_2 / v.

This is a necessary condition, not a sufficient construction. It applies
only when Y is the canonically normalized effective Yukawa matrix and
all threshold corrections have been included in E. It makes an assumed
small correction quantitatively testable. It does not determine the
source representation, the generation count, or the correction itself.

## Remaining work

6: identify the physical transfer form, and prove scale/volume-uniform
interaction and form-comparison bounds for that form.

7: verify the common joint reflection and positive-time algebra for the
actual geometry-field law, then establish reflected-product convergence.

8: compute or bound the canonically normalized source-generated correction
E and compare it with the necessary singular-value bound above.

No new numerical run, Lean elaboration, or independent kernel check is
claimed by this note. The three proofs are analytic statements with
explicit hypotheses.
