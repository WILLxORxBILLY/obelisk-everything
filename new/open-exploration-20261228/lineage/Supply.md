# Precisely what the present forces about an unknown origin

[Lean](Supply.lean) · [Native six-way ambiguity](First.obl) · [Full finite checks](Constraints.py) · [Output](replay.log)

The [handoff result](Interface.md) allowed earlier production outside the observed expression. Here take the strongest opposite case. **Every position that ever existed is visible.** Use the permanent positive production test of [Birth](../events/Birth.md). All inputs survive. Each act adds one position with the XOR profile of two already present positive partners. We consider every supply and every order consistent with the final table. No economy, clock, priority, or requirement to perform available contacts is assumed. This is an explicit model of possible productions, not a new primitive of Obelisk.

A **triangle** is a triple of positions whose profiles sum to zero and compare positively in pairs. By bilinearity, a positive pair and its product form such a triple, and any two positions in a triangle can produce the third. Names identify positions without giving their dates. For each proposed origin assignment let P be exactly the positions produced. Everything outside P was supplied.

## Every joint obligation, with no privileged supply

Call a nonempty subset C **blocked** if no triangle meets C in exactly one position. Equivalently, making any member of C would require a member of C already present.

**Theorem.** An origin assignment P is possible iff it contains no blocked subset. Thus a set H is certain to include a supplied position iff H contains a blocked subset.

**Proof.** The first production inside an initially absent blocked subset is impossible. Conversely, start with the proposed supplies. Whenever a triangle has exactly one missing member produce that member. If this stops short, the remaining positions form a blocked subset. This argument works in any order. For the second statement take P=H as the attempted assignment. [Supply.lean](Supply.lean) checks both implications for finite sets via [Birth.exactCut](../events/Birth.lean). Its formulation also works for nonsymmetric production rules, using the condition on parents.

In logical terms take the inclusion-minimal blocked sets. For each, write the disjunction that at least one member was supplied. The conjunction of these clauses describes **all** possible assignments. Each clause is necessary. Supplying everything outside that minimal set violates only its own clause. This gives the following consequences.

* An individual outside every triangle is certainly supplied. For every other position both origins are possible.
* No position is certainly produced. The entire table can be supplied.
* A known list P of products is consistent precisely when it contains no blocked subset. Declaring some disjoint positions supplied cannot spoil that consistency. A still unmarked x is forced supplied exactly when P together with x contains a blocked subset. Otherwise either answer is possible.

This gives the exact cost of a certificate made of individual, truthful origin labels for a particular feasible assignment P. **Disclose every product, plus each supplied x for which P together with x remains feasible.** Each is necessary because flipping just that label is compatible with the table. The remaining supplies follow from the preceding test. In particular, with all positions supplied an individual-label protocol must ask about every position in a triangle, even adaptively. This measures the evidence needed to determine an origin. It supplies no labels for free.

## How far linear evidence goes

Consider every binary labeling f of positions with

    f(a) + f(b) + f(c) = 0    on every triangle.

This includes the response to every fixed probe and even permits extra additive labelings with no such probe. Every nonzero labeling says some member of its support must have been supplied. Otherwise every derived item would still have label zero. Is this complete?

Let M have positions as columns and a row of three ones for each triangle. A proposed product set P passes **every** such test iff the columns of M indexed by P are independent. A dependence would be exactly a nonzero labeling supported in P. This tests whether all the linear equations would suffice for simultaneous recovery. It does not check that the parents of a production exist at the moment they are needed.

The test is complete iff every minimal blocked set meets each triangle in zero or two positions. Indeed such a set is itself a nonzero labeling's support. Conversely any nonzero support is blocked, hence cannot be properly contained in a minimal blocked set. A triangle entirely inside a minimal blocked set prevents its own indicator from being additive.

**Two sharp thresholds.** The additive test is complete through comparison rank four. The first failure is possible at rank six. Regardless of rank, every unavoidable disjunction on at most five positions is already explained by additive evidence. Six positions suffice to defeat it.

## Six alternatives that no additive test detects

Use six binary coordinates with the alternating form pairing coordinates 0 with 1, 2 with 3, and 4 with 5. The following decimal numbers encode vectors by their binary digits. The twelve positions consist of

    C = {11,20,32,50,55,60}
    outside = {57,18,35,38,28,1}.

They span the full six-dimensional space and have distinct profiles. These are the complete productive triangles.

| Two disputed positions | Outside partner |
|---|---:|
| 11, 50 | 57 |
| 20, 50 | 38 |
| 20, 55 | 35 |
| 32, 50 | 18 |
| 32, 60 | 28 |

The remaining triangle is **11,55,60**, entirely inside C. Every attempt to produce all six from outside fails at the first step. If any single one is supplied, the five rows of the displayed table connect all six, so the others can be produced in succession. All six alternatives have the same six outside supplies, the same total number of supplies, five actual positive acts and the same final named table. In fact the six outside positions alone already form a basis of the entire profile space.

Suppose an additive labeling vanishes outside C. The five rows make its six values equal. The internal triangle then gives three copies of that common bit summing to zero, so the bit is zero. **Every additive value is already determined from the outside. Yet an actual first position inside C is indispensable.** The six restricted equations have full rank even though none of them can start the production.

[First.obl](First.obl) checks the six positive relations and the six histories using native produce, and compares every final disputed profile on all six axes. The axes are calculation coordinates. The supplied choices of the six histories are explicitly named. [Constraints.py](Constraints.py) generates that file and independently checks every possible production subset on this table.

## Why fewer than six cannot suffice

Take a minimal blocked set C containing a whole triangle. A profile with a copy inside and another outside C could occur inside C only in triangles completely contained in C. Otherwise substituting the outside copy would leave a triangle meeting C once. Removing the inside copy would then preserve blocking, impossible. Thus all copies of any profile in C are inside. We may identify equal profiles for this argument. A smaller blocked set of meanings would lift to a smaller blocked set of positions. Inactive positions have singleton blocked sets and need no reduction.

On distinct profiles draw a graph on C joining two when their triangle has its third member outside. An additive labeling zero outside must be constant on each graph component, with one further parity equation per wholly internal triangle.

Two vertices a,b of a wholly internal triangle have graph distance at least three, including possibly infinity. They cannot be adjacent since their unique sum is in C. If they had a common neighbor d, the two outside partners a+d and b+d would compare positively, since the three pairings among a,b,d are all one. Their sum a+b is inside C. This contradicts blocking.

At most two distinct internal triangles can fit on five or fewer vertices, since two distinct triples share at most one vertex and a third cannot use two vertices of either. With one triangle, its three vertices cannot all belong to one connected component on five vertices. Their closed neighborhoods there would be disjoint and each have size at least two. Hence at least two component bits remain for just one equation. With two triangles they share one vertex which is isolated in the graph. The other four cannot all be connected, since a connected graph on four vertices has at most one pair at distance three and here two disjoint pairs require it. There are then at least three component bits for two equations. In either case a nonzero additive labeling supported inside C exists, contradicting minimality and the internal triangle. This proves the size bound without enumeration.

## Why lower rank cannot suffice

Use the same identification of equal active profiles in a minimal obstruction. Rank two embeds in rank four. In rank four distinct nonzero profiles can be represented by edges of the complete graph on six points, using even subsets modulo complements. Intersection parity gives the pairing. The sum of two incident edges is the edge between their other endpoints. See [the dimension reduction](../presence/Duration.md).

The new check here concerns **every possible assignment**, a stronger question than comparing sizes of irredundant supplies. [Constraints.py](Constraints.py) covers all 32,768 subsets of the fifteen edges using 156 permutation classes. On the representatives it checks 141,795 assignments. For each it compares the rank of the selected columns with the number of proposed products, and separately tests for a legal first production followed by a feasible smaller assignment. The two tests agree throughout. This is a computer-assisted proof of the rank bound. Comparison rank is even, and the displayed rank-six case attains the first failure.

Taking orthogonal copies of the example makes the discrepancy arbitrarily large. In k blocks all the disputed positions together pass the additive test. At least k of them must actually be supplied, with six independent choices in each block. This conclusion uses no irredundancy of origins.
