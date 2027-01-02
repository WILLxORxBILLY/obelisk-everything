# 29.27 · Make the device responsible for stopping

Return to all ordered writes, with shared turns only. The same request port must now refuse exactly after $H$ successful answers. Refusal is observable and repeatable. Shared turns consume no quota. The controller is autonomous except for incoming commands. Allow discarded work. The minimum quantum dimension on the actual eight is
$$
  1\quad(H=0),\qquad 121\quad(H=1),\qquad
  1+120+255+256(H-2)\quad(H\ge2).
$$
The classical minimum is $1+256H$. Thus two releases cost **376 versus 513** with a real stop. In general replace $120,255,256$ by $a,N-1,N$ on plus and $a,N,N$ on minus.

To prove it, separate residual quotas by submitting identical requests to the first differing refusal. This distinguishes every pair of histories with different quotas with certainty. The spans are mutually orthogonal, or disjoint classically. Every positive quota admits every label, for instance along successive matching questions for that label. Apply the staged bounds within each span. Direct sums of the appropriate readers attain equality. With three remaining, the stored grade suffices to sample a fresh answer and conditionally prepare the two-release encoding. With zero, an absorbing refusal point suffices.

This stopping operation is open. A finite permutation under the same repeated request cannot carry any initial point into permanent refusal, by recurrence. A fixed unitary on a finite closed device also returns arbitrarily close to identity along a positive subsequence by compactness. A deterministic refusal flag then cannot change permanently. A removed output tape, clock or fresh field would change the premise. A counter certifies progress only when actually updated by the accepted action. Reserving 376 levels proves no update occurred.

<!-- page -->

## 29.28 · Future intervention determines the label

Now omit the internal deadline. From the same 14,400 writes, allow progressively different action menus before asking the comparison. Let $L(u,v)=(u,T_u v)$ and $R'(u,v)=(T_v u,v)$. Separately let $P(u,v)=(T_1u,v)$. These are actual involutions of the pair, with distinct address permissions. All menus also allow the eight shared turns.

| Additional access | Least deterministic predictive classes | Largest fiber split over known $x$ |
|---|---:|---:|
| None | 256 | 1 |
| Reciprocal $L,R'$ | 6,856 | 56 |
| One unilateral $P$ | 14,400 | 120 |

Here deterministic refers to the label supporting future laws. Different $x$ separate by a matching request. In the reciprocal menu $B(u,v)=q(x)$. At even differences the two actions are silent forever under shared turns. At odd differences $L$ exposes $v$ as the next difference. Knowing $x,v$ identifies the ordered pair. This gives $136+120\cdot56$ classes.

In the unilateral menu take two unequal left endpoints at equal difference. Some basis comparison separates them by nondegeneracy. A legal shared word $g$ with $g^{-1}1$ equal to this basis actor exists by the computed orbit of 1. Issue that word and $P$. The resulting differences differ by 1. The inverse notation merely computes a pullback. Hence no further merge is possible. Six and seven extra bits respectively suffice over a retained difference by indexing its fiber, and are required for a fixed-width deterministic supplement. None of this authenticates two different bearers with identical grades.

<!-- page -->

## 29.29 · A bounded stochastic test forces the entire quotient

Take any finite deterministic action system with $M$ future-different classes. Require for every pair a common legal prelude giving distinct current labels, followed by repeated matching tests. Assume a correct match is certain and every false match after every positive history is bounded by $c$. Thus the conjunction of $h$ matches has false probability at most $c^h$. There is no need to identify the class in a single run. By 29.7 the following ceilings are lower bounds on the initial quantum dimension even with arbitrary staged instruments.

| Classes | One | Two | Three | Four |
|---|---:|---:|---:|---:|
| 256 | 120 | 255 | 256 | 256 |
| 6,856 | 218 | 6,039 | 6,852 | 6,856 |
| 14,400 | 222 | 11,212 | 14,382 | 14,400 |

The last column is attained even classically. Each involution descends to the closed quotient as a permutation. Supply fresh open randomization for the read. For every nonsingular bank in 29.5 with this separation property and $M\le a^2$, four answers suffice since $(s-\sigma)^4>a^2$. Minimal horizons for both enlarged menus are left open. Even an intervention distinguishing just two representatives of one current label already rules out 255 at two uses on the eight. The unique line argument of 29.11 identifies those representatives before any first request.

This conclusion needs only one-sided conditional accuracy and lawful continuation. Removing same-point persistence invalidates it. A hidden device recording just $x$ can quietly substitute another occupied pair of that difference and couple every common turn and answer perfectly. It fails on the additional unilateral menu. Restoring the original grade pair remains weaker than restoring every external correlation or the actual source.

<!-- page -->

## 29.30 · Exact acquisition with a difference bus

The preceding price concerns storage. Now supply a distinct acquisition interface. Initially the exact difference $x$ is given. Each shared turn updates it predictably. At each unilateral tap $P$ the bus reports whether $x$ changed, equivalently $k=B(1,u)$. A new difference changes by $k\cdot1$, so a single current comparison to 2 suffices given the predicted bit. Computing that comparison on two live endpoints instead takes two contacts and one XOR. No answer is read halfway through a shared command. Only these nine commands are available. Unknowns include every pair $(u,u)$ at $x=0$.

**Sharp simultaneous upper bounds and separate lower bounds in worst case**

| Controller | Unilateral taps | Shared turns | Commands | Directed offers |
|---|---:|---:|---:|---:|
| Fixed | 8 | 12 | 20 | 32 |
| Adaptive | 7 | 12 | 19 | 31 |

One shared turn costs one command and two directed offers. The table excludes initial acquisition, comparisons for feedback and any rollback. The adaptive lower bound on taps is $2^6<120$. For a fixed schedule the full vector of tap answers is linear in initial $u$. Any kernel vector is a difference of two odd grades. Thus eight are necessary. The fixed script in [controller.json](data/controller.json) is injective on the 120, verified directly. The adaptive tree has 120 leaves, with path counts 2, 8 and 110 at costs $(10,7),(12,6),(12,7)$ in shared/tap order. Every script is replayed forwards and actually backwards on every right endpoint. Reversing the executed commands at most doubles the offers while preserving any externally recorded bits. No minimal return price is inferred.

<!-- page -->

## 29.31 · Finite proof of the control optimum

For a prefix keep the virtual left grade under shared turns alone. Actual left is virtual plus known offset $h$, initially zero. A shared turn permutes both. A tap changes $h$ to $h+k\cdot1$, and reveals the virtual comparison by XOR with $B(1,h)$. No second tap in one stretch adds information. The surviving set $S$ of virtual candidates suffices for optimal cost because all transformations are known bijections on each branch. Different path labels merely rename the required output. A shared move preserving $S$ can be omitted in this cost recurrence.

Start from all odd candidates. Winning is automatic at a singleton. For the free-tap lower bound always split when possible, requiring both children to win at unchanged budget. This is without loss because the offset is removable. Otherwise spend one unit on any shared move. Eleven units fail. For the joint prices a split costs one and is now optional. Alternatively spend $w=1$ or 2 on a move. At budget $b$ prune if
$$
               |S|>2^{\lfloor(b+w)/(w+1)\rfloor}.
$$
Consecutive informative tests require at least one intervening move. Budgets 18 and 30 fail respectively. The finite calls in [source.py](source.py) visit 353,706, 922,411 and 1,158,313 memo keys in the three failures. A separate constructive recurrence caps taps and moves simultaneously. The lower bound holds at $x=0$ and the upper tree simply ignores any initial reduction of candidates at $x\ne0$. For fixed scripts the separate lower bounds add since all paths cost the same.

This prices source acts. Compilation also needs the installed rule or the tree, the current node, $x$ or its equivalent and any replay address. Storing a 7-bit tap word with known termination or a leaf index does not install an actuator. The program table and source access are separate resources.

<!-- page -->

## 29.32 · Inference, intervention and return

Take equal prior mass on $(1,1)$ and $(2,2)$. Every shared action and every late answer leaves the odds unchanged. The unilateral turn $P$ changes the differences from $(0,0)$ to $(0,1)$ across those alternatives. A return at target zero now gives posterior $225/226$ on the first. Either nonreturn excludes it. Applying $P$ again restores both endpoint pairs, but the posterior given the actual transcript remains changed. A policy applying the second $P$ only on return leaves a nonzero difference with probability $112/225$. Conditioning on a trace and driving a source with that trace are different operations.

For the reciprocal turns, $LR'L$ and $R'LR'$ both swap the positive pair $(1,2)$. The intermediate paths are $(1,3),(2,3)$ and $(3,2),(3,1)$. One early comparison $B(2,x)$ separates them, the terminal pair cannot. One recorded bit is necessary and sufficient for these two possibilities if the command history is unavailable. A valid inverse word need not be the word actually traversed. The [native rows](native/Port.obl) test both collisions.

For a separate December 21 control, choose a uniform hidden charged actor. At fixed $x$, ask about $z,y$ by signed comparisons. Reusing the actor gives product mean $K(z+y)$, refreshing gives $K(x+z)K(x+y)$ despite identical marginals. [Exact tables](data/shared.csv) use denominator 14,400. At $y=z\ne x$ these means are 1 and $1/225$. Thus the one-release law alone cannot justify the conditional repeated response premise of 29.5. Neither the coherent split nor a successful finite replay supplies a source of actual independent draws, an origin for a particular history, or the physical identity of the returning party.
