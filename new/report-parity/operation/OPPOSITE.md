# How much of the parity space can opposite answers share?

Restrict both experiments to the [same six-site geometry](TEN.md), each with ten labelled starting roles. Each whole list must be globally silent. One uses every site oddly, the other evenly. Fix the stated side of the original example and allow the opposite assignment to vary. Count the distinct ten-bit leaf parities attained by one common positive history.

**If all 120 ordered positive contacts between meanings occur on each side, the sharp maximum is 232.** One more parity rules out every opposite assignment satisfying those conditions. Both original tables attain this maximum against a suitable rival. In the maximizing witnesses the history can also leave exactly two possibilities among *all* labelled starting tables.

| Fixed side | Additional requirement | Sharp maximum |
|---|---|---:|
| L, bit one | Repeated inputs allowed | 368 |
| L | Every L contact occurs | 360 |
| L | Ten distinct rival inputs | 320 |
| L | Ten distinct rival inputs, every L meaning appears | 312 |
| R, bit zero | Repeated inputs allowed | 240 |
| Either | Both lists connected and spanning all six sites | 240 |
| Either | All 120 contacts occur per side | 232 |
| Either | All 225 joint meanings occur | 225 |

Each row has its own conditions. The limits concern a common history with the specified properties. No participant is assumed to know those properties. For the separate task of excluding rivals without an opposite-bit promise see [the general thresholds](CENSUS.md).

## Counting the candidates

Write $P$ for the all-ones vector on the ten roles. In the five-dimensional space $E$ of even subsets of six sites, write $J$ for the full set. Let $L,H$ denote the linear maps from role parities to subsets on the odd and even sides respectively. Thus $L(P)=J$ and $H(P)=0$. Temporarily allow the odd side to vary as well. Each actual product requires both images to be edges, meaning two-site subsets.

Pass to the 512 classes of role vectors modulo $P$. Put $X=L\bmod\langle J\rangle$. For each class with $X\ne0$, exactly one of its two representatives has an edge image on the odd side, since a two-site subset and its four-site complement occur together. For $X=0$ neither does. The even image is constant on the class. Hence the exact number of candidate parities is the number of classes with $X\ne0$ and $H$ an edge. Actual reachability can only decrease this count.

For fixed R its map $H$ has rank five, so at most $512\cdot15/32=240$ classes qualify. For fixed L, or for any connected odd cover, $X$ has rank four. Indeed a connected graph spanning all six sites generates every edge by adding along paths. Write $U=H(\ker X)$ and $k=\dim U$. If the even list is connected on $s$ sites, $H$ has rank $s-1$. Its image contains exactly $\binom s2$ edges. Removing the $X=0$ classes gives

$$
512\,\frac{\binom s2}{2^{s-1}}
 -32\,\frac{|\{u\in U: u\text{ is an edge}\}|}{2^k}.
$$

Here $X$ and $H$ act on the nine-dimensional quotient. Every $X$ fibre has size 32 and maps uniformly to a coset of $U$.

### Six sites on both sides

The formula gives at most 240. Suppose now every ordered meaning contact occurs on each side. Then every nonzero $X$ label occurs and $k\ge1$ by the ranks. The induced map from the four-dimensional $X$ space onto $E/U$ is surjective.

* If $k=1$, this map is an isomorphism. Each of the 15 nonzero cosets must contain an edge. There are only 15 edges, so each true meaning has a unique partner meaning, giving a bijection by coverage. All 120 contacts force this bijection to preserve the full comparison graph. The two initial tables would agree, which is impossible by the [length plus edge count formula](../access/RELATIONS.md).
* If $k=2$, a nonzero $X$ label maps to the zero coset, so $U$ contains an edge. The subtraction is at least eight.
* For $k=3,4,5$, color the sites by their images in $E/U$, assigning the reference site zero and the others the images of their edges to it. An edge lies in $U$ exactly when its endpoints have the same color. With at most four, two or one colors on six sites, at least two, six or fifteen pairs coincide, respectively. Again the subtraction is at least eight.

Hence 232 is an upper bound. Requiring all 225 joint meanings further makes the combined map to $E\oplus E$ invertible by [the span argument](CENSUS.md#the-480-vectors-and-the-common-225). Each joint meaning then has exactly one role parity, giving 225.

### Fewer sites on the even side, with L fixed

For **five sites**, the leading term is 320. If every L meaning appears, $k=0$ would require all 15 nonzero labels of a four-dimensional space to map bijectively to only ten edges. For $k=1,2$ the zero coset must contain an edge by the dimension drop, costing at least eight. For $k=3$ the seven nonzero elements of $U$ include at least two edges, since there are only five nonzero nonedges. For $k=4$ all ten edges occur in $U$. This proves the 312 bound.

With **three or four sites**, edge membership is exactly nonzero image in a two-dimensional space $Y$ obtained from $H$. For three sites use the full even space. For four quotient by its full set. The count is $384-32(1-2^{-j})$ for $j=\dim Y(\ker X)$. If $j=0$ then $Y$ factors through $X$ with a two-dimensional kernel. The three nonzero labels of that kernel would have to be missing from the L inputs. But the five missing edges 01, 02, 15, 24, 45 form a five-cycle, containing neither a triangle nor a perfect matching. These are the only three-edge sets summing to zero modulo $J$. Thus $j\ge1$, giving at most 368.

If $j=1$, the preimage of the zero coset of $Y(\ker X)$ in the $X$ space is a hyperplane. Each of its nonzero labels has only one possible nonzero $Y$ image, the same for all of them. The seven corresponding edges contain two that meet since a matching has at most three edges. These cannot act together on the even side, where their comparison is zero. Hence full L contact coverage requires $j=2$, giving 360.

A connected list on two sites has no positive pair. For disconnected even alternatives, no positive tree can cross components. Each component has at least two inputs by even degrees, or at least three with distinct inputs. The number of possible nonempty role subsets within components is at most $2^8+2^2-2=258$, or $2^7+2^3-2=134$ in the distinct case. Concentrating the inputs in a largest component maximizes the sum, since merging parts increases it and moving one from a smaller part to a larger part increases it. Distinct connected even lists with ten edges need at least five sites. These observations cover the remaining possibilities.

## Attainment and limitations

For the 232 witness aligned to L, use the rival list

$$23,\ 35,\ 05,\ 02,\ 24,\ 03,\ 04,\ 14,\ 12,\ 34.$$

[Opposite.lean](Opposite.lean) checks the two totals, distinctness of the rival inputs, the complement test and the count of joint edge images over 1,024 vectors, with repetitions of images counted. The [independent finite calculation](opposite.py) gives all lists in five-bit mask notation and builds every claimed parity by legal additions from earlier ones. It checks that no candidate was missed. The 232 parities there project to 58 joint meanings. The 960 compatible ordered joint contacts cover all 120 in each projection. The span of the successful act equations has rank 44 of 45. The [same replay](logs/opposite.txt) checks the corresponding witness aligned to R.

One can actually perform all these contacts. For each compatible pair of parities use present representatives, skipping a product already made, since its contact has then occurred. No new parity outside the closure is needed. [Synchronized continuation](TOGETHER.md) realizes all remaining common constructions indefinitely. These closure, projection and rank checks use Python. The upper bounds and application to the original permission semantics are hand proofs. The example of [optimal per-individual balance](BALANCE.md) uses the stronger 225-joint-meaning condition and its own two input lists.
