# A continuous link converts winding into the next guard

[Finite replay](check.py) · [Output](checks.log) · [Report 50](../../REPORT-50.md)

**Two extra hits suffice and are necessary.** Keep one existing positive encounter continuously available while the original pair executes its six. With the minimum number of writes to that third resident, the pair's return necessarily creates a new available encounter. Both the actor grades and the cut of each extra hit may vary. There is no sign test. The conserved opportunity is a service requirement that bare F18 does not impose.

## The unrestricted first excursion

Take any two hitting residents. Call the actual first actor X and recipient Y and their initial grades x and y. Write $c=x+y$. Study a first return to the ordered pair of initial grades, allowing an arbitrary walk by these two and arbitrary calls elsewhere, including **from** the pair to spectators. Require that the pair itself follows the two-resident walk, so there are no external writes into the pair. A return means the first return after at least one pair hit, measured at the closing pair hit. No duration or alternation is supplied.

Suppose **some** spectator Z hits the current Y at launch and after every elementary operation, including intermediate calls. We need not prescribe which Z, or reserve any path by which it receives updates. Apply the theorem to each such actual Z. Existence across time is stronger than there being a possibly different eligible spectator at each boundary.

**Theorem.** If Z receives at most two effective writes, the final incidence $B(X,Z)$ equals the pair winding modulo two. It started silent. A positive incidence is the guard of an ordinary next turn in either direction. In fact the only obstruction with unlimited writes is a single terminal interval described below.

**Proof.** Project Z onto the plane of x and y, using only their two incidence values. Explicitly,

$$p=B(y,Z)x+B(x,Z)y.$$

For each nonzero plane grade a the contact with Z hits iff $p\ne0$ and $p\ne a$. Thus p is a colour in $\{x,y,c\}$ distinct from the current Y at all times. It can change only on a write into Z, regardless of the actual source.

The ordered pair states form a hexagon. The first actual direction specifies the orientation, and the ordered grades and second-slot colours along its unrolling are

| Position | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| Pair | xy | xc | yc | yx | cx | cy | xy |
| Y | y | c | c | x | x | y | y |

Backtracks are allowed. A first return exits through 0 or 6. These are the even and odd paths of Report 50 since every backtrack cancels and one circuit gives the dependent triangle. Z is untouched during a pair step. Its colour must avoid both the old and the new Y. Thus on crossing 0–1, 2–3 or 4–5 the required colour is respectively x, y or c, **in either direction**.

The initial step forces $p=x$, giving initial silence with X. An exit through 0 forces $p=x$ at return, even with unlimited writes. An exit through 6 must cross 2–3 and 4–5, requiring at least two colour changes $x\to y\to c$. With two writes the final colour is c, giving a hit with X.

For arbitrary many writes take the **last** crossing into position 5 from 4. Its colour is c. In the interval after that step and before the closing pair hit the only possible colours are c and x. The next guard survives exactly if the number of changes between them is even. In particular, consecutive final pair hits suffice regardless of earlier traffic. This interval is the only place a continuous link can lose the odd return. The finite checker independently saturates all interior states with up to two arbitrary colour changes.

## Actual words and sharp failures

For **either** opening with X, Y, Z in slots 0, 1, 3 an all-positive example is

~~~text
01 13 10 01 13 10 01 10
~~~

Each 13 is offered by the then current Y. The six pair calls are exactly the original alternation. The first extra call adds c to Z and the second adds x. The net change adds y, so the next offer 03 now hits. E sends slot 3 from 8 to 10 and U sends it from 7 to 10. Actual reversal of the eight calls restores every grade. The two extra calls can each slide over the adjacent pair call with Y acting. Demand for initial availability after the first hit excludes eight of the forty directed U launches and none of the 24 E launches. Every remaining launch has two eligible spectators. None needs to be selected in advance for the theorem.

For a six-step winding with precisely two external writes, both must enter that same Z. The first must occur after step 1 or 2 and the second after 3 or 4. Enumerating every positive actor, including spectators, gives 384 successful histories in E and 512 in U. Exactly half in each bank use a source outside the pair. If both calls are sourced from inside the pair, the sources are forced to be the current Y each time. The first angular condition requires actor projection c and the second x. The two allowed cut intervals have those respective plane grades only at Y. There is no clock-coded instruction in the incidence identity. A physical sequence realizing it is conditional.

Three writes can erase the guard while keeping the same link positive. Insert one more 13 immediately before the final 10. All nine offers hit, Z never loses contact with Y, and the entire grade roster returns. Conversely the single opening call 13 gives the same grade exit as the successful eight. Neither an arbitrary terminal state nor a calculation on claimed requests certifies that the loop ran.

The uninterrupted-link premise can fail on the bare six. The physical next encounter need not choose the newly enabled pair. Even an anonymous reader may not know which resident provided the continuous link. This result says exactly when that actual link makes the winding usable as an incidence during a first excursion. It does not turn a completed, uncoupled grade return into a detectable operation.

Run from this directory with `python3 -B check.py | cmp - checks.log`.
