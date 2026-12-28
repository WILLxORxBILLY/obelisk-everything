# Can otherness extinguish its own trigger?

**Yes, in an autonomous relational model.** Two different active pasts can converge on exactly the same complete state while other distinctions remain. **Under a reversible law** an exactly settled visible state must instead be accompanied by a changing hidden state. The minimum hidden dimension for a specified duration can be calculated exactly.

[Interactive laboratory](index.html) · [Lean proof](Probe.lean) · [Axiom log](proof.log) · [Native receipts](native.log) · [Colour model](colour.log) · [Quantum checks](coherent.log)

## The Vanishing Link Theorem

Take the [weak otherness proposal](../../otherness/OTHERNESS.md). A world has persistent sites and a symmetric, irreflexive relation D, positive somewhere. No truth assignments, signed exchanges, history registers or conservation rules follow from that proposal. In the first model the entire mutable state is D. We use the family of graphs having at least one site linked to all the others. That restriction keeps the result connected and otherness nonempty throughout the example. It is preserved by the evolution. The rule itself has no appointed centre.

An eligible relationship must exist, and each of its endpoints must have some **different** site to which it is not linked. A step deletes all eligible links. With M(i) meaning “there exists j different from i with no link ij”, the update is

$$
D'(i,j)=D(i,j)\land \neg(M(i)\land M(j)).
$$

Every charge uses the same criterion. The dynamics, exact tests for a missing link, persistent sites, and the sufficiency of this state are supplied. A positive-only sensor would require a separate analysis. The same final result is obtained if one deletes any eligible link at a time until none remains. The two witnesses for a deletion can be found among at most four sites including the endpoints. Repeated local operations need no simultaneous update for this conclusion. There is no inference here about how an observer detects the end of the sequence.

![The five-site collision](graphs.png)

Both histories have H linked to A, B, C and D. In the first world AB and CD are also present. In the second AB and AC are present. The first degree multiset is 4,2,2,2,2. The second is 4,3,2,2,1. No permutation turns one into the other. Both have six links, both change, both delete two links, and neither creates any link. The final four relationships are identical, including the identities of the endpoints. The drawings record the inputs outside the mathematical systems.

**Why this is self-extinction.** The link CD is itself a necessary condition of its own firing in the first world. The firing removes CD. In the second world CD never existed. No new relationship is written and every remaining one is identical in the two worlds. The same argument applies to AC with the worlds reversed. The lost distinction includes which relationship fired, even if an observer already knows that two firings occurred. Both worlds have the same future under every common operation on their final state. Conditioned on any common subsequent random choices this conclusion still holds. No external action log is included.

**Proof.** A site with a missing neighbour keeps that witness. A site with no missing neighbour never loses an incident edge. Thus the set of sites satisfying M is invariant, even during serial deletion. After all firings, precisely the edges with at least one endpoint outside M remain. The update is idempotent and commutes with every permutation of the sites. Conversely M can be read back from the result. Two inputs have the same result exactly when their missing-neighbour sets agree. [General Lean proof](Probe.lean#L9) · [Five-site proof](Probe.lean#L71)

This is a countermodel to logical necessity. It makes no claim that a closed quantum system can physically implement a many-to-one evolution without any extra degrees of freedom.

## The Five Site Minimum Theorem

Five sites are necessary and sufficient under the following conditions. The complete state is a simple undirected graph. The rule is deterministic, commutes with site permutations and only deletes edges. Both nonisomorphic inputs strictly change and have the same **connected** output. The proof also applies to a unique terminal graph determined equivariantly by the start.

On at most three sites the only connected input with enough edges for a strict connected reduction is the triangle. Symmetry prevents selecting a surviving proper nonempty edge set. On four sites the complete graph and the four-cycle likewise have transitive edge orbits. A tree cannot lose an edge and remain connected. The four-edge triangle with a pendant edge can reduce to the star by removing the edge opposite the pendant attachment. The five-edge diamond can reduce to a four-cycle by removing its central edge. The other edge orbits do not give another strict connected output. Thus no two input types can meet. The witness above attains five. [Exhaustive stabilizer check](audit.py) · [Results](audit.log)

## The Missing Record Theorem

For any output f, prior question q and additional record m, direct application of [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean) gives

$$
q\text{ recoverable from }(f,m)
\iff
\forall x,y,\quad f(x)=f(y)\ \land\ q(x)\ne q(y)\ \Rightarrow\ m(x)\ne m(y).
$$

At each attained output, number the different q-values on its fibre. Storing that index and decoding by the fibre table attains the lower bound. The smallest unrestricted alphabet has size equal to the largest number of different answers in a single fibre. For every past question at once the requirement is injectivity of the complete output. This concerns the ability to decode, without assuming the system has the operations needed to write such a record. [Lean reduction](Probe.lean#L107)

| Admissible inputs for a fixed star | Target | Exact supplementary cost |
|---|---|---:|
| The displayed pair | Which structure occurred | 1 bit |
| All 15 two-link inputs | Disjoint or overlapping | 1 precomputed bit |
| The same 15 | Disjoint or overlapping, reading only individual initial links | 4 pair tests in the worst case |
| The same 15 | Exact earlier labelled graph | 15 states, 4 bits |
| All 40 changing inputs | Exact earlier labelled graph | 40 states, 6 bits |
| All inputs including the star | Exact earlier labelled graph | 41 states, 6 bits |

For the two displayed worlds read CD before firing. For all two-link worlds, recording whether two different outer edges meet suffices. For the four-test bound, the six possible edges of the outer four sites come in three complementary pairs, one pair for each way to choose disjoint links. Inspect two complete complementary pairs. With zero positive tests the third pair must be present. With one positive the two edges overlap. With two positives both are known. This works with four queries.

For the adaptive lower bound, let the adversary answer **no** to each of the first two distinct questions. Four possible edges remain. If these are two whole pairs, any last question can be answered no leaving three edges with both possibilities. If they are one whole pair and two singletons, probing a singleton and getting no leaves both possibilities. Probing a member of the pair and getting yes also leaves both possibilities for the second edge. Hence three questions cannot suffice. [Independent decision tree enumeration](audit.py) · [Native fixed panels and SAT checks](native.log)

For k peripheral sites in a fixed star, the old peripheral graph may be anything without a vertex adjacent to all the others. Inclusion–exclusion on these forbidden vertices gives

$$
d_k=\sum_{j=0}^k(-1)^j {k\choose j} 2^{\binom{k-j}{2}}.
$$

At k = 4, the counts by number of removed edges are 1, 6, 15, 16 and 3. The total is 41. One input is already fixed. For general k the missing fraction among the $2^{\binom{k}{2}}$ peripheral graphs is at most $k2^{1-k}$. As k grows, almost the entire peripheral graph can be lost while retaining a connected world. All counts refer to the labelled state unless a shape is explicitly specified.

**Future interface.** Also consider supplying additional missing pairs before the rule fires. The future yes/no question here asks whether every site in a specified set now has a missing neighbour. The candidate probes are missing pairs, and the requirement for each site is its incident set. For at least three sites these requirements are irredundant. The guarded ObeliskSearch.memory_iff and the fibre theorem force exactly the support of missing pairs. Union updates the support and gives an attaining decoder. On four peripheral sites the possible supports are empty or any subset of size at least two. The native action quotient has exactly 12 states. This is a separate question from recovering the initial graph. [Lean proof on arbitrary irredundant requirements](Probe.lean#L150)

## The Binary Rigidity Theorem

Suppose instead that sites carry values, otherness is inequality, and the deterministic update commutes with every site permutation. Sites of equal initial value must have equal final values. Swapping those two sites fixes the input, so the swap must fix the output. Consequently the classes can only merge. With **two values**, if any final disagreement survives, no two old classes have merged. Every initial equality and difference remains. This restriction does not follow merely from symmetry and irreflexivity of D. [Lean proof](Probe.lean#L373)

## The Seven Charge Theorem

The binary obstruction can be overcome with multiple charge values even if all site and value names are interchangeable. Use the same rule at every position. Any value occurring exactly once is replaced by the uniquely most frequent value, when that winner exists. All other values persist. This is a collective comparison rule. It supplies a population, multiplicity tests and a simultaneous update. The winning value is unique, so no choice of a person or a preferred name is needed. Restricting to populations with at least two repeated values keeps otherness nonempty.

![Two value populations with identical outputs](labels.png)

| Initial values | Initial class sizes | Complete result |
|---|---|---|
| α α α α β β γ | 4 + 2 + 1 | α α α α β β α |
| α α α δ β β γ | 3 + 2 + 1 + 1 | α α α α β β α |

A second application changes nothing. The equality of the first and fourth positions distinguishes the two pasts and is erased. The same fibre theorem makes a single separating bit necessary and sufficient. For this exact result and four available values, 30 changing inputs give 15 different past comparison tables. The values themselves require five supplementary bits and the past comparison table requires four. Index the possible predecessors in the chosen category to attain these bounds. [Lean proof](Probe.lean#L399) · [Native measurements](colour.log)

**Minimum for this stronger setting.** Require a deterministic map commuting with all site and value renamings, outputs using existing input values, two genuinely coarsening inputs of different class sizes, and a common output with at least two values. A map on input classes must commute with every interchange of two equally sized classes. For a given size group the action either stays within the group by a permutation or sends it entirely to a class whose size is unique. This follows by fixing one class, varying the others freely and then exchanging the fixed class with its peers. Up to five sites this gives no nonconstant strict merger. At six only the size pattern 1 + 2 + 3 permits such a merger. Two different input shapes therefore need at least seven sites. The displayed example attains seven. [Enumeration of all size patterns and permitted class maps](colour.py)

## The Reversible Duration Theorem

Consider a fixed visible result y with d visible predecessors **including y itself**. Prepare the same clean memory independently of which predecessor is used. One time-independent injective update acts on the complete system. Require every input to show exactly y at each of the next T steps. Count every other state variable, including any clock or phase, as hidden memory. For this single collapsing fibre the exact minimum is

$$
\boxed{m_{\min}(T)=1+(d-1)T.}
$$

**Necessity.** For every changing input x use its complete states at ages 1 through T. Also include the state of the y preparation at age T. All show y. Two with the same age must be distinct by injectivity. If two with different ages coincided, cancel the common earlier number of updates. The earlier entry came from a changing input. That input would now equal a state at a positive age of the other preparation, whose visible value is y. This contradicts its original visible value. The full list of addresses must therefore be separated in the hidden record. The fibre theorem gives a decoder for the addresses. This argument does not require the y preparation to stay put internally. [Lean bound](Probe.lean#L218)

**Attainment.** Give the clean marker its own state and allocate one hidden marker (x,t) per changing input and positive age. The clean y is fixed. For each x make a disjoint cycle from (x,clean) through (y,(x,1)), …, (y,(x,T)), then back to (x,clean). Leave unused combinations fixed. This realizes the requirement with one permutation. It intentionally releases the earlier input at step T+1. [Lean construction on the occupied states](Probe.lean#L275) · [Full product verification](audit.log)

For the five-site star the price is **1 + 40T**. The horizon counts repeated applications in the model. No external clock may silently change the operation or halt the cycle.

![Memory states needed for eight visible updates](cost.png)

## The Restless Record Theorem

An injective update cannot carry a changing state directly into a fixed point. In fact it suffices to require that each active state and its own successor remain distinguishable for one further update. Induction keeps the complete state moving. If an initially changed visible result stays fixed forever under an injective update, the hidden states can **never repeat**. A repeat would cancel back to the changing preparation. This excludes indefinite exact settlement with finite hidden memory under those assumptions. It does not prove that the underlying law must be reversible. [Lean proof](Probe.lean#L500)

## The Orthogonal Record Theorem

For a quantum version use orthogonal basis inputs for the d visible alternatives, one pure clean memory, the same unitary at every step and an exact pure visible result y for each required age. All unobserved degrees of freedom count. The same minimum 1 + (d−1)T holds for hidden Hilbert-space dimension.

Indeed the selected states above are pairwise orthogonal. For equal ages this is preservation of the original inner product. For unequal ages cancel the smaller unitary power inside the inner product. The resulting visible states are orthogonal since one is a changing initial basis input and the other already shows y. All selected states lie in the subspace with visible factor y, of dimension m. The permutation construction extends linearly to a unitary giving equality. At each required step the full superposition is carried coherently by memory. This result concerns exact pure resets. It gives no approximate bound for the separate Majorana compression problem.

Lean checks the general preservation-of-distinction argument with an abstract symmetric relation. For a general unitary, only the selected states through the horizon need be visibly sharp. The inner product argument on those states, the dimension bound and the linear extension are written deductions. [Lean separation](Probe.lean#L450) · [Exact checks on matrix units](coherent.log)

## Scope and reproducibility

The point of the attack is to separate deductions from dynamics. The graph update and the plurality update are possible laws on the stated data. The graph collision disproves universal compulsory transfer. The voter work in [closure](../closure/README.md) used dynamic donor choices. This comparison removes directed donors from the first example and tests actual loss of the full earlier state. The [compulsory memory result](../../compulsory-memory/README.md) has stronger clean-state and exchange symmetry assumptions. Its clean input separation does not govern these examples. The [detailed balance witness](../../../obelisk-v7/OPEN.md#L4038) is about reversible transport and product structure. No such inference is used here.

[Lean log](proof.log) · [Axiom audit](verified.log) · [Native receipt](native/checked-result.json) · [Prior replay](replay.log) · [Rival checks](rivals.log) · [Original core controls](controls.log) · [Interface checks](viewer.log)

The previous archive, closure proofs, schedules, graphical controls, both native checks and its saved deterministic limit failure were replayed on private copies. The memory-arrow, memory-without-readout and undo enumerations and the 21 detailed-balance settings were rerun. The earlier work is evidence about different regimes. The first native request independently evaluates all 1,024 boards using Boolean circuits and measures repair costs, stable partitions and SAT counts. The second checks the four-colour histories. Both were replayed with expected digests. Three local-suite repairs agree. Finite counts and size minima are supported by the supplied exact enumerators and written arguments.

Inside this study use `sh check.sh >proof.log`, `python3 -B audit.py`, `python3 -B native.py`, `python3 -B colour.py`, `python3 -B coherent.py`, and `node check-view.cjs`. The scripts require the sibling installations and cache. The standalone HTML requires only a browser. The controls and earlier replays can be repeated with `bash controls.sh`, `bash replay.sh`, and `bash rivals.sh`. The private copies and rendered browser profile are excluded from the archive.
