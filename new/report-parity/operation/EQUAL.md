# Can the number of available acts reveal the bit?

**Sometimes the very first count suffices. In a different geometry the counts can agree forever, even when only the intrinsic bit remains undecided.** Counting separately at each starting role changes the answer again.

Use the [accumulating record](FAIR.md) with fresh starting roles, positive pairs permitted, retention of both parents and no repetition of an ordered construction. A count is additional information one could ask about that record. It is not a new operation performed by the expressions.

## What the count measures

Let $E_k$ be the number of unordered positive pairs among all individuals present after $k$ acts. The number of ready ordered pairs is

$$A_k=2E_k-k.$$

Each positive contact contributes two orders, and each past act has permanently used exactly one of those orders on its particular two operands. If the [charge formula](../access/RELATIONS.md) applies to the original list of $n$ roles, its bit is $n+E_0$ modulo two. Even $A_0$ modulo four suffices. So does $A_1$ modulo four, since the first product meets an even number of initial roles by global silence. This immediately separates the [ten-position examples](LAST.md).

Now take the other case of that [same classification](../access/RELATIONS.md), the pairs on **eight sites**. These are the attained meanings of the [complete seven-name example](../access/native/RELATION.md). Write 03 for the pair of sites 0 and 3. Two pairs meet when they share exactly one endpoint, with product their symmetric difference. A list with every site used evenly gives a globally silent relation of bit zero, and a list with every site used oddly gives one of bit one.

## Smallest examples with equal counts throughout

| Size | Bit one | Bit zero |
|---|---|---|
| 7 | 47 04 05 46 23 03 13 | 04 23 17 12 07 03 04 |
| 8 | 27 37 56 34 04 14 57 35 | 16 35 25 14 37 27 56 45 |

All four internal tables are connected. The two seven-role lists each have nine unordered contacts. The eight-role lists have twelve each. In each row the last two positions meet on both sides. Those two meanings and their product have the same three degrees against the starting list, respectively $(4,2,4)$ and $(4,4,4)$. Use only these two positions and their descendants. Every product stays in the triangle, and all triangle comparisons agree. Thus each new entry adds the same number of positive contacts on both sides forever. For example, repeatedly combine the latest result with the last position, beginning with the penultimate position. These small witnesses allow some roles to sit out.

Seven roles are necessary because an odd cover uses all eight sites and connectivity requires at least seven edges. The bit-zero list on seven roles has a repeat. With distinct meanings eight roles are necessary. Indeed the initial contact count is $\sum_v\binom{d_v}{2}$ for site degrees $d_v$. Modulo four the contributions for $d_v=2j,2j+1$ are $j,-j$ respectively. Hence for an even cover the count is $n$ modulo four, and for an odd cover it is $4-n$. They differ at every odd length. These minima are for connected relations in the eight-site geometry, with the whole list as the relation.

## Equal counts, full participation and just two possible tables

Here is a stronger example with 22 distinct starting meanings per list, aligned in order.

```
L  04 05 06 07 12 13 14 15 16 17 23 24 25 26 27 34 35 36 37 56 57 67
R  04 23 06 07 27 12 67 15 05 17 13 24 57 26 36 34 35 03 47 56 14 37
```

Each is connected with 102 positive contacts. Start with all 28 site pairs. L leaves out two three-edge stars covering the eight sites, R leaves out a six-cycle. Thus L has all degrees even and R all odd.

The [finite replay](equal.py) gives a common history whose positive acts alone have rank 230 in the 231 unknown entries of a symmetric zero-diagonal table by step 852. By [the equation for a positive act](LAST.md#why-44-is-optimal) at most two tables survive. Both L and R work and differ. At every stage, including before the first act, the total numbers of ready ordered pairs agree. The history extends forever with this equality and the following properties.

* Every one of the $28^2=784$ joint meanings occurs without bound.
* Every ordered pair of individuals positive in both histories eventually acts. In particular each individual can meet every independently prescribed compatible pair of partner meanings in both orders arbitrarily late.
* The number of immediately distinguishing partners for **every** individual tends to infinity. Still neither side performs a distinguishing act. Every later stage remains compatible with exactly the same two tables.

### Constructing the history

A joint meaning is a pair of edges, one per experiment. For a joint meaning $z$ let $N(z)$ count its present representatives and $W(z)$ count all ordered positive parent pairs producing it on both sides, including spent pairs. This last count sums $N(a)N(b)$ over the possible ordered joint decompositions $a+b=z$. At most $N(z)$ such pairs have been spent. Thus $W(z)>N(z)$ suffices to produce another fresh tree of type $z$.

1. Append the missing edges, pairing these two lists and using them in reverse order.
   ```
   L  01 45 02 46 03 47
   R  01 45 02 46 25 16
   ```
   The omitted lists in their displayed order have identical successive increments $0,0,1,1,2,2$ of internal contacts. Each edge has twelve positive neighbours in the full collection, so filling the lists in reverse adds identical contact counts to the two records. The replay verifies the required positive parents.
2. Now each side has one copy of every edge. Whenever both sides have the same uniform multiplicity, choose a permutation $g$ of the sites and append all 28 joint meanings $(x,g(x))$, one per edge. Throughout this block the two **multisets** of meanings correspond by $g$. This keeps contact counts equal at every step, regardless of the order within the block. The initial position pairing itself need not be given by $g$.
3. Run one block for the identity and one for each of the 28 transpositions. The script specifies the order and verifies that each output has fresh parents. After these 818 acts each edge occurs 30 times per side. The finite check gives $\min_z(W(z)-N(z))=24$ over all 784 types.
4. Repeat rounds of 56 permutation blocks. The site permutations are $x\mapsto ax+b$ on the eight-element field with $a\ne0$. Any ordered pair of distinct sites can be sent to any other in exactly one way. Hence each ordered pair of **edges** occurs twice per round, once per matching of endpoints. The script independently checks these multiplicities using binary polynomials modulo $X^3+X+1$.

At the beginning of round $r$, starting at zero, each multiplicity has grown by $2r$ from step 818. There are $12^2=144$ ordered decompositions per joint type. Thus $W$ has grown by at least $144(2r)^2$. Within this round $W$ never decreases, and before a required output its $N$ has grown by at most $2r+1$. The strict surplus persists for every round. This proves availability indefinitely.

The script makes specific fresh choices for the first 2,386 acts, checking the actual operands, every contact count and the equation rank. Thereafter, for each required output take the earliest unspent suitable ordered parent pair by sum of birth indices, breaking ties by the first index. Each given pair has only finitely many predecessors and its output recurs forever. Hence every joint positive pair eventually acts. This enumeration witnesses existence of a legal history. It adds no rule to either world.

From round $r$ onward every individual has at least $12\cdot16\cdot 2r=384r$ one-sided partners in each direction. There are twelve choices meeting one coordinate and sixteen choices missing the other. None of those ordered products on those individuals can have been spent in a shared history. Repeatedly meeting equivalent meanings through other partners never removes these options.

### Equal probabilities along the path

If one **additionally** chooses uniformly from ready ordered construction pairs, the probability of any particular feasible prefix of length $m$ is $\prod_{k<m}1/A_k$. The two assignments therefore give equal probabilities to each finite prefix constructed above. This does not imply equality of the two probability laws, or positive probability of following this particular infinite path. For example, their sets of possible first acts differ. Along the constructed path the fraction of the ready menu on either side that would immediately rule out the other tends to $16/28=4/7$. Indeed the joint multiplicities are all $2r+O(1)$ throughout round $r$. For each individual, of the $12\cdot28$ types meeting it on one side, precisely $12\cdot16$ miss it on the other. Subtracting all spent pairs changes the total by only a linear term in the record length. The full positive menu grows quadratically. No probabilistic selection premise enters the counterexample.

## A small amount of extra local information reverses the conclusion

Suppose one also knows, after every step and initially, the **parity** of the number of ready outgoing acts at each original position. If every original ever acts with a nonleaf, the history and those parities determine the entire initial table.

When a product $t$ is added, the change at position $i$ is $B(i,t)$ minus one if $i$ was the first operand, otherwise just $B(i,t)$. The history identifies that operand. Thus the parity changes recover every new product's complete comparison column against the original positions. At the first act of an original $j$ with a nonleaf $u$, both $u$ and their product already have recovered columns as soon as the step finishes. XOR of those two columns gives the column of $j$, by bilinearity in either operand order. Recurrent participation implies this finite condition because only finitely many original pairs can be used. Even the counts at the original positions alone suffice, with no monitoring of later individuals' own menus. These separate parities are additional data that total counts do not supply.

[Reproduction](equal.py) · [Output](logs/equal.txt) · [Operational study](README.md). Run `python3 -IB equal.py`. The finite checks are Python calculations. The infinite extension, probability comparison and minima use the hand proofs above. See the additional checks below.

## Exactly what remains after the separate parities

Here is a sharper reconstruction test if the candidate family is **all** symmetric zero-diagonal tables on the given roles. Draw a graph on original roles, with an edge whenever those two original individuals acted together. Include isolated vertices. Mark every component containing a role that acted with a product. Write $c$ for the number of unmarked components and $w\in\mathbb F_2^c$ for their size parities.

The dimension of the remaining ambiguity in the initial table is

$$
\begin{cases}
\binom c2 & w=0,\\
\binom{c-1}2 & w\ne 0.
\end{cases}
$$

The number of compatible tables is two raised to this dimension. For example two unmarked components leave just one unknown entry between components when both have even size. One odd size suffices to settle that entry.

To prove it, let $D$ be the difference of two candidate tables. Equality of all outgoing parities means $D\mathbf 1=0$ initially and $Dp=0$ for every product parity $p$ subsequently added, by the single-step formula above. Hence the columns of $D$ at any two original roles that acted together are identical. The column of an original that met a product vanishes by adding back that product's column. Thus $D$ is zero on marked components, zero within a component by the silent diagonal, and constant on each pair of unmarked components by symmetry. It reduces to an alternating matrix $J$ on those $c$ components, with $Jw=0$.

Conversely any such $J$ works. Every directly interacting pair of leaves has zero difference in its comparison and identical difference columns. Induct along the history. Whenever a product is used its difference column is zero already, and if it meets a leaf that leaf is in a marked component. Hence every contact and new zero column is preserved, along with freshness and all parity data. The matrices $J$ are precisely alternating forms on the quotient by the span of $w$, giving the count. This argument is about candidate tables. Extra geometrical constraints can reduce their number.

For length plus edge count modulo two, the residual change is the sum of $J_{ij}$ over pairs of **odd** unmarked components. Restricting to these components gives an even-degree graph by $Jw=0$. Thus this numerical answer is forced exactly when there are at most two odd unmarked components. With three or more, the triangle on any three toggles it. Identification with an intrinsic bit still requires the [charge hypothesis](../access/RELATIONS.md).

## Additional checks

[LocalCounts.lean](LocalCounts.lean) formalizes the cumulative XOR for a role, the single-step identity, recovery of new columns and propagation through the marked components (`History.full`). It uses [formal role vectors](Support.lean). The interpretation as a ready count uses a duplicate-free original history and universal positive permission. A distinct product accounts for each spent pair. The dimension formula and the infinite construction use the hand arguments above.

[Counts.obl](native/Counts.obl) checks the 28 edge signatures on seven seeds, both silent totals, and the six paired products filling the banks. [The checker](native/counts.py) decodes the outputs and checks the first seven ready counts. It may choose different legal parents for a required output than the long Python replay. Either choice gives the same counts by the output multiset. [Native log](native/counts.log) · [export limitations](INDEX.md#native-checks).
