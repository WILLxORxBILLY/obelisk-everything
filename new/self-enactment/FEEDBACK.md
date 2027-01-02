# Could the distinction require its own execution?

Take seriously the possibility that the output supplies its own trigger. No witness of performance or spent resource is included. The following are proposed equations to test, beyond the static register. In particular, reading an equation as an enforced constraint on actual performance would itself be a physical admission.

## Exhaust the one-contact case

Let d be contact and x the proposed event bit. Allow any function f of these two bits expressible by deterministic static operations. Even allowing constants, this gives only sixteen truth tables. [Diagonal.obl](data/Diagonal.obl) applies native derive to each. At d=1 consider the self-consistency equation x=f(1,x).

| f(1,0) | f(1,1) | Solutions | What happens under delayed iteration |
|---:|---:|---|---|
| 0 | 0 | Only silent | Goes to silence |
| 0 | 1 | Both | Repeats its input |
| 1 | 0 | None | Alternates |
| 1 | 1 | Only active | Goes to activity |

**Unique positive enactment requires both hot entries to be one.** [Condition.obl](data/Condition.obl) synthesizes this truth condition and rejects either entry alone. [Swift Core](data/diagonal.json) gives minimum two in this specific cofactor menu. If a cold contact must never fire regardless of x, exactly one truth table remains, f(d,x)=d. The dependence on its own firing has disappeared. This is the postulate that each positive contact is enacted.

Try x = d AND NOT x. [Refuse.obl](data/Refuse.obl) forces a mismatch for every proposed x on positive contact. Contradiction is not a physical hit. Reinterpret it as x(next) = d AND NOT x(now) and the contradiction disappears, but the alternating solution on the integers has no first firing. The temporal update itself is additional. The complementary proposal x = d AND x permits complete silence. Combining both by other simply gives d.

## General feedback theorem

Fix all static data. Let F map subsets of possible events to subsets. The events may number arbitrarily many, and F need not be linear, monotone or computed in stages.

* Silence is consistent with X=F(X) exactly when F(∅)=∅. To force some activity requires both a solution and a nonempty output already on the silent input.
* If every production rule requires an earlier performed input, the empty set is closed. An inductive construction from silence cannot start. A cyclic dependency cannot change that conclusion. For example, both other and change on zero inputs give zero. The test applies to whole functions, so a static positive contact wired directly to the output is detected even if its expression hides constants.
* If a group acts transitively on possible events and F commutes with renaming, F(∅) and F(all) are each either empty or all. Every unique fixed point must also be empty or all. Thus forcing positive activity by excluding silence requires F(∅)=all. If F(all)=all there is a constant active orbit. Otherwise there is an alternating empty/all orbit. Either delayed rule admits a bi-infinite orbit with no earliest activity. Under the fixed-point reading an asymmetric solution, when present, needs a choice among its renamings.

Thus one must distinguish permitting a contact, imposing a total response equation, choosing a fixed point, and running an iteration. A nonzero static value produced from zero event inputs can serve as a trigger **if the rule is actually applied**. Nothing in calculating the value applies the rule to the represented physical world.

## Try overlapping distinctions instead

The twelve unordered cube contacts form a transitive orbit. For each contact use the four neighbours whose global native exchange fails to commute with its own. Try every shared Boolean rule indexed by its own proposed issue bit v and number k of issued neighbours, bit position 5v+k. This is a finite stress test, not the class of all equivariant networks. [feedback.py](feedback.py) enumerates all 1,024 rules and 4,096 supports. It builds satisfying rules from partial constraints and independently checks fixed-point counts by direct evaluation.

| Fixed supports | Rules |
|---|---:|
| Empty allowed, possibly among other solutions | 512 |
| No solution | 96 |
| Mixed supports only | 160 |
| All contacts only | 74 |
| All contacts and mixed supports | 182 |

[Full census](data/feedback.json). In all 416 consistent cases excluding empty, every contact is already commanded on zero event input. In the 160 mixed-only cases no invariant solution exists. The 74 all-only rules force all contacts in the constraint model. There is no argument for choosing one of those rules from native comparison alone. The [collective experiment](COLLECTIVE.md) shows how even enforcing all twelve exchanges every round permits activity without a first round.
