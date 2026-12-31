# Which configurations can actually be cheapest?

Use the costs in [Global](Global.md) for labelled marks and R for ordinary rows. Suppose all rows are nonzero. Equality in the product inequality holds **exactly** for direct sums, up to independent row and column permutations and positive row scalings, of the following blocks.

* Two marks on three columns, with the same small slot and their two larger entries exchanged after proportional rescaling, completed by the unique R-unit polar optimizer of their cofactor vector.
* Ordinary singleton, ordinary pair with the second row the reverse of the first, or an ordinary all-ones square.

For a specification of just the marked rows, the maximum over unit ordinary rows therefore attains the product if and only if the marks consist of those compatible pairs on disjoint triples. Compactness gives a strict gap at every incompatible fixed specification. This characterizes equality for the labelled prices. A norm constructed by filling the convex hull can change the costs assigned to ordinary rows.

## A uniform loss on scattered supports

Call a support single if it occurs just once among the marks. For any family F of **mutually disjoint** single supports, the ratio of the permanent to the product of prices is at most
$$
 \prod_{S\in F}\frac{4.41}{\rho^2 P(x_S)}
 \le \left(\frac{4.41}{4.418\rho^2}\right)^{|F|},
$$
where the chosen marks $x_S$ are normalized to the band. Indeed the single-pivot argument only requires no repeat of the **pivot**. Process F first in any order. The untouched supports in F remain single in every term of every convex expansion. Any changed mark either becomes ordinary or retains a slot in the replacement columns, which are outside all remaining supports in F. The new columns can always be given fresh names. Apply [Global](Global.md) to the remainder. In the variational formula of [Closure](Closure.md), this subtracts at least $|F|\log(4.418\rho^2/4.41)$ from the log budget, even after optimizing the ordinary rows. This is a bound on the combined deficit, not on J alone.

### No degree restriction

If s is the **total** number of single supports, the same ratio is at most
$$
 \boxed{\lambda^{s/1536}},\qquad \lambda=4.41/(4.418\rho^2)<1 .
$$
As long as 512 unprocessed singles meet a column, group exactly 512 such rows and remove them from the unprocessed list. In the permanent expansion, split each grouped row into that one coordinate and its truncation away from that column. Only 513 choices per group can survive, since two rows choosing the common coordinate collide. Treat each split row as ordinary at cost at most $\sqrt{19}$. Each group thus costs at most
$$
 513(4.359/4.418)^{512}<3/4<\lambda
$$
relative to its original budget, by [Checks.crowded](Verify.lean). The remaining singles have maximum degree at most 511. Greedily choosing a disjoint family discards fewer than 1536 rows per choice including the chosen one. Apply the preceding bound to these singles in each surviving term. If b groups were formed, the exponent available is at least $b+(s-512b)/1536\ge s/1536$. This proves exponential suppression with no regularity assumption on column incidence. The constants are deliberately conservative.

## Rigidity at a repeated support

In equality there are no singles. Neither can there be a fully marked triple by the strict bound on 82. Choose a repeated pair. Its polar price must equal the product of the prices, so the rows agree after swapping and rescaling by [Pair](Pair.md). Write h for the cofactor. Every $h_j<D(h)$ since another positive component allows a strictly better trial already on two coordinates. A mark touching the triple twice becomes ordinary at strict savings. A mark touching it once shrinks that entry strictly. It is a strict convex combination of the relocated original and the truncation dropping that entry. The latter costs strictly less. Thus every other mark is disjoint.

For an ordinary row with local part u nonzero and exterior v, equality requires
$$
 R(u,v)=R(R(u),v)=R(h\cdot u/D(h),v).
$$
Strict increase of R follows from the positive optimizing marginal on every positive coordinate, by varying that coordinate and using continuity at zero. We must have $h\cdot u=D(h)R(u)$. In the [dual proof](../08/Cuts.md), equality forces the probability vector proportional to $(h_j u_j)$ to be the unique full-support maximizer for h, hence the normalized u is precisely its polar optimizer.

Also v must vanish. In the grouping proof, split the local letter at the positive optimizer for the outer problem. With nonempty positive exterior, for every Bernoulli parameter strictly between zero and one there is positive probability of positive retained exterior mass. At such mass the derivative chord inequality for $-\log(z+\alpha x)-1$ is strict on $0<x<1$, which has positive probability for the split. Thus grouping is strict. Exactly one ordinary row is confined to the triple, since a perfect matching exists. This isolates a direct summand. Iterate.

## Zero joint entropy loss

For completeness $J(p)=0$ in [Closure](Closure.md) exactly for direct sums of singletons, doubly stochastic pairs and uniform squares. Indeed in the random-order entropy bound all the conditional KL losses must vanish, as in [06](../06/Row.md). Take two overlapping rows i and j and distinct columns a and b with $p_{ia}p_{jb}>0$. Revealing i then j first, and in opposite order, gives
$$
 \Pr(\sigma(i)=a,\sigma(j)=b)
 =\frac{p_{ia}p_{jb}}{1-p_{ja}}
 =\frac{p_{ia}p_{jb}}{1-p_{ib}} .
$$
Hence $p_{ja}=p_{ib}$. An exclusive a and shared b are impossible. By symmetry the supports coincide. Within a block of size at least three, varying a and b forces uniformity. Blocks are square by column sums. Conversely use independent blocks, uniform permutations on uniform blocks and the prescribed Bernoulli weights on pairs. Their entropy equals the allowance.

For an ordinary equality square use its Gibbs matching law. Both the joint loss and all the row variational losses must vanish. Each row is therefore proportional to the inverse optimizer for its marginal, including equality of supports. This gives exactly the listed ordinary blocks, which also attain by direct substitution. The mixed blocks attain by the polar calculation. If a row vanishes equality is automatic and the classification is unnecessary.
