# A forced distinction without a unique continuation

[Interactive paths](View.html) · [basis](Basis.obl) · [Core receipts](grading.log) · [Lean](Grade.lean) · [reproduction](replay.sh)

## What is assumed

Use the [two completions](../origin-29078/Read.md) and the original [contact rule](../participation-trace/selector/Probe.lean#L168). Bits in ascending order denote B,C,E,F,G,H,I,J. For candidate graph R, contact set s and row i, the sender must be active and have exactly one active neighbor of lower degree in R. Every permitted sender contributes the next contact set s XOR Rᵢ. No tie is resolved. The two graphs are alternative fixed hypotheses. The common grading below even survives switching between graphs. The six-step and identification results keep each graph fixed.

The quantum starting point was [the defect histories](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/POST.md) and [comparison versus classical effect](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/History.lean#L33). Comparing paths requires a common output. An environment retaining an orthogonal path label removes that cross term from an endpoint measurement. [Earlier direction work](../Obelisk-Witness-Direction/DIRECTION.md) and [signed native composition](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl) motivate keeping a sign convention separate from its observable consequences. No Ising duality is assumed here.

## The eight writes determine the grading

Across both graphs the distinct enabled write masks are

    59 107 110 147 156 181 206 213

Their duals, in the same order, are

    234 22 137 13 7 85 122 165

The matrix of binary inner products is the identity. Reading s against the duals gives eight coordinates. Adding a write flips exactly its own coordinate, independent of the guard or the other available moves. XOR of the duals is 245. Hence the sum of these coordinates is

    g(s) = B ⊕ E ⊕ G ⊕ H ⊕ I ⊕ J.

It reverses on all 512 graph-labelled edges (464 distinct ordered pairs). [Lean](grade-lean.log) checks the inverse table and that exactly one linear functional is odd on every mask. Adding a constant reverses the names of the two classes. There can be nonlinear alternatives.

For arbitrary binary write families an odd linear functional exists iff every zero-sum subcollection has even size. Necessity follows by applying the functional. Conversely assign one to each generator. The condition makes the assignment well defined on their span, and a basis extension completes the functional. It is unique iff the writes span. This is the [earlier separation criterion](../origin-29078/Read.md) applied to the writes themselves. Here they form a basis. Removing any one of the eight constraints leaves two solutions.

A direct search also classifies the common deterministic reversible readings on the union of all edges. Begin with distinct labels. Merge successors of equivalent sources, and predecessors of equivalent targets, until stable. Each merge is required by determinism or injectivity. At closure the induced partial injection extends to a permutation on the finite classes. There are 21 isolated vertices. On the other 235 vertices the finest such reading has four classes, exactly weak component (two choices) and grade (two choices). Only the grade alternates. The two components contain 125 and 110 vertices. This statement uses the unpruned union and a common time step.

## What coherent composition forces

Set Γ|s⟩ = (−1)^g(s)|s⟩. Let T have any complex entries supported on the allowed edges. Each matrix entry of ΓT + TΓ is T[t,s] times the sum of two opposite signs. Therefore

    ΓT = −TΓ                  ΓTⁿ = (−1)ⁿ TⁿΓ.

Every nonzero output of a definite-grade input lies in the prescribed grade. A zero output has no observed grade. A superposition over both input grades need not have definite grade. A branch-resolved channel also takes each definite grade to the opposite one if each Kraus map obeys this support condition and the output is nonzero. A no-move event or extra idle branch requires separate treatment.

The frozen Core computed both operator orders and their sum exactly for four eight-cell operators, by expanding each eligibility indicator into signed Z words and left multiplying by its X write. [Implementation](grading.py) and [operator construction](kernel.py). The arbitrary-coefficient conclusion is the entrywise proof. The Lean version verifies the integer entry identity.

## Where cancellation does extra work

Compare two choices of amplitude on legal edges, +1 everywhere or (−1)^weight(s) at the source. The latter is the unique nonconstant permutation-invariant binary linear character of the contact bits. Its adoption is an extra assumption. For two legal orders ij and ji with a common endpoint, the relative sign under this rule is (−1)^(weight(Rᵢ)+weight(Rⱼ)). Opposite write parities cancel. The same conclusion survives unequal weights only when the two path magnitudes agree and the phases oppose.

At 77 in graph 0 the actual two-step paths are

|Endpoint|Histories|Unsigned|Signed|
|---|---|---:|---:|
|229|EI, IE|2|0|
|107|FI, IF|2|0|
|100|FH|1|−1|

At 86 the two paths EI and IE to 254 cancel completely in graph 0. Graph 1 reaches 174 by IJ. At 197 the sole successors are 254 and 174 respectively. Their grades agree. Signed two-step addition turns eight multi-endpoint starts per graph into singleton support, and four starts per graph lose all support. Binary XOR of path counts also removes even multiplicities but does not represent complex interference.

These operators are transfer maps. Each graph has five possible senders. Each guarded translation is a contraction, so T/5 is a contraction and defines a possible accepted measurement branch. A two-step accepted output at 77 under the signed rule has probability 1/625 with this particular scaling, and conditional endpoint 100. The complementary outcome remains necessary. No deterministic quantum success is claimed. [Native per-path signs](Branches0.obl) and [Core comparison](native.log) agreed on every column of all four squares.

## Long-term composition

For each graph 97 of 256 starts admit an infinite path. Compute the greatest set with at least one successor inside it. No uniqueness condition is used. Among those 97, eighteen have multiple continuing moves. At six steps all continuing histories of each start agree on one recurrent contact configuration. At five steps graph 0 still has a split at 164 and graph 1 at 81. The numbers of continuing six-step histories per source are 1,2,3,4 with frequencies 76,13,7,1.

The recurrent sets are given by H=I=1 and B XOR C=1 in graph 0 or E XOR F=1 in graph 1. Each contains 32 configurations. In graph 0 the continuing sender is H for J=1 and I for J=0. [Cycle.obl](Cycle.obl) implements the actual affine restriction. Two steps add 15. Four steps return. There are eight four-cycles per graph. Some recurrent vertices also permit exits which die. Core needs five raw contact readings to recover a recurrent vertex.

Let p(s) be the common eight-step endpoint among continuing histories. The calculation verifies p²=p and p(t)=U p(s) for all 119 continuing edges in each graph, with U the cycle permutation. If any reading f sends every such edge to one deterministic injective evolution u, then u⁸ f(s)=f(p(s))=u⁸ f(p(s)). Injectivity forces f(s)=f(p(s)). This makes p the finest reversible deterministic reading of the continuing relation for that graph. [Lean proof](Quotient.lean) verifies this general implication. The finite hypotheses were checked in [verify.py](verify.py).

On the full unpruned matrices, T¹⁰=T⁶ holds in both graphs for both tested sign choices. No earlier four-step equality holds. Therefore T⁸ is idempotent. Its rank is 32. Each recurrent column has coefficient one at its own recurrent coordinate, no other recurrent coordinate, and possibly transient terms. All other nonzero columns are proportional to one of those columns. Rank follows by independence and spanning. This is an algebraic projection, with no orthogonality assumption. The signed choice annihilates ten additional input columns. Arbitrary phases need not obey this power identity.

## How to tell the graphs apart

For the 44 starts where either hypothesis admits indefinite continuation, keep all finite branches, including dead ends. Comparing complete endpoint supports at successive depths leaves 6,4,2,0 unresolved starts. At 118 the shared path is 118 → 229 → 121 → 234. The fourth endpoints are {118} against {118,63}. The extra endpoint is terminal. An observation restricted to continuing paths would lose this evidence.

Even the repeated query “is there support on an endpoint with even E,G,I parity?” suffices. A definite yes certificate requires an endpoint with exactly one path, a definite no requires no paths into the sector. Treat everything else as an unknown bit. This criterion works for arbitrary nonzero path amplitudes in the contact basis, preserving distinct endpoints as orthogonal outputs. Four masks out of 256 pass this conservative test, 84,93,161,167. The two of minimum weight are EGI and BHJ, both already lower-neighbor sets in the candidate graphs. An exhaustive proof of minimality over all possible instruments is not implied.

[Learn.obl](Learn.obl) derives the graph label and [Decide.obl](Decide.obl) applies it on all 92 input records, including both possible readings for unresolved bits. Core finds the four time readings necessary for that fixed test given the input state. Five initial contact bits plus those four suffice when charged separately. Observing support requires an exact model or repeated preparations with appropriate bounds. A single failed detection does not certify zero.

## Reproduction

Run `bash replay.sh` here. Adjacent source studies and frozen executables are read only. The quantum studies were consulted selectively. The finite enumerations are executable checks, with the stated algebraic parts separately verified in Lean. The browser view uses stored graph adjacency and recomputes all histories on demand.
