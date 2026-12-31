# Exact uncapped modulus for small deficits

[Nguyen §11 Q4](https://arxiv.org/pdf/2612.40351v1#page=19). For a nonnegative row-stochastic n-square define $f(x)=(1-x)\log(1-x)$ and
$$D=n\log(2)/2+\sum f(a_{ij})-\log\mathrm{per}\,A.$$
Let $m_t$ be the maximum number of row- and column-disjoint two-by-two blocks whose entries are all within t of 1/2, including equality. Set
$$\phi(u)=((1+u)\log(1+u)+(1-u)\log(1-u))/2,$$
$$G(u)=\min_{-1\le v\le1}\{\phi(u)+\phi(v)-\log(1+uv)\}.$$

**Claim.** For all sufficiently small $t>0$, simultaneously in all dimensions,
$$D\ge(n/2-m_t)G(2t).$$
The coefficient is best possible. Thus for sufficiently small $\epsilon>0$ the exact smallest common tolerance in [Thm 1.6](https://arxiv.org/pdf/2612.40351v1#page=3) is the unique small positive solution of $tG(2t)=\epsilon$. No explicit transition threshold is claimed.

## One block

In the two rows give the diagonal entries probabilities $(1+u)/2,(1+v)/2$ and use the complements off the diagonal. The deficit is exactly the expression minimized above. For $0<u<1$ the v-objective is strictly convex with root
$$\operatorname{atanh}v=u/(1+uv),\qquad 0<v<u.$$
Thus G is even and increasing for positive u since $G'(u)=\operatorname{atanh}u-v/(1+uv)>0$. The implicit function is analytic near zero. Expanding gives
$$v=u-\tfrac43u^3+O(u^5),\qquad G(u)=\tfrac23u^4-\tfrac{52}{45}u^6+O(u^8).$$
Indeed the equal-tilt choice has sixth coefficient $-4/15$, and moving the second tilt lowers it by $8/9$. The common tolerance equals $s+(104/75)s^3+O(s^5)$ with $s=(3\epsilon/32)^{1/5}$. The two-row extremal family is generally only row stochastic. A double-stochastic restriction can change the higher-order terms.

## From arbitrary size to the two-row optimum

Take finite D. With Gibbs row marginals p and $\Phi_a(p)=\Lambda(p)+p\cdot\log a$ as in [Nguyen (1.3)–(1.4)](https://arxiv.org/pdf/2612.40351v1#page=2), write $D=\sum(d_i+E_i)$ where $d_i=\frac12\log2+\sum f(a_{ij})-\Phi_{a_i}(p_i)$. Each part is nonnegative by Thm 1.2 and the [reveal identity](Audit.md).

Retain rows of cost at most a fixed small $\eta$. [Lemma 8.2](https://arxiv.org/pdf/2612.40351v1#page=15) gives two entries simultaneously close to halves in both laws, uniformly as $\eta$ shrinks. Listed sets coincide or are disjoint by the [two-order overlap argument](Audit.md). Each occurs at most twice since listed marginals exceed one third. If B rows were discarded and P pairs complete, the number of singleton groups is $n-B-2P$. Disjointness gives $2(P+n-B-2P)\le n$, hence $n/2-P\le B$. The discarded rows alone pay at least $\eta B$. This includes odd n and isolates all bookkeeping from the complete pairs.

**Uniform tail absorption.** In one retained row write
$$a=((1-\delta)A,\delta b),\qquad p=((1-y)q,yw)$$
with normalized pairs A,q. We prove for some fixed $\gamma>0$
$$d_i\ge d(A,q)+\gamma(\delta+y).$$
The case $\delta=0$ forces $y=0$. For the rest use $\Lambda=H-L$ and [Nguyen (2.2)](https://arxiv.org/pdf/2612.40351v1#page=5). In the Bernoulli subset integral, concavity of $-x\log x$ gains at least $y\log(1/y)/3$ over the mixture of the two L terms. On missing both internal columns the extra mean is $(1-t)^2 t y\log(1/y)$ before integrating against $dt/t$. Since $\Phi_b(w)\le0$, binary mixing entropy gives
$$\Phi_a(p)\le C+y(1-C+\log\delta)+\tfrac23 y\log(1/y),\qquad
 C=\Phi_A(q)+\log(1-\delta).$$
Here C stays bounded uniformly near the two half laws. Subtracting any fixed positive multiple of y from the desired lower bound on d costs at most $O(\delta^{3/2})$ after optimizing the last two terms with the corresponding increased linear coefficient. This follows directly by differentiation. On the f side Taylor expansion gives
$$\sum f(a_j)-\sum f(A_j)-\log(1-\delta)
   =\delta(1-\log2+o(1))$$
as $\eta\downarrow0$, because the normalized tail has square sum at most one and $f'(1/2)=\log2-1$. Since $1-\log2>0$ this proves absorption for a fixed $\gamma$, for example $(1-\log2)/4$.

**No incoming-tail assumption.** In one complete pair denote the internal diagonal probabilities of the two normalized marginals by $q_1,q_2$. Their difference is at most $y_1+y_2$ in absolute value by applying the unit column upper bounds to the two inside columns separately. Replace $q_2$ by $q_1$. The cost is at most $o_\eta(1)(y_1+y_2)$ because the binary d is smooth there with vanishing derivative in q at the flat pair. For a common diagonal marginal the sum of the two binary objectives is the entropy of a Bernoulli choice plus the expected log weight of its matching, since $\Lambda=H/2$ on pairs. Maximizing this gives the log permanent of the normalized block. The original pair therefore pays at least
$$\phi(u)+\phi(v)-\log(1+uv)+\tfrac{\gamma}{2}\sum(\delta_i+y_i)$$
for the internal normalized tilts u,v.

If the block fails, some normalized row has absolute tilt at least $2(t-\delta_i)_+$. The cost is at least $G(2t)$ because $2\sup_{[0,2t]}G'<\gamma/2$ for small t. Choose $\eta$ once before t and also impose $G(2t)<\eta$. Adding discarded rows and failing complete blocks proves the claim, since every passing complete block can be used.

## Sharpness and quantifiers

For even n take flat disjoint blocks, replacing any desired fraction by the displayed two-row witness with $u>2t$ tending down to $2t$ and v optimal. Cross zeros preclude substitute blocks for $t<1/2$. Cost per lost block tends to $G(2t)$ from above. Whenever $tG(2t)<\epsilon$, choose a rational number of lost blocks per row strictly between t and $\min(1/2,\epsilon/G(2t))$ and then choose u sufficiently close. This violates tolerance t within budget. Equality of the budget at the root suffices by the upper bound. The supremum over sizes and the inclusive threshold are both essential.
