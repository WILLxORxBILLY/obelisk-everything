# What the present can remember about actual turns

[Five visible changes](Five.obl) · [Lean lemmas](Counts.lean) · [Independent checks](Counts.py)

Fix finitely many named slots with profiles and the initial state. For any positively comparing slots i,j allow the directed [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) i→j, replacing the profile in j by its sum with i. Keep the other slots. Any finite legal history, including the empty one, is a candidate. This is a conditional model with a known menu. A turn always changes its target profile. It may leave the table of comparisons between present slots unchanged.

A count vector records **how many times each ordered pair of slots was used**. This retains direction and repetition and forgets order. Ask for an arbitrary fact that can be recovered both from that vector alone and from the actual endpoint alone, with the initial preparation known in both cases. There is no algebraic restriction on either decoder.

## Exact classification

Components refer to the initial positive-comparison graph. An isolated edge is a whole component of size two. The recoverable facts are exactly the functions of the entries in the last column.

| Permitted turns | Endpoint observed | Complete common information with the counts |
|---|---|---|
| All positive | Current comparison graph | Constant |
| All positive | Full profile in every slot | Parity of the total turns on each isolated edge |
| Only positive turns changing the graph | Current comparison graph | On each component of size three, the parity of how often each of its three slots acted |

The third line gives three indicators per such component, with restrictions on their joint values. They encode precisely which of the four connected three-vertex graphs is current. No statistic from a larger component contributes, even in combination with these indicators. A striking consequence of the first line is that the starting graph is compatible both with zero turns and with using **every directed label that could ever occur**, as many times as desired.

This is joint recoverability in the sense of [D4](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md). A particular changed graph can still prove that something happened. It need not answer that question for every possible history.

## How to move a label

A positive turn i→j toggles j–k exactly for other neighbors k of i. The edge i–j stays positive. Every deleted j–k edge retains a path via i and no components merge. Hence components are invariant. The move undoes itself.

Along any positive edge, three turns i→j, j→i, i→j interchange the two profiles. Tracking the original profiles, these swaps along the original connected graph generate every placement within a component. One can therefore move any desired configuration of roles to specified labels. For graphs alone the same simulation works when skipping graph-preserving steps. Their omission leaves the current graph unchanged, and every subsequent graph update depends only on that graph and its directed label. For every usable label one can thus reach an enabling state, use it twice and undo the preparation.

## A return with precisely one odd count

Every connected component of size at least three can be brought to a triangle. If it lacks one, two neighbors of a common vertex are nonadjacent, and acting by the center on one neighbor closes the triangle. In a component of size at least four some vertex of this triangle has an outside neighbor. Call that vertex a, its outside neighbor d, and the other triangle vertices b,c. Execute

    b→c,  a→b,  b→c,  a→b,  a→c.

The successive values of the two changing slots are

| Step | Slot b | Slot c | One toggled comparison |
|---:|---|---|---|
| 0 | b | c | |
| 1 | b | c+b | a–c |
| 2 | b+a | c+b | d–b |
| 3 | b+a | c+a | a–c |
| 4 | b | c+a | d–b |
| 5 | b | c | b–c |

Each targeted pair is positive immediately before use by bilinearity and self-silence. Every turn changes the graph, and every profile returns exactly. The outside neighbor is used only to guarantee visible changes. The five profile changes work in a triangle even without it. [Five.obl](Five.obl) checks positivity, these changes and a parity collision on all slot profiles.

The label a→c occurs once. Every other label occurs an even number of times. Permute roles before the loop and undo the entire preparation afterwards. This realizes **any single desired odd coordinate** at any starting point in a component of size at least four, or at least three when counting all positive turns on full profiles.

## The small components

* With all positive turns and graph observation, every usable directed label can even be a one-step graph loop. At a state with i–j positive, remove all other neighbors k of i. If j–k is absent, use i→j to create it. Now j→k removes i–k. These operations leave i–j and all other edges incident with i fixed. Repeat until i has no neighbor except j. Then i→j leaves the graph unchanged. Undoing the preparation after this one turn produces just the desired odd coordinate.
* With full profiles an isolated edge holds two of the three distinct values p,q,p+q. Track the missing value in a third position. Each act swaps its target with that missing value. Thus permutation parity of the current triple records the parity of the total number of acts there. Alternating the two directions six times in total returns the whole triple and switches the two count parities together.
* With visible moves only, components of size one or two admit none. In a connected triple a move by i interchanges the triangle with the path centered at i. Either target gives the same graph. Thus the change in the indicator of that centered path gives exactly the parity for actor i. At the triangle one can use the two different targets of i consecutively and return. That switches both corresponding count parities, independently for each actor.

## Why even arbitrary nonlinear facts cannot do better

Take two endpoints whose listed indicators agree and choose histories leading to each. In large components the closed walks above can correct any discrepancy between the parities of their directed counts. In the exceptional components agreement on the listed indicators says exactly that the differences can be corrected using the two-coordinate walks. First arrange to have used every usable label at least once in each history by inserting round trips. Such trips add even counts. We now have histories at the two endpoints whose counts agree modulo two coordinate by coordinate.

Whenever a label occurs, insert two more uses of that label there. This restores the intermediate state and adds exactly two to one coordinate. The visible-only restriction is respected because an involution that changed the graph also changes it back. Therefore the two count vectors can be made **identical as integers**, retaining their two endpoints. [Counts.common](Counts.lean) formalizes this arithmetic step for histories covering the labels. In fact each endpoint admits every sufficiently large count vector of the stated parities, since only finitely many parity patterns exist.

A decoder using counts gives the same result on the two constructed histories. A decoder using the endpoint must therefore agree at the two endpoints. This proves the upper bound for completely arbitrary output sets. The explicit indicator constructions prove attainability.

## Even some records of order disappear

In the first line of the table allow a different kind of record. Assign each directed label a fixed element of **any monoid**, multiply these elements in execution order and keep the entire product. If that product itself is determined by the final graph for all histories, it is constantly the identity.

To prove this, every reachable prefix product has a left inverse. Start with the identity. For prefix product p with left inverse r, an available label of weight w gives pww=p by the two-step return. Multiplication by r gives ww=1, so wr is a left inverse of pw. Now visit a graph where this particular label is a loop, as constructed above. There pw=p, so w=1. This holds for every usable label. [Counts.forget](Counts.lean) verifies the abstract proof, including cancellation without assuming a group.

Here the **product itself** must be recoverable. An arbitrary decoder of the ordered word could simply simulate the graph, outside the claim. Likewise a separately maintained event record or restrictions on which positive turns may follow which can change the answer.

## Checks

[Counts.py](Counts.py) constructs each transition graph directly. Choose one path to each state and store its count parity. For every edge, XOR its label with the two endpoint path parities to get a closed walk. These walks span all closed-walk parities by cancellation around any walk. The script checks that the displayed indicator masks annihilate the span and account for its full codimension among usable labels. It covers every labeled starting graph on two through five slots for each graph interpretation and on two through four slots for full profiles. It uses comparison rows themselves as starting profiles, allowing dependencies. The general graph and profile arguments above are written proofs.
