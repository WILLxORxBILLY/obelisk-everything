# How the service obligation changes the price of identification

[Standalone Lean proof](Trap-3c7a503b.lean) · [Checked dependencies](trap-3c7a503b.log) · [Full experiment](../REPORT-39.md) · [All 4,096 prices](../ground/motion.tsv)

This proof uses the single movement law `777b`, independently of the census. Here **impossible** means that no guaranteed identification exists even with arbitrary adaptive depth. We require actual replies and grant the full scalar intervention menu. If there may be no activation, even one guaranteed read is a separate problem.

Write masks in four bits, low index first, so that decimal 9 hits indices 0 and 3 in the cube. Multiply a mask by 16 for its actual common-pin value. In the rival replace each mask $a$ by $Ha$, complementing it if its weight is odd. A call $(x,y)$ exposes one bit of $x\land y$ in the cube or $Hx\land Hy$ in the rival. The launch $x$ alone determines effectiveness. The unknown index at each step is the contact used by both parts of that call. From 0, 1 or 2 the next contact can be any of 012. From 3 it can be any of 013.

## Identification alone takes two

One call separating all indices would have to give a constant one in one world and a constant zero in the other. Both masks in the first would have to be full. $H$ fixes the full mask, a contradiction.

Ask $(9,10)$. Both masks are even and their intersection is the singleton 3. On one, the next contact lies in 013. Ask $(4,4)$ to get the rival bit. On zero the next contact lies in 012. Ask $(7,7)$ and complement the reply. This decision is `exactTwo`.

## Every call effective makes identification impossible

Such calls expose the reader mask alone on every surviving state. Keep the cube at 3. The rival can stay within 012 forever. For any reader $y$,
$$
 y_3=(Hy)_0\oplus(Hy)_1\oplus(Hy)_2.
$$
At least one of the three bits must agree with $y_3$. The rival can realize that reply at each step, since every one of the three can follow any other. More formally, choose a common reply, build the indistinguishable suffix by induction, and prepend a legal move to its starting index. Lean's `never` does this for arbitrary binary decision trees. A purported always-terminating strategy of unbounded depth on this finite branching population would have an infinite branch. An endless stream can also be matched successively, since the next reader is determined by the common past.

## Serving the initial contact takes three

A first miss lets the adversary move to another index and stay there forever. Thus the first call must hit everywhere. Its answer is linear. Choose the common first reply in the preceding proof, with cube at 3 and rival in 012. After this reply the second call must separate *all* of cube 013 from *all* of rival 012.

Even an unrestricted second product cannot do so. If it is one everywhere on cube 013, each mask is 11 or 15. Their transformed masks are 4 or 15, so rival 2 also answers one. If it is one everywhere on rival 012, each transformed mask is 7 or 15. Hence the original masks are 8 or 15 and cube 3 answers one. This proves `lastOverlap` and `twoFailWithFirst`. The argument even allows the reader to choose the second call separately after each answer.

For attainment ask $(15,1)$, serving every initial possibility. Let the answer be $a$. On zero ask $(9,10)$, on one ask $(1,2)$, obtaining $b$. Finally ask $(7,7)$ for $c$. Return $a$ if $b=1$, otherwise $1-c$. Here is a direct check.

* When $a=0$, the second answer detects index 3. If it occurs, the rival is impossible since its first index would have been 0. Otherwise the last index lies in 012.
* When $a=1$, the cube started at 0 and cannot visit 3. The second answer is always zero on the cube, and on the rival detects membership in 23. If it is zero the last index lies in 012 in either case.

Thus when $b=0$ the last call distinguishes in either case. Lean's `exactThree` verifies the response and first service for every legal triple. The implemented circuit takes all three readings even where the second already suffices. Its third call need not be effective. No test here certifies which physical token was accessed if an indistinguishable substitute is also allowed.
