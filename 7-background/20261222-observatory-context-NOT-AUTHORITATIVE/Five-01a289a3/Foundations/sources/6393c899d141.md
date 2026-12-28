# Can a recipient recognize itself forever?

[Lean definitions and kernel checks](Imprint.lean) · [Induction and impossibility proofs](Proof.lean) · [Lean log](lean.log) · [Independent checker](verify.py) · [Results](verify.log)

## What is being remembered

A state is a symmetric yes/no comparison table with a silent diagonal. An ordered exchange a→b is possible only on a positive pair. It toggles the links of b to every other neighbor of a, preserving the link between a and b. This is the fixed population rule from [the reachability study](../synthesis/Review.md). The recipient is the slot whose carried profile is rewritten. Several other slots may gain or lose links. The target at each continuing slot is “was I the recipient of the first exchange?” No participant is asked for another's external name.

A persistent distinction must work on the current state alone at every nonempty finite prefix of every allowed run. This implies correctness at every stage of any infinite run. The first exchange refers to departure from the given initial configuration. The dynamics have no step variable.

## A necessary loss of reversibility

Let the same state admit two transitions with different recipients. Suppose any legal continuation after the first can bring the state back to the start, in the sense that at least one such return path exists. Append the second transition to that path. Compare to executing the second transition directly. The current states coincide and the first recipients differ. By Obelisk.recovery_iff_constant_on_fibres this rules out persistent recovery. See noReturn. This uses only that the present state determines the available transitions. It also works with the entire state, so restricting access to local observations cannot help.

Under unrestricted exchange the same ordered move stays legal and reverses itself. Even two histories of equal length suffice. Execute a→b twice or b→a twice. Both end at the start. By Obelisk.recovery_iff_constant_on_fibres on those two histories, a supplement works iff its values differ. One bit suffices on the pair. See undo and erased. No-return alone is insufficient if two different recipients' future states can merge elsewhere.

## A symmetric permission rule that works

Take twelve slots arranged for specification only as residues modulo 12. Link two if their circular distance is 1, 2, 4 or 6. Rotations transport any slot to any other. Reflection x ↦ a+b−x interchanges the endpoints of any selected edge. Neither numbering nor geometry occurs in the rule.

For adjacent positions compute their two degrees in increasing order and the number of common neighbors. Allow the pair in either direction under the following conditions.

| Degrees | Common neighbors | Further condition |
|---|---|---|
| 7, 7 | 5 | Every common neighbor has degree 7 |
| 7, 8 | 3 | None |
| 8, 8 | 4 | None |

This rule was found by [finite search](search.py). It is supplied, as is the starting table. It requires shared-neighbor recognition and local degree information up to two links away. No memory bit, new position, initial role, phase variable, global scan or external readout is used in making a move. Either allowed orientation may occur. No fairness is needed. The model is asynchronous with one exchange per transition. It does not force an event to happen.

All slots start at degree 7. Every first choice a→b has circular distance two. The five common neighbors lose contact with b and one exclusive neighbor of a gains it. Thus b has 7−5+1 = 3 links, a has 7 and every other slot has 6, 7 or 8. The initial marker was absent. Now the answer is “yes” precisely at slots with at most three links.

## Why it persists

For 0→2 the sole continuing pair is 0 and 11. For every other start rotate or reflect this picture. The two orientations generate six tables by alternating turns. Repeating an orientation immediately reverses that later turn. The initial turn cannot be reversed under the permission rule. No later turn has the first recipient as an endpoint. Its links still change. For example, immediately after 0→2, slot 2 is linked to 0, 3 and 11. A subsequent 0→11 removes the 2–11 link.

Lean checks all ordered first choices directly, with no reliance on the symmetry reduction. The six candidate states per choice are a proof device. In each, exactly the first recipient has degree at most three, a next move exists, both directions of every allowed pair are permitted, every move changes the table and all successors remain in the candidate set. The induction in persistent covers all run lengths. The independent set-based checker finds 24 first choices, 144 distinct later tables and 288 transitions within them. No size minimality is claimed.

By Obelisk.recovery_iff_constant_on_fibres, selfRead recovers each slot's own first-recipient predicate from its present degree across positions, orientations and times. The explicit threshold supplies the same answer without a decoder search. In requiredLinks, removing all links of the first recipient disables each previously permitted later exchange even though neither endpoint was removed. This counterfactual checks operational influence. It does not assert that the system executes a deletion or that only this participant matters.

## Boundary of the claim

A deterministic rule invariant under renaming cannot single out one endpoint of the initial unordered pair. Its chosen endpoint would be fixed by the reflection exchanging them, contradicting noDirection. The model allows symmetry-related outcomes and remembers which occurred. It does not derive unique direction selection, the permission law, a physical clock, or a log of later recipients. If the question excludes any asymmetric outcome even at the event, a unique recipient is impossible in this symmetric start. The distinction is relative to continuing participants, and the unpointed graph alone cannot supply an external name.

Run bash replay.sh here with Lean 4.36.0, one job and warnings as errors. The only external module is the existing v7 Obelisk.Recovery. The packed table uses a twelve-bit row per slot. The independent implementation instead uses neighbor sets.
