# 6. Carry a forced hit all the way to one exit

A time path guarantees that *some* passive test sees a discrepancy. A destructive cross can even retain one. Neither fact alone makes the last contact effective. Here is a construction in which that last contact is itself forced to act on the split trajectory, with no intermediate observations or data-dependent branches.

## The contract

Take a chronological simple path of $d$ links between $d+1$ roles. The controller has access to consecutive roles only at their respective encounters, plus a fixed bank of actors. Each split role starts at $x$ and receives precisely one pulse attempt by $a$. The first has already moved before entry. The last must wait until after the final cross. The other pulses may occur anywhere, even **between instructions within a link**. Turn applications themselves are atomic. A pulse whose target has changed still uses the actual current target and can now be silent. There are no other interventions. A shared realization gives all references to one current resident, pulsed once before entry. The fixed actors are independently held and never alias the mobile targets.

The opportunity to run each entire link and the two endpoint inequalities are supplied obligations. A passive comparison slot alone does not grant a 45-turn encounter. The receiver sees only a final relative comparison. We also check that same scalar after the late pulse. We do not provide an absolute clock or a free phase test at an endpoint.

## Theorem 6.1 · Single-exit propagation

A path of length one uses the direct cross. For $d\ge2$ use one entry cross, a word of length 45 at each of the $d-2$ intermediate links, then one exit cross. At both requested read times the shared result is 0 and the split result is 1. This uses $2+45(d-2)$ controller turn attempts, no extra writable carrier and no in-flight read.

**Entry.** The first moved role has value $y$. Its right neighbour is either already $y$, hence stays $y$, or still $x$, hence becomes $a$. A pending pulse on $a$ cannot change it. Write $G=\{y,a\}$.

**Induction.** Each intermediate link holds its incoming left in $G$. If it is $y$ its pulse has already been received. A left with a remaining pulse is $a$ and stays fixed. The fresh right is $x$ until its own pulse or the start of the word. The word below takes either left and the right in either arrival order to $G$, including all 46 pulse gaps. If the pulse still lies ahead at link completion the unpulsed output is $a$, so delaying it further is harmless. This proves the left stability hypothesis for the next link. On a shared resident the live-left instruction always uses the current right itself, even after earlier fixed turns. The word restores $y$ for that alias. This distinction matters for reversibility.

**Exit.** On the split realization the right is still $x$. With left $y$ the cross makes $a$, which the late pulse fixes. With left $a$ it makes $y$, which the late pulse returns to $x$. Both before and after the late pulse the relative comparison is positive. On a shared realization the cross is silent and the relative comparison zero. [Race.lean](lean/Race.lean) checks the local word in the kernel, then proves the conclusion by induction over arbitrary lists of gap positions. A delayed pulse beyond a stage can be moved to its last gap in this grade proof precisely because it fixes $a$.

A split in which every role is already $y$ also passes for shared at both exits. If both endpoints can wait until after the contacts, the corresponding all-old trajectory can evade at the gate. Even an early split could be exposed by observing internal deviations during this particular program if that stronger interface were offered. The perfect-mirror theorem concerns equality at **all available** observations. The endpoint controls check two observations only.

## The word from the original eight

Use the local basis $x=p_0,y=p_1,s=x+p_3,t=x+p_5+p_7$, with low bit first. On E the last two grades are 9 and 161. On U they are 9 and 174. Direct evaluation on both gives the only nonzero basis pairings $B(x,y)=B(s,t)=1$ and their reverses. The charges are $1,1,0,0$. For local coordinate $i$, charge is the XOR of “at least one low bit” and “both high bits”. The ten charged coordinates are
$$K=\{1,2,3,5,6,7,9,10,11,12\}.$$

Coordinates are local labels for a calculation. Every fixed operand comes from a root or positive product. Local 1, 2 and 5 are held $p_0,p_1,p_3$. Build 3 from 1 and 2, 9 from $p_5,p_7$, 7 from 2 and 5, and 11 from 2 and 9. These four products suffice for the long word. Full discovery also builds 6 from 1 and 7, 10 from 1 and 11, and 12 from 5 and 9. The [native E chart](native/ChartE.obl) and [native U chart](native/ChartU.obl) make all 100 turns, then read each image and each starting value against all ten actors. The comparison signatures identify the images uniquely. Core refines the pivot read to ten states and the search runs its action decoders.

Read left to right. Each nonzero number turns the current right by that fixed local actor. Zero means turn the current right by the current left. It has no separate instruction status in the output language.

~~~text
Stable
6 0 11 0 10 0 7 1

One incoming pulse at any gap
3 7 0 3 9 11 0 1 3 0 11 0 3 5 7
0 3 7 0 3 11 0 3 0 11 3 0 7 3 2
0 7 3 0 11 3 1 0 11 9 3 0 7 3 2
~~~

### Theorem 6.2 · Exact cost for a reusable local map

The local contract requires the following right outputs without an internal pulse. The last two columns are actual aliases. The others are distinct roles even when values agree.

| $(L,R)$ | $(x,x)$ | $(y,x)$ | $(y,y)$ | $(a,x)$ | $(a,y)$ | alias $x$ | alias $y$ |
|---|---|---|---|---|---|---|---|
| start | 1 | 1 | 2 | 1 | 2 | 1 | 2 |
| finish | 1 | 3 | 2 | 3 | 2 | 1 | 2 |

The stronger contract also requires output in $G$ for a pulse inserted anywhere from input $x$ for either good left. Among straight-line single-target words with fixed actors in $K$ and current left, the respective minima are **8 and 45**. The table deliberately preserves distinct old inputs for each fixed good left, accepts coherent old and moved aliases, and supports continued use. It is stronger than the bare requirement to detect one split at one instant. There is no global 45-turn claim for arbitrary architectures.

**Why a path constraint suffices.** For fixed distinct-role left $L=y$ or $a$, a prefix maps $x,y$ to distinct images $u,w$. The remaining suffix is a permutation taking them to $a,y$ by the table. An inserted pulse from the old launch succeeds iff
$$ T_a u\in\{u,w\}. $$
These are the only preimages of good values under that suffix. This test depends solely on the prefix images. Impose it for both lefts at every vertex. There is no hidden pulse history state to search.

**Shortest-path certificate.** Track the seven simultaneous image coordinates in the table. There are at most $10^7$ vertices. Each fixed opcode acts by its turn in every column. Opcode zero acts by each fixed distinct-role left and is identity in both alias columns. Every edge is an involution. Ordinary shortest path between the two rows gives the first minimum. Shortest path in the induced subgraph satisfying the prefix test gives the second. Every word gives a walk and every walk gives a word by reading its labels, so the search is complete. The Python generator searches bidirectionally. The separate [Rust verifier](rust/race.rs) constructs the local action by the form, uses forward breadth-first search and exhausts 44,780 vertices at distances below eight and 125,550 at distances below 45, respectively. See [search log](logs/search.log). The graph construction is a finite proof by exhaustion for this alphabet. It would scale as $O(k^b b(k+1))$ elementary coordinate operations for $k$ grades and $b$ tracked columns with constant-time transition access. It gives no polynomial bound in a growing number of columns.

**Why leaving the hot plane is necessary.** In any available span containing the original hot plane and having alternating rank at most two, the orthogonal complement of the plane in that span is radical. Project along it. A zero projected actor does nothing. The three nonzero projections are a three-letter alphabet, and each turn acts as $j\mapsto-i-j$ over the field of three elements for actor label $i$, under any bijective numbering. It fixes $i$ and exchanges the other two. Starting at nonzero projected $R$, every allowed word on distinct roles is therefore affine in projected $L,R$. At $R=x$ the two distinct lefts $y,a$ would both have to give $a$. The output is then constant in $L$, contrary to the required $x,x\mapsto x$. Alternating rank four is necessary and the displayed construction attains it. This proof allows extra radical coordinates. It does not cover branching, extra writable registers or weakened rows.

### Why testing only the endpoint gives the wrong price

On the four-role path the stable word misses **5 of 18** delayed cases at the immediate gate, yet **0 of 18** after the final pulse. For instance take left $y$ and insert the pulse after instruction six. The intermediate output is $x$. The last cross is silent, but the late pulse moves the right to $y$, producing a misleading positive final comparison. Lean proves this counterexample. The longer word misses **0 of 92** at either observation in each installation. In addition both words are tested on the true alias and the early synchronized split. The unqualified source claim fails `covers` in the native fixture. The delayed claim succeeds for the long word. This is why testing effectiveness at the required operation is a separate obligation.
