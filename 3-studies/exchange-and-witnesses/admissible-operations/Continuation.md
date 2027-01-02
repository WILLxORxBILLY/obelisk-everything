# Can a branch erase the grounds for its own existence?

A terminating forward relay can leave a uniquely readable record of its entire history. Conversely, giving every reachable event a unique predecessor allows both branching and termination. Requiring distinct events to have distinct predecessors gives a conditional continuation theorem.

## What actually ends

Use the [forward handoff](Branch.md) on finite simple graphs. A positive ordered contact a on b toggles b's links to the other neighbors of a. The next contact, if any, is b on a position newly linked to b. Positions continue across actions. Every finite graph in this note can be represented by alternating binary charges as in the branch study.

For an outsider let u and v be its before-comparisons to a and b. The newly opened condition is u AND NOT v. Afterward the common-neighbor condition is u AND (u XOR v), exactly the same bit. Thus a forward handoff exists exactly when the acted edge belongs to a triangle **after** acting. The acted edge itself always survives and the same ordered action restores the previous graph. A missing successor means no new contact at this target, not exhaustion of ordinary exchange.

More strongly, whenever a on b hands off to b on k, the latter action removes a's link to k. The supporting triangle is dismantled on every such handoff, even along the infinite cycle. Requiring every supporting triangle to survive would forbid successful handoffs too. An update at a later state does not change the truth of an earlier comparison.

## A stopped branch that records its own history

Fix the following initial preparation up to relabeling. In each row mask bit j records adjacency to position j. Allow every positive initial directed contact and all subsequent forward choices. Admit all nonempty prefixes as possible observations.

    initial   52  16  65  48  43  25   4
    walk       4 → 0 → 3 → 2 → 1 → 5 → 6 → 3
    final    114  53  66  64   3  67  45

Each of the first six contacts offers two next choices. The seventh offers none. The final row of 3 is 64, linked solely to 6. The final graph still admits 20 directed ordinary contacts. All seven comparison rows are different throughout this walk.

[Lean](Continuation.lean) enumerates 204 valid nonempty histories including 64 maximal ones, with a checked overflow flag. Exactly one history produces sorted degrees (1,2,2,3,4,4,4). It is the displayed walk. The final graph is rigid. Its three degree-four positions have different neighbor-degree lists. Its two degree-two positions see different pairs of those degree-four positions. The remaining positions have unique degrees. Lean verifies distinct two-round profiles.

On histories attaining this final graph up to renaming, read the graph on the observer's current positions and target the complete walk expressed on those positions. By [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), recovery holds. The degree signature fixes the walk in the preparation coordinates and rigidity gives the unique matching to the displayed positions. This statement is conditional on the known preparation class and forward rule. It claims neither a decoder for every terminal graph nor continued visibility at all earlier cuts.

## The eight-position example has an infinite past even at a dead end

Use the [previous pointed start](Branch.md). A state here is the full graph with the ordered contact about to be performed, on fixed positions. The following counts include every reachable state. They are not counts of anonymous graphs.

| Successors | States |
|---:|---:|
| 0 | 40 |
| 1 | 84 |
| 2 | 32 |
| 3 | 4 |

[Lean](Continuation.lean) checks that the 160 enumerated states include the start, are closed under all successors and occur exactly once each in the combined successor lists. Consequently every state has exactly one predecessor in this ensemble. Following predecessors arbitrarily far is possible even from a terminal state. Earlier occurrence times or loop counts are not recovered by this fact.

Counting edges by their ends gives, for any finite system with one predecessor per state,

    number of stops = sum over forks of (number of successors − 1).

Here 40 = 32 + 2 × 4. The 24-state cycle has 136 off-cycle states. Sixteen of the 40 terminal actions leave all eight comparison rows distinct, while 24 leave seven distinct rows. The latter merge some participant profiles. That loss does not occur at every termination.

## What additional law does force continuation?

Take a nonempty finite set S of pointed states with a single predecessor function p mapping S into S. Require that **every distinction between two current states already distinguish their immediate predecessors**, so p(x)=p(y) implies x=y. Directly by Obelisk.recovery_iff_constant_on_fibres, this is equivalent to recovery of the current state from its predecessor alone. A map from a finite set to itself that is injective is onto. Every state is therefore someone's predecessor and has exactly one successor within S.

In the eight-position graph, any nonempty predecessor-closed subset satisfying this condition must be the 24-cycle. Indeed its map is a permutation, so all its states lie on cycles. Ten rounds of deleting sinks leave exactly 24 states, each with one surviving successor, and the [previous certificate](Branch.lean) traces the single cycle. The cycle satisfies both assumptions. This selects a support mathematically, with no mechanism yet supplied to confine actual events to it.

The added condition rules out any fresh divergence from identical full prior states. It is determinism on the retained support. It does not follow from merely recovering the previous state from the present. The full 160-state system is a countermodel. Finiteness matters as well. On the nonnegative integers the predecessor assignment p(n)=n+1 is injective, and 0 is nobody's predecessor.

A different added condition is conserved positive flow through events. In a finite graph equal incoming and outgoing weights exclude positive flow at a sink, and recursively on every branch leading only to sinks. In the eight-position example only the cycle can have positive balanced flow. Conservation here concerns weights on possible histories. The XOR exchange identity alone does not supply these weights or the balance equation.

## Verification

[Lean certificate](Continuation.lean) · [Lean log](continuation-lean.log) · [Independent finite checks](continuation.py) · [Reachability traversal](end_probe.py) · [Results](continuation.log). The finite counts, final signature, rigidity profiles, triangle identity and recovery equivalence are Lean checked. The counting and finite permutation arguments above are written proofs.
