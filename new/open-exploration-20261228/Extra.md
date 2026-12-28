# Exactly two extra wires can defeat the opposite-edge test

[Four-state criterion](Families.md) · [Independent update checks](Extra.py)

For four pairwise distinguishable candidates, the existence of mutually silent witnesses on opposite edges suffices for joint identification. It is **necessary through four wires**, and **fails to be necessary at five**. The extra wires in the example carry supplied, candidate-dependent signs and supports. This is a statement about the family given to the experimenter, with no operation for appending information about an unknown label.

## Why four wires cannot suffice for a counterexample

Assume every choice of witnesses on opposite edges has B=1. Choose one per edge. They span a nondegenerate six-dimensional space E with the three opposite pairs as hyperbolic pairs. Each support intersects E in its incident triple's span, a maximal silent subspace there. In fact each support splits as this triple plus a maximal singular space in the orthogonal complement of E. Its projection into E must be silent to its own triple, hence belongs to it, and can be subtracted. The sign restrictions determine the full sign by fusion. This decomposition only uses the vector space. It need not correspond to the original coordinate wires.

**Common charges.** In any dimension, if the common signed space K from [Families.md](Families.md) has dimension n−3, the quartet is already obstructed. Indeed K lies in E-perp. Each support equals K plus its incident triple. Pair intersections are exactly K plus the corresponding edge line. Any useful first question must lie in K-perp outside K by the depth proof. It pairs to 1 with some witness v, since K-perp = E + K. For that pair the retained intersection is precisely K and the question lies outside the sum of the old supports. Thus the new intersection is K plus the question and the endpoints agree there. This includes three wires with K zero.

On four wires E-perp is a nonsingular plane containing a singular line, so it has just two singular lines with generators x,z pairing to 1. Each candidate uses one. Candidates on the same line must assign the same sign to its generator, since a disagreement there would itself commute with an opposite witness. A two-against-two split is impossible. Add x to the witness between the two x candidates, and z to the opposite witness. These sums are still witnesses (fusion adds the same correction on both sides), and their B is now zero. A four-against-zero split is the common-charge case.

Only a one-against-three split remains. Say candidate A uses x and B,C,D use z. On each edge from A the intersection is the edge line alone. A safe first question must be silent to all three such witnesses or the pair obstruction applies. Its E part must therefore belong to A's incident triple span. Since that part is singular, the remaining component is 0, z or x.

* With component 0 or z, the question must also be silent to each edge among B,C,D. Otherwise the retained intersection for that edge is the common z line, where signs agree, and its endpoints become inseparable. Hence the E part vanishes. Asking z leaves a branch with all four sharing z, and the old edge witnesses still conflict across opposite edges. The common-charge obstruction applies.
* With component x, A forces the reply and the other three are free. Follow A's reply. Every edge from A retains its old witness. On an opposite edge with old witness v, use v+B(v,c)z, where c is the question. This is still a witness and silent to c. All three opposite pairings are unchanged. The new family also shares c. These six witnesses again span a nondegenerate six-space, so the common signed space has dimension exactly one (at most one singular dimension in its orthogonal complement). The common-charge obstruction applies again. In this last use only the six selected opposite pairings are needed.

Every possible root has a failing branch. Together with the earlier three-wire argument this proves necessity through four wires.

## A five-wire strategy

Use [Shifts](Families.md) on three wires. Supply two more wires a,b as follows, in the same notation.

    A   01+    +0
    B   1+0    0+
    C   +01    00
    D   ---    00

All original opposite witnesses still conflict, even allowing **every** possible witness. On AB the extra intersection is zero. On CD it is spanned by Zₐ,Zᵦ. On either remaining pair of opposite edges the extra shared charges are marks, with the same signs within each pair. They cannot change the B of opposite witnesses.

Ask XₐXᵦ. It is free for all four. Neither reply eliminates a candidate. Yet both branches permit certain identification.

| Reply | Witness on AB | Witness on CD |
|---|---|---|
| 1 | Xₐ | X₁ |
| 0 | Z₁Xₐ | X₁ZₐZᵦ |

Indeed A retains positive Xₐ, while B retains positive Xᵦ and now has Xₐ with the reported sign. C and D retain the common product ZₐZᵦ. The indicated witnesses are silent to one another, with two crossings cancelling in the second row. Ask the AB witness. In either branch at most three candidates remain, pairwise distinguishable by the silent-witness argument. At most two more questions suffice.

Thus a question can be free on every candidate, and every reply can keep every candidate, yet it can create a common discrimination strategy. Merely counting the labels removed by the first question misses this operation. The earlier removable-step argument required a charge forced identically by everyone and other to the question. The condition matters.

[Extra.py](Extra.py) tests all 256 one-wire product extensions of the displayed quartet, finding 36 with no silent opposite choice and checking all 135 nonzero first questions for each. It also checks both first replies in the five-wire construction and both answers to the second question. The general four-wire argument above uses the abstract splitting to cover other coordinates.
