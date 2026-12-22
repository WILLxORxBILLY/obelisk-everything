# Can a record forbid its erasure?

[General Lean proof](Arrow.lean) · [Kernel enumeration](Record.lean) · [Recovery proofs](Read.lean) · [Log](lean.log) · [Independent check](check.py) · [Counts](check.log)

## Result

The unrestricted exchange law lets a distinction identify its own eraser. It cannot make that eraser illegal. The graph can encode a unique order relative to a recognizable configuration even when it cannot tell which way the path was traversed.

Keep the [previous twelve-position example](../imprint/README.md) but discard its permission rule entirely. Only adjacency is needed. For a→b toggle the links between b and all neighbors of a other than b. This static relation between possible tables does not order time. Every contact remains available in both directions. There is no sampling law. The same ordered exchange is its own inverse. Exchanging actor and recipient is a different operation.

## A general obstruction

For a symmetric Boolean table with silent diagonal, take any positive pair a,b. Write A for a→b and B for b→a. For a third position x the links to the two participants undergo

    (u,v) → (u,u XOR v) → (v,u XOR v) → (v,u).

All other pairs outside a,b are untouched. The original link survives. Thus ABA transposes a,b in the entire comparison table. This is the swap used in [participation-trace](../../participation-trace/README.md). BAB does the same. ABABAB restores even the named table. Every step is legal and no two consecutive ordered contacts are equal. It uses the same undirected edge throughout. See transpose and six.

Compare ABABAB with BABABA. Equal length, equal endpoint, equal counts of each ordered contact, different first recipients. By Obelisk.recovery_iff_constant_on_fibres the endpoint cannot recover the first recipient. On just these two histories one supplemental bit is necessary and sufficient, and any supplement works exactly when its values differ. See collision. Even forbidding immediate repetition of an ordered move would leave this obstruction.

More generally, [noReturn](../imprint/Proof.lean#L150) applies to any state-only law. If there are two first recipients and the first can return home, it can then take the second branch. The resulting endpoint coincides with taking the second branch directly. This argument includes any memory degrees of freedom in the complete state if those too can return. Persistence would require preventing some returns. That implication supplies no dynamics to prevent them.

## What the distinction actually encodes

The starting table links residues modulo twelve at circular distances 1, 2, 4 and 6. Every degree is seven. Call any table regular if all its degrees agree, without specifying their value. For any presented table list all currently positive ordered pairs whose exchange yields a regular table. This is a mathematical relation defined from current comparisons alone. No physical search, reset or extra permission is presumed.

Lean verified that for all 84 positive ordered pairs p at the seed, after performing p the list contains exactly p. Applying p restores the seed. Thus, on one-exchange alternatives the entire contact is recovered by Obelisk.recovery_iff_constant_on_fibres (Record.recover). The test uses neither known original names nor a stored copy of the seed. Renaming positions renames the unique answer. The interpretation as a past event requires knowing the preceding table was regular.

A direct explanation uses degrees. If the pair had c common neighbors, b loses c links and gains 6−c. Its degree becomes 13−2c. Here c is 2, 4 or 5. Only b leaves the interval 6 through 8. All changed degrees outside b identify the neighbors of a other than b. Add b to that set to recover the unchanged neighbor set of a. The code checks uniqueness of the return even allowing regular tables of other degrees.

## Order without a clock

Let G be the regular seed. In G the contact 1→4 is impossible. Let H follow 0→1. This creates the 1–4 edge. Let K follow 1→4. Lean checks all of the following (Record.path, bridge, both, direction).

* K is irregular and no single exchange makes it regular.
* Exactly one ordered contact from K leads to any table one exchange from regularity. It is 1→4, yielding H.
* Exactly one exchange from H gives any regular table. It is 0→1, yielding G.
* Both G and K can legally lead to exactly H. Their regularity differs. By Obelisk.recovery_iff_constant_on_fibres no function of H determines whether its immediate predecessor was regular.

There is consequently a unique shortest route from K to the set of regular tables. Distance describes the graph of possibilities. No minimization principle drives the system. Along this particular three-state path the links specify the order away from regularity. They cannot establish that regularity was earlier. Both travel directions are legal. There is no claim that K implies exactly two events actually occurred.

## Exhaustive two-step check

The separate Python checker uses sets of neighbors. It enumerates all 6,816 ordered two-exchange histories from the fixed labeled G and 3,949 endpoint tables. The 84 immediate reversals give G. Of the other endpoints 1,164 admit one history and 2,784 admit two. In every double case the same two exchanges occurred in either order. Of those 2,784, exactly 2,688 differ in first recipient. By Obelisk.recovery_iff_constant_on_fibres on this fixed two-step domain, the unordered multiset of contacts is recoverable away from G. Recovering their order there requires and suffices to separate the pairs inside each double fibre. A binary supplement suffices with a fixed labeling, with no assertion of a physical bit being generated. Counts of possibilities are not probabilities. These statistics are computational checks, separate from the Lean results.

Replay with bash replay.sh. Only local dependencies are compiled, using the existing v7 recovery module. Lean 4.36.0, one job, warnings as errors. The earlier permission definition exists in the dependency but neither the move list nor the proofs invoke it.
