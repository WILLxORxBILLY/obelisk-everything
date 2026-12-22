# Can an opening authorize itself?

For binary alternating comparison B, an enabled x→y sets y to x+y. Its own comparison stays positive because B(x,x)=0. The operation can physically open contacts to others. Repeating exchanges inside that pair can never turn off their mutual contact. Requiring the target to act next on a fresh opening is the additional forward rule of [Branch](Branch.md). Here viability means admitting arbitrarily long forward handoffs.

## A test made entirely of possible exchanges

Start at a proposed exchange, at depth zero. Its children are the handoffs it opens. Call a node a fork if it has two distinct children. Look for two different fork occurrences at depths of the same parity among depths 0, 1, 2. Equivalently, find two forking children, two forking grandchildren, or a forking root and a forking grandchild. This only needs positive witnesses. The grandchildren's children are at depth three.

On the [prepared eight-position orbit](Continuation.lean), this test accepts exactly the 24 recurrent pointed states out of 160. Each accepted state opens exactly one accepted successor. Each rejected state opens none that are accepted. Hence a rejected trial cannot return by any forward handoff. The test uses no table of charge names. Its evaluation can refer to mutually exclusive futures. The existence of those futures does not execute a gate.

The two-step unordered tree is fully described by the sorted child degrees. The live 2→3 and doomed 4→3 in `pick` both give [1,1]. Thus three is minimal for anonymous unlabelled forward trees on this orbit. This makes no lower-bound claim for observations that also see graph edges.

In a second connected eight-position preparation, 2→0 opens 0→1. Both this proposal and the original live 3→6 have one child with two children that each fork into two. The new proposal has layer sizes 1,1,2,4,1,1,1,1,1,1,1,0. It dies. A fourth-layer multiplicity bit separates this pair only.

## Why testing can destroy the continuation

After 6→4 in the original orbit, align the two candidates by exchanging 0 with 7 and 1 with 2. The rows of 6,4,0,7 agree in these coordinates, including all outside columns. For an exchange a→b within those positions the new row b is computed from rows a and b with the diagonal cleared. Every other observed row updates its column b from its own columns a and b. Thus agreement survives every internal word, even one chosen adaptively from the aligned observations. Any symmetry-respecting decision restricted to those rows must tie. The exterior comparison of 3 to the aligned position 1 breaks the tie.

Try the prescribed positive exchanges 1→0, 2→7, 6→0, 6→7, 6→4, 3→4. The last opens only 4→0 and leaves 4→7 silent. These are scheduled legal exchanges, outside the forward-only rule. Starting at the new 4→0, the layer sizes are 1,1,2,0. The same labels now denote changed charges. Any constructive proposal must certify survival in the actual output graph.

[Lean checks](Endogenous.lean) use Obelisk.recovery_iff_constant_on_fibres directly for shallow, repair, deep, blocked, extra, exterior, across and acrossRepair. Run `bash verify-endogenous.sh`. The finite checks use native_decide. The internal row invariant is inductive.
