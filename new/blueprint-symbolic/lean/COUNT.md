# 26 · Two all-size signed counting reductions

These results concern **numbers of paths**, with a fixed initial guard mask and fixed final histogram. Each charge is the inversion bit in the declared ordered list of paid actors. The count is a nonnegative integer on each sign class. Its signed difference can vanish even when both signs occur. No signed difference is used as an admission predicate.

Within one component, each paid actor toggles exactly all other comparisons. Let $P_i\in\{0,1\}$ denote the initial comparison, $c_i\ge0$ the exact multiplicity and $L=\sum_i c_i$. The paid case may have arbitrary finite counts, with no assumption that a quota is even or bounded by a fixed constant. A prescribed stationary occurrence can be inserted at its specified paid position for every such history if its guard is identically satisfied, its order is fixed and it contributes no crossing. Prefix questions about an issued marker must first check that the requested position and issue flag are consistent. A new *selective* test of the interior generally changes both counts.

## 1 · Cancellation at three consecutive actors

Let $\Delta_P(c)$ be the number of positive histories minus the number of negative histories. The following recurrence holds whenever $L\ge3$.

$$
\Delta_P(c)=\sum_{d:c_d\ge2}\Delta_P(c-2e_d).
$$

The equality uses the same initial mask on the right. It is an identity of signed counts, with **no cancellation of paid actors inside the execution**.

**Proof.** Fix any suffix after the first three paid actors $i,j,k$. If they are all distinct, their guards require $P_i=P_k=1$ and $P_j=0$. Replacing $ijk$ by $kji$ preserves these guards, final mask, histogram, suffix validity and suffix crossing. Exactly three pair orders reverse. Their opposite signs cancel. The pattern $iji$ with $j\ne i$ is impossible, since $i$ is disabled at the third step. The remaining triples have a repeated adjacent pair.

For each actor $d$ and each legal shorter word $i\,v$, the uncancelled word is $d\,d\,i\,v$ when $P_d=1$, or $i\,d\,d\,v$ when $P_d=0$. In the latter case $i\ne d$. Conversely, a repeated first pair must use an initially enabled actor. A repeated last pair with distinct first actor must use an initially disabled one. The all-equal case belongs to the first construction only. The two copies restore the mask and contribute no net sign, giving a bijection of the claimed signed terms. [Triple.lean](Triple.lean) proves the local identities, and [Imbalance.lean](Imbalance.lean) sums them over every length, every duplicate-free alphabet and an arbitrary integer-valued function of the final histogram. Use the indicator of $c$ for the displayed result. This also allows conditioning on any family of **final** histograms.

### Closed coefficient

Put $O=\{i:c_i\text{ odd}\}$, $m_i=\lfloor c_i/2\rfloor$, $s=\sum_i m_i$ and $F=s!/\prod_i m_i!$. Then

$$
\Delta_P(c)=
\begin{cases}
1 & L=0,\\
F(\sum_i P_i m_i)/s & O=\varnothing,\ L>0,\\
P_i F & O=\{i\},\\
(P_i-P_j)F & O=\{i,j\},\ i<j,\\
0 & |O|>2 .
\end{cases}
$$

Each recurrence step chooses one pair to remove in the counting proof. For $|O|=1$ or 2, all $s$ removals can be ordered in $F$ ways. The remaining singleton must be initially enabled. A distinct two-letter base must run from initially enabled to initially disabled, giving the stated orientation. More than two odd actors cannot reach a length-one or length-two base. For all even counts the final repeated actor $i$ must have $P_i=1$. Reserving its final pair contributes $F m_i/s$ when $m_i>0$. For the original A,C-positive fixture, $F=24$ and the ratio is $2/4$. The difference is 12, agreeing with $28-16$.

The calculation uses linear scans and exact integer multinomials. For a disjoint union of complete components with no cross signs, multiply the differences and the ordinary multinomial of the local lengths. A shuffle of paid histories does not affect the comparisons or inversion signs within the other components.

[delta.py](delta.py) checks the formula against literal predecessor expansion for 69,905 profiles through quota seven, 55,987 through quota two and 32,768 in three disjoint components. These sets overlap. [Receipt](delta.log) includes an all-paired 2,048-actor example with a 19,580-bit difference. For two actors, $P=(1,0),c=(1,2)$ gives difference one with a cross-hit and zero if that edge is deleted. At $P=(1,1,0),c=(2,2,2)$ the unfiltered result is $(6,2)$. Requiring an even count for actor zero at cut two gives $(4,1)$. Thus silently erasing a selective cut would fail.

## 2 · Recovering both counts at unrestricted quotas

The signed difference alone leaves the total $T$ unknown. Here is a polynomial algorithm for both counts for an unbounded number of actors and arbitrary quotas when at most one comparison is initially negative **or** at most two are initially positive. This covers the four-actor fixture and families with arbitrarily many *different* quotas. The arithmetic bound below is in explicit paid length. The method does not assume a bounded number of distinct quota values.

### The two-step transfer

Suppose exactly one actor $h$ is disabled. Call its index the hole. Actor $i\ne h$ can act, after which the next is either $i$ or $h$. The same-actor payment restores the mask. Paying $h$ moves the hole to $i$. Weight every occurrence by its own commuting variable $x_i$. Write $y_i=x_i^2$ and $S=\sum_i y_i$. For any continuation function $Y$ the transfer on even boundaries satisfies
$$
(TY)_h=(S-2y_h)Y_h + x_h\sum_i x_iY_i .
$$

Indeed the diagonal entry is $S-y_h$ and every off-diagonal entry is $x_h x_i$. [Hole.lean](Hole.lean) proves this equality for all integral weights and functions on the resulting masks. The following coefficient extraction is a formal power series calculation given here and implemented in [hole.py](hole.py).

For $L=2r$, the final hole $k$ is determined by toggling membership of each odd label in the singleton $\{h\}$. Reject if this fails to produce a singleton. The required total is the coefficient of $z^r x^c$ in $(I-zT)^{-1}_{hk}$. The variables here count finite paths. The formal geometric expansion has constant term the identity, and the $z^r$ term sums exactly all $r$ successive two-step transfers.

Define $\beta=z/(1-zS)$ and $B_i=(1+2\beta y_i)^{-1}$. Solving the diagonal equations with their common scalar $\sum_i x_iY_i$ gives
$$
(I-zT)^{-1}_{hk}=\frac{1}{1-zS}\left[
 \mathbf{1}_{h=k} B_h
 +\frac{\beta x_hx_k B_h B_k}{1-\sum_i\beta y_i B_i}
\right].
$$

For clarity, apply $(I-zT)Y=e_k$ and write $U=\sum_i x_iY_i$. Then $Y_i=B_i(\mathbf{1}_{i=k}+z x_iU)/(1-zS)$. Multiplying by $x_i$ and summing solves the single scalar equation for $U$ and yields the formula. Formal inverses exist because each denominator has constant coefficient one.

### Extracting the coefficient without a labelled count grid

For the diagonal summand only, $h=k$ makes all $c_i$ even. With $a$ powers of $y_h$ selected from $B_h$, its contribution sums to
$$
\binom{r}{c_1/2,\ldots,c_n/2}\sum_{a=0}^{c_h/2}\binom{c_h/2}{a}(-2)^a
=(-1)^{c_h/2}\binom{r}{c_1/2,\ldots,c_n/2}.
$$

For the second summand define $b_i=\mathbf{1}_{i=h}+\mathbf{1}_{i=k}$ and $v_i=(c_i-b_i)/2$. A negative $v_i$ kills this summand. Expand the inner geometric series. For each actor choose $d_i$ instances of $\beta y_i B_i$ and $a_i$ more powers from $B_i^{d_i+b_i}$. Put $r_i=v_i-d_i-a_i\ge0$, $D=\sum d_i$, $u=\sum(d_i+a_i)$ and $R=\sum r_i=r-u-1$. The local factor is
$$
w_i=(-2)^{a_i}\binom{d_i+b_i+a_i-1}{a_i}.
$$
Exponent zero contributes only $a_i=0$, with factor one. The product of local factors is multiplied by
$$
\binom{r}{1+u}\binom{D}{d_1,\ldots,d_n}\binom{R}{r_1,\ldots,r_n}.
$$
The first factor comes from $[z^r]\beta^{1+u}/(1-zS)=\binom r{1+u} S^R$. The other two factors count the ordered choices from the geometric series and the expansion of $S^R$.

Scan labels maintaining only accumulated $(D,u)$ and their integer weight. The current $R$ follows from the processed sum of $v_i$ minus $u$. For a new local choice, multiply by $w_i\binom{D+d_i}{d_i}\binom{R+r_i}{r_i}$ and add to the next cell $(D+d_i,u+d_i+a_i)$. Apply the final binomial after all labels. Every coefficient has thus been accumulated exactly once. Negative intermediate terms are formal inclusion and cancellation. The final total is an ordinary nonnegative count.

There are $O((r+1)^2)$ rolling cells and $O(n+(r+1)^4)$ integer transitions, since actors with $v_i=0$ can be skipped and $\sum_{v_i>0}(v_i+1)^2=O((r+1)^2)$. Binomial tables through $r+2$ suffice and can be generated by Pascal addition in $O((r+1)^2)$ arithmetic. The reference script uses Python's exact `comb` directly, which also incurs the cost of each binomial computation. Absolute intermediate counts have $O(1+r\log(r+2))$ bits. Each term is bounded by two multinomials of order at most $r$, and all local binomial and sign factors together grow by $2^{O(r)}$. The number of nonzero assignments is at most $\prod_{v_i>0}(v_i+1)^2=2^{O(r)}$. This is polynomial bit complexity in the materialized length plus input size. With binary-encoded quotas a coefficient alone can be exponentially long in the input. Two initially positive actors with quotas $2m,2m$ have $\binom{2m}{m}$ histories, requiring at least $m+1$ bits.

### Endpoints and changes of phase

* At odd length in the one-hole case, the toggled set $\{h\}\mathbin{\triangle}O$ must contain two labels. The final paid actor must be one of them. Remove each such possible final occurrence with positive count and sum the even computations. At the predecessor the other label is the hole, so the removed actor is enabled.
* With two positives, condition on the first paid actor. The guard update leaves the other positive as the unique negative. Use the above method after removing that first actor, then sum the two alternatives.
* With all positive, payments are adjacent equal pairs followed by at most one singleton, all with the same sign. With one positive, the first actor is forced and the rest begin all positive. Every legal history in the same profile again has the same sign, so $T=|\Delta|$. With no positives only the empty history is possible.
* The two counts are $(T+\Delta)/2$ and $(T-\Delta)/2$. For disjoint components combine the totals and differences separately using the same multinomial shuffle factor. The construction does not identify the two inverses of a signed transfer, procure an occupied comparison or select an issued history.

[Exact checks](hole.log) compare both outputs against independent literal recursion on 22,621 profiles through quota five and 28,042 through quota two. The fixture gives 28 and 16 without a transition table. For 48 labels with cyclic quotas 2,4,6 the ambient grid has $105^{16}$ labelled vectors. The tests compute a 524-bit total at two positive labels and a 530-bit total at one negative label. No grid is built for those runs. A 3-positive, 2-negative case is deliberately rejected by this specialized total counter. The closed difference formula remains valid there.
