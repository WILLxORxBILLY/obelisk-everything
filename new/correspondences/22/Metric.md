# When a split idempotent admits a local physical metric

## What the two categorical papers do and do not supply

Reutter–Zetto [Corollaries 6.30–34 and Example 6.35](https://arxiv.org/pdf/2612.51052v1#page=45) preserve appropriate adjoints and duals under **full** Cauchy completion. In particular their result supplies a route to rigidity when a model of higher vector spaces is identified with the specified completed delooping of a rigid input. Takama–Grigoletto–Ohmori [§4.1](https://arxiv.org/pdf/2612.50749v1#page=101) use precisely an adjoint when discussing replacement of a wall by the adjoint of the other. The identification of models, the condensation data and their coherent splittings are extra steps. Adjointness of a categorical arrow does not specify the adjoint operation for a positive inner product on a chosen lattice realization.

There is an elementary test of this inference. Given $p^2=p$ on V, the image inclusion i and the retraction r given by p obey $ir=p,ri=1$. The algebraic dual splits by $r^*,i^*$ in reverse order. Evaluation and coevaluation on the image are the restrictions through this pair and the two triangles reduce to $ri=1$. In a linear monoidal category the same argument, with the transpose idempotent on the dual, proves the ordinary Karoubi case. This is a finite illustration only. A dagger splitting in a **fixed** metric forces $p=p^\dagger$ since then $r=i^\dagger$. In finite Hilbert spaces this is also sufficient by orthogonal decomposition.

## 1. Exact local criterion for their entire §3.4 family

Write the site as $\bigoplus_s X_s\otimes Y_s^*$ and take
$$u:X\to Y,\qquad v:Y\to X,\qquad \operatorname{tr}(uv)=1$$
in each block, suppressing s. By [Eqs. (3.16)–(3.23)](https://arxiv.org/pdf/2612.50749v1#page=78), the bond term vanishes on unequal neighboring labels. On equal labels it acts as identity on the outside legs and as
$$P(w)=v\,\operatorname{tr}(uw),\qquad w\in\operatorname{Hom}(Y,X),$$
on the two facing legs. This is an idempotent because of the trace. In a fixed label configuration the distinct active terms act on disjoint virtual legs. This independently proves commutation, including a two-site closed chain. The simultaneous range consists of a constant label with the inserted vector v on every bond. The two free outside legs on an open chain give dimension $\sum_s\dim X_s\dim Y_s$, whereas a circle gives the number of labels. This checks the input of the argument even in the non-unital case.

**Theorem.** On an open chain with at least two sites the following are equivalent.

1. Some product of positive inner products on sites makes every individual bond self-adjoint. Site metrics may correlate the two legs, mix labels and depend on position.
2. For every simple block there are positive forms H on X and K on Y such that $u=K^{-1}v^\dagger H$.
3. In each block $uv$ is diagonalizable with nonnegative real spectrum and
$$\operatorname{rank}u=\operatorname{rank}v=\operatorname{rank}(uv)=\operatorname{rank}(vu).$$

The criterion is unchanged by blocking into disjoint intervals with at least one bond crossing between distinct blocks, allowing arbitrary metrics inside each block but requiring every original term self-adjoint. It also applies to a circle with such a cut.

**Proof.** On a crossing edge, restrict to equal labels and fix every spectator leg to a nonzero product vector. This is an invariant subspace for the bond. Restriction of a self-adjoint map to an invariant subspace is self-adjoint there. The induced metric factors over the two facing legs because they lie in separate blocks. Any positive metric on the dual leg is induced by some positive K on Y. The metric on matrices is therefore $\langle v,w\rangle=\operatorname{tr}(K^{-1}v^\dagger H w)$. A rank-one idempotent onto v is orthogonal exactly when its functional is this row divided by $\langle v,v\rangle$. Rescale H by that positive divisor. Conversely use these metrics on each leg and take orthogonal sums over labels.

In such metrics u and v are adjoints, giving condition 3 by singular value decomposition. Conversely the ranks give
$Y=\operatorname{im}u\oplus\ker v$ and $X=\operatorname{im}v\oplus\ker u$. Choose K making the first decomposition orthogonal with a K-orthonormal eigenbasis of $uv$ on the image. Its eigenvalues there are positive. Define
$\langle vy,vy'\rangle_H=\langle y,uvy'\rangle_K$
on that image of v using $y,y'\in\operatorname{im}u$. Extend orthogonally with any positive metric on $\ker u$. This gives exactly the required adjoint equality.

## 2. Sharp unavoidable distortion

Fix orthonormal reference bases and define
$$\tau=\|v\|_F\|u\|_F=\|P\|_2,\qquad r=\tau+\sqrt{\tau^2-1}.$$
The equality uses the spectral operator norm and Frobenius norms on matrices. In particular $\tau\ge1$.

**Local basis infimum.** Over arbitrary invertible basis changes independently on X and Y the infimum of $\tau$ is
$$\sigma=\sum_{\lambda\in\operatorname{spec}(uv)}|\lambda|$$
with multiplicity. For the lower bound triangularize the product unitarily, align its diagonal phases and apply Frobenius Cauchy–Schwarz to the trace of the two factors with this inserted unitary. For the upper bound decompose the graded operator $D(x,y)=(vy,ux)$ into its invertible and nilpotent parts by a large even power. Both parts respect X and Y. On the invertible part v identifies the two spaces. Choose bases making v identity, then triangularize uv and use diagonal rescaling on both spaces to make all strict upper entries tend to zero. Rescale the X rows of v by $\sqrt{|\lambda|}$ and the corresponding columns of u inversely. Both squared norms tend to the displayed sum. On the nilpotent part use homogeneous bases adapted to the graded flag $\ker D^j$. Scale the j-th layer by a factor $t^j$ in the similarity transformation with $t\to\infty$. All nonzero entries decrease since D strictly lowers the filtration. This proves the infimum. Attaining one is exactly the preceding criterion. A nontrivial positive Jordan block illustrates the difference between infimum one and an attained positive metric.

**Whole chain.** Now keep the original basis fixed and allow a completely global positive metric G. If m is the number of bonds, the exact minimum spectral condition number among metrics making all original terms self-adjoint is
$$\boxed{\min\kappa_2(G)=\big(\max_s r_s\big)^{2m}.}$$
Indeed $R=2P-I$ is an involution. In an orthonormal basis adapted to the range P has the nontrivial row $(1,\sqrt{\tau^2-1})$ and zeros underneath, so $\|R\|_2=r$ with reciprocal extreme singular values. This also holds in the orthogonal and one-dimensional cases. In any common metric each reflection and their product are isometries, so the reference norm of the product is at most $\sqrt{\kappa_2(G)}$. The constant maximizing label gives a tensor product of m copies of R with norm $r_{\max}^m$. Conversely $I+R^\dagger R$ makes that R isometric and has condition number $(1+r^2)/(1+r^{-2})=r^2$. In each label configuration take its tensor product on active bonds, identity on spare legs. Normalize each configuration's least metric eigenvalue to one, then take their orthogonal direct sum. Inactive bond reflections are minus identity. This proves attainability. The optimal similarity condition number is the square root of the metric cost.

## 3. Counterexample with the same abstract phase

Take one label, $X=Y=\mathbb C^2$, $v=I$, $u=\mathrm{diag}(2,-1)$. Trace one and both maps invertible give even a unit and counit under Proposition 3.4. Yet a negative eigenvalue rules out *every* positive site-product metric. Local distortion is bounded below by 3 even after rebalancing, and in the displayed bases the exact unrestricted metric price is $(\sqrt{10}+3)^{2m}$. Replacing u by $I/2$ makes all terms orthogonal with identical ground-space dimensions and the same abstract input category. Taking instead $u=v=\mathrm{diag}(1,0)$ shows that an orthogonal model need not be unital. With $v=I$ and u that same rank-one matrix, the rank obstruction applies even though the product spectrum is nonnegative. All four tests retain the algebraic retraction. [Exact controls](metric.py) include the near-Jordan limit and two-bond tensor calculation.

This is a new test on these specific bond data, not an error in the paper, which explicitly brackets Hermiticity on its printed p.8. The bound concerns individual terms, exact positive similarity and a fixed tensor factorization. It does not preclude replacing the Hamiltonian by the orthogonal projectors onto the same bond ranges, changing the tensor factorization, or realizing the same phase by another model. No assertion about all 2+1D plaquettes follows.
