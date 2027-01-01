# B · Descent to the original grades

## Theorem 3 · All targets of each mounted chart

The charts come from [15, C](../15/Completions.md) and the [actual two-pass and three-pass reconstruction](../14/Reference.md). Use the resident comparison matrices, not a Euclidean inner product. At rank six take $G=(0,45,13,42,58,52)$. At rank eight use $G=(0,228,196,227,163)$ followed by one row of the table below. An actor is the XOR of two distinct columns. For **every** target grade $t$ in the ambient space and any two disjoint actors both hitting it, require equal final index and opposite signs. Within a fixed chart this needs exactly two indices at six and four at eight. The all-target statement is conditional on the ability to present the target, including grades beyond the U8 wall.

| Chart | Appended columns | Selector mask | Comparison anchor |
|---|---|---:|---:|
| Six | 52 after the six-rank parents | 6 | 24 |
| Early U8 | 1,184,217 | folded | none |
| Centre 55 | 1,62,176,184 | 131 | 87 |
| Centre 86 | 1,95,209,217 | 147 | 54 |
| Centre 105 | 62,95,238,230 | 144 | 9 |
| Centre 231 | 176,209,238,104 | 30 | 135 |
| Centre 239 | 184,217,230,104 | 152 | 143 |

The selector $l$ satisfies $l(g_i)=1$ on all nonzero columns and is implemented by comparison with the indicated anchor. Thus the full internal frames of [14](../14/Reference.md) suffice to construct this selector. Write the occupancy vector
$$v_i=B(t,g_i)+l(t).$$
A hit by $ij$ occurs exactly on unlike bits. Direct substitution shows a hit toggles precisely these two bits. This is true for an actor containing zero as well. The selector is an internal comparison and does not certify physical identity.

### One spectator formula for all occupancies

Use the [15 affine compiler](../15/state.py) on each column list. It gives one tag $(x_e,y_e)$ per actor and bits $c_{e,j}$ per spectator. On moving from smaller to larger letter of $e$, update
$$(p,s)\mapsto(p+x_e,\ s+y_e\cdot p+\sum_{j\in S\setminus e} c_{e,j}).$$
On a decreasing move add $y_e\cdot x_e$ to the sign as well. These are true inverses. In a square with disjoint actors $e,f$ the two visits to $e$ have exactly the same spectators except that the position occupied on $f$ changes. Their net spectator contribution is the sum of the two corrections on the ends of $f$. Similarly for $f$. The shift contribution is the same symplectic pairing as at two endpoints. Hence the **entire two-endpoint return is preserved**, for any prescribed table admitting this fixed-actor tag form. Spectator contributions are evaluations of a linear functional of the current occupancy. There is no enumeration of the other endpoint sets at execution.

### Early U8 and the quotient

Here the seven nonzero columns sum to zero. A selector equal to one on all seven is impossible. Instead use $v_i=B(t,g_i)$ so $v_0=0$. A move involving zero toggles both endpoints and also complements the whole word to restore $v_0=0$. Away from zero it is the ordinary move. In particular complementary four-subsets describe the same occupancy class. The formula on its own can give the wrong order sign after normalization.

Let $m$ be the all-ones eight-bit vector. A reversible change of representative is
$$J(v,p,s)=(v+m,\ p+2,\ s+(p\cdot1)+(v\cdot80)).$$
Integers in dot products stand for their binary masks, low bit first. The transformation squares to the identity because 80 has even weight and $2\cdot1=0$. For an increasing or decreasing hit on $e=ij$, commutation with the displayed update is equivalent to
$$ y_e\cdot x_e+\sum_{r\notin e} c_{e,r}+x_e\cdot1+y_e\cdot2
      =80_i+80_j.$$
Indeed complementation reverses direction and switches every spectator. The index offset changes the character by $y_e\cdot2$, and the two evaluations of the sign in $J$ differ by $x_e\cdot1+80_i+80_j$. [The replay](mount.py) verifies the 28 identities directly for the fixed table. Apply $J$ whenever the new mask contains zero. Since the operation commutes with the unfolded updates, any sequence of intermediate normalizations agrees with one normalization at the end. This proves descent, including arbitrary histories.

**Minimal-length failure without the correction.** Take $t=1$, initial mask 222 and index and sign zero. Use actors $01$ and $25$ in the early list, grades 228 and 197. Complementing the mask alone sends both paths to $(6,1,1)$ in mask, index, sign notation. With $J$ they give $(6,3,1)$ and $(6,3,0)$. Two moves are the first possible order comparison. This counterexample also rules out interpreting the missing selector as an innocuous relabelling.

[All-target enumeration](mount.json) gives 2,880 input comparisons at rank six, 107,520 early at eight and 193,536 on each of the five full charts. Both orders and inverse moves are checked. Lower bounds already follow by restriction to distinct two-letter targets, which retain the original action. The charts have different tables in this test.

## Theorem 4 · One transition rule for all six charts

Now require a **single** controller for the early U8 and all five replacement panels on their pair targets. A move supplies only the two actual grade values and the incoming signed state. Even the chart index is unavailable. There are 70 distinct target grades, 810 unordered transitions, 2,100 requested squares counting occurrences, and 1,545 distinct square boundaries. The exact minimum remains four indices. This is a stronger compatibility condition on a smaller target domain than Theorem 3.

**Why local ordering fails.** At grade 216, label the moving endpoint on the three transitions to 217, 185 and 8 by bits $a,b,c$. Chart coordinates may be flipped afresh at every grade in each chart. In the early chart $216=1+217$ and the first two transitions move opposite endpoints. Thus $a\ne b$. Centre 86 also writes $216=1+217$ but moves the same endpoint on transitions to 217 and 8, so $a=c$. Centre 105 writes $216=62+230$ and moves the same endpoint on transitions to 185 and 8, so $b=c$. The plus signs are XOR. These three constraints are inconsistent, and deleting any one makes them consistent. The [six incidences](joint.json) give the explicit witness. A globally consistent binary labelling of the moving endpoints cannot implement the repair.

### Constructive certificate

The replacement uses one sheet bit $p$, one internal bit $u$ and sign $s$. For an edge addressed in increasing **numerical grade** order, retain one sheet switch $z$ and two triples $(x_p,y_p,k_p)$. The rule is
$$(p,u,s)\longmapsto(p+z,\ u+x_p,\ s+y_pu+k_p).$$
In reverse, choose the triple at $p+z$, undo the shift and evaluate the character on the restored bit. This always commutes with sign flip. Only seven settings per edge are used, or 5,670 uncompressed configuration bits. This is distinct from the two mutable index bits. No minimality of configuration size is claimed.

Here is an elimination construction of the settings. The [source](joint.py) specifies every ordering and [the table](joint.json) permits direct verification without relying on the search.

1. Choose a binary edge column $z$ with zero sum around each square and each triangle moving one endpoint with spectator fixed. For the latter impose one spectator per triple. Set sum one on the exchange loop $ij,jk,ik$ on the first three letters of each chart. Eliminate using the highest available pivot, setting free variables to zero. The 672 independent square constraints have rank 739 after the extra tests. Within each chart propagate the meaning of the sheet from the first pair. The assignment is checked along every side. It is local to a chart.
2. Follow each square from each starting sheet, producing paths on 1,620 lifted edges. Find two binary edge columns $x,y$ summing separately to zero on these lifted squares. On each lifted moving triangle use the local sheet to tell which endpoint moves. Give the period vector $(1,0)$ or $(0,1)$ accordingly, with the following exception. Mark every pair within each of the triples $(1,184,217)$, $(95,238,230)$, $(209,238,104)$ of **column values**. If the moving triangle contains an odd number of marked pairs, set its period to $(1,1)$ for either sheet. This lets the incompatible descriptions agree on the projected period. These are construction choices, without a minimality assertion about the marks. The system has rank 1,479 and is consistent for both coordinates.
3. Traverse each lifted square with central settings zero, accumulating the sign with the true inverse convention. Require the four unknown central settings to sum to one plus that sign. This last system has rank 1,347 and is consistent. Elimination returns one fixed table. A square then restores both internal bits and flips sign for every incoming input. Alternatively apply the stored operations directly as the final verifier does.

That direct check covers **16,800 signed face inputs**, including inverse checks on the way, and every transition is used. Removing the central settings fails on 8,600 of these inputs (see the six per-chart counts). The lower bound follows from any single nine-letter chart. A local exchange can now be inserted into a longer mixed trace, even with subsequent transitions described by other charts. Its sign difference passes unchanged through the suffix because the map on a shared transition is identical and sign-equivariant. This concerns square substitutions and their compositions. Unrelated closed walks need not have scalar return.

The two theorems have deliberately different quantifiers. The table common to six pair panels is proved on those panels. The all-target controller handles one fixed chart at a time. Neither theorem supplies the occurrence of a move or an authenticated sign read.
