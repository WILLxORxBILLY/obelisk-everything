# One final comparison can read a property of the whole group

Fix the number of positions. Give each position an expression. Draw an edge for each positive comparison. This is the internal table, with rank taken over the binary field.

**Every yes-or-no property of connected tables of rank at least four can be read by one fixed word of turns.** Start the moving operand at the value in position zero, use the positions themselves as the successive actors, then compare the result with the original value in position zero. No value has to be known in advance. There is no intermediate readout, feedback or stored parity. The same word can be required to answer zero on *every* other table, including disconnected ones and triangles of rank two.

For a property invariant under permutations the answer is the same for **every** assignment of the group to positions. The expression has ordered roles. No privileged member has to be correct for the answer to work. Finding one sequence or enacting all permuted copies is a separate question. The theorem gives no rule to select a contact.

## Consequence for the extra bit

In a fixed finite connected start with an extra bit, take any fixed positive length. Promise that the group has a connected internal table and sums to silence against the **entire** start. Then a single word gives the [intrinsic relation bit](RELATIONS.md) using that group alone. To see this, prescribe yes on exactly the tables with bit one. The table classification says the assignment is consistent, and no positive answer requires a low-rank table.

* In the charge case the answer is length plus edge count modulo two. A connected rank-two table with an edge consists of the nonzero colours of a binary symplectic plane, with the same colour silent and different colours positive. The sum of the colours is zero since the relation is silent internally. Giving each nonzero colour charge one is quadratic with this polar form. Hence the answer is zero.
* In the exceptional case a connected odd cover uses all $m\ge8$ sites. The edges span the even subsets by paths, so the internal rank is $m-2$. An isolated singleton cannot be a global relation.

The word can depend on which ambient case applies. For up to six roles, length plus edge count works across both cases because a connected odd cover on eight or more sites requires at least seven edges. [Seven is sharp](RELATIONS.md#what-is-fixed-across-experiments).

## Proof of the word theorem

Use one realization per labelled table. For a table $M$ take the coordinate space on the positions with pairing $M$, then divide by its radical. Denote the images of the coordinates by $e_i$. These span, and different elements disagree at some $e_i$. Put the finitely many realizations in one orthogonal direct sum, keeping each list in its own summand. These are proof devices. A word in positions has the same final comparison on every realization of the same table by [Local.compare](Local.lean), since it is a nested turn term. Equivalently, the moving row $v$ is updated at position $i$ by $v\gets v+v_i M_i$.

The positive cases are connected and every position has a neighbour. They satisfy `Words.Separates` by construction. They satisfy `Words.Wide` since the positions span rank at least four. Arbitrary other tables can be negative cases. The following steps are verified in Lean for lists in a common form.

1. **Orient the discrepancy.** Take the desired list $E$ and a different table $Y$. We can find two operands comparing positively on $E$ and silently on $Y$. A discrepancy that way already works. Otherwise every edge of $E$ persists on $Y$. Choose $i,j$ silent on $E$ and positive on $Y$. Choose a neighbour $k$ of $i$ in $E$. Turning $i$ by $j$ leaves it unchanged on $E$. On $Y$, if $j$ meets $k$ this turn makes $i$ miss $k$. Otherwise follow by the turn at $i$, yielding $j$ on $Y$ and still $i$ on $E$. Compare with $k$. This proves `orient` in [Detect.lean](Detect.lean). This case analysis is done when constructing the word.
2. **Switch off one case.** Call the two operands $a,b$. A turn by a prepared operand can be expressed by reversing its preparation, turning at its original position, and replaying the preparation. Use $Q$ with actors $a,b,a,b$. It is the identity on $Y$. On $E$ it takes $b$ to $b+a$, and every displacement lies in the plane spanned by $a,b$ (`switch`).
3. **Move one case without disturbing any specified others.** In [Block.lean](Block.lean), relate two reached targets on $E$ if a word carries one to the other and fixes every target on the other lists. This equivalence is preserved by conjugation with position words. As in [the one-input proof](TURN.md#moving-one-input-while-leaving-earlier-cases-unchanged), a single unequal related pair gives all pairs. For no excluded lists use transitivity. To add $Y$, by induction choose $W$ that fixes all earlier excluded lists and sends $a$ outside the plane on $E$. Then $WQ(b)=W(b)+W(a)$ differs from $QW(b)$, but the orders agree on all excluded lists. Undo one order and perform the other to get the required unequal related pair. This proves `isolate` in [Compile.lean](Compile.lean).
4. **Read the answer.** Begin with the empty word, giving zero on all lists. For each positive table in turn, correct its current target to a neighbour of the initial position while fixing every earlier positive and every negative list. Concatenate. This is `Block.compile`. In fact the word acts as the identity on every target of the chosen negative realizations.

The reduction to one nondegenerate realization per table and the application to the two ambient families are hand arguments. No bound on word length is asserted. At rank two, on three colours a fixed turn word always gives an affine combination of its position colours modulo three. Arbitrary Boolean behaviour is no longer automatic.

## What an expression is allowed to do here

The original [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) turn is total. These are nested expressions. They use the same original inputs repeatedly, including the initial value at the end. If realized as contacts, the roles must remain available. A silent step requires no product. A positive step uses exactly the positive sum of two present values. The fixed word gives no instruction to overwrite, copy, select, or advance time. It supplies neither a history-dependent firing law nor an autonomous means to recognize the promised relation.

[Replay and sources](INDEX.md)
