# Positive causation and first recovery cannot do the same job

Combine the [connected tree](TREE.md) and the [recovery order](RECOVERY.md). Let qₓ(v)=B(x,v). For every chosen positive explanation a,b→x,

    qₓ = other(qₐ,qᵦ).

Thus the joint distinction of the two parents already determines the child's reading on every possible probe. A child may be a new act value while contributing zero new information relative to those two readings. This is a semantic consequence of F4, F8 and F15. It assumes no persistence, energy, additive law of issued changes or round. The ability to access the two readings together would be a separate operational resource.

## No supplied chronology

In the infinite connected solution of the extension theorem, expand any act to its two parents and repeat this operation on the resulting set k times. There are exactly 2^k different ancestors at this depth. Distinct branches cannot share an ancestor because each act serves as parent only once. A repeated vertex between depths would create a cycle. The original reading is the XOR of the 2^k readings, by induction. Thus it can be recovered on every such frontier.

More strongly, fix a probe v moved by x. Exactly one parent moves v. Follow that parent. Induction gives a strictly descending causal path of movers through every positively witnessed act. There is no first mover along that path. Other branches can have additional movers at larger depths. Only the all-positive path from the chosen node is unique. This argument never orders unrelated acts.

An act with a selected parent pair therefore cannot count as the first recovery of its own comparison from *all* predecessors. If every act is required to be such an information gain, no chosen positive parental explanation is possible. For a total ordering of the whole family the novelty demand already contradicts one triangle, since its latest member is determined by the earlier two. This rejects a candidate definition of an intrinsic clock. It does not deny the cost of preparing a previously unconstructed expression.

## A stronger countermodel with complete information on every earlier side

The connected tree constructed in TREE.md admits a total extension of order type Z. To see it, maintain one finite topologically sorted interval. Start by sorting the finite partial forest. Append any new singleton, merge helpers and newly produced sinks in dependency order on the right. New parents of an existing vertex go on the left. The tip is always extended on the right. No two previously assigned slots change relative position and nothing is inserted between them. The right end grows without bound. If the left stabilized its oldest member would never get parents, impossible in the completed tree. Hence the intervals exhaust a copy of the integers. This ordering is a witness, with no input clock needed for constructing the tree.

In **any** integer order in which every act has earlier positive parents, every past cut already determines every comparison reading. Given a later position n and a cut t<n, recursively replace each act later than t by its two parents. The integer gap strictly decreases on every branch. After at most n−t expansions along each branch, a finite list of at most 2^(n−t) terms remains at or before t. Its XOR gives the reading at n. Every earlier record therefore induces the same complete partition as the whole family. This means equality of answers to all past comparisons suffices for equality of answers to every future comparison, target by target. It gives no fixed finite bank that works for every target, no free memory and no bound on preparation. It also makes no claim for dense orders with infinitely many intervening positions.

## The exact finite versus infinite distinction

In a countable connected positive family whose span is the separated ambient profile space, allow arbitrary F4 linear combinations as record entries and probe on the whole space. The following are equivalent.

1. One act has finitely many positive decompositions.
2. Every acyclic choice of explanations has a source.
3. Every maximal chain of recovery-closed linear banks has a first nonzero bank.

The first two are the tree theorem. Finiteness of H is equivalent to finite rank by spanning and distinctness. Finite rank gives 3 by the subspace calculation. In infinite rank make a paired basis inductively. At a stage project the next enumerated vector off the finitely many previously split nondegenerate planes. If its remainder is nonzero choose a partner in the orthogonal complement, which separates there by the finite direct splitting. Split off that plane. The union is a basis since every enumerated vector is reached. Each basis coordinate has an actual dual probe, its partner. Index the individual basis elements by the integers. The spans of all elements through index t are recovery-closed because a missing coordinate is detected by its dual probe. Their consecutive dimensions differ by one, their intersection is zero and their union is the full space. Adjoining endpoints gives a maximal chain with no first positive member. This proves the equivalence without assuming every infinite algebraic functional is representable.

None of the three equivalent conditions chooses a chronology. In particular, 2 quantifies over explanatory graphs, and 3 quantifies over possible information chains. A first act is not obtained by equating the two.

## Native finite checks

[frontier.py](frontier.py) starts at each product in the finite assignment, expands all available parents and keeps any unresolved leaves. It tests joint derivation, failure from each individual parent and every resulting frontier by native force. The 120-act menu yields [414 checks](data/FrontPorts.obl) and the full menu [1,021](data/FrontFull.obl), each with a reversed suite. The full witness recovers mask 211 by 41 successive expansions ending at 51 open leaves. These finite frontiers contain leaves at different depths. [Replay data](data/frontFull.json). No timed execution of an infinite tree is represented.
