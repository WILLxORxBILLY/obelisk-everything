# Does an active expression have to preserve a distinction?

[Interactive example](index.html) · [Native crossing](Own.obl) · [Native direction tests](Direction.obl) · [Proofs and checks](#verification)

A positive interaction can keep a pair distinct indefinitely while losing every observable difference between starting cases. The outstanding issue is which record constitutes the expression itself. The difference matters even with only two generators.

## Different meanings of “itself”

The [author passages on sovereignty](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/obl-20261223/OBL.md#L432) treat a launch as an instantiation. Two participants remain two at a meeting. Having distinct participants, different comparison profiles, and information about earlier profiles are three separate claims. Equal emitted bits never identify two sessions.

The rational two-ended realization gives an invertible action on vectors for a fixed active line. See [Ends.active](../shared-boundary/Ends.lean#L42). The binary calculations below use F2–F8, F15 and F18–F22. They start with an actual positive pair. F2 alone only asserts that at least one such pair exists. There is no assertion that every formulation makes an ordered pair its entire private state.

## 1. What follows before we name a question?

Let B(a,b) = 1 and p = other(a,b). Then B(a,p) = B(b,p) = 1. One ordinary turn of either target leaves the two current profiles positive and the unordered triple {a,b,p} unchanged. This extends the [existing replacement calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/framework-20261223/checks/KeepOrReplace.lean#L13). An independent turn of each old target by the other would give (p,p). This double computation differs from both one-sided replacement and braid. None of these algebraic slots is automatically a persistent participant identifier.

The ordered transformation of the pair itself is M(z) = turn(a,turn(b,z)). On a, b, p it acts by a → b → p → a. Applying M to both factors gives (b,p). The inverse gives (p,a). The existing crossing takes (a,b) → (p,a) → (b,p) → (a,b) and preserves M on every input. This accounts for the two directions of rotation without a preferred external target.

The [original finite check](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/obl-20261223/checks/obl_checks.py#L156) found three factorizations. [Effect.factors](Effect.lean#L93) proves completeness for positive factorizations of the exact map on arbitrary finite binary profile masks. Every nonzero displacement M(z) ⊕ z lies in {a,b,p}. If the same map factors through a positive pair (s,t), then M(t) ⊕ t = s and M(s) = t. Thus the first factor lies in the triple and determines the second. F19 supplies all three. This statement uses equality of the maps on raw masks. Testing equality only through a restricted view is a different problem.

M preserves B and commutes with itself. It moves all three candidate first factors. A choice from M alone invariant under these comparison-preserving relabelings cannot single one out. Supplying an ordered input to braid already gives roles.

## 2. Does an old distinction have to survive?

**Known update.** An individual turn is an involution. A common fixed sequence preserves every distinction of the complete input. A label saying which target changed also lets a decoder undo a known step.

**Unrecorded direction.** The origins (a,b) and (b,p) can both give (a,p). The first turns the second target by a. The second turns the first target by p. Both steps are positive. Any old question of the first profile recoverable from both current profiles in every such case has to agree on a and b. This applies to every positive pair. Two active profiles x,y always have a common positive neighbour in the full generated space. Take one witness for each. If neither witness already works for both, their sum does. Thus every such question is constant on active profiles. [General proof](Effect.lean#L146). Restricting origins, allowed partners or directions can change the conclusion.

**Same deterministic update, known common depth.** Let F be any fixed deterministic successor on a complete state space. Compare the two runs starting at x and F(x). Their values at depth n are consecutive states of the same run. The following are equivalent.

1. No step along the orbit of x fixes its state.
2. Some question separating x and F(x) remains recoverable from the complete endpoint at every common depth.

For the forward direction take the predicate q(y) that the runs from x and y coincide at some equal depth. If two runs have already merged, either both eventually meet the reference run at equal depth or neither does. This predicate separates x from F(x) exactly while no consecutive states coincide. The converse follows at once from an equal-depth collision. This is a mathematical F15 existence result. No intrinsic probe or algorithm for an arbitrary infinite orbit is assumed. [Persistence.sharp](Persistence.lean#L69) and [application to every deterministic choice on positive pairs](Persistence.lean#L99).

**No depth label.** Pool all counts, including the empty continuation. The one-step endpoint from x is the zero-step endpoint from F(x). Any common decoder must assign both the same answer. In a single braid orbit the only such questions are constant. This comparison adds no waiting operation. It changes what information the observer has.

## 3. Let the expression's own future be the test

For an [Expr](../shared-boundary/PortSource.lean), F22 identifies two private states when they emit the same output after every allowed continuation, including the empty one. After taking reply r, the remaining future determines the whole old future exactly when it determines the old emission and the futures on every possible first reply. This is just decomposition into the empty word and words with a first letter. [Persistence.residual_iff](Persistence.lean#L11) proves the equivalence. In a closed deterministic run there is only one next branch, so losing the first bit is the only way that dropping the first emission can lose information about the whole stream.

Take the first-slot comparison against a probe r as the view. Write u = B(r,x), v = B(r,y) for a positive pair (x,y). The second coordinate is used for analysis. Only u is exposed. The following abbreviations denote existing operations.

| Operation | Ordered factors after it | New coordinates |
|---|---|---|
| L, turn the first target | (x ⊕ y,y) | (u ⊕ v,v) |
| R, turn the second target | (x,x ⊕ y) | (u,u ⊕ v) |
| C, braid at position 0 | (x ⊕ y,x) | (u ⊕ v,u) |

[Futures.bridge](Futures.lean#L37) checks these equations using the dictionary. Every fixed call preserves positivity and acts invertibly on the two coordinates. For C alone the readings are u, u ⊕ v, v, u, … . The first two distinguish every observable future. For the six ordered origins of Own.obl, with probe a, the possible coordinates are 01, 10 and 11. Native compile gives three classes. Exposing both independent head comparisons gives six. Both counts were linked to the emitted Lean machine.

With L and R, the full tape distinguishes two different hidden bits at equal u exactly when L occurs. With C also available, either L or C suffices. Prior R calls cannot reveal v and cannot remove a disagreement in it when u agrees. [Futures.exact and required](Futures.lean#L78) cover arbitrary finite words and the necessity on a path that depends only on its readings. This concerns an observer trying to identify the future class, a separate condition from being in a class.

## 4. Selection and a counterexample

Consider every fixed choice that reads only the present bit. Two letters state what is done on 0 and on 1. The columns below refer to all six origins. “Future identified” means that the emitted tape including the first bit determines the full three-class question. “Old bit retained” means that even after dropping the initial bit, the remaining stream under the same choice still determines it.

| Choice | Future identified | Old bit retained | Some information in the complete (u,v) at each known count |
|---|---|---|---|
| RR | No | Yes | u |
| RL | Yes | No | v |
| LR | No | No | u ⊕ v, complemented every step |
| LL | Yes | Yes | v |

For LR an initial 0 means 01, so L produces 11. An initial 1 selects R, which keeps u at 1. All later public streams are identical despite every pair staying positive. This counterexample uses the existing branch and turn operations. It tests one possible choice and installs no selection rule.

[SelfRead](SelfRead.lean) proves for all nine choices from L, R and C that the old display is recoverable from the later stream exactly when both choices coincide. A mixed choice has two origins with different first bits and identical next coordinates. A constant choice restores the first bit in one, two or three calls. Requiring a witnessed change of the display on at least one case eliminates RR. With L and R this leaves LL. With C available it leaves LL and CC. Restricting the decision to one current bit matters. The result does not privilege a participant, require that the display change, or specify the contents of private memory.

F20 permits an empty continuation. F21 supplies the view as part of the formulation. F19 requires admission to execute a rewrite. F22 [leaves self-enactment open](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md). The calculations give exact conditional restrictions on a continuing process. They do not imply that the process takes a further step.

## Verification

The archive includes the pinned [shared-boundary replay](../shared-boundary/REPLAY.md) beside this folder. On a fresh system use its dependencies, Lean 4.36.0, Rust and Cargo 1.90.0 and Python 3.12. From this folder the commands for the two stages are below. The first was already built here and its five native receipts were rechecked. Both output directories must be fresh for a complete replay.

```sh
(cd ../shared-boundary && python verify.py /workspace/scratch/obelisk/boundary/replay)
python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/active-self/verified
python test_page.py
```

The optional last test uses Python Playwright and Chromium. It compares both display modes and the underlying nine traces at two viewport widths with the independent Python calculation.

The 100 earlier judgments matched. The 68 new native judgments passed and reversing each one individually failed at exactly that judgment. Raw certify returned 2 for the missing StandardComplexity import in the isolated build. Following the prior replay, only that unused import was dropped for the checked files. Both raw and checked certificates are included. Lean accepted 80 printed certificate declarations and 48 supplemental dependency reports with dependencies limited to propext, Classical.choice and Quot.sound. No sorryAx appeared. These are verification counts, not a count of independent discoveries or a proof of compiler correctness.

[Commands and statuses](evidence/commands.log) · [Results](evidence/results.json) · [Verification log](evidence/verification.log) · [Own receipt](evidence/Own.json) · [Direction receipt](evidence/Direction.json) · [All orbits](evidence/policies.json) · [Page tests](evidence/page.log)
