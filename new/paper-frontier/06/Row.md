# N4 · A smaller universal row factor

**Written answer to [Nguyen §11, question 5](https://arxiv.org/pdf/2612.40351v1#page=19).** The factor $R$ is pointwise best exactly on uniform supports and supports of size at most two, among nonzero vectors. In fact one function improves it everywhere else without increasing it anywhere. The price of this generality in the proof below is a small explicit correction. All logarithms are natural.

For a probability vector $p$ put
$$b(p)=\max_{j,k,l\ {\rm distinct}}\ x^2y^2 z(1-x)|x-y|,\qquad
(x,y,z)=(p_j,p_k,p_l).$$
An empty maximum is zero. Define, with the same support convention as [Nguyen (1.4)](https://arxiv.org/pdf/2612.40351v1#page=2),
$$\log N(a)=\max_p\{\Lambda(p)+p\cdot\log a-b(p)^2/5184\},\qquad N(0)=0.$$
Then $\mathrm{per}\,A\le\prod_i N(a_i)$ in every dimension. This factor is symmetric, invariant under appending zeros and homogeneous. No norm property is required.

## Two views of the same event

Take **any** permutation law with marginals $p_{ik}$. Independently order the rows uniformly. At row $i$ let $U$ be the unused columns, $M=p_i(U)$, $u$ the conditional distribution of its assignment given the order and earlier assignments, and $v_k=p_{ik}1_{k\in U}/M$. Almost surely $M>0$. Write
$$h_{ik}=E(\sqrt{u_k}-\sqrt{v_k})^2,\qquad H_j=\sum_r h_{rj}.$$
Then $\sum h_{ik}\le\sum_i E_i=\sum_i\Lambda(p_i)-H(\sigma)$ by KL domination of squared Hellinger distance (use $-\log t\ge 1-t$ on the square-root ratio) and [Prop. 2.1](https://arxiv.org/pdf/2612.40351v1#page=6).

For $r\ne i$, $j\ne k$ set $q=\Pr(\sigma(i)=k,\sigma(r)=j)$. Test the prediction at $i$ against the observable event $B$ that $r$ is earlier and has taken $j$. The following identity removes the random denominator.
$$6 E[1_B M(u_k-v_k)]=(1-p_{ij})q-p_{ik}p_{rj}=:e_i(r;k,j).$$
Indeed, conditional on the joint assignment, $k$ contributes $p_{ik}/2$ to the expected weighted indicator, $j$ contributes zero, and each other column contributes its marginal divided by six (its owner comes after $i$ with $r$ first). Thus $E[1_B M u_k]=q[(1-p_{ij})/6+p_{ik}/3]$. When only $r$ taking $j$ is specified, the owner of $k$ can be $i$ or another row. Hence $E[1_B M v_k]=p_{ik}(p_{rj}/6+q/3)$. Subtract.

For fixed $i,k,j$,
$$\sum_{r\ne i}|e_i(r;k,j)|\le12\sqrt{h_{ik}},\qquad
\sum_{r\ne i}|e_r(i;j,k)|\le12\sqrt{H_j}.$$
For the first bound the events are disjoint over $r$. Factor $u_k-v_k$ into difference and sum of square roots. Cauchy–Schwarz bounds the second squared factor after weighting by $1_B M^2$ and summing by four, since $M^2u_k\le u_k$ and $M^2v_k\le p_{ik}$. In the reverse test, even though the predicting row changes, the corresponding sums are bounded by $\sum_r E u^{(r)}_j=\sum_r p_{rj}=1$ and $\sum_r p_{rj}=1$. This is why no dimension factor is lost.

## A third column obstructs equality

Multiply the first error by $1-p_{rk}$ and the reverse error by $1-p_{ij}$, then subtract. The $q$ terms cancel. In particular
$$p_{ik} S_{jk}\le12(\sqrt{h_{ik}}+\sqrt{H_j}),\quad
S_{jk}=\sum_{r\ne i}p_{rj}|p_{rk}-p_{ij}|.$$
Choose the maximizing triple in row $i$, with $x,y,z$ as above. For each $r$,
$$x|x-y|\le x|x-p_{rl}|+p_{rk}|p_{rl}-y|+|x-p_{rk}|.$$
Multiply by $p_{rj}$ and sum over $r\ne i$. This gives $x(1-x)|x-y|\le S_{jl}+S_{kl}+S_{jk}$. Multiply by $yz$, then $xy$, and apply the preceding bound. The result is
$$b(p_i)\le12xy\left(2\sqrt{h_{il}}+\sqrt{h_{ik}}+2\sqrt{H_j}+\sqrt{H_k}\right).$$
Squaring costs a factor six for the six terms. On summing over $i$, each of the six squared terms with weight $x^2 y^2$ contributes at most $\sum h$. In particular for $H_j$ use $x^2y^2\le p_{ij}$ and the unit column sums, even though the maximizing triple varies by row. Thus
$$\sum_i b(p_i)^2\le5184\left(\sum_i\Lambda(p_i)-H(\sigma)\right).$$
Apply this to the Gibbs law, add the expected log weights, and maximize separately. This proves the product inequality. The zero permanent case is immediate.

## Strictness and witnesses

The unique optimizer for $R$ has full support on the positive entries. Indeed in [the permutation definition (1.3)](https://arxiv.org/pdf/2612.40351v1#page=2), move mass $t$ from a positive coordinate to an absent one with positive input weight. Existing positive summands vary by $O(t)$ because their suffix masses stay positive. The new summand is nonnegative and gains at least $\frac12 t\log(1/t)-O(t)$ by preceding the donor with probability half. The linear term changes by $O(t)$. A uniform interior optimizer would force all positive weights equal by symmetry and differentiability of $\Lambda$ along the simplex. Thus at every nonuniform input with at least three positive entries, $b$ is strictly positive at the unique optimizer. Compactness and continuity give $N<R$. On a uniform support or a pair, the flat square or reversed-row square [in N1](Nguyen.md) forces equality for any competing upper bound at least as good. This establishes the pointwise classification. It leaves the exact minimum outside these cases undecided.

**Geometry.** On the [actual preparation rectangle](../04/Geometry.md) each active row has only two entries. The new obstruction vanishes identically. Embed a $3$ by $3$ circulant with row $(1/2,1/3,1/6)$ on levels $1,2,3$ against $3,4,5$ and divide by three for total mass one. These are legal pairs with equal nonzero endpoint totals on each side. The correction is strictly positive on every active row. This is the first possible support size. The third column permits a consistency test unavailable on a single alternating square. This bound concerns the active permanent. It does not convert a signed perturbation into a probability law.

## A certificate from the original optimizer alone

No additional global maximization is necessary for a strict bound. Let $p^*$ maximize the original objective. Then one can replace $R(a)$ by
$$R(a)\exp[-b(p^*)^2/5248].$$
Indeed concavity of $\Lambda-H/2$ and the interior first-order condition imply $\Phi_a(p^*)-\Phi_a(p)\ge D(p\Vert p^*)/2\ge\|p-p^*\|_1^2/4$. Each triple score is $4$-Lipschitz in the one-norm by telescoping the factors on $[0,1]$, counting each occurrence of $x$ or $y$, and the maximum preserves this. Apply weighted Cauchy–Schwarz to $b(p^*)\le b(p)+4\|p-p^*\|_1$. The resulting loss is at least $b(p^*)^2/(5184+64)$. This version keeps the original strictly concave optimization. Neither denominator is claimed sharp.

[Plate](triple.svg) takes the inverse parametrization $a_j=p_j e^{-B_j(p)}$ on positive entries, zero elsewhere. Indeed $\partial_j\Lambda=-\log p_j+B_j(p)$ on the positive face by differentiating the Bernoulli formula, so $p$ is the optimizer and $R=1$ by the weighted mean identity in [N3](Clones.md). Including zero slots in forced-subset averages has no effect. On three columns with $x=p_j$, $y,z$ the others, $B_j=(\log x)/3+\log((x+y)(x+z))/6$. This avoids numeric optimization when exhibiting a strict example.
