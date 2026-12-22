# Does the relation itself write anything?

## What can be obtained with no extra device?

The [strict coordinate comparison](Order.md) already reconstructs the two projections up to orientation. From the native two projections, one may form the cross-field relation $R$ by equality of any pair of setpoints. In the [anonymous reconstruction](Reconstruction.md) the sets of neighbors are genuinely different. A mark can be represented internally as an entire pair of maximal complete families. Its identity is shared by the two fields. No output alphabet, observer, normalization, input intervention, trajectory or clock appears in that argument.

Two meanings of “record” must be separated.

1. A distinction in the existing relational structure, with a rule for recovering it. This is already present on the complete menu of five or more marks. One needs no earlier observation. In particular the two fields themselves carry the incidence profiles.
2. An actual value of a physical carrier that became correlated with an alternative. The same static structure can be expanded with an empty set of actual uses, or with an extra detector prepared independently and left unchanged. Thus no sentence about the original sites and projections alone entails this second kind of record. See `quiet` in [FirstRecord.lean](FirstRecord.lean).

The earlier [first-event study](../first-event/Causality.md) started with an issued answer to infer an incoming dependence. Here the relation is enough to construct the abstract distinction before any use. The following results determine several ways in which a realized system would have to carry information.

## A compatibility law, without a demanded bit

Let $X,Y$ take values among strict sites in the two fields. Suppose their joint law is supported on $R$. A product law is possible for a specified first support $A$ exactly when one opposite site hits **all** of $A$. Necessity follows by taking any element of the opposite support. Sufficiency uses a fixed common neighbor. In terms of the graph of pairs in $A$, the criterion is a vertex cover of at most two marks. If every two-mark candidate misses some available offer, the second field must carry dependence. This is a support statement (`no_product`). It requires no record to be read.

There is a sharp amount of dependence for any fixed first distribution $p$. Write $N(e)$ for the compatible opposite sites, and $q$ for a trial probability distribution on them. In bits,

$$
\min_{Y:\,Y\in N(X)} I(X;Y)
=\min_q\sum_{e:p_e>0} p_e\log_2\frac1{q(N(e))}.
$$

Indeed for conditional laws $W_e$ with output marginal $q_W$, expansion of the logarithm gives $\sum_e p_e D(W_e\Vert q)=I(X;Y)+D(q_W\Vert q)$. Here $D$ is relative entropy, nonnegative by $\log u\le u-1$ in natural units. Minimizing over $q$ gives $I$. Alternatively minimize over $W$ first. Restriction of $q$ to $N(e)$ and renormalization attains the row minimum $-\log_2 q(N(e))$. A zero denominator on a positive input gives infinite cost. A full-support trial is finite and the finite simplex gives an attained minimum by lower semicontinuity.

For uniform $X$ over $m=\binom n2$ sites each visible $Y$ leaves at most $r=2n-3$ compatible inputs. Hence $H(X\mid Y)\le\log_2 r$ and

$$I(X;Y)\ge\log_2(m/r).$$

Choosing uniformly from the compatible sites gives equality. At five marks the value is $\log_2(10/7)=0.514573\ldots$ bits. This derivation asks only for a population supported on joint contacts with one uniform marginal. It neither appends a register nor requires a transition. A static correlated population can already attain the bound.

For a uniform first field, a visible fraction $\eta$ and an error fraction $\delta$ among visible pairs, the exact minimum, when both fractions are specified, is

$$\eta\left[(1-\delta)\log_2\frac{1-\delta}{r/m}
+\delta\log_2\frac{\delta}{1-r/m}\right],\qquad n\ge4.$$

To prove it, compare the joint law to the product of its marginals. Group the outcomes into silence, visible contact, and visible miss. The corresponding product masses are $1-\eta,\eta r/m,\eta(1-r/m)$, regardless of the visible marginal, by regularity. Grouping can only lower relative entropy by the conditional divergence decomposition. Equality is achieved by independent silence and, on visible trials, a uniform choice in the matching class with probability $1-\delta$ or the disjoint class with probability $\delta$. If $\delta$ is only an upper bound, take the smaller of that bound and $1-r/m$. At zero visibility the information vanishes. [Explore the exact floor](index.html#information).

## From coincidence to a sign, without a preferred question

With at least five marks, the anonymous relation recovers whether two opposite sites share zero, one or both marks. Take the parity of this count. This is a binary reading of the recovered incidence, with no prescribed probabilities.

For the mark by edge incidence matrix $M$ with two ones per column, the parity pairing is $B=M^\top M$ over $\mathbb F_2$. It is alternating. Its column construction spans the even-weight subspace because the star differences generate every even vector. The radical of the dot product restricted to this subspace is its intersection with the constant line. Thus the pairing rank is $n-1$ for odd $n$ and $n-2$ for even $n$. The radical on the larger edge space also includes the kernel of $M$. Equivalently, triangle insertion obeys $v_{ij}+v_{jk}=v_{ik}$ and disjoint edges commute in the following signed realization.

If one asks for a nonzero, permutation-invariant alternating binary form on that even subspace, this form is forced. In the star basis $e_i+e_n$ the diagonal vanishes and the off-diagonal is constant by the permutations fixing $n$. A nonzero form requires the common off-diagonal entry to be one. The zero form is the exact rival if nonzero is dropped. Interpreting the pairing as a commutation sign is a further choice. For anticommuting Hermitian involutions $G_i$, the products $iG_iG_j$ commute on disjoint pairs and anticommute on pairs with exactly one shared endpoint. At six marks the three disjoint bonds have a central product, consistent with the extra constant radical. This joins the [earlier sign calculation](../first-event/Record.md) without assuming any order of use.

## Three different linear readings of the same relation

Over the reals let $J$ be all ones, $I$ the identity, and $K=M^\top M$ the **count** of common marks. After matching the two fields, $R=K-I$ is the indicator of at least one common mark. Let $S=2R-J$ be the signed table. Since $MM^\top=(n-2)I+J$, the constant, centered mark and remaining orthogonal spaces have dimensions $1,n-1,m-n$. The eigenvalues are

| Reading | Constant | Centered marks | Remaining |
| --- | ---: | ---: | ---: |
| $K$ | $2(n-1)$ | $n-2$ | 0 |
| $R$ | $2n-3$ | $n-3$ | $-1$ |
| $S$ | $4n-6-m$ | $2(n-3)$ | $-2$ |

For $n\ge4$, $K$ has rank $n$ while $R,S$ have rank $m$. The constant eigenvalue of $S$ cannot vanish at integer $n$, since the resulting quadratic has discriminant 33. At four marks this matrix analysis uses the original matching, which the anonymous table alone cannot select.

If a matrix $A$ is used as a pure bipartite amplitude table, normalized by its Frobenius norm in orthonormal site bases, its Schmidt rank is the matrix rank. The reduced weights of the three subspaces are their dimensions times the squared eigenvalues, divided by the total. The [kernel results](meter.txt) give three different spectra on the **same** native sites. Equal amplitudes, count amplitudes and a contact sign are explicit linear readings. In particular a high rank for the signed state is conditional on having prepared that state. It is not a dimension bound for the [prepare-and-test experiment](Quantum.md).

## A physical counterexample with the interaction present

Take the first field at AB or CD and hold the second offer at AB. The first possibility is a contact, the second a miss. Supply a two-level detector, initially in the normalized state $(a,b)$ with real amplitudes. Let the interaction apply $Z$ only on contact. The joint unitary in the ordered site basis is $\operatorname{diag}(1,-1,1,1)$. The two detector states are $(a,-b)$ and $(a,b)$.

Measuring $X$ gives positive probabilities $(a-b)^2/2$ and $(a+b)^2/2$. The contrast $D=2|ab|$ is also the optimal distinguishability, since the difference of the two detector density matrices has off-diagonal entries $\pm2ab$ and vanishing diagonal. For a coherent equal superposition of sites, tracing out the detector leaves the signed coherence $V=a^2-b^2$. Hence

$$ D^2+V^2=1.$$

The polynomial identity before normalization is checked by `detector`. The [native experiment](meter.txt) includes four controls.

| Initial detector | Positive on contact | Positive on miss | Contrast | Signed coherence |
| --- | ---: | ---: | ---: | ---: |
| $(1,0)$ | $1/2$ | $1/2$ | 0 | 1 |
| $(3/5,4/5)$ | $1/50$ | $49/50$ | $24/25$ | $-7/25$ |
| $(1,1)/\sqrt2$ | 0 | 1 | 1 | 0 |
| $(0,1)$ | $1/2$ | $1/2$ | 0 | $-1$ |

The last row is especially diagnostic. The interaction reverses a relative phase of the site superposition while writing **no** detector distinction. A physical change can occur without producing a record on that carrier. For this interaction the necessary and sufficient preparation condition for a nonzero detector record is $ab\ne0$. A perfect record needs $|a|=|b|$. The condition depends on a supplied carrier and coupling and does not entail that the first use takes place.

## Logical endpoint

The full structure contains differences, even if there is no occurrence. An exact local representation of the relation must carry enough information to distinguish its profiles. A lawful joint population can require strictly positive mutual information. A minimum quantum realization can even be compelled to privilege a mark that the relation itself leaves nameless. Each conclusion names what is being represented. None requires an actual measurement to have taken place, and none entails that one did. The silent detector and empty-use realization are independent witnesses to that boundary.
