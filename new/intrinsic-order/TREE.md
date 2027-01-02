# The exact obstruction without an assumed time order

Give a positive product c=produce(a,b) the two dependency arrows a→c and b→c. This denotes one chosen explanation. No clock, order of unrelated acts, least position or initial seed is part of the data. An act may be left unexplained. A **source** means a vertex with no incoming explanation. A directed cycle is disallowed in a causal explanation. Imposing all potential arrows simultaneously would produce cycles on a single triangle.

Take a connected, positive-production-closed family H of distinct acts, with at least two acts. As before a decomposition of x is an unordered positive pair giving x. Assume H finite or countably infinite.

## Equivalence

The following statements are equivalent.

1. At least one act has finitely many possible decompositions.
2. H is finite.
3. Every acyclic choice of explanations on H has a source.
4. There is no connected acyclic choice on H in which each act has one pair of parents and serves as a parent exactly once.

**Extension theorem.** When these statements fail, every finite, acyclic partial assignment respecting those two uniqueness conditions extends to a single connected tree on all of H with two incoming arrows and one outgoing arrow at every vertex. This includes any finite list of already chosen products whose outputs are distinct, whose inputs are never used twice, and whose arrows are acyclic. Missing explanations in a partial assignment are open obligations, not asserted absences. No time coordinates appear even in the conclusion. The induced strict relation is reachability. It has no minimal act.

This is stronger than the [earlier example on a particular integer timeline](../act-identity/INFINITE.md). The construction works on **every** countably infinite connected family of this kind. It also connects the entire dependency graph, preserving any compatible finite choices.

## Proof

For an act x the neighbours y moving x come in disjoint pairs {y,y+x}. These are exactly its decompositions, by the native triangle law. Every cold z different from x shares a neighbour a with x by [path shortening](README.md). Then a and a+z are both neighbours of x and produce z. Thus finitely many decompositions imply a finite family. In fact with m neighbour pairs each two different pairs yield only one exterior product, giving the [earlier sharp upper bound](../act-identity/LOCAL.md) of 1+2m+choose(m,2). The reverse implication is immediate. Every finite nonempty directed acyclic graph has a source, by following incoming edges until exhaustion. This gives 1 ⇔ 2 ⇒ 3 ⇒ 4.

Now take H infinite. Through **each** x there are infinitely many pairwise disjoint pairs {u,v} producing x. Consequently one can choose such a pair outside any finite forbidden set. One can also avoid any fixed finite set of translates of that set. This is the sole supply argument below. All vector sums used as acts will be positive products. Candidate comparisons and forbidden equalities are tested in the ambient profile space.

A finite partial assignment is a forest of binary trees directed toward their sinks. Indeed each vertex has outdegree at most one. An undirected cycle would use up the possible outgoing edge of every vertex on it, forcing a directed cycle. Each finite connected component has one sink by counting edges. Treat all assigned vertices as occupied. We first show how to merge any two distinct sinks x,y of different trees, without overwriting any assigned vertex.

* **Hot sinks.** Even when x+y is occupied, choose a fresh pair {a,b} through x, avoiding occupied values and their translates by y. Since B(x,y)=1, exactly one of a,b meets y. Name it b. Use x and a to produce b, then b and y to produce the new sink b+y. This last value differs from a because x≠y. It differs from b because y≠0.
* **Cold sinks.** Pick any c meeting both. Choose a fresh pair {u,v} through c avoiding occupied values and their translates by x or y. Name the member meeting x by u. Advance x to x+u using u. If u also meets y, the new sinks are hot. Otherwise v meets y. Advance y to y+v using v. Now B(x+u,y+v)=B(u,v)=1. Neither new tip equals the other helper since c differs from both original sinks. The two new tips cannot coincide since that would give c=x+y, which is silent to x. Finish by the hot construction.

Each merge costs at most four products. It joins distinct components or adds fresh leaves and outputs, so it creates no cycles. After connecting the finite forest, enumerate the acts for the purpose of the proof. Start with a singleton if necessary. At each stage attach the next missing act as a singleton by a merge. If the enumerated act lacks parents, give it two unused parents from a fresh pair. Extend the current sink using one fresh helper to a new sink. Every stage is finite. Every assigned explanation persists, every act eventually has parents and a child, and any two acts eventually belong to the same finite tree. Any cycle would be finite and already appear at a finite stage. This proves the extension theorem, hence 4 ⇒ 2.

The enumeration chooses witnesses outside finite forbidden sets. It is not a candidate intrinsic rule. The first enumerated act also receives earlier causes. By the [swap theorem](README.md) no such asymmetric choice can be invariant under all internal turns. For an uncountable family no locally finite connected tree can cover it, so the countability qualification in statement 4 matters.

## What is and is not forced

Finiteness forces some explanatory sources in each acyclic assignment, without assuming chronological order. With two-parent explanations the first two members of any topological sorting must both be sources. At finite rank r the [earlier sharp minimum](../act-identity/SOURCES.md) for the full family is r+1 when r≥4, without a single-use requirement. Every acyclic choice admits a topological sorting, and a minimum-source sorting can be realized by choosing one earlier pair at each nonsource. This transfers the count to acyclic assignments. No unique first vertex follows. Act identity excludes an empty *carrier* by F2. It does not choose a causal assignment.

## Native experiment and failed extension

[ancestry.py](ancestry.py) chooses every pair using the native movement table. Every finite stage checks uniqueness, connectivity and acyclicity by following all directed paths to one open sink. [Original closure replay](data/TreePorts.obl) has 67 occupied vertices and 33 products. [Full menu replay](data/TreeFull.obl) has 101 vertices and 50 products. Dedicated controls test a [blocked hot product](data/TreeControlblocked.obl), a [shared helper](data/TreeControlshared.obl) and [split helpers](data/TreeControlsplit.obl). All products and corresponding turns are directly replayed with reversed negative tests. [Stage ledger](data/tree.json).

Forcing the same greedy procedure farther into the finite menu fails at the request for mask 233. With 136 occupied labels its forbidden-set test leaves no acceptable fresh pair through mask 2. This is a failure of this route. The finite directed graph argument, independently, rules out *any* completed source-free assignment on that menu. No finite run purports to execute the infinite construction.
