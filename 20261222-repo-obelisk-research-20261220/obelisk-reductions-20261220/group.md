# Ordered products without commutativity

## All finite groups

The preceding formula survives removal of commutativity. Take any finite group $G$ and replace zero sum by the ordered constraint $x_1\cdots x_n=1_G$. The mixture is uniform noise with weight $1-t$ and the uniform constrained law with weight $t$. For $0\le t\le1$ the value, the threshold and the counts of optimizing components depend only on $q=|G|$ and $n$. Logs in this chapter are natural.

**Reduction.** Let $L_x$ be the $q$ by $q$ left-regular permutation matrix and $P$ the averaging projection onto constants. Put

$$
A_p=\sum_x p(x)L_x=P\oplus B_p,
\qquad M_n(p)=\frac{\operatorname{Tr}|B_p|^n}{q-1}.
$$

Here the direct sum denotes the trivial block and its orthogonal complement, with $P$ acting as identity on constants. Each $B_p$ is a contraction. Crucially $\operatorname{Tr}L_x=q\,\mathbf1_{x=1_G}$ and the $L_x$ are Hilbert-Schmidt orthogonal. For a product component,

$$
q\Pr[X_1\cdots X_n=1_G]-1
=\operatorname{Tr}(B_{p_1}\cdots B_{p_n}).
$$

Schatten Hölder followed by arithmetic-geometric mean bounds the right side by $(q-1)\sum_i M_n(p_i)/n$. Averaging recovers the same scalar constraint as in the abelian argument. No cyclic reordering of commands is needed.

## The three checks for the scalar lemma

**Second moments.** $\operatorname{Tr}|A_p|^2=q\sum p(x)^2$ by orthogonality. This covers $n=2$, and groups with two or three elements were already covered. $M_n=1$ forces $M_2=1$ and hence a point mass. A distribution concentrated at a point plus uniform noise with radius $r$ has all nontrivial singular values equal to $r$.

**Interpolation.** Fix left and right singular bases $u_j,v_j$ of $A_p$. For scalar input $z$ use the linear map $z\mapsto(\langle u_j,A_zv_j\rangle)_j$. Its counting-to-uniform norms from $\ell^1$ to $\ell^\infty$ and from $\ell^2$ to $\ell^2$ are at most one. For the latter, bound squared diagonal mass by the full matrix squared norm. Scalar interpolation with these fixed bases gives exactly the required inequality for $(1+(q-1)M_n)/q$ on setting $z=p$. Thus the localization proof above applies word for word to these singular moments.

**Taylor bound.** Translate a heaviest atom to the identity by left multiplication, which preserves singular values. For the equal-tail competitor $B_{p^*}=rI$. Write $E=B_p-rI$. Then $\operatorname{Tr} E=0$ and $\|E\|_F^2=q\|p-p^*\|_2^2$. For every contraction $X$,

$$
\operatorname{Tr}|X|^n\le m r^n+
 n r^{n-1}\Re\operatorname{Tr}(X-rI)
 +\tfrac{n(n-1)}2\|X-rI\|_F^2.
$$

To see this, dilate $X$ to the Hermitian off-diagonal block matrix with blocks $X,X^\dagger$ and likewise for $rI$. For Hermitians $A,B$ so obtained apply scalar Taylor to $|s|^n$ at each eigenvalue of $A$ evaluated at each eigenvalue of $B$, weighted by squared eigenvector overlaps. Summation gives the trace inequality because the weighted sum of squared differences is $\|A-B\|_F^2$. Divide by two. This proof also handles repeated and zero singular values. The equal-tail exclusion now follows from the same strict bound (6).

## Equality and a broader consequence

For a center tuple $s$, each conditional coordinate equals $s_i$ with probability $r$ and otherwise is an independent uniform redraw. If even one redraw occurs, averaging over the uniform constrained centers makes the whole output uniform, since any proper projection of the constrained law is uniform. Otherwise the ordered product remains the identity. This proves attainment.

At equality each marginal minimizes the same scalar objective as in the abelian case. The trace condition for active centers reduces to $\operatorname{Tr}B_{\delta_{s_1\cdots s_n}}=q-1$, forcing ordered product identity. The one-coordinate noise kernel is $rI+(1-r)P$, invertible for $r>0$. Its tensor power uniquely determines the active center distribution. It is uniform on the constrained set, which need not be a subgroup of $G^n$. The counts of distinct conditional laws are unchanged.

**A bound beyond the symmetric source.** For an arbitrary joint law $Q$ define

$$
u=\max\left(0,\frac{q\Pr_Q[X_1\cdots X_n=1_G]-1}{q-1}\right).
$$

The same proof gives $C_W(Q)\ge n\phi(u)-D(Q\|U^{\otimes n})$. One may optimize the event over independent bijections of the input symbols. More strongly, among all laws with the same nonnegative product excess $u$, the least possible **sum of marginal entropy deficits averaged over product components** is exactly $n\phi(u)$. This last statement optimizes $C_W(Q)+D(Q\|U^{\otimes n})$. Dropping the divergence term would be false, as point masses show.

## Returning to noisy parity

For $q=2$ the constraint in the original paper is ordinary parity. Flipping one bit handles negative binary correlation. For $q>2$ the negative side remains a different optimization. The method does not claim a value there.

| Alphabet | Terminals | Transition $t$ |
|---|---:|---:|
| 2 | 2 | No chord |
| 2 | 3 | 0.852131 |
| 3 | 2 | 0.250000 |
| 3 | 3 | 0.911812 |
| 4 | 3 | 0.940465 |
| 8 | 3 | 0.978559 |

The group extension predicts identical values for $\mathbb Z/6$ and the noncommutative permutation group on three symbols at every common $n,t$ in scope. This is a direct way to challenge the claim experimentally. A check of feasible mixtures only verifies the upper bound. The substantive issue is ruling out cheaper asymmetric components.
