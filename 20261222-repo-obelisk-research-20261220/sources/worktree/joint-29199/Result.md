# Retention, cancellation and the information a cycle preserves

[Interactive four-label experiment](index.html) · [Lean](Probe.lean) · [Native cuts](Cuts.obl) · [Exact checks](test.log) · [Visible components](classes.log) · [Replay](run.sh)

## 1. What is actually given

The [original source](../axiom-backend/EVIDENCE.md) starts at “1. positivity exists”. The [Dec 11 question about perfect cancellation](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T14-28-25-01a266ca-f048-7343-bc42-1cba1c37cadf.jsonl#L8682) asks if it can be distinguished from no interaction without an external record. The [third profile theorem](../xor-from-otherness/README.md) already obtains XOR under a symmetric irreflexive comparison and a uniform response law. The [parity study](../parity-from-otherness/README.md) then explicitly uses XOR. The [prior result](../remainder-29199/Result.md) recovered all invariants of visible change on modular lattices and found a six-state failure beyond them. The current calculation uses distinguishable contacts. No carrier with two elements, trace, query, adjacency or clock is entailed by the inhabitation of a singleton.

Supply a binary observation along a trace. Its adjacent differences are a list of bits. Admit all such lists and concatenation. Every list is realizable by starting with either bit and toggling exactly at ones. Seek a one-bit reading f with f(empty)=0, f([b])=b and f(st)=g(f(s),f(t)) for a fixed unknown binary rule. Every bit is attained, so the empty list forces g(0,b)=g(b,0)=b. Only g(1,1) is free. It gives OR or XOR. Induction gives “ever changed” or “finished different”, the latter by telescoping. This classifies the readings without assuming either gate, commutativity or associativity. [Lean only_two](Probe.lean) and the imported Obelisk recovery criterion prove factorization. 

The joint reading has exactly three values E=(0,0), D=(1,1), R=(1,0), attained by [], [1], [1,1]. Every adequate record must separate these. They suffice under arbitrary continuation. E is identity, D+D=R, D+R=D, R+R=R. A history ending on its original bit cannot by its endpoint alone distinguish E from R. The extra distinction lives in the retained history or an equivalent physical state. One bit alone cannot do it. A deliberately chosen two-state quotient can implement just one law.

## 2. All binary questions on a finite set of labels

Supply undirected occurrences xy on a finite nonempty set X. A loop is silent. For a binary question f on X an occurrence produces the bit f(x) XOR f(y). Collect the preceding two readings for every question. Histories compose by appending. These readings forget order, so we work on multisets of contacts. This allows disconnected collections, a larger domain than a single uninterrupted walk.

Write P for connected components including isolated labels and T for the set of odd-degree labels. Retention on a cut is zero iff the cut is constant on each P block. Two labels are together iff no silent cut separates them. Net response on a cut A equals parity of |A ∩ T| because each interior edge contributes twice. Singleton cuts recover T. Therefore the complete record is exactly

    (P,T),  |B ∩ T| even in each B of P.
    (P,T) + (Q,U) = (P ∨ Q, T △ U).

Join means transitive closure of the combined equivalences. The meet has nonempty pairwise intersections as blocks. To realize a record, double the edges of a tree in each block and add a matching of its marked labels. Thus every admissible record occurs. The number on n labels is the sum over partitions P of 2^(n−|P|), with |P| counting blocks. The reading is stable under composition, and nothing coarser recovers all present and future replies, since the empty continuation is allowed.

Two copies erase all net differences but retain exactly (P,∅). This squaring map extracts retention intrinsically. All idempotents are such doubles. Adding (top,∅) extracts (top,T) and makes the parity group explicit. Any map into a group kills every idempotent and hence factors through T. Any homomorphism into an idempotent commutative monoid identifies each history with its double and hence factors through P. These are universal quotients of this one operation.

## 3. A single local relation presents the whole record

After ignoring order and loops and treating xy=yx, allow

    xy + yz  ↔  xy + xy + xz                (L)

for all x,y,z, including coincidences. It is a valid replacement of the segment x,y,z by x,y,x,z. For every binary question both sides agree on whether a transition happened, and the endpoints coincide. [Lean replacement](Probe.lean) verifies it. For three distinct labels it is also a shortest alternative introducing the shortcut xz. To have odd ends x,z, even middle y and connectivity, a single xz needs a doubled spoke. With at most two edges no different realization exists.

**Completeness.** Repeating z=y gives e ↔ 3e. For three distinct labels let a=xy, b=yz, c=xz. Then a+b ↔ 2a+c ↔ a+b+2c, by applying L to c+a with c retained. We may thus add a doubled shortcut on every length-two path. Iterate until each component is a clique. Reduce multiplicities to 1 for odd or 2 for positive even. L on two edges of a triangle toggles parity on all three, and the third edge was already present, so the clique remains complete. Two clique representatives of the same (P,T) differ in parity by an even-degree edge set. In each block pick a temporary root. Remove each differing non-root edge by toggling its triangle with the root. No nonzero even-degree star remains. Reduce multiplicities again. The representatives coincide. The root does not enter the record. Conversely each replacement preserves the record. This proves equivalence for all finite sizes without a search cutoff.

**Reverse classification.** Consider any nonconstant binary compositional reading on the contact multisets with empty value 0 respecting L. The unit argument forces OR or XOR. In the OR case the zero-labeled contacts form an equivalence relation, since a zero xy forces yz and xz to have identical labels. The reading tests whether some contact crosses its partition. In the XOR case L forces b(x,y) XOR b(y,z)=b(x,z). Choosing a temporary origin r shows b(x,y)=b(r,x) XOR b(r,y), a binary cut. Conversely both families work. The only constant normalized reading is zero. The temporary origin changes at most the global complement. These are exactly the possible binary homomorphisms with this convention.

There is also a cost distinction. Among fixed cut questions, all 2^(n−1)−1 nontrivial cuts modulo complement are necessary for P even when T is known. For any omitted cut, its two-block partition with zero boundary and the single-block partition with zero boundary agree everywhere else. The bound survives arbitrary partition-crossing OR tests because only the identical two-block partition separates that pair. The boundary needs n−1 parity bits in the worst case given P, attained by omitting one singleton. A paired test returns both answers. At n=4 Core gives [7](ever.json), [3](net.json) and [7 paired](paired.json), respectively. Changing the sensor alphabet changes the costs.

## 4. Exact loss on composition

Fix input partitions P,Q and disclose the combined boundary W. Write V(P) for bit vectors even on every P-block. It has dimension r(P)=n−|P|. It is spanned by pair differences inside blocks, so paths show V(P)+V(Q)=V(P∨Q). Every W in that sum is attainable. Given one split T,U of W, all splits are exactly (T△C,U△C) for C in

    K = V(P) ∩ V(Q).

Hence the number of splits is 2^d, where

    d = r(P)+r(Q)−r(P∨Q)
      = r(P∧Q) + [ |P∧Q|−|P|−|Q|+|P∨Q| ].

Construct a bipartite multigraph with one vertex per block on each side and one labeled edge for each element connecting its two blocks. K consists of even edge sets, the binary cycle space. Its dimension counts edges minus vertices plus connected components. Project an even set to the parity of each parallel bundle. The kernel is precisely V(P∧Q) and every even set of the simple graph lifts by choosing one representative per selected bundle. Thus the bracket is exactly the cycle rank after merging parallel edges. This quotient is canonical. A choice of representatives to split it generally is not. The bracket measures the rank defect of this pair and need not signal nonmodularity of an arbitrary unrelated lattice.

Exactly d freely designed binary answers recover a split in the worst case. Choose a spanning forest and read T on its non-tree edges. Two candidates agreeing there differ by an even set on a forest, necessarily empty. The 2^d candidates prove necessity. Uniformity in a fibre gives conditional entropy d bits. With any other law this is an upper bound and the exact worst-case log multiplicity still holds. There is no assumption of heat or physical energy. Under repeated composition the losses telescope to Σr(Pᵢ)−r(∨Pᵢ), independent of bracketing. This is an information count with the input partitions disclosed.

## 5. Complete conservation law on the partition lattice

Apply the [previous visible-move definition](../remainder-29199/Result.md) to the full partition lattice on X. In this section the state is the ordered pair (P,Q), with no boundary decorations. A cover merges two blocks on one side. It changes the public join exactly when the two corresponding vertices are in different connected components. A visible move identifies such vertices, or reverses such an identification. All paths for invariance are undirected. No scheduling is asserted.

**The invariant.** At every vertex separate incident edges into classes. Two distinct incident edges belong together precisely if some simple cycle contains them both, allowing a pair of parallel edges as a cycle. Equivalently their far endpoints are connected after deleting that vertex. This is an equivalence relation with singleton classes allowed. Do this on both sides, retaining the labels and sides. Call the two resulting partitions P*, Q*.

**Proof of completeness.** Identifying vertices from distinct components makes their common vertex a separator. Every simple cycle stays on one side of the separator. The cycles and the pairs of incident edges they use at each vertex are unchanged, so P*,Q* are invariant. Conversely, if a vertex has several classes, split off one class. After deleting the original vertex no path links the far endpoints of that class to the others. The split disconnects the component and is therefore visible. Repeat. Each step adds a vertex and all edges have fixed labels, so the process terminates. The invariant is unchanged and the terminal pair equals its own reduced partitions. Every input thus reaches its unique reduced pair. Two inputs are connected iff these pairs coincide. Every conserved reading factors through this record by the fibre criterion. This also proves a canonical outcome of splitting in any order.

A different proof of conservation of K uses only rank. A visible merge enlarges one V by one dimension and its sum with the other by one dimension, so K is included with dimension unchanged. A silent merge increases dim K by exactly one. K alone loses which side owns each meeting on a cycle. In fact a simple cycle support is a minimal nonempty element of K. The missing information consists exactly of the two side incidences restricted to those supports, since the test above uses just those incidences. No extra labels for bridges are needed beyond the fixed ground set.

At four labels all six ordered pairs of distinct perfect matchings have the same join, meet, and K={∅,ABCD}. Their cycle is a square. Each reduced pair equals the original. There is no visible move. Thus even the entire ambiguity space fails to recover the persistent class. With arbitrary fixed binary questions 3 bits suffice. With fixed tests “are labels i,j in one block on this specified side?” exactly 4 are necessary. Each test is true on two cases. Three tests have six total ones, whereas six distinct three-bit strings need at least seven ones. Asking about AB and AC on each side suffices. [Core receipt](six.json). With adaptive tests three suffice by identifying the left matching in at most two tests and choosing a distinguishing question on the right.

## 6. Returning to the six-state witness

The [old table](../remainder-29199/Fork6.json) embeds as follows. Label order is A…F.

    0  A | B | C | D | E | F
    1  AEF | BD | C
    2  AEF | BCD
    3  AD | B | CE | F
    4  AD | BF | CE
    5  ABCDEF

The [check](embedding.py) verifies all 36 joins and meets and searches for a smaller bounded realization. For any such embedding, both strict increases from (1,3) to (2,4) add at least one rank while keeping the join top. Thus (2,4) requires at least two cycles. Its meet is discrete, so the graph is simple. A simple bipartite graph with at most five edges has at most one independent cycle, since a second requires either a disjoint square or at least two new edges on a square. Six labels are minimal. At (2,4) the graph is the complete bipartite graph with sides 2 and 3. Its two independent flips are ACDE and ABDF. Their sum is BCEF. At (1,3) the graph is a tree. The two intermediate cases each have one flip direction. [Receipt](embedding.log). This is a realization of the prior order, not an assertion that every internal cover stays a cover in the larger lattice. The prior two extra persistent directions count functions on classes, not boundary flips.

## 7. Angular check

The previous [projection proof](../remainder-29199/Result.md) applies to the ordered partition pairs with any strictly positive mass. If B is the number of partitions and k the number of persistent classes, join versus visible components gives B−1 normalized quarter turns and k−B persistent directions killed by join averaging. For four labels these are 14 and 6.

For the distinct joint record (P,T), use the projections onto P and T. The joint mass matrix has full column rank 2^(n−1). Select the discrete row for the empty boundary and for each nonempty even T the row with T as one block and all remaining labels singleton. Its possible columns are even subsets of T, giving a triangular minor with positive diagonal. All rows meet at the empty column. Thus the spaces intersect just in constants. Applying the same principal-plane argument gives 2^(n−1)−1 quarter turns and B−2^(n−1) partition directions killed by boundary averaging. At n=4 these are 7 and 7. These two calculations concern different spaces. Neither count is a rate of rotation. The order of the commutator fixes its sign.

## Verification boundary

Seven declarations in [Lean](lean.log) cover the response classification, factorization, one-bit obstruction, local replacement and two triangle identities. The all-size graph arguments are written proofs. [Enumeration](verify.py) generates the rewrite congruence by applying L against every background of reduced multiplicities through five labels, tests ranks under two positive weights through five and actual commutators through four, and counts every boundary split through six. The [.obl replay](compiled.json) checks all 27 reduced three-label inputs. [Independent connectivity enumeration](persistence.py) compares the splitting formula to flood fill on all pairs through six. [Viewer check](view.log) tests the selectable states and neighbors with a mock DOM. Run bash run.sh from this folder with the existing read-only toolchains. The old heat/cohomology warning in OPEN.md at 4027 concerns a different model. No physical interpretation or literature priority is claimed.
