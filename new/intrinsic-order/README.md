# Can Obelisk order its own acts?

Take the [previous identification](../act-identity/README.md) seriously. An act is a nonzero comparison profile a, equivalently its full native transformation Tₐ. There is no independent occurrence bit. Let H be a connected family of at least two such acts closed under positive produce. We drop the bound on decompositions and all supplied chronological relations. The conclusions below distinguish an unmarked act algebra from an algebra with named extra structure.

**Result.** Neither finite decomposition nor chronological precedence follows in this class. The obstruction is stronger than the absence of a unique first label. An intrinsic strict relation cannot order even one pair of acts. At infinite size there is also a connected, nonrepeating causal explanation with no source, built without assigning dates.

[Order-free source dichotomy](TREE.md) · [Finite contact counterexample](DEGREE.md) · [Recovery and causation](BRIDGE.md) · [Recovery order](RECOVERY.md) · [Marked ports and exact costs](MARKS.md) · [Verification and sources](HANDOFF.md)

Download [Lab.html](Lab.html) and open it locally. The four views show the native reversals, decompositions of one edge, recovery through increasingly distant ancestors and two different first gains.

![Finite replay of the four experiments](Preview.png)

## Every pair can be reversed from inside

Write B for the binary alternating comparison and P for produce. On positive pairs, P(x,y)=x+y and Tₓ(y)=x+y. On silent pairs, P returns zero and Tₓ fixes y. Call a rule intrinsic if transporting the input structure by an isomorphism transports its answer. In particular a binary relation on an unmarked structure must be preserved by its automorphisms.

**Theorem.** For every two distinct acts x,y in H there is an involutive automorphism of the comparison and production structure exchanging them. The minimum word length in native turns is one if they meet and two otherwise. The two turns in the latter case commute.

* A turn Tₐ with a in H maps H to itself by positive closure and is an involution. It preserves B since expansion of B(Tₐu,Tₐv) adds two identical cross terms and a zero diagonal term. It is linear, so it preserves other on the ambient space, positive production, and the entire action by conjugation. In particular, this is a symmetry of the equations. No performance of the symmetry is required.
* When B(x,y)=1, use turn(produce(x,y),–). The actor x+y swaps the pair.
* Otherwise there exists z meeting both. Indeed if a shortest positive path starts x,a,b,c, the chords x,b and a,c are silent, so a+b meets both x and c and shortens the path. This rules out distances above two.
* Take p=P(x,z)=x+z and q=P(y,z)=y+z. Their comparison is zero by cancellation. Thus their turns commute. Tₚ sends x to z, then T_q sends z to y. The composition is an involution. One turn would require actor x+y, which is silent to x, so two are necessary.

**Consequences without a chronology.** Every invariant binary relation on H is symmetric. In particular every invariant asymmetric relation is empty, every invariant partial order is equality, and every invariant total preorder ties all acts. No individual act can be chosen as first. No nonempty proper subset can be distinguished as an initial layer. Even assigning equal prior probability to every invariantly interchangeable outcome cannot select an actual first without an additional sample. A proposed order built by repeated invariant refinement encounters the same obstruction at each step. This proof works at finite and infinite rank.

The proof uses all the unmarked intrinsic acts, even when the family happens to have been obtained by generation from eight ports. If the generating ports remain distinguished as a subset, an internal turn need not preserve that marking. Named constants, ordered arrays, signed lifts, prior records and branch selection must each be included in the structure before applying a symmetry argument. The statement above does not assert that every structure writable in the language has these symmetries.

## Acquisition and search

[swap.py](swap.py) asks the original Rust evaluator for the 64 port comparisons and then for the 2,048 possible movements against the port basis. It reconstructs responses on the whole bank by linearity and checks each row on every nonzero input in [AllRows.obl](data/AllRows.obl). From those answers it closes the original ports under positive production. It enumerates words of length one followed by commuting pairs of length two, recording the first reversal of every unordered pair. The common-neighbour formula above can be recovered from the intermediate value of each successful length-two word.

| Unmarked family | One turn | Two turns | All unordered pairs | Direct native replay sample |
|---|---:|---:|---:|---:|
| Original positive closure | 3,360 | 3,780 | 7,140 | [352](data/ReversePairsPorts.obl) |
| All nonzero profiles | 16,320 | 16,065 | 32,385 | [754](data/ReversePairsFull.obl) |

The direct replays test both directions, both orders of the two-turn witness and failure after deleting a turn. [Counts and examples](data/swaps.json). Search takes O(N³) table operations, O(N²) storage on N acts with fixed-width profiles. The all-size proof only needs one common neighbour. An explicit scan for that neighbour takes O(N) comparison pairs once the menu is given. Enumeration of N=2^r−1 acts is exponential in the comparison rank r.
