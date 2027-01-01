# 127 · Sharp unbiased compression in all directions simultaneously

[Relative pivots, 113](../../partners/relative/README.md) · [Deterministic bound, 117](../../partners/reduce/README.md) · [Inverse use, 131](../cone/README.md) · [Exact tests](check.py)

Report 117 preserves a list of constraints and bounds one prescribed quadratic loss. Here **one random sparse probability** preserves the mean of every observable, keeps the selected constraints exact in every realization, and obeys the sharp covariance bound simultaneously on all observables. This allows infinitely many linear inequalities on averages to be carried at no support cost. Every price within a sparse packet uses independent draws. Randomization is an existence proof on the space of packets.

## The theorem

Let p have n positive probabilities. Fix real linear tests A, including the mass row, of rank at most d. Let $d\le N<n$. There is a finite distribution of probabilities q on at most N original sites such that
$$
 Aq=Ap,\quad E q=p,\quad
 E[(q-p)(q-p)^\top]\preceq \eta\, D_p,\qquad
 \eta=\frac{n-N}{(N-d+1)(n-d)}.
$$
Here $W=\operatorname{diag}\sqrt p$, $D_p=W\Pi_{\ker(AW)}W$. Equivalently every scalar f satisfies
$$
 \operatorname{Var}(f^\top q)\le\eta\min_b E_p(f-b^\top A)^2.
$$
The covariance order is the ordinary order by positive semidefinite difference. Everything holds on arbitrary finite lists, without a kernel or any angular or spectral hypothesis. Set $\eta=0$ if $n\le N$. The constant is sharp for each triple of integers in the theorem.

## 1. One deletion with a free linear term

Write $l=n-\operatorname{rank} A\ge1$ and take U with l orthonormal columns spanning $\ker(AW)$. The changes have the form $q=p+WU x$. The feasible polytope in $\mathbb R^l$ is
$$
 1+a_i^\top x\ge0,\qquad a_i^\top=U_{i:}/\sqrt{p_i}.
$$
It is compact by the mass equation and the injection. Zero is interior. We have $\sum p_i a_i=0,\ \sum p_i a_i a_i^\top=I$.

For every positive definite C and every vector g,
$$
 \min_{x\in\partial} x^\top Cx+g^\top x\ \le\ \frac1{\operatorname{tr} C^{-1}}
 \ \le\ \frac{\operatorname{tr} C}{l^2} . \tag{1}
$$
For proof let the minimum be b. If $b\le0$ we are done. Otherwise the open sublevel ellipsoid centered at $h=-C^{-1}g/2$ of squared C radius $b+h^\top Ch$ contains zero. By convexity and the boundary minimum it is in the polytope. Taking the infimum of each defining linear functional over this ellipsoid gives
$$
 (1+a_i^\top h)^2\ge(b+h^\top Ch)a_i^\top C^{-1}a_i.
$$
Average to get $1+\|h\|^2\ge (b+h^\top Ch)\operatorname{tr}C^{-1}$. The h terms cancel in the required direction by the least eigenvalue bound. Apply Cauchy to the eigenvalues for the second inequality. For a singular PSD C add $\varepsilon I$ and let it decrease to zero. In that case the boundary minimum is at most zero. The free linear term is essential for unbiasedness.

The compact convex hull of $(x,xx^\top)$ on the boundary must meet $\{(0,M):M\preceq I/l^2\}$. Otherwise strict separation gives a linear functional $(g,C)$ having strictly larger boundary minimum than its supremum on the second set. Finiteness of that supremum forces $C\succeq0$, contradicting (1). The intersection gives a finite mixture of boundary points with zero mean and second moment bounded by $I/l^2$. Each deletes at least one site. This argument also shows that for a **specified** quadratic one can keep the mean exact at the smaller harmonic bound in (1), by separating just the scalar cost. That last improvement need not hold simultaneously for all C.

## 2. Iteration and sharpness

After a deletion to random r, for each f and the old least-squares coefficient b,
$$
 E f^\top D_r f\le E\operatorname{Var}_r(f-b^\top A)
 =f^\top D_p f-\operatorname{Var}(f^\top r).
$$
Here exact tests fix the mean of the fitted term. Zero coordinates are removed when defining $D_r$. Thus if the remaining conditional bound is u, total variance is bounded by
$[u+(1-u)/(n-d)^2] f^\top D_p f$. Skipped sizes improve this estimate. The product of the retained fractions $1-1/(k-d)^2$ for $N<k\le n$ telescopes to $1-\eta$. This proves the claim with finitely many branches. For a compact underlying space and continuous tests one can take limits of finite laws with $1/(N-d+1)$ in place of $\eta$. The space of probabilities with at most N atoms is compact. Weak convergence on it preserves all continuous linear and quadratic readings. For the regression infimum first use each fixed b and then minimize.

To see sharpness, freeze $d-1$ singleton masses by independent tests and put the remaining positive mass uniformly on $m=n-d+1$ sites. After rescaling to a probability on that block, q has at most $k=N-d+1$ sites. Its expected squared Euclidean deviation from the uniform vector is at least $1/k-1/m$ by Cauchy. The allowed covariance on that block has trace $\eta(1-1/m)$. Hence the stated coefficient is necessary. A uniformly chosen k-subset with equal weights attains the matrix bound. The [two readers](replay.py) check the coefficient both by telescoping and by direct inclusion counts, including all subsets of the small controls.

## 3. The operational difference for lower bounds

For any Hilbert feature F, let $\operatorname{Var}_q F$ denote total variance and $F(q)=\sum q_i F_i$. For any fixed test predictor $B A$, the same distribution of q gives
$$
 E\left[\|F(q)\|^2-\frac{\eta}{1-\eta}\operatorname{Var}_q(F-B A)\right]\le \|F(p)\|^2
 \le E\|F(q)\|^2,\qquad \eta<1. \tag{2}
$$
Apply total variance and the covariance bound to each coordinate. This is a bound on **uncompressed** squared features by expectations of directly measurable packet scores. Regression may be chosen after the distribution of packets is fixed, but must be common across its realizations. The minus variance term cannot simply be dropped. The same proof works if each F mean has a fixed offset and the variance refers only to its variable part.

At $N=25,d=16$ this gives a universal factor $1/9$ for the variance in (2), or $1/10$ for the original mean-square loss. The statements concern one common distribution of packets, not a separate best packet per observable. A nonnegative weighted sum of necessary inequalities gives an ordinary deterministic test on a **single** sparse packet. Requiring all the individual inequalities on a single packet would be unjustified. [Formal scalar steps](Ellipse.lean) · [Axioms](lean.log) · [Data](bounds.csv).
