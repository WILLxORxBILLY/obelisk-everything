# What a common law costs

A stochastic implementation draws one entire compatible product and keeps it through all continuations. Redrawing a switch independently for the next use changes this experiment. Demand probabilities $p_e$ for the one-hot selection of each edge, with unused slots zero. For a common reusable law the necessary and sufficient conditions are
$$
 p\ge0,\qquad p(\delta v)=1,\qquad p(\delta S)\ge1
 \quad\text{for every odd vertex set }S .
$$
Here $\delta S$ is the edge boundary. Necessity follows by counting matched endpoints and sufficiency is Edmonds' perfect matching polytope theorem applied to the [bijection](Network.md). In a bipartite graph row and column sums alone suffice by Birkhoff–von Neumann. This is about mixtures over fixed products. A mean cubic over the reals is a different object.

## A smallest positive counterexample without a local cutoff

Join a central vertex by one bridge to each of three disjoint odd cycles of length $r\ge3$. Give the three bridges probability $1/3$. Starting at each attachment, give successive cycle edges probabilities $1/3,2/3,1/3,\ldots,1/3$. Every vertex sees a positive one-hot law with mass one. Each shared bit agrees in distribution. Every induced forest even admits a joint coupling on its vertices respecting all its internal edges. Draw the root mask and sample each child conditional on the incoming bit. Its prescribed marginal is preserved by induction, leaving unused boundary bits unconstrained. In particular every restriction to fewer than r vertices passes. But each petal is an odd set with only $1/3$ crossing mass. Even without the prescribed probabilities, all three bridges would be compulsory, contradicting reuse at the center. This disproves a dimension-independent cutoff by bounded vertex restrictions in the stated problem.

For connected simple graphs of **even** order with strictly positive degree-one fractional weights but no perfect matching, ten vertices are minimal. By Tutte there is a set S of size $s\ge1$ whose deletion leaves at least $s+2$ odd components. If there are l isolated vertices in the deletion, they use l units of capacity of S. Equality $l=s$ would leave no positive edge to the other components, contradicting connectedness. Thus $l\le s-1$. Counting gives at least $s+l+3(s+2-l)\ge 2s+8\ge10$ vertices. The triangular flower attains ten. Dropping positivity permits zero-weight connectors. Dropping even order admits a triangle.

## Sharp simultaneous losses

In the odd relaxation with exact wires every bridge is forced by the parity of its petal. Choose the center triple and pair the remaining vertices along each path after matching the attachment to the center. The minimum excess is exactly four positive lanes, or two unrestricted. With reuse compulsory at least two wires fail. Indeed on each petal the parity of mismatches on its internal edges and bridge equals one plus the hub's corresponding bit modulo two. Two hub bits vanish. These edge sets are disjoint. With common triple penalty b and mismatch price c the optimum therefore is exactly
$$
 \min\{b,2c\}.
$$
This is a special case of the joint T-join formula. Convex mixing gives the line between the two optima in expected defect counts when only their means are constrained.

Even under the specified fractional marginals, minimum expected mismatches at full reuse is **two**. Use a uniform seed with three values. Select the indicated bridge at both ends and pair the remaining path on that cycle. Each other petal selects no bridge. Number its vertices from the attachment by j. Let each choose its neighbor in direction $(-1)^j$ for one inactive seed and the opposite direction for the other. Exactly one cycle wire disagrees per inactive petal. The two inactive patterns are complementary. Together with the active pattern they give exactly the probabilities above. The [exact coupling](evidence.json) includes $r=3,5,7,9$.

When a retained classical record must determine every future selector answer with no reload, its alphabet needs at least three messages and entropy at least $\log 3$ nats by the hub marginal. The seed realizes both bounds using a public decoding rule. This counts total determining information, wherever retained. A rereadable exterior or a physical random state is itself a resource. No claim about inaccessible quantum memory is needed.

## Exact transfer of the entropy split and the row price

In a balanced bipartite instance put nonnegative activities $A_{ij}$ on edges. With each unordered reusable product weighted by the product of its selected activities, the partition function is exactly $\operatorname{per} A$. It counts one product per matching, with no multiplicity for internal lane order. On $K_{3,3}$ there are six products. If all six are possible, an exact deterministic continuation record distinguishing them needs six messages, attained by their index. Any two differ on a selector. More generally the number is the permanent of the support matrix. For a fixed law $\mu$ the minimum Shannon entropy of a determining record is $H(\mu)$.

Let $p$ be the left-row marginals of $\mu$, $\nu_p$ their maximum entropy matching law and $H^*=H(\nu_p)$. Use the random-order allowance $\Lambda$ [defined in 09](../09/Global.md). Then the [prior entropy identity](../09/Closure.md) becomes a cost law for the same products:
$$
 \sum_i\Lambda(p_i)-H(\mu)=
 \underbrace{\sum_i\Lambda(p_i)-H^*}_{J(p)}
 +\underbrace{D_{\rm KL}(\mu\Vert\nu_p)}_{C(\mu)}.
$$
The full correlation cost relative to independently drawing left selectors is $\sum_i(H(p_i)-\Lambda(p_i))+J+C$. Indeed $\log\nu_p$ is edge-additive on the support, so both laws give it the same expectation. The nonnegative J term uses [Nguyen v1, Prop. 2.1](https://arxiv.org/pdf/2612.40351v1#page=6). There is no $H^*$ on an infeasible fibre. Assigning a small penalty there would hide the obstruction.

On $K_{3,3}$ let the even permutations have mass $\theta/3$ each and the odd ones $(1-\theta)/3$. Every selector stays uniform. Then $J=0$, $H=\log3+h(\theta)$ and $C=\log2-h(\theta)$ with binary entropy in nats. On the six-cycle with two equally likely matchings, $C=0$ but $J=(\log2)/2$. Thus feasibility, the matching allowance and the entropy cost of departing from edge weights are distinct.

Finally unmarked rows can be optimized at unit R. By Gibbs maximization and the inverse optimizer in [08](../08/Cuts.md), the exact maximum log partition function is
$$
 \max_p\left\{\sum_{i\ {\rm marked}}(\Lambda(p_i)+p_i\cdot\log A_i)-J(p)\right\}
$$
on the supported doubly stochastic tables. For a fixed p the optimizing ordinary row is $p_{ij}\exp[-B_j(p_i)]$ on its positive entries. The optimum law has $C=0$. Consequently the sharp common capped price from [09](../09/Global.md) remains sharp in this degree-three network class. The all-size upper bound applies unchanged and the attaining two $(3,3,1)$ rows and polar completion already live on $K_{3,3}$. This uses the common two-column proof for the partition sum. Its intermediate compressed rows need not be admissible elementary switches. The incidence graph controls feasibility separately.
