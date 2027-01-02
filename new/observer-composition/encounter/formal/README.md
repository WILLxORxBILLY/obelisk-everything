# A six-turn return, and a conditional change of the next encounter

[Lean source](Cycle.lean) · [Axiom log](verify.log)

The model supplies a commutative binary addition with associative cancellation and an alternating bilinear bit comparison B. An offer from x onto y is $T_x y=y+B(x,y)x$. Every statement concerns this supplied operation when run. Coordinates name positions in a mathematical experiment.

**After the unobserved loop.** On any two grades the six alternating offers return the two grades exactly. A miss leaves both fixed. On a hit, after three offers the grades have exchanged positions. The second triple exchanges them back. The theorem `all_futures` allows any other jointly initialized state E, any common continuation function of the result and E, and arbitrary result type R, including a set of complete permitted futures. There is no independence hypothesis. Any change in such a future requires a change somewhere else at the cut, by `must_change`. A new history-dependent permission counts as a change if it is available to that continuation.

## A complete classification of two elementary outward couplings

Let the two positions hold x and y with $B(x,y)=1$, and put $t=x+y$. A passive third position initially holds z. In each of the six steps the pair acts as usual. When an outbound link is enabled, follow its primary hit with one additional ordinary offer to the passive position. There is no feedback during that extra offer. Bits p and q record the two directed primary offers whose outbound link is enabled. They describe the contact pattern throughout the word. They are not read or assigned by the grade operation.

The following table gives the exact net operator on z. Primary positions always return to x,y. The six primary hits are never counted as outbound offers. The left column of operators offers the unchanged acting grade to z. The right column offers the newly written grade instead.

| p | q | Outbound attempts | Actor | Newly written recipient |
|---|---|---:|---|---|
| 0 | 0 | 0 | Identity | Identity |
| 1 | 0 | 3 | $T_y$ | $T_x$ |
| 0 | 1 | 3 | $T_x$ | $T_t$ |
| 1 | 1 | 6 | Identity | Identity |

Indeed the chronological acting grades are $x,t,y,x,t,y$ and the newly written grades are $t,y,x,t,y,x$. Use $T_t=T_xT_yT_x=T_yT_xT_y$ and cancel involutions. Lean verifies the entire table on arbitrary grades, including all outbound misses. **Offering every newly written value to the same third resident has no net effect.**

The actor convention has a stronger property. The same one-sided link works starting in either direction. If only the x-position broadcasts, the next x-to-z offer changes from silent to effective exactly when $B(x,z)=0$ and $B(y,z)=1$. Its new comparison is $B(x,z)+B(y,z)$. A second lap restores the third position. With passive positions collectively containing both exclusive initial comparison patterns, and a shared fixed link choice to all of them, there exists some newly effective offer from the pair to a passive position **if and only if** $p\ne q$. The existential conclusion in `some_new_offer` does not choose the next pair or force it to act. At the opening 01 on E and U, slot 3 supplies the first pattern and slot 2 supplies the second, directly from the two comparison rows.

**Written extension to every spelling on the active pair.** With the actor convention, either directed command is an involution on the triple, checked in `fixed_cancel` and `reverse_cancel`. Delete adjacent repetitions from any word of primary commands, including the outbound actions attached to those commands. The reduced word alternates. In one direction the ordered grade states are

$$ (x,y), (x,t), (y,t), (y,x), (t,x), (t,y), (x,y). $$

The reverse direction traverses the same hexagon backwards. The six states are distinct since all three grades pair positively. Hence every grade return reduces to a whole number of laps. By `either_direction` and `second_lap` only their parity matters. Each passive position with one-sided actor coupling and a positive comparison against the opposite starting grade distinguishes exactly the odd returns. This proof uses a recurrent incidence pattern. It does not derive that pattern or protect it against substitutions. The newly written convention can fail spur cancellation since the two consecutive outbound actors can differ.

## Replay

With Lean 4.36.0 on PATH run `bash verify.sh | cmp - verify.log` in this directory. The script checks 30 declarations with warnings as errors. The reduction from arbitrary words by adjacent cancellation is a written argument using the verified local identities.
