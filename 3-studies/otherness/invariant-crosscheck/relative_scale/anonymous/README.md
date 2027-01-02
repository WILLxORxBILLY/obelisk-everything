# The Tripling Theorem

**One kind of question at one vertex is as demanding as recovering the full agreement relation.** Choose any vertex X in the anonymous commutation graph of a legal Obelisk port model. For every neighbor Z of X, ask which neighbors of Z represent a factor of three from X, allowing either direction. If the graph determines these answers then it determines all the relative comparisons and the entire unique-agreement relation. Even one universally valid choice per incident edge suffices. If recovery fails, some edge at X has two legal presentations with **disjoint** answer pairs.

The remaining question is whether failure is possible in any legal model. The proof gives an exact graph condition. It does not prove the condition always holds. The rational line passes. The separate problem of recovering a **directed** ratio has a negative answer in every nondegenerate model.

[Equivalence](Criterion3.lean#L74) · [One answer per edge](Edge.lean#L41) · [Disjoint alternatives](Edge.lean#L63) · [Reversal](Reversal.lean#L30) · [Verification](verified.log)

## What is given

The input is a simple graph G. Each hidden presentation consists of a type P with at least three ports, a ternary table obeying [Obelisk.One.Axiom](../../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean) and any enumeration of the exchanges at distinct pairs. Edges join distinct commuting exchanges. Vertex variables in a query are positions in G. X is arbitrary and the test may be run at every vertex. No ordered endpoint, name of a port, set of ports, group, scale value, reference unit or chosen isomorphism between progressions is part of the readout. All admissible observations are static. In particular there is no follow-up oracle for exchange values. Without three ports there is no queried edge.

A hidden exchange induces a permutation of exchange vertices by conjugation. Call this permutation T at its vertex. The port law proves that T is an involutive automorphism with precisely the closed neighborhood fixed. An arbitrary graph automorphism need not be assumed to preserve any port. The graph-only procedures below use permutations purely as permutations of vertices. The graph can be infinite and the quantifiers need not be computable in finite time.

## How to ask the question in the graph

For each vertex v, consider **all** nonidentity graph automorphisms fixing v and its neighbors individually. The true permutation is among them. The formula [moving](Read.lean#L11) imposes no preservation of endpoints, agreement, or other permutations.

* To compare two changes A to B and C to D through Z, take every allowed choice of permutations at A, B, C and D. Compare the first two applied in succession with the second two on every neighbor of Z. See [compareGraph](Read.lean#L14). A positive result holds for all legal presentations. When the graph is exact, the test is necessary as well.
* To ask for a rational factor p/q, consider all families T of the allowed permutations, one at every vertex. Use the earlier [star test](../../universal_graph/Star.lean) on graph subsets to form the candidate incidence relation R. A passing subset meets each closed neighborhood once, is stable under its internal turns, and has a unique internal turn taking each member to any different member. R relates distinct vertices in a common passing subset. No subset is provided.
* For A and B neighboring Z, try every Y incident by R with both Z and A and every U incident with Z and B. Starting with Z and Y form a list by applying the permutation of the most recent element to the preceding element. Do the same with Z and U. Ask if entry p of the first list is entry q of the second, counting from zero. Existential witnesses may depend on T. The test requires success for every T. See [ratioQuery](Counting.lean#L8).
* For tripling take p = 1 and q = 3. For a given X, check whether for every Z neighboring X at least one B neighboring Z passes this graph test with A = X. This is [covered](Edge.lean#L10). It speaks only about G. The proof of [edge_test](Edge.lean#L41) identifies it exactly with uniqueness of the realizable agreement relation. It is enough to check any one X.

Here and below, exact means that all legal presentations of the given graph give the same unique-agreement relation. Exactness is a conclusion of the coverage test. In the direction using exactness, the prior [pointwise stabilizer theorem](../../universal_graph/Criterion.lean#L114) forces a unique nonidentity choice at each vertex. The star test then reads the true relation. In the other direction each admissible presentation supplies one family among those tested. This proves soundness even when some candidate families are spurious.

## The Reciprocal Pair Theorem

The integer counts in the test acquire their ratio meaning from the operation. In any one legal presentation take adjacent Z and X. For p,q positive, the port law produces a progression of distinct ports u with Z fixing a and u(0), and X fixing u(pq) and its reflection under Z. Write W(i) for the exchange fixing u(i) and its reflection. This progression is constructed in the proof for the first neighbor alone. The second neighbor B is unrestricted.

For the genuine turns in this presentation the counting test has the exact answer

    B = W(p²)   or   B = W(q²).

To see why there are no additional answers, two touching exchanges generate the recurrence in [chain_count](Root.lean). If two independently generated lists agree at the same positive index q, their second vertices agree. Both have the same shared fixed port with the initial vertex. From their common endpoint take another q steps of its own size and apply the exchange at that endpoint and its reflection. This returns the original step in both lists. [Unique root and division](Root.lean#L65)

For the four possible incidences of the first neighbor with the center, the center exchange identifies the two sign choices. Exchanging the center's two fixed ports reverses the direction. The proof checks both directions and every B, including a B initially outside the progression. [Full converse](Trial.lean#L91) · [Graph consequence under exactness](Trial.lean#L147)

The two vertices above are distinct for p ≠ q. The turn at X fixes Z and X and interchanges those vertices. Present the entire graph once directly and once by this permutation, keeping the queried positions identical. The two directed values are p/q and q/p. No graph function can select the directed one in both. A tag repairs this two-case collision if and only if it differs on the two presentations, so one bit is necessary and sufficient. The bit records the direction. It says nothing about the cost of resolving unrelated graph ambiguity. [Every edge and every positive rational factor](Reversal.lean#L30) · [Explicit rational collision and one-bit decoder](Value.lean#L76)

## The Equal Changes Theorem

In a legal presentation define the change from A to B on the neighbors of Z by first applying T at A and then T at B. Consecutive changes compose because the middle turn cancels. This is a property derived in the model. The graph comparison uses no supplied transport. Equality of changes from A to B and from B to C is equivalent to

    T at B takes A to C.

Indeed the two actions agree at A only if T at C fixes the image of A under T at B. Both that image and C neighbor Z. The port gap forbids a triangle, so the image is C. Conversely conjugation covariance gives equality everywhere. [One-input test](Ladder.lean#L35)

Even if we keep only consecutive comparisons with a **unique** two-edge path between the first two vertices, the table identifies the entire realizable agreement relation. A differing answer would produce infinitely many disagreements on such inputs by the earlier fork and propagation arguments. [Injection](Ladder.lean#L62) · [Minimum information](Probe.lean#L70)

There is also a local test using only G. Look at all images of A other than A under automorphisms fixing B and every neighbor of B pointwise. If only one image remains, that is the forced next vertex. If, at a given B, just finitely many unique-path inputs admit competing images, the entire graph is exact. Otherwise, in a failing graph no finite-valued tag suffices for the whole table. The precise minimum is one distinguishable tag value per realizable agreement relation. The table itself attains this information bound. These are applications of Obelisk.recovery_iff_constant_on_fibres, as are the stated tripling and directional costs. [Proof](Probe.lean)

## Why three is enough

This step eliminates a previously hidden fourfold pattern. In the proof only, write X as the exchange at the common port and step zero. The previous [fourfold reduction](../../second_involution/Narrow.lean#L71) reduces uniqueness to the behavior of every graph involution fixing precisely the closed neighborhood of X on the pairs P formed by a step and its fourth multiple.

Choose that step as index 1 and write its multiples as indices. Take Z fixing 2 and its reflection, P fixing 1 and 4, and denote the reflection of 2 by −2. Both X and P neighbor Z. Starting at Z, the list whose first step fixes −2 and 4 has second step fixing −2 and 10. Its third step fixes −2 and the common port. The latter vertex touches X. These two evaluations use the port law and its reciprocal identity. Thus P is one of the two answers for tripling through Z from X. No projective chart is used in this proof. [Port calculation](Threefold.lean#L44)

A candidate graph involution at X fixes Z. If the tripling answer is graph-determined, the candidate must exchange the two answers, since neither is fixed. It therefore agrees with the true turn on every P. The fourfold reduction gives exactness. Conversely exactness supplies the decoder above. If the candidate fails on one P it must take the whole pair off itself, since hitting either member would force a fixed point or a swap. Reindexing by that candidate gives two legal presentations with disjoint pairs at Z. This is a conditional collision with a precise trigger. It does not exhibit a failing legal graph.

## The Rational Ratio Theorem

The anonymous commutation graph of the rational projective line passes the criterion. We use the earlier proof specific to that graph to establish invariance of its agreement relation under graph automorphisms. We do not impose the two-mark rule on general port models. In a calculation verifying the graph formula at the axis, let A, B, C, D be the neighbors with positive indices i,j,k,l. All neighbors occur this way. The graph comparison returns yes exactly when

    j/i = l/k.

The numerical query for A,B accepts exactly the positive fractions p/q equal to j/i or i/j. This compares independently chosen pairs without selecting a unit. The example with i = 1 and j = 3 shows why reversing all the labels does not change the comparison. [Comparison](Read.lean#L114) · [Numerical decoder](Value.lean#L46)

## Verification and limits

[Receipts](verified.log) cover 88 new declarations in 11 source files and 27 reused lemmas in [LineProof.lean](LineProof.lean). The latter is produced by [extract.py](extract.py) from the prior port-graph study with its renamed reconstruction import. The proof uses the sibling dependency caches for earlier results. Each source was checked individually with Lean 4.36.0, one worker and warnings as errors. Every new theorem has a printed axiom list. The audit permits only propext, Classical.choice and Quot.sound. No Lake builds were run. The earlier port-only drafts in the parent directory are outside this proof chain.

[Native calculation](experiments.py) uses both SHA-256 checked native solvers on the three-clause implication. In a disputed image E means the candidate fixes the input, and T means it gives the true mate. The constraints are E or T, absence of E, and absence of T. The intact system is inconsistent. Deleting any one constraint permits a separating witness. These are Boolean controls. They do not supply legal port models.

The [finite sample](anonymous-fixture.json) uses all 276 unordered pairs of 24 rational projective directions in a bounded box. Inverting the enumeration preserved all 203 induced edges and the positions in 14 test cases. The finite kernel and the local compiler both gave cost zero for the reciprocal class and one for orientation in this menu. The sample checks the collision mechanism. It does not establish reconstruction from a finite star or graph truncation. [Native output](native.log)

The earlier [route replays](../frozen.log) and [graph queries](../graph-queries.log) are kept with the study. The noncommutative [written rival](../../../forcing/consequences/Countermodel.md) invalidates a general two-mark shortcut. It does not give two presentations with different tripling pairs. The previous solver outcomes remain in the prior receipts.

Run `sh verify.sh receipts` to audit saved Lean outputs and repeat the six pinned native calculations, local repairs and diagram checks. Run `sh verify.sh` for the sequential Lean checks as well. These commands use the original sibling layout and shared read-only cache. The source archive omits the conversation diagram. Its separate UI test runs only where the diagram is present.

The unresolved universal statement asks whether every incident edge of a legal graph has a common tripling answer. To refute it one must produce two disjoint legal answer pairs over the very same graph. A second orientation, an alternative on a finite fragment, or permission to move vertices without preserving adjacency cannot do that.
