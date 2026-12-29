# Continued sending can require a distinction between two legal futures

The same closed arrangement can keep operating forever or destroy a distinction in one legal move. In the 15-port example below, both alternatives remain legal after the destructive move. What vanishes is the difference between the futures they allow. One further send is still possible. There is no way to continue after that.

## What is supplied

Use the archived rule on a fixed table of named ports. A positive comparison is an undirected edge, with no loops. A port's degree is its number of positive comparisons. At **each** step consider **every** ordered pair of ports. A send from i to j is legal exactly when all three tests pass.

1. The two ports compare positively.
2. Some neighbor of j has degree one.
3. Among their common neighbors, exactly one has degree strictly below the degree of i. Other common neighbors are allowed.

The send flips the comparison between j and each neighbor of i other than j. It updates both directions and leaves everything else fixed. The rule never asks which distinctions are valuable or whether the result can continue.

The source paths below are relative to the repository root at `d92abba426b55635cc47e15e88d22c280556e9bf`. They can be read with `git show` in a sparse checkout.

* Under `1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/`, see `reconstruction/Reconstruction.lean` lines 3–26 for the table and turn, and `selector/Probe.lean` lines 155–202 for `Selector.ready`. The guard is defined for arbitrary finite size. The archived theorem checks all ordered pairs on three particular seven-port tables. The sole senders there are 6, 4, 5 in rotation, always to 3. No actor list or designated receiver has been imposed here.
* That example also proves `Feedback.After` from `feedback/Probe.lean` lines 11–12. It requires the next edge to have been absent before the preceding turn. This is a separate property. The repeated sends below keep the same edge and do **not** meet it.
* `3-studies/exchange-and-witnesses/gamma-query-01a2913b/Report.md` and `3-studies/exchange-and-witnesses/gamma-growth-01a2913b/guard/Report.md` apply the guard in larger preparations and study, among other targets, indefinitely alternating sends by a reciprocal pair. Here the target is simply an infinite sequence of legal individual sends. We supply the initial table, close it under the guard and allow no outside repairs, extra ports or idle steps. These are new instances of a supplied law. They do not establish that the comparison algebra mandates this law or compels a step.

For the future equivalence in `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md`, take the observation to be the current menu of legal sends. Two outcomes agree when the same finite continuations are legal from both. This is equivalent to equal menus after every common legal continuation, including the empty one. A shortest word legal on only one side would expose a menu difference just before its last letter. If one wants total actions, all refusals may go to a separate absorbing error state. None of the compared words here needs that convention.

## A pair of legal words that really merge

The 15 names are `t L s x y C B e P Q d a b D h`. Each two-letter entry gives one positive comparison. All other pairs are silent.

```
tL ts tx tC te tP tQ td tD th
sx sy sC sB Ce CD CB Be BD
Px Pd Pa Qx Qd Qb Da Db ay by bh
```

Every reachable table has distinct rows. Only t ever receives, so a letter in a word denotes its send to t. The initial phase has C available. Sending s swaps the contacts of t with x and y, and with C and B. Thus the other phase has B available, and s returns to the start. Let c denote whichever of C and B is available at the chosen phase, and let b′ denote the other.

Here is the entire transition calculation, starting in either phase. Concatenation runs left to right.

| Prefix from that phase | Full next menu |
|---|---|
| empty | s, c, P, Q |
| s | s, b′, P, Q |
| c | P, Q |
| P | c, D |
| Q | c |
| PD | b′ |
| cP, cQ, Pc, Qc, PDb′ | empty |

One can check the table using only the fixed graph left after removing t. Call a port active when it touches t. L is the sole leaf and remains attached to t. The other ports have at least two fixed neighbors except h, whose permanent contact with t gives it degree two. Indeed h has only b as a fixed neighbor and cannot send while b is inactive. When b is active its degree exceeds that of h. In the listed prefixes b never sends, so h stays attached. To check a possible sender, count its active fixed neighbors with smaller fixed degree. Both the sender and any such neighbor gain one from t, so the strict comparison is unchanged. A send flips activity at all fixed neighbors of the sender.

In particular, D has fixed neighbors C, B, a, b. Their fixed degrees are 4, 4, 3, 4, while D has fixed degree 4. Only a can qualify. P activates a and Q leaves it inactive. The send c disconnects D from t. These facts explain the different outcomes of the two tests. The replay checks the full table directly without assuming the receiver or the possible senders.

**Proof.** Repeating s gives an infinite path. A first departure by c or Q permits at most one more send. A first departure by P permits at most two more. Thus every prefix of every infinite path is in one of the two phases. In both phases the one-letter words P and Q are legal, and D can follow P alone. This proves preservation on every infinite path. Yet after the legal choice c, P and Q remain legal and both lead to empty menus. Their outcomes admit precisely the empty continuation and are therefore equivalent. The two raw tables still differ. Viewing every comparison would distinguish them.

This is a conditional necessity. The guard still allows the destructive choice. Even requiring that the two words remain **available** misses the loss at c. The example also makes clear that the infinite path need never take either of the two alternatives whose distinction it preserves.

## Smallest case with both infinite and terminating behavior

For a smaller test, allow named ports to have identical rows. The six ports 0 through 5 have edges `01 02 04 05 12 13`. Rows are shown as integers with bit j for neighbor j.

| Start | Send 1 → 0 | Send 0 → 1 |
|---|---|---|
| (54,13,3,2,1,1) | second start | (54,57,1,2,3,3) |
| (58,13,2,3,1,1) | first start | (58,53,2,1,3,3) |

The two displayed sends are the entire menu at both starts. Both outcomes on the right have empty menus. Thus every infinite path preserves port 1's ability to tell 0 from 4 by comparing with each. Its answers are yes and no, changing to yes and yes on the terminating branch. This is one direct comparison test. The two active tables themselves have identical legal futures. Both sends disappear on loss, so this smaller test does not prove the stronger claim above.

The census includes every symmetric binary table with zero diagonal, even disconnected ones. A mixed start admits an infinite path and also a finite path to an empty menu.

| Ports | Labeled tables | Infinite path | Mixed |
|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 |
| 2 | 2 | 0 | 0 |
| 3 | 8 | 0 | 0 |
| 4 | 64 | 0 | 0 |
| 5 | 1,024 | 60 | 0 |
| 6 | 32,768 | 1,800 | 360 |

For n ports, enumerate all bit masks on the unordered pairs. Repeatedly discard tables with no successor still present. No infinite path loses a vertex in any round, by induction. Every surviving vertex has a surviving successor at stabilization, giving an infinite path. In the finite complement every possible continuation terminates, since each step goes to a vertex discarded strictly earlier. The mixed starts are exactly the surviving vertices that can reach an exit from this set. The replay computes that backward closure and verifies equality at six ports with the set of all relabelings of the displayed example. The empty graph on zero ports has no move either. This establishes minimality for mixed behavior only. In particular the six-port orbit contains duplicated profiles at 4 and 5. No minimum is claimed for the 15-port construction.

Run `python3 Gamma.py` with Python 3.10 or later. It checks the original selector cycle, the six-port transition table, the exhaustive census and the 15-port closure. The last has 14 reachable tables and eight classes of observable futures, obtained by partition refinement over all legal labels.
