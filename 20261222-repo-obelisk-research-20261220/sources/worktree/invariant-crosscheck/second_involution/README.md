# The Unique Path Theorem

**One extra involution would force infinitely many wrong pairings among vertices reached by a unique path of length two.** This holds at every choice of center, with a suitable rival there. The existence of such a rival in any legal port model remains open. We prove a necessary and sufficient condition and reduce the particular port configuration that could witness failure.

[Graph theorem](Narrow.lean) · [One pattern](Ratio.lean) · [Infinite ambiguity](Rival.lean) · [Exact repair](Price.lean) · [Verification](receipt.log)

## What the record supplies

A hidden model has a type of ports and a ternary operation satisfying Obelisk.One.Axiom. S denotes the guarded operation, with S(a,a,p) = p. A vertex is the exchange S(a,b,–) on a distinct pair of ports. The record is the entire simple graph G on the exchange functions in any enumeration. Edges record commutation of distinct functions. The target R(x,y) means agreement of the two functions on exactly one input. A consequence of the port law identifies this with distinct pairs sharing a port. The input to the decoder contains no port names, coordinates, orderings, comparison, or conjugation functions. Once the guarded table is recovered, all future finite compositions can be evaluated by substitution. Unused diagonal data and original external names are outside the target.

Take any x. Its closed neighborhood M(x) consists of x and its neighbors. A candidate at x is an automorphism u of the **whole** graph satisfying u² = id and Fix(u) = M(x). The hidden model supplies one such permutation, Tₓ(y) = xyx. The prior [Third Symmetry Theorem](third-symmetry.zip) proves that unique agreement is recoverable exactly when there is one candidate at x. In that case the graph selects the unique candidates at every vertex. The prior star decoder recovers the ports as certain subsets of vertices, then evaluates the operation using the intersections of these subsets with closed neighborhoods.

For the main results there are at least three ports. Fewer ports give at most one vertex, with identically false agreement and no second permutation. There is no assumption of a field, a uniform bound on common neighbors, the earlier two-mark rule, P = NP, or a finite observation horizon.

## The graph test

Let U(x) consist of vertices p outside M(x) with exactly one common neighbor with x. Thus each p has a unique intermediate z on a shortest path from x. Every candidate fixes z. It must take p to another member of U(x) with this same intermediate, by adjacency, injectivity, and preservation of the number of paths. It has no fixed point there.

The following conditions are equivalent at one arbitrary x in any represented graph.

1. There is exactly one candidate at x.
2. Any two candidates at x disagree at only finitely many members of U(x).
3. There are finitely many realizable answers R on G.
4. Some finite alphabet of additional data suffices for exact recovery of the entire R.

When these conditions fail, for any true presentation and any x there exists a candidate at x disagreeing with the true one on infinitely many members of U(x) and infinitely many vertices sharing a port with x. This does not quantify over *every* rival individually. [Graph-only criterion](Narrow.lean) · [All finite tags](Price.lean)

### Why the unique paths suffice

In the proof only, write two exchanges sharing a port as X = {∞,0} and Y = {∞,5}. These symbols index a progression. The law gives an injective chain by repeated translations and unique division of an individual translation into a specified number of equal steps. In [Two.lean](Two.lean) one unit is 80 steps and the second port of Y is step 400. The positive scale identity used there is

    S(o−t, o+t, o+i) = o+j    when i j = t².

Here the indices stand for ports on the chain. The proof derives the identity by translating the origin and invoking the guarded scaling and individual-root theorems. The only arithmetic in that argument is on natural-number indices.

Two paths exist in every model.

    X — {−3,3} — P = {1,9} — Y
    X — {−4,4} — Q = {2,8} — Y

For P, any intermediate swaps ∞ with 0 and 1 with 9. Its outputs agree with those of the displayed intermediate on ∞, 0, and 1. The agreement set of two exchanges is closed under S by covariance. It therefore contains 2 and 3. Since 3 is fixed, both exchanges fix it, and agreement elsewhere forces equality by the port law. For Q the same reasoning doubles 2 to 4. Thus P and Q belong to U(X).

Any common neighbor of P and Q agrees with Y at 2, 8 and 9. The following are the actual closure computations.

    S(2,9,8)       = 52/5
    S(2,8,9)       = 29/4
    S(2,29/4,9)    = 31/5
    S(2,52/5,31/5) = ∞

The last step uses the midpoint identity. This forces agreement at a fixed port of Y and also at another input. Hence **Y is the only common neighbor**. Both uniqueness arguments concern the whole ambient graph, including vertices outside the displayed paths.

If a candidate sends Y to the wrong place, it must send P or Q to the wrong place. For any z there are at most two vertices touching X adjacent to z. Indeed each port of X occurs exactly once in M(z). Finitely many mistakes on U(X) therefore give finitely many mistakes on the touching vertices. [Transfer](Narrow.lean) · [Bound of two](Sphere.lean)

### Why finite errors disappear

A real port star A meets each closed neighborhood exactly once. The same is true of its image under an arbitrary graph automorphism. Two such subsets cannot differ by a nonempty finite set in one direction. At a disputed vertex the prior escape lemma gives a closed neighborhood avoiding the finitely many replacements, contradicting the exact count.

If every candidate at X acts correctly except on finitely many touching vertices, transitivity of the **true** turns transfers the statement to every center. Fix another presentation, with turns D. For each z in A, D_z agrees with T_z on A apart from a finite set. The preceding argument forces D_z to carry A onto A. Given z,t in A, compare

    D_{D_z(t)} = D_z D_t D_z
    T_{T_z(t)} = T_z T_t T_z.

On A the right sides agree outside finitely many inputs, and D at its new center also agrees cofinitely with T there. Choose a remaining input. Two true turns centered in A sending it to the same point have the same center, by uniqueness of a midpoint in A. Thus D_z(t) = T_z(t) everywhere in A. The prior star tests now pass in the other presentation. This gives inclusion of the touching relations, and their exact row counts force equality. [Finite errors](Almost.lean) · [Star transfer](Contact.lean) · [Propagation](Sphere.lean)

## The Single Pattern Theorem

Here is an equivalent test **for finding a countermodel**. Fix any two distinct ports a,b in a prospective model and let X = {a,b}. For d different from both, form

    D(d) = S(a,d,b)
    P(d) = {d,D(D(d))}.

If recovery fails, some candidate must send some P(d) somewhere other than Tₓ(P(d)). Conversely, any such failure gives an extra candidate. These are witnesses for the proof. The decoder receives no chosen a, b or d. The use of an arbitrary specified end a is justified by transporting the candidate with a true turn at a neighbor of X, which swaps a and b. The transported candidate can differ from the original one. [One end](Three.lean) · [Exact countermodel equations](Narrow.lean)

To see why this suffices, compare a candidate to the true turn by composing them. Let g be the resulting graph automorphism. Suppose g fixes all P(d). On the progression for an arbitrary Y = {∞,20}, with X = {∞,0}, each of the first three pairs below is a P(d).

    A = {4,16}    B = {21,84}    C = {8,32}
    Q = {12,28}   Y = {∞,20}

Q is the unique common neighbor of A and B. A competing neighbor agrees with Q at 4,16,21. Closing this set gives 232/7, 146/11, 122/5 and finally the fixed port 28. Y is the unique common neighbor of Q and C. Starting from 8,32,28 gives 38,23,68 and finally the fixed port 20. Therefore g fixes Q and then Y. The construction uses 770 steps per unit to clear denominators. [Kernel proof](Ratio.lean)

In the diagram the three pinned intermediates U,V,W are the opposite pairs at 8,42,16. Primed vertices are the true reflected pairs. The test stage is conditional. The calculation establishes the last two forced images from the test images. A full-graph candidate could in principle send a test to another vertex outside the drawing. The checked induced subgraph has 14 vertices and 17 edges. Its layout illustrates the argument and carries no mathematical constraints. [Exact edge check](diagram.cjs)

## The Infinite Ambiguity Theorem

An arbitrary graph automorphism acts on the space of all possible answers by pulling back their relations. This action can change the answer. In particular, pulling s back by a turn Tₓ of presentation r gives a new answer Fₓ(s). Its turns at y are Tₓ D_{Tₓ(y)} Tₓ, where D belongs to s. This formula relates **different** presentations. It follows by reindexing, with no invariance assumption. [Action](Action.lean)

If Fₓ(s) is independent of x, and the analogous condition holds with r and s exchanged, then r = s. For a fixed input p, the equality Tₓ Dₓ(p) = Dₓ Tₓ(p) propagates along edges. At adjacent x,y each true turn fixes the opposite vertex. Independence lets us replace the pulling center x with y in the transport formula, once in each direction. At x = p the equality holds. The two paths above supply connectivity for touching exchanges. A bridge sharing a port with each of two arbitrary exchanges gives connectivity of the whole graph. Consequently all the turns of r preserve s and the prior uniqueness of a preserving turn yields equality. [Propagation](Commute.lean) · [Paths](Lines.lean)

If the images Fₓ(s) vary, there is a touching pair with different images. Subdivide between them into n! steps. Along this chain the sequence of answers is obtained by repeated application of one permutation. A repetition among the first n+1 answers would give a period at most n and hence dividing n!, contradicting the different endpoints. Thus infinitely many different answers occur. When s comes from one extra involution, independence in one direction implies it in the other by that involution. Hence conjugates of this single rival by individual true turns already generate infinitely many answers. Their centers can vary. This proof gives no lower bound of infinity on the number of candidates at a single center. [Subdivision](Growth.lean) · [One source](Rival.lean)

On the fixed graph, Obelisk.recovery_iff_constant_on_fibres gives the exact price. A tag on realized answers works precisely when it separates every distinct answer. The identity tag attains the quotient and the prior turn table is an equivalent attaining record. A presentation-dependent tag must separate presentations with different target answers. Thus no finite tag suffices in the ambiguous case. This concerns the entire relation. A single specified yes/no query still takes at most one bit. [Minimum and attainment](Price.lean)

## The Four Vertices Theorem

The graph-only obstruction can be read locally. Pick a true T at x. Recovery fails exactly when there is a single rival u at this x with the following property for **every** finite forbidden set F. Somewhere outside F there are four distinct vertices

    p,    q = T(p),    r = u(p),    s = u(q)

all with their unique path from x through the same intermediate z. The intermediate can vary with F. The four are neighbors of z and their underlying port pairs are disjoint, since each port occurs just once in M(z). The four need not form a cycle in the commutation graph. Their pairing lines record the actions of the two involutions.

For the forward implication take the infinite discrepancy set from the Unique Path Theorem. Discard F and its inverse images under T, u, and u after T. They form a finite union of finite sets. For any remaining discrepancy p, the two maps preserve its unique intermediate and have no fixed point there. Involutivity gives all six inequalities. For the converse one such disagreement already distinguishes the candidates. [Kernel equivalence with recovery](Four.lean)

The sharp outstanding question can now be posed on the pattern above. At X = {∞,0}, put P = {1,4} and Z = {−2,2}. A rival taking P to the wrong place still has to send it to a pair {e,Z(e)}. To see this, Z is the unique common neighbor of X and P by the same doubling argument as for {2,8}. Both X and Z are fixed, and adjacency to Z forces the partner of e. The pair must avoid the endpoints of X, Z, P and Tₓ(P), because it is a distinct neighbor in M(Z). The problem is to rule out that new pair using only constraints on the full graph, or exhibit a port model extending such a substitution. Assuming the rival permutes the displayed finite sample would eliminate exactly the case that needs to be tested.

## Verification boundary

The main Lean source chain starts at [Probe.lean](Probe.lean), which imports Obelisk and the previous study. Each of 16 files was checked individually with Lean 4.36.0 and `lean -j1 -DwarningAsError=true`. The combined logs cover 93 new theorem declarations. The additional sequential rerun was stopped after the first four files under heavy concurrent load. The receipt uses the successful individual checks, including the strengthened two-path result and its downstream proof. No Lake builds were used. [Dependency lists](verified.log) · [Receipt](receipt.log) · [Canon queries](queries.log) · [Frozen checks](replay.log)

The unrestricted three-generator search and its image cases returned unknown. The sharper search also returned unknown, including the version with explicit local constraints. The original third control returned unknown and a subsequent run exceeded its process limit. Isolating its finite instances then proved that a touching vertex cannot be sent to a neighbor. The logs retain both unsuccessful runs. These solver probes neither prove impossibility nor supply a model. [Earlier search](three.smt2) · [Earlier output](separate.log) · [Initial control](first-controls.log) · [Timeout](timeout-controls.log) · [Sharper search](four.smt2) · [Sharper output](local.log)

A written consequence of [ratio_search](Narrow.lean) is that a negative witness, if one exists, may be sought on the term closure of just three ports under S and the two output coordinates of the candidate. Put the guarded diagonal in normal form. Expand the two sample witnesses universally in the premises of the port law. The remaining tests are universal constraints, plus the specified ground discrepancy. Restrictions to the generated substructure preserve them. Conversely, if every finite term depth has a consistent equality pattern satisfying all fully represented ground instances and congruences, the finitely branching tree of such patterns has an infinite branch. Quotienting terms by the resulting equality gives a model. A single finite surviving pattern cannot settle this. No empty depth or full branch has been established.

For comparison, a finite-field argument for commuting involution graphs also investigates the action on the second sphere. [Bryden and Rowley, Lemmas 9–11](https://arxiv.org/pdf/2509.25901#page=9) The proof here uses no transfer of their field or counting hypotheses.

To replay the receipt use `sh verify.sh receipts`. To run the Lean files with the existing sibling dependency cache use `sh verify.sh`. After unpacking the archive, `sh verify.sh bootstrap` reconstructs the dependency chain from the bundled prior study with the shared read-only v7 cache. For the recorded adversarial comparison in the original study layout use `bash replay.sh`. Optional solver probes use `Z3=/path/to/z3 python3 -B separate.py` and `Z3=/path/to/z3 python3 -B local.py`. Timings can vary. All outputs belong to this study.
