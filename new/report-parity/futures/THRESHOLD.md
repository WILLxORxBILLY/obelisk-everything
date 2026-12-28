# Which crossing comparisons force symmetry?

[Survival](README.md) preserves a difference between two states through a **common** history. [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) supplies two **different** histories with the same unsigned result. We can therefore ask whether their actual answers coincide. This is a test of a given lift. The unsigned identity alone makes no claim about the two signs.

Use the [same minimum tables, turns and observations](README.md) throughout. For every signed triple $a,x,y$, compare

$$L=R_a(R_y x),\qquad U=R_{R_a y}(R_a x).$$

A view $v$ sees the sign over $z$ if $v(+,z)\ne v(-,z)$. Let $S$ be the set of such gaps. Its size counts sensitive gaps, independent of how many different values $v$ takes.

**Theorem.** Among the minimum order-separating tables, agreement $v(L)=v(U)$ for all triples guarantees interchangeability of the gaps **if and only if** $S$ spans the four-bit space. When it spans, the two readings are equal at every crossing, every turn carries the products, and the whole table is oriented concatenation up to independent changes of sign names. When it fails to span, there is a passing table with a gap fixed by every symmetry.

This is a universal guarantee about a test. An individual symmetric table passes even an empty test. The conclusion uses no invariance of the view under symmetries.

| Visible sign support | What actual agreement guarantees |
|---|---|
| Fewer than four gaps | A nonsymmetric table can pass |
| Four independent gaps | Full transport |
| Seven gaps | Only the 15 hyperplanes with zero omitted allow a false positive |
| Any eight gaps | Full transport |

Here $B$ is the nondegenerate alternating form of the [fifteen gaps](../makers/EDGES.md). Spanning means exactly that for every nonzero $r$ there is a visible $z$ with $B(z,r)=1$. A proper subspace lies in a hyperplane, with at most seven nonzero vectors. Four independent vectors are sufficient, and there are $15\cdot14\cdot12\cdot8/24=840$ such unordered bases.

## Why spanning works

[Cross.changes and detected](Cross.lean) show that both histories finish over the same gap and the error bit is independent of the three input signs. Compare $c$ to [the reference table](Signs.lean), case 00 of the [two-wire construction](../makers/native/FOUR.md). Write $\delta$ for the difference on active pairs, zero on silent pairs. Order separation makes it symmetric. For active $x,y$, zero crossing error is equivalent to

$$\delta(x,y)+\delta(T_y x,a)=\delta(x,a)+\delta(y,a)+\delta(T_a x,T_a y)$$

over the two-element field, with $T$ the unsigned turn. Silent $x,y$ always give equality.

Use six sites, where incidence means two edges meet in exactly one vertex. For distinct vertices put $d_{ijk}=\delta(ij,jk)$, symmetric under reversing the path. For a visible edge $ij$, [Detection](Detection.lean) extracts the following equations directly from the test. Each row gives $x,y,a$ as unsigned edge names. All displayed vertices are distinct within each row.

| Inputs | Consequence |
|---|---|
| $ki,kj,ij$ | $d_{kij}=d_{kji}$ |
| $il,lj,kl$ | $d_{ikj}+d_{ilj}=d_{ilk}+d_{klj}$ |
| $lk,kj,il$ | $d_{ikj}+d_{ilj}=d_{lkj}+d_{ilk}$ |

On a triangle put $E(i,j,k)=d_{ijk}+d_{ikj}$. The three cyclic values have even parity. If two fail, say at $i,j$, spanning supplies a visible edge meeting $ij$ at exactly one end. If it goes to $k$, the first equation eliminates one failure. If it goes outside the triangle, subtracting the last two equations eliminates one failure. Thus every triangle has a single bit independent of ordering.

The second equation now says that the sum of the four triangle bits on a four-set containing a visible edge vanishes. Suppose a remaining four-set fails. At most one of its vertices has no incident visible edge, since the edge between two isolated vertices would violate spanning. Three vertices must therefore link to the two outside vertices. One outside vertex links to at least two. Adjoin it to the four-set. All four other four-sets now have visible edges and sum to zero. Across the five four-sets each triangle occurs twice, a contradiction. [FaceSpan.force](FaceSpan.lean) proves both steps.

Assign sign change zero on edges through site 0, and the triangle bit on $ij0$ to every other edge $ij$. The four-set equation gives $\delta(x,y)=w(x)+w(y)+w(T_y x)$ on active pairs. [Normalize.gauge and full](Normalize.lean) prove this formula and cancellation in every crossing. The equality $L=U$ says each turn transports the operation. Each turn is invertible and two turns can send any signed reading to any other. Their compositions give the required genuine symmetries. This also recovers the [quaternionic consequences](../makers/SYMMETRY.md) in precisely the stated setting.

## A matching obstruction for every deficient set

Pick $r$ orthogonal to all visible gaps. Starting at the reference table, toggle the answer of every **active** pair whose output gap is $r$. Both orders toggle, so order separation is intact. The [support theorem](Hidden.lean) says a crossing error occurs over $z$ exactly when $B(z,r)=1$, in the sense that at least one triple fails there. Even watching $r$ itself misses the change. The [native example](native/THRESHOLD.md) instantiates $r=01$.

There is a direct obstruction to interchangeability. A signed actor has a two-cycle away from its fixed points exactly when its gap meets $r$ in a single vertex. This set of actor gaps uniquely identifies $r$ by nondegeneracy. [Obstruction.marked](Obstruction.lean) proves every symmetry preserves the gap $r$, even allowing separate state and actor renamings. [Threshold.observation](Threshold.lean) proves the equivalence with this more permissive target. The positive direction actually gives a single common renaming.

**Sharpness by output support.** Every failing table has errors over at least eight different gaps. At equality the other seven must be one of the hyperplanes. [Independent elimination](span.py) gives dimension 11 for the affine solution set at each such hyperplane, including the dimension-10 family of sign renamings of the reference table. Adding its output twist gives the entire remaining coset. Consequently there are exactly 15 classes of minimizers under sign renaming with fixed gap labels, one per $r$. They become one type under site permutation. This last count uses [finite ranks](logs/span.txt). The threshold itself has a structural Lean proof.

## One more turn

If $v$ sees a sign at even one gap $z$, compare the histories **after** one common extra turn, trying every actor. This detects all failures. The preimages of $z$ include all eight neighbours, which span. More directly, every nonzero gap has a common neighbour with $z$, and that neighbour can be turned to $z$. The current answer is unnecessary in this test. [Threshold.one_more](Threshold.lean) proves the result. With no sensitivity to signs, the final unsigned labels agree forever, so no such probe helps.

These comparisons concern all triples, potentially on distinct preparations. Neither equal answers on the two histories nor access to these comparisons follows from preservation of distinguishable futures.

## Exact cost for one sign sensor

More generally take any fixed menu of words, evaluating the endpoint of each on both histories for every triple. Each word permutes the gaps and carries opposite signs to opposite signs. Pull the sensitive set back along each permutation and take the union. [Probes.criterion](Probes.lean) proves the same necessary and sufficient spanning test for that union.

If the view sees the sign at **exactly one** gap, each fixed word exposes just one gap. Three words of any lengths always miss a possible defect. Four suffice even as the successive prefixes along one trajectory, including the initial comparison. For sensor $01$, take actors $02,03,04$ in that order. The four preimages of $01$ are $01,12,13,14$. Their only common orthogonal vector is zero. Relabelling works at any sensor. [Probes.three and four_readings](Probes.lean) check both bounds.

The four comparisons are repeated for each crossing being tested. A word chosen separately depending on the triple is a different budget. If separate preparations are available, four **single-turn** probes also suffice. [Enumeration](logs/span.txt) gives 56 choices of four active actor gaps per sensor. For sensor $01$, one choice is $05,12,13,15$.
