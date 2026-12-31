# Two samples can still cost linearly many shared products

[Report 14](REPORT.md) · [W1–W5 contract and clock](../issue/WINDOWS.md) · [One-point precedent](../issue/BARRIERS.md) · [Lean](Packets.lean) · [Generator](matching.py) · [Exact data](matching.json)

## M1. An exact price

At the first binary fork ($m=1$), let $r\ge6$, $h=4r+6$, $n=h+1$, $\delta=1/(4n)$. The two rows on suffixes $(a,b,x,y,u,v,w)$, with two tags, four $r$-vectors and four guard bits, are

$$
P=a+x\cdot y,\qquad Q=b+u\cdot v,\qquad G=\bigwedge w,\qquad
F_0=a\lor b,\quad F_1=P\lor Q\lor G.
$$

Sums in tags are binary XOR. With uniform inputs the two densities are $3/4$ and $49/64$. The source is half dense with a separated leader ($1/64>\delta$). This is an actual prefix tuple. For one W1 item let $X_i,Y_i$ denote the points for rows 0 and 1. Only the mixture over positions has to be uniform on each side. Extra uniform coins of any finite length, arbitrary dependence and a flag of failure probability at most $\delta/4$ are allowed. Valid false wins occur if row 0 has strictly more successes for widths two or four.

**The least number of shared binary products to form all points of a blocking item at width two is $r-2$. At width four it is zero.** We count the entire point generator in the [original XOR/product model](../../Algorithm.lean), allowing all affine operations free. Flags and row evaluations solely for comparison are outside that price. Any access to them to choose points is charged. The lower bound even allows a different fully informed circuit for each arity. A polynomial menu of cheaper width-two items cannot help because at least one item must actually block.

**Construction.** Draw uniform independent suffix variables except omit $u_r$. In $Y_i$, for $i=0,1$, set $u_r=i$, flip $a$ by $i$ and put

$$ b'=b+\sum_{j=1}^{r-2}u_jv_j+i v_r. $$

Use the partial sum once. The mixture is uniform by the invertible triangular tag change. The two $P$'s are opposite, and both $Q$'s equal $b+u_{r-1}v_{r-1}$. Give $X_i$ tags $(u_{r-1}+i,b+i v_{r-1})$. Use the other coins excluding these three source bits and two extra fresh bits to complete the $h-2$ nontags. For each fixed $i$ its tags are fair and independent of the rest, so $X_i$ is uniform. The number of $X$ failures is $[b=u_{r-1}v_{r-1}]$, exactly the number of unguarded $Y$ failures. The guard can only improve row 1. At width four take a common uniform point and cycle both tags through all four XOR offsets on both sides. Both rows then have one unguarded failure.

**Reversal.** Merely flipping $a$ on the identical points in both rows at width two fails on $b=1,Q=0,G=0$, probability $15(1-2^{-r})/64$. It leaves two successes against one. The guard and the flags cannot repair this alignment.

## M2. Proof against all point generators

Write $K_i=[F_0(X_i)=0]$, $C=1-K_0-K_1$, $H_i=[P(Y_i)=Q(Y_i)=0]$. Then $\mathbb E C=1/2$. With $s$ products partition the random tape by fixing one nonconstant affine operand at each unresolved product in topological order. This leaves disjoint uniform affine cells of codimension at most $s$ on which all points are affine.

On each cell each $Y_i$ has affine image of codimension $c\le s+1$. Indeed each unconditional atom has probability at most $2^{1-h}$ by mixture uniformity. The cell has mass at least $2^{-s}$ and maps uniformly onto its image. Write $c_P,c_Q$ for projection codimensions in the respective disjoint tag-and-dot blocks. Then $c_P+c_Q\le c$, by containment in the product of projections times the guard space.

Against **every** affine sign on this cell, correlations of the three signs of $P,Q,P+Q$ are at most, in absolute value,

$$ 2^{c_P-r},\quad 2^{c_Q-r},\quad 2^{c-2r}.$$

Indeed the polar forms have ranks $2r,2r,4r$. Restricting to codimension $d$ loses at most $2d$ by deleting rows and columns in adapted coordinates. Affine pullback onto the projected image preserves this restricted rank. Squaring a quadratic sign average gives the average over translations of its derivative sign average. This vanishes off the polar radical by linear cancellation. The squared magnitude is thus at most the radical fraction, also after adding an affine phase. This argument includes deterministic and unequal image sizes.
Expand $C=1/2-(1/4)\sum_{j=1}^6\chi_j$ using the three nonconstant tag characters per $X_i$. Expand each $H_i$ as a quarter times one plus the three signs. The constant $1/2$ of the first expansion against each nonconstant sign cancels **globally after summing both positions** by uniform mixture and free tags. The term against the ones uses $\mathbb E C=1/2$. Each remaining character is affine on each cell. Since $2^{c_P}+2^{c_Q}\le2^c+1$, summing the twelve contributions gives

$$
\mathbb E[C(H_0+H_1)]\ge
\tfrac14[1-3(2^{s+1-r}+2^{-r}+2^{s+1-2r})].
$$

Replacing $H_i$ by actual failures loses at most $\sum_i\mathbb E [G(Y_i)H_i]=1/32$, again using the mixture. If $s\le r-3$ the resulting expectation is at least $1/32-15/(16\cdot 2^r)$. Pointwise, the integrand is at most twice the indicator of a strict false win. Hence its probability before flags is at least

$$1/64-15/(32\cdot 2^r)\ge17/2048>1/128>\delta/4.$$

Even a flag with free computation cannot erase all such wins. [Lean](Packets.lean) checks the two finite identities, pointwise domination, last numerical inequality and sorted comparison. The rank and correlation argument is a written proof.

## M3. How much does the solver see?

The generator serializes **both** ordered tests sharing their samples, counting the two rows by unary thresholds. On this family exclusively, the winning row wins with probability $L/64$ at width $L=2,4$. Thus $R=\min\{j:(1-L/64)^j\le1/2\}$ independent trials suffice, with first successful row enabled and blank otherwise. Dependence between the orders is harmless. At $r=6$ the source has 31 bits of input and 1,748 bits of syntax.

| Width | Shared products for points per trial | Trials | Query coins | AND | NOT | Literal bits |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 22 | 682 | 3,720 | 4,404 | 174,038 |
| 4 | 0 | 11 | 330 | 3,522 | 4,316 | 155,612 |

These are actual counts in the [binary serialization](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization), including lowering XOR to ordinary gates. Reconstruct with [matching.py](matching.py). It parses every result back, hashes the literal strings and checks all 49,152 tapes of the two reduced $r=2$ controls. Only the algebraic construction uses this smaller rank. The lower bound starts at six. No general solver implementation is used in this test. With $D_1$ one could discard row zero here, but these known densities already give that deletion. The bound concerns the comparison architecture, leaving other syntax-aware algorithms unrestricted.

## M4. Robust converse, arbitrary fixed $m$

For the **universal** W1 task even requiring exactly two samples, distinct on each side when possible, with one flagged item per ordered pair, has exactly the strength of $\mathrm{prBPP}=\mathrm{prZPP}$. The same is true with one point. This statement concerns total polynomial clock, without a cap on products.

Forward, use W3's padded circuit and complementary rows. Independently repeat each item $4D\lceil\log_2(2M)\rceil$ times for $D=4mn$ and $M$ tests. Each leader item passes on at least $\delta/4$ of all tapes by the preflag mean gap, threshold $\delta/2$ and flag allowance. The blocked losers can never qualify. This gives zero error with answer probability at least half, **before** any exclusion call.

Reverse, construct the disjoint packets of [W3](../issue/WINDOWS.md#w3-exact-strength-without-assuming-exclusion) with common length the lesser of $2^h$ and the next power of two at least $16D(h+1)$. Its flagged estimates to $1/(32D(h+1))$ use failure at most $\delta/(16L(h+1))$ each for at most $4Lh$ adaptive estimates with fresh coins. Each valid packet is within $\delta/16$ of its true row mean. Keep all tokens even on failures. Sort successes first within each packet, tie-breaking by original token. Draw a fresh common uniform rank and also its cyclic successor. Both ranks separately are uniform conditional on the packets, so the preflag marginals are exact. The points on a side differ unless the entire suffix space is a singleton. On every valid tape a separated leader has more successful tokens. Neither rank can register an opposing advantage. Keep the same flag. The first rank alone also works. Sorting and selection add $O(L^2(h+\log(L+1)))$ gates by compare and swap. All the internal evaluations and the W3 construction still count.

Thus under the explicit $D_m$ hypothesis these universal tasks are equivalent to $S$ and C2 capacity production by [W4–W5](../issue/WINDOWS.md#w4-conservative-capacities). For general prefixes without a separated leader the query may be illegal. Any deletion costs at most $\delta$ then, and $mn$ such losses leave at least $1/4$ starting from half. The final words must still be evaluated. This converse constructs a new generator under the stated hypothesis. It does not shrink an arbitrary given packet item for free.
