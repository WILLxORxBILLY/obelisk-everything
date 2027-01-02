# Exact intermediate memory for a delayed equality test

## Experiment and value

Use the [Checkpoint 24 promise](../24/Delayed.md). On a fixed grade there are $h$ labels. Every purified output before compression has unit columns summing to zero, and the regular simplex is attainable. The apparatus may retain unlimited classical information and a quantum register of dimension $d$. Include all systems still coherently accessible in this dimension. Then the user names any label and asks whether it was the true one. Minimize maximum error over all labels and questions. The request cannot inspect private coins.

**Theorem.** For $h\ge3$ and $1\le d<h$, put
$$
 k=\sqrt{1-d/h},\qquad l=(1-k)/d,\qquad u=1-l.
$$
Set
$$
 t=d+\frac{l}{2u}+\sqrt{d+\frac{dl}u+\frac{l^2}{4u^2}},
 \qquad b=lt/u,\quad a=1-b .
$$
Then the exact minimax error is
$$
 \boxed{\displaystyle e_d=\frac{b}{d[a+(h-1)b]+b}
       =\frac1{1+d(h-2)+d/b}.}
$$
At $d=h-1$ and above use $1/(1+(h-1)^2)$. At $d=1$ the result is $1/[2(h-1)]$. For $h=2$ the simplex defines one ray, so error is $1/2$ in every dimension.

This applies in particular at $h=256$ to twelve stable real-bank calls with certain grade. [Checkpoint 23](../23/Collision.md) supplies the missing representation and the nonzero character preparation. [Checkpoint 24](../24/Delayed.md#the-collision-obstruction-gives-a-universal-experiment) turns them into the two promises above. The exact intermediate law uses neither a prior on occurrences nor an additional source oracle. In particular $d$ prices the storage after acquisition. It does not count the registers needed during the calls.

## Reduction to a single matrix inequality

Refine the classical outcomes by the Kraus index of the instrument. In each branch write $X$ for the $d$ by $h$ matrix of unnormalized output vectors, with $X\mathbf1=0$. For test $i$ write its acceptance effect as $E_i$. Set
$$
 N=\|X\|_F^2,\qquad A=\sum_i x_i^*E_i x_i,\qquad
 T=\sum_{i,j} x_j^*E_i x_j .
$$
After summation over branches, $N=h$. Uniform averages of false negatives and false positives are respectively $(N-A)/N$ and $(T-A)/[(h-1)N]$ for the aggregated quantities. These give lower bounds on worst-case error. Continuous reports work by integrating against the trace measure of the instrument's Choi matrix on the finite input span.

We prove the sharp supporting inequality
$$
 A\le L(aN+bT),\qquad L=\frac d{d+b}.
$$
It implies $a(N-A)+b(T-A)\ge b A/d$. Substitution of the two error upper bounds gives the theorem's lower bound. For $d=h-1$ use the direct zero-sum Cauchy inequality $A\le(h-1)(T-A)$ instead.

Hereafter assume $d\le h-2$. The positive parameter $t$ is the larger root of $t^2-(2d+l/u)t+d(d-1)=0$. Substitution gives
$$
 L=u^2+(d-1)l^2/b,\qquad 1/h=2l-dl^2.
$$
Indeed the equality for $L$ reduces to that quadratic. Equivalently $b$ is the larger root of $(d+b)(bu^2+(d-1)l^2)-db=0$. To locate the root, at $t_0=u/l$ the monic quadratic has value $(k/l-1)^2-1-d$. Since $k/l=\sqrt{h(h-d)}+h-d$ and $h-d\ge2$, this is positive and $t_0$ lies to the right of the vertex. Thus $0<b<1$. For $d=h-1$ the same calculation gives $b=1$.

## The spectral bound

To maximize $A-LbT$ at fixed $X$, choose the positive subspace of $x_i x_i^*-LbXX^*$ for each test. Its dimension is at most one. Keep only the $s$ active rank-one tests, permuting them to the front. If none, the inequality is trivial. Write their unit columns as $U$, $W=U^*U$, $C=aI+bW$. For the linear map $X\mapsto(u_i^*x_i)_{i\le s}$ in squared norm $aN+bT$, its squared operator norm on zero-sum inputs is
$$
 \lambda_{\max}\big(\mathrm{diag}(K_{ii})-K/h\big),
 \quad K=U^*(aI+bUU^*)^{-1}U=(I-aC^{-1})/b .
$$
Indeed whiten the rows by $(aI+bUU^*)^{1/2}$ and project columns by $P=I-\mathbf1\mathbf1^*/h$. The Gram matrix of the coordinate functionals then has entries $K_{ij}P_{ij}$. This step permits complex tests and a different readout on every branch.

Take an arbitrary unit vector $y$ on the active tests. In an eigenbasis $v_j$ of $C$, ordered by increasing eigenvalue $\lambda_j$, set
$$
 w_j=\sum_i |y_i|^2 |v_j(i)|^2,\qquad p_j=|v_j^*y|^2.
$$
Each is a probability vector and $\sum w_j\lambda_j=1$ by the unit diagonal. The Rayleigh quotient is
$$
 \frac{1-1/h-aG/h}{b},\qquad
 G=\sum_j\frac{h w_j-p_j}{\lambda_j}.
$$
We will prove $G\ge h u^2$. This suffices since $1-1/h-u^2=(d-1)l^2$.

## The dimension enters through ordered projections

For any orthogonal projection $Q$ of codimension $m$ in the active space,
$$
 Q\ \preceq\ (m+1)\,\mathrm{diag}(Q_{ii}).
$$
In fact the nonzero $Qe_i$ normalized to unit length have frame operator $Q$ plus a positive operator of trace at most $m$. Its norm is at most $1+m$. Conjugate the corresponding Gram bound by the diagonal of lengths. This proves the assertion even with zero columns.

Apply this to the entire lowest eigenspace at $\lambda=a$, which is the kernel of $W$, and to each succeeding spectral prefix. Put $x=\sum_{\lambda_j=a}w_j$. The first prefix gets at most $(d+1)x$ of the $p$ mass. Every larger prefix gets at most $d$ times its $w$ mass, since its codimension has decreased by at least one. The same latter bound holds for every nonempty prefix if the kernel is empty. Equal eigenvalues may be grouped. Zero-weight terms also have zero $p$.

Allocate $p$ as far left as these cumulative bounds permit, relaxing the bounds if needed. This can only decrease $G$ by summation by parts, as $1/\lambda_j$ is nonincreasing. View the ordered spectrum as intervals of lengths $w_j$, splitting an interval if needed.

* When $x\ge1/(d+1)$ put all $p$ in the first $1/(d+1)$ of the weight at density $d+1$. The rest receives zero. This dominates the true cumulative mass at every distinct eigenvalue.
* Otherwise use density $d+1$ on the first $x$, density $(1-(d+1)x)/(1/d-x)$ until $1/d$, and zero thereafter. On the middle interval the cumulative mass exceeds or equals $d$ times the interval endpoint. After $1/d$ it is one.

Write $z=\min(x,1/(d+1))$. On the first $z$ the eigenvalue is $a$. On the remainder, Cauchy–Schwarz with weighted mean $1-az$ gives
$$
 G\ge \frac{(h-d-1)z}{a}
 +\frac{\left[(d-1)\sqrt h/d+
 \sqrt{(1/d-z)((h-d)/d-(h-d-1)z)}\right]^2}{1-az}.
$$
All densities are at most $h$. This argument works also for $d=1$ with a zero-length last interval.

## Why exactly two constructions suffice

Multiply the last bound by $1-az$. The two pure quadratic terms cancel. What remains is affine plus a nonnegative multiple of the geometric mean of two nonnegative affine functions. This is concave in $z$. It is therefore enough to check the inequality against $hu^2(1-az)$ at the endpoints.

At zero the lower bound is $((d-1)\sqrt h+\sqrt{h-d})^2/d^2=h u^2$. At $z=1/(d+1)$ it is
$$
 \frac{h-d-1}{a(d+1)}+\frac{h d^2}{(d+1)(d+1-a)}.
$$
The corresponding Rayleigh quotient is $d/(d+b)$ by substitution, so both endpoints give equality. This proves the inequality for any rank at most $d$. In particular, allowing more than $d+1$ different tests on a branch cannot evade it.

**Endpoint I.** Put a regular simplex of $d+1$ active columns in $d$ dimensions, and zeros elsewhere. Test by the corresponding ray on the active indices and always reject the others. This gives $A=N$ and $T/N=1+1/d$.

**Endpoint II.** Use $d$ tests with Gram matrix $W$ having eigenvalue $w_0=1-(d-1)/t$ on the constant line and $w_1=1+1/t$ on the orthogonal complement. These numbers are positive and give unit diagonal. Take $U=W^{1/2}$. Put $J=[I_d\ \ 0]$, and use
$$
 X=(aI+bUU^*)^{-1} U J P/\sqrt d .
$$
Only the first $d$ tests accept, via the columns of $U$. The eigenvalues of $aI+bW$ are $k/u$ and $1/u$. The compression $JPJ^*$ has eigenvalues $k^2$ and one in the same decomposition. Thus
$$
 N=u^2,\quad T=u^2+(d-1)l^2/b^2,\quad A=L^2.
$$
For the last identity the diagonal responses are constant. Their vector is the Gram action from the spectral bound on $\mathbf1/\sqrt d$, with eigenvalue $L$. Both constructions saturate the same supporting inequality.

## A real instrument and an exact minimax guarantee

For either construction permute columns and questions identically and scale the resulting matrices by $\sqrt{h/(N\,h!)}$. Their Gram sum is precisely $hP/(h-1)$ by permutation symmetry, trace and zero sum. Stacking the matrices therefore gives an isometry from the simplex span. Measure the branch label, keep its $d$-dimensional output and answer later. A doubly transitive permutation family suffices because every averaged quantity uses at most an ordered pair of indices. On 256 labels use $i\mapsto ci+v$ in the field of order 256 with $c\ne0$, giving 65,280 branches per construction. A 17-bit record suffices for both families together, besides the grade. This counts outcomes, without assuming cheap synthesis of an arbitrary isometry.

The first construction has false negative zero and false positive $1/[d(h-1)]$. The second has false negative $n=1-L^2/u^2$ and false positive $f=(T-L^2)/[(h-1)u^2]$. Here $n\ge f$. Equivalently,
$$
 (h-2)(u^2-L^2)\ge(d-1)u^2/t^2.
$$
Use $u-L=ul(1-(d-1)/t)$, $t\ge d+\sqrt d$ and $(h-2)l\ge1/4$ for $h\ge4$. After multiplying by $t^2/u^2$, the left side is at least $(d+\sqrt d)(1+\sqrt d)/4\ge d$. For $d=1$ the inequality is immediate. Mix in the second construction with probability $[1+d(h-1)(n-f)]^{-1}$. The two errors coincide. Equality in the supporting inequality proves the exact announced value. At $d=h-1$, use [the full simplex test](../24/Delayed.md#all-membership-tests) directly.

## Scope and literature

The operational setting builds on [Ballester, Wehner and Winter](https://arxiv.org/abs/quant-ph/0608014) on post-measurement information and [Bluhm, Rauber and Wolf](https://arxiv.org/abs/1708.04898) on compression relative to measurements. The latter studies preservation of measurement statistics. Here the tests can themselves be optimized and the input is a promised simplex. These are methodological references from a targeted search. No priority claim is made. This theorem concerns singleton questions, with a classical branch record. Arbitrary subsets, a charge for classical bits, interrogation by a party who sees the branch, or recovery of the entire state change the experiment.

[Price.lean](Price.lean) checks integer signs for disjoint rational intervals at all 255 dimensions. With $q=u/l=h-1+\sqrt{h(h-d)}$, the polynomial is $q^2 b^2-(2dq+1)b+d(d-1)$ and $b=de/(1-(254d+1)e)$ at $h=256$. The signs bracket the larger root since the leading coefficient is positive. [memory.py](memory.py) checks identities and probes complex competitors. The real spectral argument is a written proof.
