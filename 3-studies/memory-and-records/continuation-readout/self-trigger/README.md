# Can the interaction erase its own former existence?

**Yes, if the entire changing operator can be constituted by the very distinctions on which it acts.** The example below specifies a law of composition. Deriving the occurrence of that law from a bare symmetric relation remains a separate question.

![The relation before and after self-composition](comparison.svg)

## A relation that acts on itself

Let the entire mutable state be a symmetric binary matrix D with zero diagonal and even row sums. A positive entry is a distinction. The matrix is also the operator v ↦ Dv over the two-element field. Apply this very operator to every column of D. The next complete state is D². Entry ij is the parity of the number of common neighbors of i and j. The rule is unchanged by relabeling, and there is no mutable program, schedule, phase, gate selector or log outside D.

Symmetry is preserved. The diagonal of D² is zero by even degree, and D² sends the all-ones vector to zero because D does. This is a closed class of successive states.

Use seven sites. Let P consist of AB and all links from A and B to the five other sites. Let N be the four-link loop CD, DE, EF, FC among the other sites. The two starting operators are P and P+N. Both are connected. The distinction can be phrased anonymously as the existence of a link between two non-universal participants. It is absent in P and present in P+N.

1. P² = P. The two hubs have five common neighbors, a hub and a peripheral site have one, and two distinct peripheral sites have two.
2. N² = 0. Every pair has zero or two common neighbors in the loop, including a vertex paired with itself.
3. PN = NP = 0. Each loop vertex contributes two neighbors to a hub's count. The peripheral rows of P see only the hubs, where N is zero.

Thus (P+N)² = P² = P. The act changes the actual operator. For example P and P+N act differently on the unit input at C. They differ on 96 of the 128 binary inputs. These vectors certify the difference mathematically. Their preparation is unnecessary for the update.

In one history the loop disappears. In the other it was never present, since P can remain fixed for any duration. Even the full future power to respond is identical after composition. There is no need to identify states by a restricted set of measurements. They coincide entry for entry.

By Obelisk.recovery_iff_constant_on_fibres, the occurrence bit cannot be decoded from that common state. A supplement distinguishing these two histories is necessary and sufficient. One bit attains the bound on this pair. This does not imply that the interaction stores that bit. A trace of the transient, a copied controller or a reversible environment would have to be counted if present.

## How far back does “never” go?

**A test with two active inputs.** Replace the loop in the second branch by a different four-cycle, for example C–E–D–F–C. It has no CD edge. Both branches really change. Both end at P. This tests whether CD specifically was destroyed during that step. To distinguish ever having a loop from never having one, use the fixed P branch above.

**Arbitrarily long finite histories.** Use two hubs and an odd number of peripheral sites. Place a cycle of length 2^(k+1) among them and leave one additional peripheral site outside the cycle. The same background calculation holds. The adjacency of a cycle of length at least eight squares to two half-length cycles, since immediate returns cancel and only steps of distance two remain. Four-cycles square to zero. Thus the erased sector can have persisted for any specified number k of steps while both histories stay connected. The size of this finite example grows with k.

**Two beginningless histories in a fixed finite world.** This is impossible for a deterministic autonomous update on a finite set of complete states. Every state with arbitrarily long predecessor chains lies on a cycle. Indeed any chain longer than the number of states repeats a state, and determinism keeps the rest of the chain on its cycle. The union of cycles is permuted by the update. Two such histories with a common endpoint must agree at every earlier step. This argument needs only the actual histories to extend indefinitely backward. It need not assume that every admissible world has a predecessor.

**Two beginningless histories in an infinite world.** Use the countable set of dyadic fractions modulo one plus three separate sites forming a fixed triangle. At time −k, k ≥ 1, join each fraction x to x ± 1/2^(k+1) modulo one. Each vertex has two neighbors. In the square of the adjacency operator the two ways of returning cancel and the other two paths double the increment. This gives the graph at time −k+1. At −1 the two half-turns coincide and cancel as well, leaving this entire sector empty at time zero and forever after. The disjoint triangle persists because it squares to itself. In the comparison history the fraction sector is empty at all times, with the same triangle. There is no first time in either history. The indices specify a solution of one time-independent rule, and are never input to that rule. Every row is finite, so no infinite parity is taken. This construction supplies an infinite carrier and uses disconnected components.

## What the example assumes

**Evaluating D(Dv) alone would not erase D.** The model explicitly replaces the entire mutable relation by its composite. This distinction is important. A permanent physical executor with its own changing internal state, or an external recording of the first pass, is absent from the stipulated ontology. If one exists, it belongs in the comparison. The construction proves compatibility of self-application with total historical erasure. It does not derive the physical act of replacement, XOR composition, an initial preparation, or a universal law of nature from the existence of otherness. If “constituted entirely” also demands that the very fact that a step occurs be deduced without a dynamical premise, the bare relation underdetermines that demand. One may retain the same comparison and permit no changes, or apply the specified composition.

## Review and checks

[Calculation](check.py) · [Results](check.log) · [Finite search](explore.py) · [Enumeration](enumeration.log) · [Diagram](comparison.svg)

The finite search enumerates every even-degree simple graph through seven sites. Edges on all but the last site are free. Their parities uniquely determine incident links at the last site. Seven is the first size in this search with a connected input, a connected fixed output, strict deletion only, and the specified binary squaring law. The fixed seven-site output displayed here has 16 legal predecessors, including itself. By the fibre criterion a full named predecessor index needs exactly four bits. The number is specific to this output. The experimental checks cover the seven-site operator, all 128 binary test inputs and depths one through seven of the connected finite family. The general and infinite arguments are written proofs. No new Lean certificate or frozen-engine replay is claimed.

Five readers refreshed [this thread](H.md), [JOINT RECORD](F.md), [CLOCK](C.md), [OTHERNESS](O.md) and [ONE BIT](B.md) from their beginnings, with the linked turn indexes and updated continuations. Three further reviews checked operator constitution, beginningless histories and the difference between evaluating and replacing. The key cross-check against the earlier [erasure theorem](../no-trace/README.md) is that a new contrast inside one run need not distinguish the two pasts. Here even the operator available to make subsequent comparisons is the same.
