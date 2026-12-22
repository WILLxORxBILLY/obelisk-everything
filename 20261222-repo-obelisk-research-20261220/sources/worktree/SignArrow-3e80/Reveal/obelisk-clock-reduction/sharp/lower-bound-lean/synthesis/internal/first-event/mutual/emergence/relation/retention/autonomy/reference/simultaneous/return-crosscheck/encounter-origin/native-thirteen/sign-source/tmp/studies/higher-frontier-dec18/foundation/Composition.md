# Where the sign enters

[Main theorem](README.md) · [Interactive comparison](index.html) · [Native results](native.log) · [Exact counts](exact.log)

## The same ports support opposite answers

Use the [optional exchange axiom](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean) and any three distinct inputs $a,b,e$. The fourth port $d=S_{ab}e$ follows. Use $x,y\in\{a,b\}$ and $s\in\{e,d\}$. In one step, read the old ports before writing. A toggles $x$ by $S_{ed}$ and updates $s$ by $S_{ax}$. B toggles $y$ by $S_{ed}$ and updates $s$ by either $S_{ay}$ or $S_{xy}$. The two choices are terms of the *same* operation on the *same* ports. A and B even act on the very same sign register in both choices. The difference is which inputs B compares.

In temporary binary names, with all additions modulo two, these are

$$
A(x,y,s)=(x+1,y,s+x), \qquad
B_k(x,y,s)=(x,y+1,s+y+kx).
$$

For either $k$, the two individual squares flip $s$. With $k=0$ the moves commute and $ABAB$ restores everything. With $k=1$ the moves anticommute up to the slot flip and $ABAB$ changes that slot. [Raw port collision for every admissible triple](Models.lean#L97). An inhabited example of the exchange assumptions comes from the [rational projective line](../../forcing/axiom/README.md).

Port equality within one evaluation is already available to the language. The storage of $x,y,s$ across evaluations, their availability as inputs to the next operation and the wiring of these operations are supplied. The last-letter example can also be implemented with ports by overwriting a cell with $a$ or $b$. Permitting reuse of a port in a formula says nothing about whether an alternative is subsequently overwritten.

## The one additional bit

Fix the earlier experiment's regime. Four visible outcomes are two binary coordinates. A and B toggle different coordinates. Each visible outcome has two distinguishable slots. Require that doing either move twice changes the complete state for **every** start. This implies both squares exchange the slots, since they return to the same visible point and have no fixed point there. Write $Z$ for that exchange. Reversibility follows from $T^4=1$. No names for the slots are required for this test.

Each $T$ commutes with its square $Z$. Hence in any local names its action on the slot is addition of a bit depending just on the visible point. The square condition makes that bit change along the toggled coordinate. All possibilities have the form

$$
 A:(x,y,s)\mapsto (x+1,y,s+x+u(y)),\qquad
 B:(x,y,s)\mapsto (x,y+1,s+y+v(x)).
$$

There are 16 pairs. Set $k=u(0)+u(1)+v(0)+v(1)$. Renaming the slots by adding $u(0)x+v(0)y+(u(0)+u(1))xy$ gives exactly the earlier $A,B_k$. In particular $(AB)^2=Z^k$ on **every** starting point. The commuting and quaternion families contain eight pairs each. [Lean classification](Models.lean#L146) · [Exhaustion over all 65,536 pairs before the square filter](exact.py)

**One bit is necessary and sufficient** over the visible motions plus individual squares. The two models above collide on that record. Compare the final slot after ABAB with the initial one at any single start. Different means $k=1$, equal means $k=0$. Equivalently, require that the third nonzero visible movement, like the first two, still changes something when repeated. Slot equality at the return is the added observation. Access only to the projected point would lose that bit forever. The bit identifying the law across machines and the bit identifying a lift within one machine answer different questions.

A structural version avoids singling out AB for a special reading. Require an automorphism of the attained effect group cycling the three nonzero visible displacements. Every lift of A or B has square $Z$. In the commuting case both lifts of AB square to the identity, so no such cycle exists. In the quaternion case $i\mapsto j\mapsto ij\mapsto i$ preserves multiplication and gives the cycle. [Direct check](witness.log). Thus **symmetry among the three displacements at the level of composition** selects the sign. Merely exchanging the labels A and B allows both laws.

The two-slot restriction matters. On $C_4\times C_4$, translate by the two coordinate generators and project to parity. Repeating any of the three displacements changes the state, yet the translations commute. The three doubles are different. The [unrestricted theorem](README.md) instead tests *equality* of their effects.

## If the entire binary × sign product was intended

For the [guarded signed word](../../../obelisk-v7/core/Obelisk/Readings/BinarySign.lean) write a word as $(x,z,p)$ with binary masks and phase modulo four. The product adds the masks by XOR and adds $p_A+p_B+2(z_A\cdot x_B)$ modulo four. The phase difference on exchanging the factors is twice

$$
 k=z_A\cdot x_B+z_B\cdot x_A\pmod 2.
$$

Thus odd cross parity is necessary and sufficient to exclude commutation in this algebra. Reusing a name or sharing some support is insufficient. Two overlaps can cancel. The [Lean proof](Signed.lean#L23) also checks injectivity of every full action. The [native word calculation](receipts/checkword-checked.result) gives ABAB phase 2 for $iX,iZ$ on one cell and 0 for $iX$ on different cells. Factors of $i$ ensure the two individual squares have phase 2. Plain $X,Z$ would have different squares. A projected observation can still discard the phase.

## What shared identity can mean

1. **Stable instructions.** Choosing A again, preparing the same trial and comparing the answers are capabilities of this experiment. Relabeling an individual trial independently can remove them.
2. **A reusable effect.** A block's future at the origin identifies its action after any preparation precisely under the prefix condition in [the main theorem](README.md). If that condition fails, the exact refinement is the full row $p\mapsto F(pu)$. Every distinction in this row is necessary by testing the differing prefix and suffix. It suffices by lookup. Rows compose by composing their actions on futures. The theorem explains when $F(u)$ alone gives the row.
3. **A previously used occurrence.** Equality of total effects can lose this. In the quaternion case $AAAA$ and $AABB$ have the same endpoint. Keep positions 1 and 3 and they give $AA$ and $AB$, which have different futures. [Lean witness](Probe.lean). In the [earlier unsigned braid experiment](../reference/Four.md), pooling by subset size also lost the sign for an explicit pair of knots. Its decoder relies on consistent incidence across tests.

For a precise storage result, fix a length $L\ge1$ and allow a query to retain *any addressed subset* of the original A/B occurrences and then apply any suffix. Assume the full eight-future law. Singletons distinguish A from B with some suffix, so the answers determine all $L$ letters. Conversely storing that word answers everything. Without an endpoint this costs $L$ bits. **With the endpoint known it costs exactly $L-1$ additional bits in the worst case.** Store the first $L-1$ letters and infer the last by parity. For $L=1$ the cost is zero.

For the lower bound with $L\ge2$, each of the two possible visible parities contains $2^{L-1}$ words. The differences of counts at opposite quaternions are the four coefficients of $(i+j)^L$ in the real quaternion algebra, by expanding the ordered product. Since $(i+j)^2=-2$, the largest absolute coefficient is $2^{\lfloor L/2\rfloor}$. The largest endpoint fibre therefore contains

$$
 2^{L-2}+2^{\lfloor L/2\rfloor-1}
$$

words, strictly more than $2^{L-2}$. At six letters there are 20 in that fibre. [Native minimum of five](native.log). If only same/different relationships among positions are requested and no endpoint is supplied, there are $2^{L-1}$ binary patterns up to global exchange. Comparing along any spanning tree attains that bound. These costs are for the specified queries. They are not general lower bounds for computing one knot invariant.

## When there are more than two directions

This is a written extension in the two-slot regime. Let $m$ visible bits have separate moves, each with square $Z$. Each move changes the slot by its own visible bit plus a freely chosen bit per undirected edge in that direction. Renaming slots independently at vertices changes the extra edge bits by the difference of endpoint names. Set the edge values on a spanning tree to zero recursively. The remaining independent bits number

$$
 D_m=m2^{m-1}-2^m+1 .
$$

For each square face, record the slot change $h_{ij}(x)$ along $ijij$ at vertex $x$. The own-bit contributions cancel. The face bits determine all remaining freedom. Indeed, the difference of assignments with equal face values sums to zero around every square, hence around every closed walk by swapping adjacent directions and cancelling backtracks. Integrating from a fixed vertex gives exactly the change of names.

**An endpoint from one origin identifies the entire action iff each face bit is constant across translations of that face.** For necessity compare $ijij$ at the origin with idle or a fixed double, then apply the comparison after any prefix. For sufficiency, constant values $k_{ij}$ allow adjacent moves to swap at the cost of a central $Z^{k_{ij}}$. Sort every word in descending index order and cancel doubles. All $2^{m+1}$ normal forms are distinguished from the origin by their visible endpoint and slot. The product of records $(x,s),(y,t)$ adds visible bits and has final slot in these normal coordinates

$$
 s+t+\sum_i x_i y_i+\sum_{i<j}k_{ij}x_i y_j.
$$

Every array $k$ occurs by updating the slot on move $j$ by $x_j+\sum_{i<j}k_{ij}x_i$. The [squared braid generators](../reference/Geometry.md) demand exactly the nearest-neighbor array, 1 at $j=i+1$ and 0 farther away. That is another input about incidence.

With access to binary face readings and comparisons, certifying reuse takes exactly $D_m-\binom m2$ independent comparisons. Fixing the braid law after reuse takes $\binom m2$ readings. Testing that law from scratch takes $D_m$. For each, independent rows attain the rank bound. On a yes instance, fewer linear tests leave an affine fibre larger than the accepting subspace, even if the tests were adaptive. For three directions the costs are 2, 3 and 5. [Native certificates](native.log) and [rank checks through nine directions](exact.log). At three directions all 4,096 assignments give 32 classes up to slot names. Eight classes allow composition using 16 endpoints. In the remaining 24 classes the exact action record has 64 possibilities despite the same 16 endpoints.
