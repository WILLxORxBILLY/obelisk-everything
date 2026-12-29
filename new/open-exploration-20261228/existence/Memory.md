# Four histories, one present expression, four incompatible futures

[Handoff law and proof](Fresh.md) · [Native cases](Fresh.obl) · [Checks](Fresh.py)

An infinite history in the graph does not by itself require an additional stored record. Now require the expression's **own operating record to choose one next send and update itself**, using the present labeled graph and any supplement it actually keeps. Two histories with the same operating record must get the same send. This is the operational premise in the [earlier contact study](../../../3-studies/otherness/gamma-necessity-01a2913b/Report.md). Here the requirement is to continue using newly created contacts. There is no assigned report of the past.

## Direct native obstruction

Choose a positive pair a,b and put c = turn(a,b). These three values are pairwise positive, and turning either of two distinct values by the other gives the third. Use slots U,V,A,B. At each step only the target changes. A slot name denotes a position, so equal values at different slots are allowed.

| Starting values | First send | Second send | Only new link after both | Only continuing next send |
|---|---|---|---|---|
| b c a b | V → U | B → U | A–U | A → U |
| a c a b | V → U | A → U | B–U | B → U |
| c b a b | U → V | B → V | A–V | A → V |
| c a a b | U → V | A → V | B–V | B → V |

All four end at **c c a b**, including every literal slot, after exactly two turns. The only fresh edge has one direction that opens another edge. Its reverse can only delete. Hence an operating record that can take over any of these histories needs at least four different values above this single present state. Even a clock giving the number of elapsed steps is useless here. A record storing just the required next send works at four vertices. Its successor is determined from the current graph and the send.

The [native program](Fresh.obl) performs the turns and checks the initial and second contacts. The two comparisons to a,b recover each value in this three-value orbit. The full current readings are constant. Neither the receiver nor the sender alone suffices as a supplement. The previous and current readings together recover the required send. The four incompatible rows prove the lower bound for **any** encoding, including codes other than these two bits. This applies to the displayed ordered slots. A record including a prior trace or an intact expression tree may already carry the information.

## Exact cost for all n ≥ 4

Consider every live prefix from all labeled complete graphs missing one edge. The record must be able to take over **any** such prefix and keep going. For a fixed graph, histories given the same tag must share an allowed continuing action. The fewest tags equal the fewest sends meeting all the continuing menus at that graph. Indeed, tag each history by one of the chosen sends it permits. After an actual send the current graph and the send completely determine the new graph and exactly which contacts were added. So the next tag can be computed again. The argument also works after any externally supplied continuing send when its identity is available to the update. There is no need to test external eligibility in the one-send task.

**Exactly four supplementary values, or two bits, suffice and are necessary for one continuing send, independently of n.** Retaining the *whole menu* of continuing sends instead requires exactly 2(n−2) values, over prefixes with at least one past send.

* At an even positive time the graph is complete except for d–p. Either endpoint can be d. For each d, among the n−2 other vertices exactly one, the preceding missing vertex r, is excluded as sender. Every r is possible, by starting with d–r absent and sending p then r into d. The two receiver choices have disjoint menus. For a fixed receiver every single candidate is excluded somewhere, but any two distinct candidates cover all histories. Hence four values are necessary and sufficient. All 2(n−2) menus differ.
* At odd times and n ≥ 5, d is the unique vertex of degree two. Of its two neighbors exactly one is the freshly eligible sender. Either can occur, so two values suffice. At n = 4 the odd graphs give the very same four singleton choices as even graphs.
* At time zero a designated initial tag can choose any one of the four covering actions at that graph. To answer the whole menu starting at time zero too, its unrestricted first choice adds one distinct menu at each one-missing-edge graph.

This separates knowing how to continue from remembering all the available ways. [Fresh.py](Fresh.py) independently minimizes these covers from the closed graphs.

## What if the record directs the run from the beginning?

The four-value lower bound would be false then. Assume named vertices, the same deterministic rule for **all** labeled starts, no later intervention, and no clock. The exact supplementary alphabet is two values at n=4,5 and one at n≥6.

Assign each initially missing pair to the endpoint d that the rule chooses as receiver. With only the graph, this choice is fixed whenever that same graph recurs, even after different histories. If d owns a pair then d must own at least three pairs. Indeed the successive missing vertices in K must avoid the previous two and the receiver cannot change. At most one vertex can own no pairs, since the edge between two such vertices would be unassigned. Thus n(n−1)/2 ≥ 3(n−1) is necessary and n ≥ 6.

For sufficiency, at six vertices orient the pairs of the first five cyclically so that i owns its pairs to i+1 and i+2 modulo five. Each also owns its pair to the sixth. For each further vertex give it all pairs to earlier vertices. Every owner has at least three partners. Put each owner's partners in cyclic order. At a missing d–p send the successor q of p into d. In the two-neighbor phase d is identifiable by degree. The two neighbors are consecutive in its order, so send the predecessor p of that pair into d. This leaves d–q missing, as required, and never backtracks.

With two tags one can always remember which endpoint is the receiver at a missing pair and use a cyclic order on the entire K for that receiver. At n=5 the intermediate phase identifies d by degree. At n=4 every graph is missing d–p for some p. Always send the cyclic successor of the current nonneighbor p into d. The new nonneighbor is the third member of K and its successor is p, the required fresh sender. The receiver tag can be updated relative to the new missing pair.

This threshold concerns labeled rules. The archived [seventh participant theorem](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/selector/README.md) concerns anonymous policies. On these symmetric starts no anonymous deterministic first choice is possible. The displayed orders are witnesses to sufficiency under the labeled premise, with no claim that Obelisk supplies one.
