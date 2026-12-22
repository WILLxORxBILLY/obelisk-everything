# The seventh participant

[Interactive 3D study and atlas of 68 cycles](Index.html) · [Longer cycles](traveler/Index.html) · [16K opening](seven-0.png) · [Lean](Probe.lean) · [Axiom report](lean.log)

**A send can create the contact that uniquely qualifies for the next send.** The seven-participant construction uses one local comparison throughout. No remembered age or external choice between enabled sends is required along the cycle. There is a limit to what this establishes. A comparison must be supplied, and an enabled interaction must occur for the graph to advance.

### What changed

Keep the fixed-participant interaction from [The next opening](../onset/README.md). Contacts form a simple undirected graph. Acting along a → b toggles b–x for each neighbor x of a other than b. A send is an *opener* when it adds at least one link. Call a handoff *fresh* when the next send uses a link just added, in either direction. Freshness is measured after choosing each send. The positive rule never reads it.

The only state available to a policy is the current graph. An anonymous deterministic policy picks at most one ordered contact and must carry that choice along every relabeling. A local test may also return several matches on other graphs. For a partial policy, leave ties unresolved. No tie occurs on the positive cycle, so its execution needs no global uniqueness test. The proofs treat one send as one atomic update. They supply neither a distributed protocol for obtaining the neighborhood information nor a law specifying when the first send happens.

## The Echo Theorem

The [previous square](../onset/README.md) had four opening directions after its first change. A new contact could continue, but identifying exactly one send was unresolved. Allow even a policy that can inspect the entire present graph.

Call a vertex fixed if every symmetry of the current graph leaves it in place. Every ordered send selectable by a deterministic anonymous policy has two fixed endpoints. Conversely, any ordered contact with both endpoints fixed can be specified at this graph type and transported to every relabeling consistently. Choosing between several such contacts is an extra rule.

**If exactly one opening direction has two fixed endpoints, the next graph either has no such direction or has only the very same send, which restores the original graph.** This holds for arbitrary graph size.

* Every old symmetry preserves the selected sender and receiver. The toggle commutes with it. Old symmetries survive, and the set of fixed vertices can only shrink.
* Any edge joining two fixed vertices admits some opening direction. Otherwise the endpoints have identical closed neighborhoods and swapping them is a symmetry.
* If a → b opens b–x and x is fixed afterward, it was already fixed. Then a → x was a second fixed opener, via b. So a sole fixed opener cannot create a new edge between fixed vertices.
* The only remaining possible pair is a,b. The reverse b → a cannot gain an opening because b's contacts outside a's closed neighborhood stay unchanged. The same send twice restores the old graph.

Lean checks `necessity`, `inheritance`, `shrinks`, `alternatives`, `swapObstruction`, `onlyEdge` and `echo`. This also explains why a new *local* asymmetry is possible in the next example. The old graph already distinguishes the participating vertices globally. No previously equivalent vertices become inequivalent.

The [independent census](smallcheck/README.md) gives the sharp minimum of six for a recurring sole fixed opener. Among the 66 inherited six-role graph types, 31 have no fixed opener, 15 have one and 20 have several. Of the 15 solitary choices, 12 stop and three repeat the same send.

## The Seventh Participant Theorem

**Seven is the minimum size of a connected fixed graph supporting an endless fresh handoff under any deterministic anonymous present-graph policy**, where the topology can change on the fixed set of participants. Even a policy allowed to read the full graph cannot exceed three successive sends linked by fresh handoffs through size six. At seven, local comparisons suffice.

### An attaining construction

For each existing ordered contact a → b, check two facts.

1. Some neighbor of b has degree one.
2. Exactly one common neighbor of a and b has fewer contacts than a.

Enable the contact precisely if both tests pass. The first test detects the earlier quiet response. The second asks for a unique witness among shared neighbors. No numerical ID enters either comparison. This predicate was found by exploring small cycles, then checking it exhaustively. It is a supplied interaction law. It is possible to evaluate it from the current neighbor lists of the two endpoints and contact counts of their neighbors.

![The first unique send creates the next](frame0.png)

| Phase | Unique send | Shared witness and degree | Sender degree | Added at receiver 3 | Removed at receiver 3 |
|---|---|---|---:|---|---|
| A | 6 → 3 | 2 with degree 3 | 4 | 4 | 2, 5 |
| B | 4 → 3 | 6 with degree 4 | 5 | 1, 2, 5 | 6 |
| C | 5 → 3 | 1 with degree 3 | 4 | 6 | 1, 4 |

At A the rows are [8,48,88,101,102,90,60], with bit j marking contact j. All rows, counts and events are in [states7.json](states7.json). Example A → B opens 3–4. In B, 6 is now the only shared neighbor of 4 and 3 with degree below 4's degree. **The previous sender has become the witness for its successor.** This happens at that transition. It need not happen for the others. The receiver stays the same throughout.

The receiver has degrees 4, 3, 5 in turn. The graph degree multisets also differ. The operation therefore gives three genuinely different anonymous configurations before returning. Lean checks every candidate at each of the three phases and proves the handoff at every natural index in `unique`, `update`, `passes`, `returnThree` and `succession`. The index is used to state the induction result. The local predicate does not receive it.

### Stress tests

Removing the first test gives 6, 4 and 5 candidates. Replacing “exactly one” with “at least one” gives 1, 1 and 2. The controls inspect the original three graphs. They do not pick a winner at a tie. The two earlier six-role starting graphs give zero candidates under the new rule.

Of all 853 connected seven-participant graph types, 750 have no match, 42 have a tie and 61 have a unique match. Of the 61, only the three cycle states sustain indefinite fresh handoffs. Six other types repeat old contacts and the remaining 52 reach a halt or tie. These are counts of graph types, with no probability assumption. See [rule census](wheel.log) and [independent check](confirm7.log).

### Why fewer cannot work

[Exhaustive search](smallcheck/fresh.py) considers every connected graph type through six vertices and every ordered move fixed by all its symmetries. A candidate node consists of a graph type and an ordered send. A successor must use a contact opened by the previous send. On revisiting a graph type a deterministic rule must repeat the prior choice under relabeling. A legal repeat produces a cycle. A conflicting repeat ends the admissible path. At unseen types every fixed choice is allowed. This search requires no bound on how much of the graph a policy may inspect.

Through five participants the longest sequence is one send. At six there are 213 candidate opener nodes and 86 arcs between them. The longest sequence has three sends, even when the last one is allowed to delete only. All three-send examples lie in the earlier A component. The B component stops by two. See [checked witnesses](smallcheck/README.md). The lower bound is a finite computer-assisted deduction. The seven-role upper bound is kernel checked.

## The Fixed Receiver Theorem

Every recurring fresh cycle at seven under these policies uses a single receiver. The senders change. Cycles are counted modulo renaming and cyclic shifts of the starting point. We distinguish ordered choices, including opposite directions. We count recurring behavior, not all the arbitrary choices a policy might make elsewhere.

| Graph types in one circuit | Labeled period | Senders | Receivers | Cycles |
|---:|---:|---:|---:|---:|
| 3 | 3 | 3 | 1 | 28 |
| 3 | 6 | 3 | 1 | 2 |
| 4 | 4 | 4 | 1 | 2 |
| 6 | 6 | 3 | 1 | 30 |
| 7 | 7 | 5 | 1 | 4 |
| 8 | 8 | 4 | 1 | 2 |

[All 68 cycles](all-periods.json) · [16K sample](atlas-0.png) · [First search](cycle_audit.py) · [Second search](confirm7.py)

The first search uses neighborhood refinement, residual permutations, the fixed-set monotonicity theorem and a depth-first traversal without a length cutoff. Returning to an isomorphic graph preserves the size of its fixed set, so a cycle cannot shrink it on any step. The second uses unordered edge sets, complete permutations within degree classes, no fixed-set monotonicity pruning and independent replay. Both count type-simple cycles and follow each until the labeled graph returns. The second checks coverage by summing 7! divided by the automorphism count for each pairwise nonisomorphic connected representative. This equals 1,866,256, the labeled count computed separately by subtracting all possibilities for a proper component containing vertex zero. [Every cycle matched](confirm7.log). This result concerns seven only. It supplies no general theorem that the receiver must remain fixed for larger networks.

## The Direction Theorem

The same three graphs admit the reverse succession. It too uses a newly opened link on every step. Lean `backwards` checks these reversed updates. The reverse control supplies a different policy using membership in the three graph types and the inverse of the forward action. It can be extended to relabelings because all three graphs have trivial automorphism groups and distinct degree multisets.

**With the rule fixed**, the next interaction needs zero extra bits on this cycle. **With the rule hidden** the graph cannot identify which continuation was intended. Apply `Obelisk.recovery_iff_constant_on_fibres` directly to the present labeled graph and the target of the entire future graph sequence under either rule. The two futures already separate on their first update. Any adequate tag distinguishes the two directions. One Boolean attains the minimum by choosing the indicated iteration. See `direction`, `oneBit`, and `reusable` for the guarded `ObeliskSearch.memory_iff` specialization to the single family of separating Boolean queries. [Native check of the first differing phase](orientation.checked.json).

## The Witness Parity Theorem

On the three forward graphs, the target is acceptance of an ordered candidate. Record contact presence, the receiver's degree-one-neighbor flag and the two endpoint degrees. At A both 6 → 3 and 5 → 3 read (true,true,4,4) with opposite targets. By `Obelisk.recovery_iff_constant_on_fibres`, at least one additional bit is necessary. The parity of the common-neighbor count suffices. Require contact and flag, then accept degrees (4,4) with even parity, or degrees (5,3) or (4,5) regardless of parity. This decoder is restricted to the three graphs. Lean `decodeAll` and `localCost` cover all 147 queries, including absent contacts. [Native receipt](witness.checked.json). This is a current structural bit, with no persistent storage requirement. The separate [six-role repair](smallcheck/README.md) uses its own record and [receipt including halt](three-stop.checked.json).

## The Traveling Contact Theorem

[Interactive family](traveler/Index.html) · [Construction and proof](traveler/README.md) · [16K](traveler/forward-7-0.png)

For every n ≥ 5 there is a different construction with 3n+1 participants and labeled period n. One local test compares private and shared contacts. Reversing the handed wiring reverses the traveling send. Removing the wiring leaves a tie. All phases are rotations of one anonymous graph type, so the labeled period has a different meaning from the three distinguishable configurations above. The general result is a written proof with [finite checks](traveler/checked.json) through n = 20.

## Verification and reproduction

All outputs here are a side study. No external priority claim is made. Lean 4.36.0 checked [18 theorems](lean.log) with one job and warnings as errors. Run `bash check_select.sh` in this directory with the existing read-only cache, including the prior Feedback module. No Lake build. The old Schur interlacing, parity-cocycle and fold-tree counterexamples in the canon search concern different operations. The operative rival here is the earlier fresh-contact trigger, whose permission test requires history. We keep its freshness condition only as a property checked on trajectories.

* [Historical replay](previous.log) matched the 23 pinned controls, the earlier reconstruction checks and the controls through departure. I stopped the longer recompilation of archived studies after that point and reused the prior compiled imports. [Direct route replay](route.log) separately matched the feedback and onset tests, including the old counterexamples and growth control. Reproduce the latter with `bash route.sh`. The feedback audit is compared with the original feedback directory to avoid the collision between Feedback.log and feedback.log on a case-insensitive volume.
* Reproduce the [small cases](smallcheck/README.md) in their directory. Run Python 3 with bytecode disabled on `seek.py`, `cycles.py`, `wheel.py`, `cycle_audit.py`, `confirm7.py`, and `native_checks.py` here in that order. The initial cycle search only locates examples. The two complete traversals certify the counts. [Native receipts](receipts.log) cover the specified finite records with checked SHA-256 values and local-suite agreement. They do not certify the census.
* Use `python3 -B make.py`, `mkdir -p tmp` and `bash render.sh` to regenerate the viewer and high-resolution exports. [Desktop and mobile checks](browser.log) test the controls and every cycle. The atlas replays the chosen transitions. The first view computes the rule from the current graph on each step.
