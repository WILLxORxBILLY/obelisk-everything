# The next contact must come from the last one

[General Lean proof](Fresh.lean) · [Native turns](Fresh.obl) · [Enumeration](Fresh.py) · [Memory theorem](Memory.md)

## The precise premise

The archived [turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/reconstruction/Reconstruction.lean#L23) and [Feedback.After](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/feedback/Probe.lean#L10) specify the whole experiment. On a simple graph a positive comparison is an edge. Choose any directed edge a → b. For every other neighbor w of a, flip b's comparison with w, symmetrically. From the second choice onward use an edge just created by the preceding turn, in either direction. No degree guard, special participant, persistent central register or preassigned receiver enters this test. An infinite history under this premise will be called an infinite fresh history.

This condition asks whether the expression can supply its own next contact, one step at a time. For each handoff, before the send the next contact must be absent and afterward present. This is an explicit restriction on histories. Positive turns alone allow far more. We do not infer that a send occurs, that such histories are mandatory, or that the present graph by itself can recognize a new edge.

## What is forced at every size

Take n ≥ 4 participants. Initially all pairs are positive except one pair {u,v}. Write H for the other n−2 participants. Equivalently H is the set initially positive to everyone else.

**Every infinite fresh history chooses u or v as the receiver at the first send and keeps exactly this same receiver forever. Every pair among all the other n−1 participants remains positive forever.** In particular, the pairs within H must remain distinguished on *all* infinite fresh histories, even before any receiver has been chosen. These are exactly the initially positive pairs with that property. Each such pair can be erased by a permitted turn. An infinite continuation after erasure is impossible.

### Necessity

A turn must create some edge to supply a following turn. Only edges at the receiver change. The first receiver d is therefore u or v. The others K already form a clique, meaning that every pair among them is positive. A write to d leaves that clique intact.

Now every newly formed edge touches d. If the next turn went from d to a neighbor k, it could create no edge. Every other neighbor of d is in K and already touches k. Thus any further handoff requires *another* turn into d. Induction proves the assertion. [Lean](Fresh.lean) proves this argument for arbitrary vertex types with decidable equality, directly from the symmetric table update, the positive send and the new-edge condition. The proof only needs that all the initial missing edges consist of at most the one pair.

### All possibilities, and why the claim is sharp

Write S for the neighbors of d in K. Sending q → d with q in S replaces S by

    {q} ∪ (K minus S).

The new contacts are precisely K minus S, attached to d. This gives a complete description in pairs of turns.

| Before | Allowed sender for infinite continuation | After | New neighbors |
|---|---|---|---|
| K except p | q distinct from p on an eligible edge | {p,q} | p |
| {p,q} | p | K except q | K except p,q |

At the start p is the other endpoint of the missing pair, and any q in H works. On each subsequent return to the first line, q must also avoid the preceding missing vertex. This leaves n−3 choices, always at least one. In particular every permitted first choice has an infinite extension. Cycling the successive missing vertices through any three distinct members of K is enough. With n=4 the two-line description still works, although both lines have two neighbors.

For any initially positive edge from u or v to q in H, choose that endpoint as d and q as the first sender. After two steps the chosen edge is absent and operation can continue. This proves exactness. For any i,j in H, the first turn u → i erases i–j. It creates no new edge. Even after the process is underway the loss is possible. Start with i → u, then v → u, then j → u. The new edge is u–i. Use it in reverse, u → i. That erases i–j and leaves no fresh successor. Every send in this finite history is legal.

### The four-participant instance

Begin with all pairs positive except U–V. Call the other two A and B. The sends

    A → U,  V → U,  B → U,  A → U,  V → U,  B → U, …

work forever. U cycles through the neighbor pairs AB, AV, BV, AB. V, A and B keep all three mutual links. Every infinite fresh history retains A–B, regardless of which way the first choice went. Four is minimal for infinite fresh handoffs on simple graphs. On at most three vertices a send opening an edge completes a triangle and there can be no second opening.

The condition that a new edge actually carries the next send matters. Starting at the same graph, take A → U and then V → B. Both create an edge, the second erases A–B, and the new graph is again complete except for one edge. It supports infinitely many further opening turns. The second turn used an old edge. Requiring only repeated creation would lose the theorem.

### Where the information is

A positive edge between named sites is itself a comparison, and the sites have different rows since their self-comparisons are silent. Preserving this fact does not imply that the original graph is recoverable. For example, swap the roles of p and q in the first row of the table, changing which pair was missing initially. The next graph is the same in either case and each history continues. Which contact just appeared differs. The [memory theorem](Memory.md) determines the exact operational cost.

[Enumeration](Fresh.py) closes the graph together with the last set of added edges from every labeled one-missing-edge start on 2 through 9 vertices. It removes states without infinite continuations, checks the precise direction of every viable handoff and intersects all visited positive edge sets separately for each preparation. The arbitrary-size arguments are proofs above, independent of this finite check.
