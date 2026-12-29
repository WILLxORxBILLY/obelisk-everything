# Every individual, every partner meaning, both orders

Fix the [complete five-name geometry](../access/native/README.md). Name its sites $0,\ldots,5$. A meaning is an unordered pair of sites. The label 03 is the third seed, and 13 is the product of seeds one and three. Two pairs are positive when they share exactly one site. Their product cancels that site. The 15 pairs are all the attainable meanings. Each has eight possible positive partners.

Use these two assignments of **ten starting expressions**, aligned by position.

| Position | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| Left | 03 | 04 | 05 | 12 | 13 | 14 | 23 | 25 | 34 | 35 |
| Right | 03 | 02 | 05 | 12 | 24 | 14 | 23 | 35 | 04 | 34 |

Both lists are connected and have distinct entries within each list. On the left every site occurs oddly. On the right every site occurs evenly. Both totals compare silently to every old expression. Their [intrinsic bits](../access/RELATIONS.md) are one and zero. Both lists generate the entire same pair geometry. No extra contact, control state or new probe is added during a run.

## The counterexample

There are two infinite histories, one from each assignment, with all the following properties at once.

* Each step is an allowed positive act with a genuinely new ordered construction. The positions of the parents and the entire derivation of every product match from one history to the other. All previously made items remain available.
* Every one of the $15\times15=225$ joint values occurs. This means, for example, that some single construction by positions has value 03 on the left and 15 on the right. The same statement holds for **any** two meanings.
* Fix **any particular individual** in that history, including one made arbitrarily late. Suppose its left and right meanings are $x,y$. Independently specify any of the eight partners of $x$ and any of the eight partners of $y$. After any given finite prefix there will be a partner individual with just these two values and the specified individual will meet it in **both** orders. This applies to every one of the 64 combinations and implies infinitely many meetings. Each individual acts infinitely often in each role.
* No function even of the **entire infinite history of performed positive constructions**, with times, positions and ancestry, can return the initial bit correctly on both histories. This last statement erases the assigned initial values. It leaves the syntax of every action intact.

This is compatible with [the earlier positive construction theorem](../access/POSITIVE.md). A tree uniquely witnessing either answer exists in the corresponding world. Each such tree necessarily uses a step that cannot occur in both. Those particular pairs of constructions are never used in these histories, although their **meanings** meet through other individuals. The two initial tables differ in eleven entries above the diagonal. For example 03 meets 13 on the left, while 03 misses 24 on the right. If the starting table, absolute values, or all possible actions are available, the histories can be distinguished. Equality between resulting meanings is also extra information in this example. The [smaller example](native/SYNC.md) preserves even that equality along the two runs.

## Proof and computational checks

[FiveSpace.lean](FiveSpace.lean) implements the five seed coordinates, omitting site zero from each six-site edge. The omitted membership is the parity of the other five. Thus $B(x,y)$ is intersection parity on the five bits plus the product of their parities. Lean proves the frame laws and the soundness of a finite list of instructions. Each instruction must use two already available joint values, have positive comparisons in both coordinates, and add by XOR. [Data.lean](Data.lean) checks 215 such instructions and membership of every requested pair by kernel evaluation. [certificate.py](certificate.py) reconstructs the data. The proof of soundness does not rely on the search.

[Ten.lean](Ten.lean) uses position tags, choosing the distinct left masks as tags in both histories. The tag indexes the proof's relabelling of the initial values. The permission law cannot inspect it. `totals` and `allCuts` check the two silent totals and every odd marking. `rich_runs` uses [the synchronized existence and recurrence proofs](TOGETHER.md) and the finite certificate to obtain the simultaneous infinite statement for any law satisfying the four original premises. `witness` checks non-vacuity with unrestricted permission, leaving the existing positivity, presence and freshness tests in force. Every nonleaf is still a pair since a positive sum of two pairs is a pair. The site interpretation, connectivity and [sharp size bounds](MINIMA.md) have separate hand arguments and Python checks.

[Boundary.lean](Boundary.lean) keeps every finite stage as a list of trees whose leaves retain their position tags. `Ten.no_reader` proves failure for every Boolean function of this infinite sequence. The initial test is the parity of the marks “contains site 0”. All extra marks agree in total by the previous calculation. The construction proves failure even for a reader with the full event sequence. No reader or instruction to choose the shared steps is introduced into the framework.

[Native product checks](native/GATES.md) · [Verification index](INDEX.md)
