# A quantitative obstruction to joint realization

The marked supports form a three-uniform multihypergraph on the columns. Label each edge with its small slot. Let k be the number of marks. Make a simple hypergraph on the same columns, retaining a triple exactly if there are two copies with the same small slot. Let $\nu$ be its maximum number of pairwise disjoint edges. Then
$$
 d=k-2\nu
$$
is precisely the smallest number of marked rows to erase to leave disjoint aligned pairs. Indeed each surviving pair selects an edge of such a matching, and any maximum matching allows a choice of two copies per edge. Erasing here is a combinatorial definition. The proof bounds the original undeleted square.

**Theorem.** With the normalized band and labelled prices of [Global](Global.md), let B be the product of all row budgets. Then
$$
 \boxed{\operatorname{per} A\le B\,\lambda^{d/2560}},
 \qquad \lambda=\frac{4.41}{4.418\rho^2}<0.99919 .
$$
For the fixture $d=0$ exactly when some choice of unit ordinary rows attains the bound B. For the larger band, aligned pairs can still disagree in their weights. [Equality](Equality.md) gives the extra condition. Near equality with $\operatorname{per} A/B\ge e^{-\epsilon k}$ forces $d/k\le2560\epsilon/\log(1/\lambda)$ when $k>0$. The rate is uniform and deliberately conservative.

## Small witnesses

A configuration with d positive contains at least one of the following witnesses. Each costs a factor at most $\lambda$, using at most five columns for the indicated marks.

1. A single support. Use the two-column transfer.
2. At least three marks on the same triple. A fourth precludes a matching. Otherwise factor the block at ratio at most $82/4.418^3$.
3. Exactly two marks on a triple with different small slots. Use the one-vacancy reduction at ratio below $19/4.418^2$.
4. Exactly two aligned marks on a triple S, with a third mark on another triple that meets S. Apply the same one-vacancy reduction. If the cofactor cost D is already at most $\lambda$ times the two budgets, stop charging. Otherwise each new single-slot multiplier is at most $18/D<0.93$, since all cofactors are at most 18 and $D>\lambda\,4.418^2$. A third mark touching once is thus dominated by 93 percent relocated original and 7 percent ordinary truncation, at relative cost at most $0.93+0.07(4.359/4.418)<\lambda$. Touching twice saves even more by truncation to an ordinary pair after compression.

These are [exact rational comparisons](Verify.lean), theorem **Checks.repairs**. A family of such witnesses with disjoint column unions earns the product of the factors. Process the indicated pivots successively. Each reduction leaves every later witness row intact. Marks changed by the reduction either become ordinary or use at least one fresh slot, so cannot create a new copy of a later pivot. Truncations after factoring a saturated block are treated as ordinary when they lose an entry. In each convex expansion term use the same remaining witnesses and finish by Global.

## Charging in arbitrary dimension

First take groups of 512 rows incident to a common column as long as possible, this time among **all** remaining marks. Use the [crowded column expansion](Equality.md) at cost at most $\lambda$ per group. If b groups were taken, the remaining marked degree is at most 511 everywhere. In that remaining hypergraph choose a witness whenever one exists, record it, and remove from the selection pool all marks meeting its union of at most five columns. Each choice removes at most $5\cdot511<2560$ marks. Every later chosen pivot has the same multiplicity as in the hypergraph just after grouping, since deleting by intersection always deletes all copies of a touched support. Thus the recorded family qualifies for the product argument. If there were h choices, the unselected survivors form disjoint aligned pairs. Hence $d\le512b+2560h$, and the total factor is at most $\lambda^{b+h}\le\lambda^{d/2560}$.

This is a stability estimate for the discrete part of the common realization. It makes no metric assertion on ordinary completions. It also holds after their optimization, so the [exact joint entropy budget](Closure.md) loses at least $d\log(1/\lambda)/2560$ in nats relative to the sum of the marked log prices.
