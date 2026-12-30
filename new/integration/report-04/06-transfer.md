# 06 · Transfer to other conditioned rows and updated branch checks

## Theorem 8 · Simultaneous interpolation near a faithful limit

For one repeated letter, suppose the required terminal states $B_n$ on a fixed finite output space have a common positive lower bound $\mu I$, and for some state $B$,
$$
 \sum_{n\ge0}\|B_n-B\|_\infty<\infty .
$$
No commutation is required. There is an exact terminal quantum realization of dimension at most $(1+o(1))\sqrt T$ as $T\to\infty$. The claim is an upper bound. Some such sequences are constant. A finite collection of named requests meeting these hypotheses can use the same clock, with the same leading upper constant.

**Proof.** Take the clock of 02 with $m>T$, $d=(1+o(1))\sqrt T$. Write $\pi_j$ for its orbit ray projector. For a fixed cutoff $l$, use the linear trace-preserving output rule on memory matrices $Y$
$$
 \Phi(Y)=(\operatorname{Tr}Y)B+
 \sum_{j=0}^T \operatorname{Tr}(E_j Y)(B_j-B),\qquad
 E_j=(\pi_j-\alpha I)/(1-\alpha).
$$
The operators $E_j$ are generally **not effects**. Nevertheless the rule interpolates all specified outputs since $\operatorname{Tr}E_j\pi_n=\delta_{jn}$ at the sampled times. It remains to prove complete positivity of this single channel, the point that separate tests would miss.

Use the unnormalized Choi matrix $I\otimes B+\sum_j E_j^\top\otimes(B_j-B)$. For $j\ge l$ the total perturbation in operator norm is at most the corresponding tail sum, since $\|E_j\|_\infty=1$. Fix $l$ with tail below $\mu/3$. For $j<l$ the ray vectors have Gram matrix tending to the identity by the exact overlaps in 02. Multiplying their column matrix by the inverse square root of that Gram matrix produces orthonormal vectors with individual norm changes $o(1)$. Thus these first $l$ transposed $E_j$ differ in norm by $o(1)$ from mutually orthogonal projections $P_j$. With these substituted and the tail omitted the Choi matrix is
$$
 (I-\sum_{j<l}P_j)\otimes B+\sum_{j<l} P_j\otimes B_j\ \ge\ \mu I .
$$
For large $d$ the finite replacements cost less than $\mu/3$ in total. Restoring everything gives a positive Choi matrix. This proves sufficiency without assuming that the individual interpolation operators can be measured. Diagonal targets are allowed. The result need not hold if $\mu$ vanishes, even when **every finite target is faithful**, by Theorem 7.

This gives a general mechanism for the support effect. For instance, mix the decaying posterior from 05 into any faithful binary background with any fixed positive weight on the background and a nonzero weight on the posterior. The exact orders are again linear classical and square root quantum, by the affine Vandermonde obstruction. For a matrix version take $B_n=B+p_n D$ where $D$ is a nonzero traceless Hermitian perturbation and $B,B+D/3$ are positive definite. A single terminal effect with nonzero contrast recovers the scalar affine obstruction. Commutation of $B,D$ is irrelevant.

## A concrete interface to new results

At [observation 44](../pins/44.tsv), entropy 8ec9bc91, `new/entropy-geometric-frontier-20261228/signed/WaitInformation.md`, minimizes mutual information between a fair starting sign and a future name path at prescribed held bias. For a geometric wait with parameter $p$ its interior optimal conditional sign mean is $\tanh(a+b(pt-1))$. At nonzero bias $b\ne0$. If the **conditional stop law alone** is requested at every supplied wait length $t=1,2,\ldots$, the rarer limiting sign has conditional probability
$$
 (1+c\lambda^{t-1})^{-1},\qquad
 c=\exp(2\operatorname{sgn}(b)(a+b(p-1)))>0,\qquad
 \lambda=\exp(2|b|p)>1 .
$$
Prepare the length-one state and use a silent unitary for each additional tick. The following costs hold.

* Exact dimension is $\Theta(T)$ in **both** models by the exponential amplitude obstruction of 05.
* Mix the sign with a fixed fraction of a fair coin strictly between zero and one. Exact dimension is $\Theta(T)$ classically and $\Theta(\sqrt T)$ quantumly. In the Vandermonde proof replace the doubled frequencies by $\lambda$ times the original ones and use $c$ as multiplier. Theorem 8 supplies the channel.
* For either request below half the initial-to-limit distance and at fixed positive tolerance the two polylogarithmic orders of 02 apply. At and above that threshold one state suffices.

These conclusions are for the named silent-wait control only. The sign is not exposed at the start. They do not estimate the source memory needed to generate a random wait process, the original information minimum, or a finite-delay parser.

At the same observation, hidden-return b28d9b98, `new/hidden-return/04/REPORT-04.md`, §§6–7, distinguishes the released delayed echo with undo from a single question at a permitted date. Its uniformity conclusion at minimal size uses multiple read constraints. The quantum clock above supplies one marginal per legal stop and supplies no pair of emitted outcomes. For example all one-date fair marginals require just one state here. Conditioning on an earlier reported result is an additional experiment. Blueprint remains at 7ddec84a. Its external receipt resource and the restriction to mandatory labels are unchanged.

For the original December fixtures and the tagged hidden predecessor, keep [the matched menus in Report 03](../report-03/05-controls.md). Neither the extra geometric wait nor the likelihood filter is inserted into the historical return. A visible receipt, an inverse in a comparison, an explicit keep, and a released observation have distinct operational roles.
