# Intrinsic weight five for ordinary HGP

**Stronger result from the final attack.** With $k\ge3$ and $D\ge 6$, the [standard-presentation conclusion](Five.md) holds for **intrinsic** check weight five,
\[
 N_{\rm HGP}(k,D;5)=\Theta(D\max\{D,kF_k\}).
\]
The following argument is a new written proof. It has had less review than [the all-fixed-weight exponent proof](Converse.md). The cutoff six includes the whole strict $d>5$ regime.

Use the active rectangle $I\times J$ of [Converse.md](Converse.md), including its intrinsic layer and column permutations. Write $b_q=B e_q$ for all columns, active or inactive. The nonzero words of $K=\ker B$ have weight at least $D$. We use **all** pure stabilizers of weight at most five, which span each sector. The displayed rows of $A$ and $B$ may be heavy. Write the X stabilizer as $(L,R)$ so $LB^T=A^TR$.

## Recover a connected layer graph

There exists an active column $q$ with $|b_q|\ge3$. Otherwise restrict $B$ to $J$ and apply the graphic obstruction of [Five.md](Five.md). For any such column, a short X stabilizer meeting it on $I$ must have one of two forms.

* If only that column occurs on $I$, at least three entries of $R$ are required by the row equation at any hit. Evenness down columns on $I$ now forces exactly two horizontal entries and exactly three vertical ones. Each of the three relevant columns of $R$ has one entry. The corresponding rows of $A$ are exactly the layer pair, with no other positions, by the equation on all layers.
* With another column $p$ present on $I$, evenness uses at least four entries. At least one entry of $R$ is needed, since the nonzero rows on $I$ have weight at most two and cannot be in $K$. The two layer pairs must agree. Otherwise, since the columns are distinct, nonzero, and their sum is nonzero, the two syndrome vectors $b_q,b_p$ are independent, contrary to $\operatorname{rank}(A^TR)\le1$. Here every $B$ column is nonzero because $d(K)>1$. The unique vertical position gives an exact pair row of $A$ and $b_q+b_p=e_t$ for one row index $t$ of $B$.

Define an edge on layers $i,j$ if **for every** active $q$ some short X stabilizer projects on that column on $I$ to $e_i+e_j$. This is exactly the set of distinct rows of $A$ supported on two sites in $I$. Necessity follows from the heavy column. For sufficiency any $|b_q|\le3$ works by a singleton $\Lambda$ at this edge. A heavier column has a partner as in the second case since the short generators span and the column projection is the whole even space on $I$. Use $\Lambda$ supported on both columns at this edge. Connectivity follows from the same spanning property at the original heavy column, since every projected generator there uses an edge.

## Find a spanning family of literal rows

Take as centers all centroids of spanning trees of this intrinsic graph. In a tree centroid every branch has size at most $|I|/2$. One exists by walking into the larger branch whenever one exceeds half. The set of all such centers is invariant. Let a short Z stabilizer have blocks $L=\Gamma B,R=A\Gamma$, and fix a center $i$ with $L_i\ne0$. Along any path from $i$ to a zero horizontal row on $I$, summing $R$ along the tree's pair rows yields a coefficient vector $v$ with $v^TB=L_i$. If there is at most one other nonzero horizontal row on $I$, two distinct branches each contain a zero, since removing any one branch and the center leaves at least two vertices for $|I|\ge6$. Then twice the minimum representation cost is bounded by $|R|$, by disjoint paths. If there are at least two other nonzero rows on $I$, a zero still exists, and even one path suffices since $|R|\le3-|L_i|$. In both cases
\[
 2\min\{|v|:v^TB=L_i\}+|L_i|\le5 .
\]
Thus if $|L_i|\ge2$ it is a literal row of $B$ of weight at most three. A singleton is a sum of at most two rows of $B$ and is necessarily on an inactive coordinate.

Let $\mathcal R$ be the set of distinct nonempty restrictions of these $L_i$ to $J$ across all centers and short Z stabilizers. It is intrinsic, has row sizes two and three, and spans the dual of $K|_J$. In fact at each fixed center the **full** projected rows span $\operatorname{row}B$ by the freedom of $\Gamma_i$. Distinct restrictions lift to distinct row indices, without any uniqueness assumption.

## Analyze high degree

Call a vertex $q\in J$ high if at least four members of $\mathcal R$ contain it. Consider the auxiliary graph on **all** positions of $B$ joining columns at Hamming distance one. The second X case implies a high vertex has a neighbor $p$. It cannot have two. Of four distinct restricted rows through $q$, at least two would contain $q$ and both neighbors, since each neighbor differs at only one row index. Both rows would then have exactly those same three entries, impossible. Likewise $p$ cannot have another neighbor, since along a path of length two the same argument leaves two of the four rows containing the entire path. So the pair is isolated.

At least one endpoint has column weight at most three. Otherwise, on **all** horizontal positions in $I$, each short X projection involving either endpoint involves both identically. This contradicts the unrestricted X projection, which is the whole even space independently for every column, including the inactive ones. Thus $|b_q|=4$, $|b_p|=3$, and the supports are nested with a single exceptional row $t$ containing $q$ alone of this pair. All four row indices through $q$ are represented by distinct restrictions in $\mathcal R$. In particular each is light and no other row through $q$ exists. There is one high endpoint per such pair. Different pairs have different exceptional indices, since coincident exceptional indices give a kernel word of weight four.

## Identify the deletion intrinsically

A high vertex's partner is active exactly when the second X case displays another active column. If active, it is therefore identifiable and the exceptional restricted row is the only one of the four missing that partner.

If the partner is inactive, fix a center $i$ and take two different neighboring layers $j,h$ in the centroid tree. The short X stabilizers hitting $q$ on layer pairs $ij,ih$ must both use the partner on those same pairs, and each has just one vertical entry on an $A$ row equal to its pair. Their supports **outside the active rectangle** intersect in exactly the one horizontal site $(i,p)$. This recovers that site by physical support alone, independent of parallel edges or the chosen neighbors. A projected Z row at this center through $q$ is a literal row as proved above. It misses that recovered site precisely for row $t$. If a particular center lacks a witness, take the union over centers. All four restrictions occur in that union and exactly one misses the partner in its witnessing row. Thus the exceptional restricted row is identified also in this case.

## Compress and prove the kernel

Delete every exceptional restricted row. For each high vertex with active partner, merge the two coordinates into a single coordinate representing their **sum**. For an inactive partner keep $q$ representing the same sum, since the other bit is zero on $K$. In remaining rows, replace each incident pair by one appearance of its new variable. This is well-defined because a nonexceptional original row contains both or neither. Every merged site has degree at most three, as do all unmerged sites. Drop duplicate or empty rows.

Here is the check that deleting rows did not add logicals. Work first with the full center projections, which span $\operatorname{row}B$. No projected singleton can be the inactive partner $p$ of a high vertex. Indeed $e_p$ is a sum of at most two rows, and pairing with $e_q+e_p$ shows it must use row $t$. That row contains $q$ but lacks $p$, so the other row also contains $q$ and would have identical active restriction to $t$, impossible. Nor can any singleton be an active coordinate.

Given a solution of the compressed equations, lift arbitrarily to both entries of each active pair realizing its prescribed sum. Set all inactive entries initially to zero. All nonexceptional center projections vanish on this lift. This includes the singletons just analyzed, and all projections with empty restriction. For the latter, a literal row meeting a pair would necessarily contain its active high vertex. Now add multiples of $e_q+e_p$ to correct the exceptional equations individually, since $B(e_q+e_p)=e_t$. This does not disturb any other literal row or any projected singleton. The corrected word annihilates all center projections, so belongs to $K$ and in particular vanishes on every inactive position. The prescribed sums survived. Conversely $K$ maps into the compressed kernel. The map is injective since no nonzero combination of the pair differences is in $K$, by the distinct pivots $t$.

The map is equivariant by intrinsic identification, so the compressed kernel still carries full GL. Every coordinate is active. For active pairs the three shared rows are distinct and light, so the two labels cannot coincide. If they did, any third entry would be inactive, giving just one common restricted row. Thus even their sum is a nonzero functional. As the group is transitive on nonzero kernel words the compressed code is one-weight. Its Tanner graph is connected by the same argument as before. The cubic graph bound now proves $|J|\ge(k-1)F_k/12$ and hence the claimed result. This proves the lower bound without an assumption about the original product list. The replicated example gives the upper bound.


## A control with 42 independent pivots

[The check](pivot_check.py) attaches a path with four new sites to each chamber site. A high site equals the first path site. Its sum with a fresh inactive bit equals each of the last three. This forces the inactive bit to zero. At each interval edge the standard X check on the high site has weight six. Adding the partner check reduces it to five, preserving the span. The [calculation](pivot_check.log) finds 42 distinct pivots. The compressed kernel retains dimension three at maximum incidence three. The six-layer interval formulas give length 3,731 and sector distances 148 and 6. This tests the classical compression and generator change.
