# Does indispensability force disagreement closure?

[Interactive comparison](index.html) · [Lean results](check.log) · [Reader checks](diagram.log)

## The Four Positions Theorem

No. Work with a symmetric Boolean comparison B silent on the diagonal. Call a profile active if it has a positive entry. In the [prior definition](../indispensable/Core.lean) a group reproduces a row when the targets positive to every member are exactly the positive targets of the row. A needed profile cannot be reproduced without using a copy of it. Requiring a particular participant instead is stronger in the presence of duplicates.

[Collective.forward](Collective.lean#L192) uses the [earlier antichain proof](Closure.lean) to show that positive disagreement closure implies every active profile is needed. It does not force a particular individual when copies exist. The converse fails even for individuals. Let every two different positions compare positively. For a group S the common targets are exactly the positions outside S. Hence only the singleton containing x can reproduce x. But the discrepancy of x,y is positive exactly on x,y, so it has a bearer only for three positions.

Two positions are the smallest counterexample because a positive pair needs two different ends. Four positions give a stronger example. For A,B the remaining group C,D reproduces the disagreement exactly. No single row does. This holds for every pair. The same argument works for any complete table of size at least four. [Proofs](Examples.lean)

## The Collective Restoration Theorem

Fix a positive ordered pair x,y. Keep visible precisely the columns where x says no. A rival is any **nonempty** group of existing positions containing no copy of y's full profile. Its answer on a column is yes iff every member says yes. Groups of arbitrary size are permitted.

For all positive ordered pairs require both of the following.

1. Some rival matches y throughout the visible columns.
2. Restoring any single hidden column eliminates every rival that matched.

[Collective.iffTest](Collective.lean#L161) proves that these conditions together are equivalent to disagreement closure. They are additional properties to test. Neither a requirement to retain information nor an assumed operation on participants enters the proof. The result extends the [individual probe study](../../continuation-readout/emergence/README.md) to arbitrary rival groups and allows duplicate profiles. Every occurrence of XOR in the theorem refers to the label of an existing table entry or the comparison of two such labels.

**Why one individual emerges.** Say z covers y on the visible columns if it answers yes wherever y visibly answers yes. Every member of a matching group covers y. Any covering z with a different full row can be added to a matching group without changing its visible answers. Restore the column y. The group must now say yes since y says no to itself. Thus every such z sees y.

In fact z and y agree visibly. Because x is visible and y sees x, z sees x too. Take a rival group for z and restore column y. Since z sees y, some member w must miss y. But w covers z visibly, hence covers y. By the preceding argument w must have y's full profile. Thus y covers z visibly too.

It follows that every member of the original rival group individually matches y visibly. Each singleton now fails at every restored column. Its row therefore agrees with y wherever x says no and differs wherever x says yes. This is the required bearer. No single representative was assumed. See [addMember, sees, reverse and forced](Collective.lean).

**Why closure suffices.** A bearer supplies a nonempty match. Suppose z covers y visibly. If a visible t sees z alone among y,z, form w bearing the difference of y,z when they are positive. Otherwise use a bearer for x,y and then its difference with z, a positive pair. In either case w is visible, sees both y,z and sees t. A bearer for w,t is visible and sees y alone, a contradiction. So the visible rows coincide. For any hidden u seen by y, the bearer for y,u is visible and forces z's answer at u to be the opposite of z's answer at y. For a hidden u missed by y use the bearer for x,u to reduce to the first case. Thus z either duplicates y or differs at every hidden column. Every rival member must take the latter option. [equalSilent and opposite](Collective.lean#L88)

## The One Column Theorem

[Collective.recoverTest](Readout.lean) states the exact information claim through [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7). For fixed x,y the hidden case is the original y or one rival group. The target asks only which of those two categories holds. Each reading is the indexed answers restricted to the visible panel. The original and a rival collide exactly when they match on the panel. Thus under the theorem zero extra columns fail and every one hidden column suffices. This does not identify which rival group was used.

Both conditions matter. On two points there is no nonempty visible match. If the empty group were allowed its universal yes would match on x alone and fail on y, incorrectly passing both tests. On four points with x=A and y=B, the groups C, D and C+D all match on A. Restoring C leaves D matching. Hence indispensability does not force the one-column property. The test is a static characterization, not a deduction of the test itself from bare otherness.

Run `sh replay.sh` for all eight Lean modules under Lean 4.36.0, one job, warnings as errors, without Lake. Imported copies are compared with the earlier sources and read-only v7 Recovery. Run `node test.cjs` for all 490 diagram settings in a simulated document. The test checks rival counts and numeric coordinates. Browser rendering was not tested.
