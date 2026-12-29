# Does the act itself produce a need for another act?

[The witnessed beginning](../../../deep-pass-20261222/open-questions/WHY-A-STEP.md#L54) · [Native triangle](Witness.obl) · [Counting lemma](Frontier.lean) · [Knowledge and performance](Establish.md)

## The smallest decisive case

Start with the actual positive comparison of a,b. Keep them and append a new item c of meaning a+b. F8 gives

    B(c,a) = B(a,a) + B(b,a) = 1
    B(c,b) = B(a,b) + B(b,b) = 1
    B(c,c) = 0.

So something genuinely follows from the first act. It has made a **third** distinguishable item available and there are two new positive contacts. It has also settled every entry of the entire three-item table. The witness bit alone suffices to certify all these answers. No appeal to an unwitnessed initial model is needed.

Neither contact involving the new position could have been performed between these positions before the new position existed. Stop just after the first complete operation. All three positive off-diagonal answers are correct, the witnessed event is real, its product is present and the other two contacts remain unperformed. Extend instead by comparing a with c, which can produce a new occurrence of b. Both accounts agree through the first act. There is no idle action, missing result of that act or permission from a third party in the stopped account. [Witness.obl](Witness.obl) checks the comparisons, treating native evaluation as a mathematical check on the model. The number of enacted calls in the model follows from the specified history, not from how many times the checker evaluates a formula.

Even a demand for a present-state test does not settle the fork. For example, in the bare pair let an eligible positive encounter append its sum only if that meaning is missing. The first witnessed act qualifies. After it no positive pair qualifies. A rule accepting positive pairs even when their sums are present allows another act on exactly the same items. Both eligibility tests use only the current comparison table. Neither is proposed as the rule of Obelisk. See the earlier [noCopy comparison](../../../framework-20261223/CHAIN.md#L267) and [the shared branch](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/new/execution-selection/README.md). Fixing the larger permission set still leaves open whether a permitted call arrives, as in the [prefix argument](../occurrence/README.md).

## The two quantities move in opposite directions

Keep all occurrences and append a fresh sum for each positive call. This is the adding model, with a fresh name even for a repeated result. It differs from replacement or identifying equal constructions. [The distinction about repeated calls](../../../framework-20261223/CHAIN.md#L289) matters. Inputs to a call must already exist. Count pairs without orientation, which is the more conservative count.

After p positive acts including the witness, let j count the later positive acts whose answer was still free just before they occurred, given the calls and answers up to that point. Then at least

    p + 1 + j

different pairs of present items are known to be positive and have **never** been directly compared.

Track only each new position's two pairs with its parents. The first positive act leaves two. Every later positive act adds two pairs which cannot have occurred earlier and removes at most one tracked pair by performing it. If its answer was free, it removes none, because every tracked answer is already settled. Silent calls remove none. [Frontier.lean](Frontier.lean) proves the counting induction including distinctness using creation indices, which are bookkeeping for the proof. The F8 calculation above justifies why an informative call cannot use a tracked pair. The rule need not read a clock, the indices or the unperformed list.

On the other hand, in the [unknown original table experiment](Establish.md) at most n(n−1)/2−1 genuinely informative calls of **either** sign can follow the first witness. Against all original F2 tables, a fixed history gives an affine system in the original pair entries. Each undetermined answer cuts its dimension by exactly one. This bound is attained by testing the other original pairs. Further positive acts can increase the first count indefinitely with no increase in knowledge of that table.

Thus **there can be no unanswered comparison question anywhere in the present table, yet there must be positive comparisons that have never occurred.** Having a proof of an entry and carrying out the corresponding contact are different conditions. The [cost theorem](Costs.md) shows why performing even an already settled comparison can still change what the expression is able to access.

## What changes if existing means participating?

| Proposed condition | Consequence in this model |
|---|---|
| A generated item must have actually been produced | Met at the instant of its production. The one-act history is consistent. |
| Every present item must have a demonstrable positive partner | Both parents certify this for the new item. The one-act history suffices in the bare pair. |
| Every ordered positive pair of **meanings** must have been enacted | The three nonzero meanings from the bare pair have six ordered positive pairs. The first act covers one, the remaining five calls can cover all others, and none introduces a fourth active meaning. A finite history suffices. |
| Every positive pair of **present positions** must already have been directly enacted | No finite state after the first act qualifies, even on an infinite run. This condition fails at every finite prefix. |
| Every positive pair of positions must eventually have its turn | No finite completed run qualifies. An infinite run can meet it by servicing pending pairs in order of creation, with any tie order. Every pair has only finitely many predecessors. This is an existence proof for that added condition. |

Even requiring only that every product eventually serve as an input to a later positive call already rules out a last product. This weaker condition can be met by reusing one parent and the newest product indefinitely. In contrast, declaring the product present because the firing created it imposes no obligation on its future use.

F1 gives availability, the user's witnessed reading of F2 supplies a past act, F8 supplies the new answers and F20 distinguishes an enacted history from its possible extensions. The premise that turns existence into a demand for another event is a requirement about **future participation** or another execution condition that excludes the stopped history. The above tests do not derive such a requirement. Requiring every present pair to have already been enacted actually overconstrains the adding model.

## A second, independent test

One might instead try to erase the distinction between the expression and its actions by identifying each query with an actual possible history on the same probes. The [repetition theorem](Triple.md) takes this proposal literally under full linear closure. Even there the comparison space permits incompatible composition laws, and a word representing the zero query makes the chosen view permanently silent. This addresses the availability of a future distinction separately from whether anybody performs the experiment that would expose it.
