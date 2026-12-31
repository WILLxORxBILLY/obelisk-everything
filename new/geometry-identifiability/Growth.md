# Three growing families

[Eight-point theorem](README.md) · [Observation models](Prices.md) · [Executable checks](growth.py)

## 1 · Quadratic cost with only one generated algebra

For $a\ge1,b\ge2$ take a hub $h$, $a$ row sites $x_i$, $b$ column sites $y_j$, with a private pendant $p_v$ at each of those $1+a+b$ vertices. Connect the hub to every row and column. Optional row-to-column links form an $a\times b$ binary matrix $M$ of **even row sums**. There are $n=2(1+a+b)$ sites. This construction stipulates an actual finite family, with no assumption that an arbitrary observed geometry has these roles.

**The same register.** The alternating Gram matrix in core and pendant order is
$$\begin{pmatrix}C&I\\I&0\end{pmatrix}.$$
Its kernel is zero by the second block and then the first. In the all-zero frame replace
$$x_i\mapsto x_i+\sum_{j:M_{ij}=1}p_{y_j}.$$
These are independent triangular changes. Pairing toggles just the indicated links. Even parity keeps the seed charge one. Charge alone is insufficient to conclude generation.

**Explicit positive synthesis.** Divide the ones in each row into disjoint pairs. For one pair with both links absent let $x$ be the current row, $y,z$ the two columns and $p_y,p_z$ their pendants. With the first item as payload, turn successively by the remaining items in
$$h,\ x,\ y,\ z,\ h,\ p_y,\ y,\ p_z,\ z.$$
Every turn hits. The result is $x'=x+p_y+p_z$. For the reverse with both links present the sequence is
$$h,\ y,\ z,\ x',\ p_y,\ y,\ p_z,\ z,\ h.$$
Again every turn hits and the result is $x$. These claims follow by XORing the earlier terms and pairing each next actor with that sum. The eight-slot checks in [EvenRow.obl](native/EvenRow.obl) and [growth.py](growth.py) are independent of all other sites. At each replacement both frames generate each other, hence all $2^{a(b-1)}$ numbered possibilities generate the exact same concrete population. This proof does not invoke a general transvection-group classification.

**Optimal adaptive discrimination.** Supply named *roles* and their stable pair-query addresses, with the matrix hidden. A role address does not supply the profile occupying it. All core distances are 1 or 2 between distinct vertices. The only variable ones test single entries of $M$. Adding a pendant endpoint adds its fixed step, with the direct parent-child pair handled in the same way. Thus every contact or distance answer is constant or a function of a single entry. Even if only the shape modulo all port renamings is requested, follow the all-zero transcript. Leaving two entries untested in a row permits both to be toggled. The alternative has two more links, so even the unlabelled geometry differs. The exact worst-case price is therefore
$$\boxed{a(b-1)}$$
for either interface, adaptive or fixed. Reading all but one entry per row suffices by parity. With heterogeneous nonnegative prices per informative entry use the cheapest way to read each entry and omit a most expensive one per row. This lower bound still holds because it applies on the single zero transcript. Choosing $a,b$ comparable makes acquisition quadratic in $n$. There are at least $2^{a(b-1)}/n!$ distinct unlabelled shapes, since one orbit has at most $n!$ presentations. A bound of $n$ bits per state or one bit per independent contact cycle would therefore have no general justification.

## 2 · Complete growing fibre with a different closure

Take the even-weight subspace on $n+1$ letters, $n$ even and at least four, with the binary dot product. Its restriction is alternating and nonsingular. Take as generated profiles all two-element subsets. Two distinct profiles compare positively exactly at a common letter. Their positive sum is the edge joining the other two letters.

Any spanning tree on the letters is a basis. Leaf stripping proves independence and successive joins along paths generate all pairs. Conversely a cycle is a dependency and a missing component blocks generation. So **every** frame is a spanning tree. The place geometry is its line graph. A path gives a row, a star gives the complete graph. The generated set and ambient quadratic reading $q(x)=|x|/2\bmod 2$ agree throughout. Polarization gives the dot product.

The lawful unpinned group is the permutation group of the letters. Indeed the largest cliques of intersecting two-subsets are the stars of size $n\ge4$. A non-star clique is at most a triangle. Permuting stars recovers a permutation of letters, and every two-subset is determined by its two stars. The quotient is precisely unlabelled trees on $n+1$ letters.

If authenticated places force a forest with component sizes $s_1,\dots,s_c$ including isolated letters, the exact number of named completions for $c\ge2$ is
$$ (n+1)^{c-2}\prod_i s_i.$$
Contract the components. A tree on the components has $\prod_i s_i^{\deg(i)}$ ways to select the original endpoints. In the Prüfer word each label occurs $\deg(i)-1$ times. Summing over all words gives the formula. For $c=1$ the answer is one. A cycle in the forced data is impossible. Divide by the stabilizer action on completions for unpinned targets, accounting for stabilizers of individual trees.

## 3 · The same complete local-turn library on arbitrarily large cubes

For odd $d\ge3$, put $n=2^d$ and use the ordinary $d$-cube as the basis graph. Its adjacency matrix $A$ has $A^2=I$ in binary arithmetic. Each vertex has odd degree and different vertices have either zero or two common neighbors. Define the dual basis by $f_i=\sum_{j\sim i}e_j$. The resulting Gram matrix is $A^3=A$. To produce $f_i$, start at $e_i$, add each neighbor by a positive hit, then remove the center by the last positive hit. The neighbors are pairwise silent and $d$ is odd. Repeating the construction on the dual returns the original basis. Thus generation agrees in both directions.

By the bipartite support argument in the [main proof](README.md), a nonsingleton local axis uses at least three vertices in one part. They have at most one common neighbor. Its odd neighborhood must therefore be one vertex. Since $A^{-1}=A$, the axis is precisely that vertex's neighbor sum. Conversely each such sum is local. Both bases have the very same complete local library of $2n$ profiles. They have disjoint named rosters. This gives an unbounded ambiguity of **which profiles are sites** with the frame shape fixed. The two displayed frames are equivalent under an unpinned lawful renaming, so this alone is no ambiguity of abstract shape. The eight-frame count in dimension three is not extrapolated.
