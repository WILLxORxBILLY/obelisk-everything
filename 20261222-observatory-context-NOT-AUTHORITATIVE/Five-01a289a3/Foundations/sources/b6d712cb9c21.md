# A unique reference state without a first instant

[Lean proofs](Origin.lean) · [Replay log](lean.log) · [Exhaustive check](check.py) · [Counts](check.log) · [Earlier distance theorem](../collective/README.md)

## What is assumed

A comparison table is a finite simple undirected graph. A positive ordered pair a→b may act by toggling the links of b to the other neighbors of a. Every such pair is available. No word, earliest state, scheduler, probability measure or extra storage is assumed. Existence of legal transitions alone cannot require an event to take place. Conclusions about the next event are conditional on a move occurring.

Distinguish an intrinsic reference state, a chronological beginning, the identity of a move and its observable consequence. Even a complete table already distinguishes self from other. It provides a zero for differences among the roles of participants. It does not explain existence or the number of participants.

## Read the reference point from the possible futures

Ask just how many different link counts are possible after one exchange. This question is invariant under renaming. It does not refer to a stored initial graph or minimize any distance.

For an edge a→b, write d(a) for degree and c(a,b) for the number of common neighbors. The net change in links is

    d(a) − 1 − 2c(a,b).

All affected links touch b. Of the d(a)−1 toggles, c(a,b) close an existing link. See impact in Lean. If all possible link counts coincide, compare a→b with b→a. Their difference is d(a)−d(b). Connectivity then forces a common degree. Substitution forces a common value of c on edges. Conversely these two conditions suffice (classifier).

Now suppose some vertex has mutually adjacent neighbors. Its closed neighborhood is a clique, so each member already uses its whole degree inside that clique if the degrees are equal. Connectivity makes it the whole table. Consequently in this class a single possible next link count is equivalent to completeness (unique). This includes the degenerate complete two-position case, which has no visible change.

### Removing the initial graph from the previous family

Describe the family statically. The participants are edges of any finite tree with m ≥ 3 edges, linked when incident. No tree or graph is chosen as first. The tree is a proof representation. The local graph test uses no tree labels.

Every such comparison graph is connected and a leaf edge has mutually adjacent neighbors. The class is closed under exchange. For adjacent edges a = uv, b = vw, slide b from vw to uw. This is still a tree and implements exactly the comparison toggle. All trees in this representation communicate with the star: slide edges at distance two onto one center repeatedly, increasing its degree by one each time. The inverse slides are legal. Thus this is exactly the prior complete-table component described without a temporal boundary. See the preceding distance proof for details.

Exactly one table in this family passes the single-count test. It is the complete table. All its moves also produce a single anonymous shape by permutation symmetry. Conversely a unique next shape implies a unique next link count. Hence even the support of the next-shape possibilities, with all multiplicities discarded, identifies this reference. For m ≥ 3 every actual move from it leaves one recipient with just one neighbor, while the other m−1 positions form a clique. At m = 3 there are two leaves and the recipient cannot be singled out this way. For m ≥ 4 it is the unique leaf.

### Why this does not apply to every system

The five-cycle has equal degrees and zero common neighbors on every edge. Its directed contacts are symmetry equivalent. It is connected with distinct rows but incomplete. In another connected example, the six-place tree with arms of lengths 2, 2 and 1, exhaustive traversal finds 11,097 named states and 180,630 directed moves. No state passes the single-count test. This last claim is computational. The criterion is a choice of what to ask of possible futures, not a purported derivation of a unique cosmological starting condition.

## A unique reference can be avoided forever

Let m ≥ 5. Name one participant h and let the other m−1 positions be indexed from 1. Write G(S) for the table with h linked to all others and two cliques S and its complement among the others, with no cross links. Acting from h on x toggles membership of x. Complementary subsets represent the same table.

Consider H = G({1}). This is a description of a state, without a history. Write a list of indices to mean h acts on these recipients in order. Two possible four-step loops are

    R: 1, 3, 1, 3     {1} → ∅ → {3} → {1,3} → {1}
    F: 2, 4, 2, 4     {1} → {1,2} → {1,2,4} → {1,4} → {1}

All intermediate tables differ from H. In F neither clique is empty at any stage. Repeating F in both time directions is an endless legal history of changing tables that never visits the unique reference. Repeating R revisits it endlessly. No adjacent ordered moves coincide, including across blocks. The labels describe counterexamples, not a supplied chooser. In Lean, commute, square and program prove return and arbitrary concatenation for any actor with the indicated positive partners. The particular first-return and avoidance claims follow from the displayed subsets.

An even simpler obstruction holds for any silent-diagonal reversible exchange: every arrival at a state can be traversed backwards. A nontrivial connected component has no source with no predecessors. No state-only nondecreasing score can advance everywhere (Collective.noArrow).

## Possibility counts versus occurrence

In H let b = 1 denote the leaf, and let c,d denote distinct ordinary members of the large clique excluding h. There are m−2 ordinary members.

| Contact | Number of choices | Link change |
|---|---:|---:|
| h→b | 1 | m−2 |
| b→h | 1 | 0 |
| h→c | m−2 | 4−m |
| c→h or c→d | (m−2)² | 3−m |

Thus exactly one contact increases link count, one holds it, and (m−1)(m−2) decrease it. The ratio grows without bound. On every return to H the menu is identical. R departs along the unique increasing contact and F along a decreasing contact. Every binary word is realized as the sign sequence at successive visits to H. Infinite concatenations give any limiting fraction in [0,1], by choosing R at index k when floor((k+1)p)−floor(kp)=1. Alternating increasingly dominant runs can even prevent convergence. These are conditional frequencies at visits to H.

This freedom survives a demand that every legal move in the finite component occur infinitely often. Insert one fixed finite tour covering all directed moves and returning to H after each block batch of lengths 1,2,3,... . Such a tour exists by connectivity and reversibility. Its visits have vanishing density among the quadratically many block departures. Fairness in this observation means infinite recurrence, without a bounded gap requirement.

By Obelisk.recovery_iff_constant_on_fibres, even the entire rooted possibility structure cannot recover a realized next sign on R and F. It is identical at H while their next signs differ. A supplement succeeds on this pair iff its values differ, so one bit is necessary and sufficient there (occurrence). This remains true with any shared past. A next observable is forced exactly when its legal support is a singleton (determined). At the complete table that holds for the anonymous next shape, while the named ordered pair remains undetermined. A deterministic renaming-invariant selection cannot choose it, since swapping its endpoints preserves the complete table.

No probability law follows from the counts. For instance even if one adds a renaming-invariant probability law, the unique increasing contact at H can receive any weight strictly between zero and one, with the rest divided equally over all other contacts. Equal mass per ordered move is another condition. Neither assignment is part of the proofs.

## Verification boundaries

Run bash replay.sh. Lean 4.36.0 checks the local dependencies and Origin.lean with one job and warnings as errors. It verifies the count criterion under the stated hypotheses, graph updates, general six- and four-step concatenations and the fibre argument. The tree representation, application to H, frequency constructions and symmetry argument are written proofs. The Python check traverses complete-table components through seven positions and the six-place counterexample, then checks the counting formulas and the two loops for m = 5 through 18. It performs no random sampling.
