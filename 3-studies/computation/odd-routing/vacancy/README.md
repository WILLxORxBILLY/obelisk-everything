# Can a vacancy order the next interaction?

[Try the network](Vacancy.html) · [Main theorem](Join.lean#L18) · [The two possible futures](Join.lean#L41) · [Kernel reports](proof.log) · [Replay](checks.txt)

**The first vacancy enables a choice. The next occupied site records which choice occurred. From there, the whole comparison and return can proceed with only local vacancy checks.** An isolated vacancy cannot specify both the wiring and the outcome of that choice.

This study supplies a finite contact network, symmetric under exchange of the two fields. Its rules have no priority. Each reads at most six nearby sites, where “nearby” means connected by that rule. Each firing makes exactly one mixed write. The network has no phase register, elapsed-time input, saved opening pair, saved route or independent ordering of rule firings. The rules themselves specify causal constraints. This is a discrete model with atomic firings. A physical implementation of exclusive competition is an additional question.

## What happens

Start with one distinct active pair, for example A and C. The other sites have visible value zero. Each site's hidden value can be arbitrary. On distinct active inputs F returns the third label, on equal active inputs it returns that label, and on a vacant input it returns zero. A destination combines its current visible value with F by XOR. Four identical writes must return the whole register. This is the prior [mixed write](../../../obelisk-v7/core/Obelisk/Readings/MixedWrites.lean#L19) reading with explicit access rules.

Call the first receiving field the near field for this explanation. Its original site x held A. The opposite site's name is y and it holds C.

1. **Opening.** Either field can receive B. Once n receives it, the reflected opening is inhibited.
2. **Vacating x.** Only one write is possible. The n,y contact gives A, canceling the visible A at x. The full return of x comes later. The previous [94-write construction](../single-encounter/README.md) used three consecutive retirement writes here. They visit the same visible board after writes one and three of that retirement, even though different actions must follow. Here the other three writes to x are interleaved with useful work.
3. **Choosing the second recipient.** The n,y contact is live. Either t on the near field or u across the boundary can receive A. Each permission requires x, t and u all vacant. The first firing fills one of them and disables both offers. This realizes a choice with no specified preference. Progress means some enabled write fires.
4. **Finishing.** Now exactly one write is enabled at each state until there are none. The two real crossed products land on opposite fields, at p and q. Their contact writes r. The returning sites all receive zero or four copies of their own command, interleaved. No separate rewind or history reader runs.

| Second receiver | Two descendants at the comparison | p | q | r = F(p,q) | Total writes |
|---|---|---|---|---|---|
| Same field | (A,C) and (A,C) | B | B | B | 19 |
| Other field | (A,C) and (C,A) | A | C | B | 23 |

For the first row, t,y produces w and w,y regenerates x. Compare (t,y) and (x,y). For the second row, n,u produces d and e on opposite sides, and n,e regenerates x. Compare (x,e) and (d,u) by writing F(x,u) and F(d,e). These are the same legal handoff paths as before. The result is read by equality of the two crossed answers. **r alone is identical in both cases.** The output sites are declared in advance, one mirrored triple per possible first receiver. Only one triple is used. Both roots, all twelve work sites and the opposite unused triple return exactly. Thus 17 of 20 sites return, including all their hidden values.

[Separate.lean](Separate.lean#L65) gives 35 rules and their reflections. The action menu factors through occupancy on **every** board. [SeparateLift.dispatch](SeparateLift.lean#L84) checks the entire menu on the prepared domain, including the inactive reflection. The proof's lists of actions are witnesses that the computed menus have the requisite form. They are never arguments to permission. [Join.lean](Join.lean#L18) connects the results to [LegalParity.hand](../../../obelisk-v7/core/ObeliskV6/Bridges/Participation.lean#L209) and proves full return. Relabelling covers all six distinct active openings. Exchanging fields exchanges the executions. The construction works for the flat register and the asymmetric persistent law as well. No quaternion selection follows from the ability to run this network.

## Where the ordering information lives

Every collision and minimum-repair argument uses [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L8). These are different questions with different records.

**Can a vacancy be recognized as newly made?** In the visible model exchange x with the initially empty n, then exchange labels A and B, leaving C fixed. This sends the opening to the board just after retirement. An observation invariant under this relabelling and within-field site exchange cannot distinguish those stages. Observing whether the old participant site is occupied suffices on this pair and every repair must separate it. This requires retaining the site's role. An empty site among completely interchangeable empty sites carries no evidence of its age. [Anonymous observation](Limits.lean#L14)

**Can the first vacancy predict the answer?** Both branches start from exactly the same full board after retirement. They give opposite answers even with all hidden values fixed. No function of that board can predict both. Whether u is occupied immediately after the next event is an attaining one-bit repair. The event generates the bit, and the earlier board determines the menu. [Fork information](Join.lean#L41)

**What does one rule need to see?** Even an arbitrarily clever function of n, y and t sees the same triple before x retires, at the fork and after u wins. At those three boards, t must be forbidden, permitted and forbidden respectively. Any reader of individual sites needs both x and u as well, and these suffice. For the compact network's opening gate, the three sites x,y,n are identical at the start, after the opposite opening, and at both same-side terminals. N, p and P are individually necessary to distinguish the opening from the three blockers. The explicit five-site and six-site guards attain these bounds. This counts the three sites of the write and any extra sites inspected. It concerns these interfaces and landmarks, with one static local permission per wire. It gives no lower bound for arbitrary redesigned computers. [Exact site tests](Limits.lean#L44)

## A second design with a smaller output

[Probe.lean](Probe.lean) and [Lift.lean](Lift.lean#L96) use the original sixteen registers and leave a single active output. Its location identifies the first receiver and its visible value is the initial label of the second. The two crossed commands go into the same accumulator followed by the tag A, for the example above. Only the occupied output changes permanently. The alternative uses the same number of writes.

| Reading | After 7 writes on the aligned route | After 9 writes on that route |
|---|---|---|
| Occupied sites | x, n, t, p, y | x, n, t, p, y |
| Active output p | B | A |
| Required next action | Write to p from x,y | Write to n from x,y |

For this network the complete vacancy pattern plus **one** Boolean question suffices to recover the next menu across all reachable boards. Does the occupied output match the opening result? A live copy of that value or a current mixed contact provides the comparison. The actual permission rules use only local comparisons. [Exact bit requirement](Limits.lean#L107)

There is a broader reason to separate the outputs. When an elementary XOR write changes one nonzero value to another, occupancy does not change. A rule enabled solely by occupancy stays enabled. Repeating the write toggles the label back and the same two visible states can recur forever. Thus a network requiring every maximal execution to finish cannot use such an update under occupancy-only permissions. This applies to the second unequal pulse into the compact accumulator. It assumes atomic single-target writes, no hidden permission changes and no fairness condition that excludes this execution. [Infinite execution](Limits.lean#L141)

## Reversibility and scope

Each fixed elementary map is invertible on all register values by three more identical writes. That is distinct from permission to run an inverse as a forward step. At a fork the forward relation has two successors. On the reachable graph each noninitial visible state has a unique incoming event, checked exhaustively by the independent scripts. The terminal route is recoverable, and the inverse of the actual path restores the whole starting state. A single deterministic bijection of the opening into several outcomes is not claimed.

The supplied features are distinct field sites, their contact and inhibition rules, visible vacancies, and mutually exclusive atomic firings. The original interaction determines the command given a contact. It does not prescribe this contact network or choose which of two enabled writes actually occurs. The next reduction is whether the two blockers at the fork can arise from sharing a physical contact rather than reading a separate inhibition condition. A proposal must admit both winners, forbid a double win and leave no independent arbitration state.

## Replaying

Run `sh replay.sh` in this folder. The script checks 45 theorems and the recovery theorem under Lean 4.36.0 with one job, warnings as errors and the read-only v7 cache. It runs [check.py](check.py) and [dualcheck.py](dualcheck.py) against the exact Lean rule lists. The scripts enumerate enabled firings before consulting the expected outputs and check the inverse. Each network has 81 visible states for one opening and 486 across all six. The 288 terminal replays per network cover four routes, six starting pairs, two register laws and six hidden patterns. Hidden-state generality comes from Lean.

[Native receipt](native.json) uses the pinned core and local decoders for the compact menu and three restricted site examples. Its minima count the offered binary probes. The abstract two-point requirement is proved separately. [Interactive viewer](Vacancy.html) computes the enabled set afresh with no trace input. Its [interface test](interface.cjs) compares 1,056 frames with the vacancy-only enumeration in both display modes using a JavaScript DOM stub. This is a side study outside the v7 registry.
