# What could require an occurrence? What could require a beginning?

## Separate the two questions

Let S include the entire static model, all expressions and all their possible answer tables. A performed token is an occurrence of a specified interaction. In particular, the value of an expression is not assumed to be a token. The model has a positive comparison. A static expression may have a uniquely forced, nonidentity value.

1. Interpret the performed trace as empty. Every old expression, including every signed word product and every force judgement on the same queries, retains its interpretation. Every requirement governing what happens *if* a token is issued holds vacuously on this trace. Finite trace syntax includes ε. This gives an explicit model of no first act.
2. Take a positive pair a,b. Without a new actor, s=produce(a,b) gives turn(s,a)=b. Allow the single exchange as a token. This gives a compatible one-letter trace of the same static structure. Any static test of occurrence would have to give opposite answers on identical data. [Lean](Gate.lean) checks this indistinguishability for any test of the reduct. The two expansions above supply the semantic premise.
3. Now even grant actual activity. The same actor gives turn(s,b)=a. Every strict step permitted by a fixed menu of these turns has its strict reverse. Any alleged first exchange can have that reverse prepended. This uses a fresh legal expression of the same value if necessary. No enduring physical identity is needed. A two-sided alternating history satisfies the local rule. Such a history is a family of compatible finite windows, not a single finite F20 word.

Thus if an act **means** the positive comparison itself, existence follows from the positive-pair premise. It gives no chronological fact. If an act **means** execution of a query, this experiment contains actual executions because the tests were launched. The question is whether the model itself requires such a launch. No static rule in this fragment does. Even eliminating every explicit turn instruction leaves the [whole class of computable profile responses](UNIVERSAL.md) intact.

## Does maximality, fairness or a ban on immediate undo help?

For a fixed static menu, make a graph whose vertices are nonzero profiles. Join x to y when some actor a has B(a,x)=1 and turn(a,x)=y. The actor is unique on each edge, a=x+y. The graph is simple and undirected by the exchange identity. This is a graph of alternatives. No update rule is postulated. We now test stronger proposed premises on possible paths in it.

In any finite connected simple component of minimum degree at least five there is a closed walk using every **directed** edge exactly once, with no immediate reversal, including at the seam.

**Proof.** At each vertex permute its neighbours in one cyclic order. Route each incoming arc to the outgoing arc specified by this permutation. All arcs split into closed tours and none backtrack. If at a vertex different tours still meet, partition its incoming arcs by tour. Select one arc from a smallest class. At least three arcs lie outside its class. At most two are forbidden swap partners, the successor and predecessor of its neighbour in the local permutation. Swap outgoing assignments with a permissible arc of another class. The swap joins two tours, retains a permutation and creates no reversal. Iterate. Distinct remaining tours cannot have disjoint vertex sets in a connected component, so there is just one. Its length is optimal for visiting every directed edge. Five is a sufficient bound. No necessity claim is made.

Extend this tour periodically over the integers. Every available directed move at every vertex occurs infinitely often in **both** directions of time. There is no idle cut and no immediate undo. Such a path has no endpoint at which to extend a discrete consecutive path by one step. Conversely, if one insists on a first step while also demanding maximality under prepending, any candidate fails, since a legal predecessor other than an undo is available. The empty trace itself is extendible in the presence of an edge. Adding two-sided maximality to try to force existence can therefore exclude the desired beginning as well.

| Production depth | Vertices | Least degree | Shortest period covering every directed move |
|---|---:|---:|---:|
| 2 | 120 | 25 | 3,808 |
| 2 | 135 | 28 | 4,896 |
| 3 | 120 | 56 | 6,720 |
| 3 | 135 | 64 | 8,640 |

[history.py](history.py) constructs every component and tour. [Backwards.obl](data/Backwards.obl) checks the 120 produced actor rows on all 255 possible targets and all 15,360 directed responses of the full menu against eight separating projections. Depth two uses a subset of those same expressions. [Cyclic vertex lists](data/tours.json) include every seam implicitly by modular indexing. No initial charge selects a component. The two components at each depth can be distinguished after construction by Q(x)=Σ xᵢ + Σᵢ<ⱼ Bᵢⱼ xᵢxⱼ over the binary field. This follows from the unique quadratic refinement with Q(pᵢ)=1. Positive products of two Q=1 inputs have Q=1, and the enumeration checks saturation. A hot step with such an actor preserves Q. Connectivity inside each level is separately checked by search. Q is a derived label here. The profile graph does not describe physical carriers.

For N vertices and m actors, generating the adjacency costs Nm pair tests. A graph with D directed incidences requires O(N+D) stored entries. The straightforward merge verifier scans at most D arcs per pass and at most D² candidate pairs, with O(N+D) passes. Outputting a full tour alone costs D indices. These prices describe construction of witnesses, not the cost of causing an exchange.

## More local conditions

Translate any time-independent finite list of allowed length-k windows over a finite activity alphabet into its overlap graph, with k−1 symbols per vertex. A walk as long as the vertex count repeats a vertex. Repeat the intervening cycle in both directions. Consequently **arbitrarily long locally valid active paths imply a beginningless locally valid active path**. In the acyclic case a path has at most the vertex count minus one edges. This is the standard finite graph pumping argument. It extends to finite auxiliary memory with no marked start. If unbounded stretches of inactivity are allowed the cycle need not have an act. For unbounded numbers of acts use a repeated vertex bounding a segment containing an act, which exists once the path has more active edges than vertices.

A nonempty finite word has a first letter by definition. Compulsory nonempty finite-word semantics would settle both issues by assumption. More generally, a successful derivation must make the empty expansion inconsistent **while leaving at least one realization**, and must exclude histories with no least event in the intended order. Neither fullness of the answer table nor local reversibility does this. External boundary data, a well-founded past or physical records could change the problem. None has been inferred here.
