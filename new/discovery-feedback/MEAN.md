# Minimum mean movement at the joint optimum

[Solver](motion.cpp) · [Inputs](input.py) · [Enumeration](evidence/min.log) · [Optimal program](evidence/best.json) · [Signed replay](evidence/best.log)

Under the uniform prior, among policies using at most six turns and attaining mean 11.5 readings, **the minimum mean movement is 796/270 = 398/135 turns**. The program also attains the optimum of 19 worst-case readings. It uses two turns on 2,240 states, three on 928, four on 512, five on 416 and six on 224. This improves the first witness from 22,208 to 12,736 total turns.

## Characterize equality before searching

Couple each signed state to one neighbor on each adjacent support by a fixed bijection matching signs on the intersection, as in the [mean bound](../discovery-recursion/STATE.md). Before a first discrepancy the matched runs ask exactly the same questions and move in lockstep. Their first discrepancy must be absence against presence. Charge that miss. A miss at x on support L can only be charged for its **unique** neighbor through x. Thus 270×15×16/2 charges and at least four hits per state yield 49,680 reads.

Equality requires that every hit be independent and every miss be charged. In a feasible history write S for the surviving supports and H for the hit span. A possible miss on L at x is chargeable exactly if its neighbor through x is in S. Necessity follows because an already excluded neighbor has already diverged. For sufficiency, all earlier hits are then in the intersection, with matching signs. All earlier misses are absent on both sides. The matched run has followed the identical history. This test is independent of the particular sign extension and pairing. In particular every such policy has at most 15 misses per state. Conversely a complete policy with only independent hits and chargeable misses attains both reading minima. The test is therefore an exact equality condition, even allowing steering on signs.

## Exact recurrence

At a node with t remaining turns and frame set F, price the conditional expected further turns multiplied by |S|. All surviving supports have the same number of sign extensions. The terminal price at full rank is zero. Impossible states have infinite price. Take the minimum over the following choices.

* For a chargeable independent test x in F, let P consist of the members of S containing x. Add the price on S minus P with unchanged H to the price on P with x adjoined to H. Empty branches cost zero. The two signs have identical optimal subproblem values, each weighted by one half on P. Even sign-dependent policies cannot reduce that average.
* For each available actor pay |S|, then continue on its new chart with t decreased by one. Known reference flips and permutations preserve all future options. A stationary move can be omitted.

A query present on every surviving support may be taken immediately if independent. Any other policy can be followed after this early observation, simulating later dependent signs from the enlarged span and skipping those redundant reads. Its miss behavior is unchanged and the original four independent hits still span at termination. No admissible improvement is lost. If the best read option costs at most |S|, moving first cannot beat it.

For t up to three, take the union of all readers reachable within t more turns. If for even one surviving support its available hits together with H fail to span it, reject. This overestimates available information, so a rejection is conclusive. All other cases use exhaustive recursion with exact equality of keys. [The log](evidence/min.log) gives visits, reachability rejections and fresh memo entries by remaining budget. There are 8,539,724 cached decisions. Finite prices never exceed 6×270, below the 32,000 sentinel.

The initial [Python optimizer](optimize.py) exceeded the imposed memory budget. Its [failed cost](ledger/min0.json) is retained. The successful C++ run uses packed support and grade sets, exact interning and the reachability test. No previous policy is an input. This lower bound is conditional on the two stated budgets. Giving up minimum mean readings or relaxing the turn cap changes the optimization problem.
