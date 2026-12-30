# 24 · Preparing a fair cycle

[Reading copy](Report.pdf) · [Interactive atlas](atlas/Atlas.html) · [Eight plates](atlas/Plates.pdf) · [Verification](Replay.md)

## 1. The exact entry price

**258 shared Boolean products are necessary and sufficient** to take any raw active word to its prescribed point of [Report 23's 265-dimensional cycle](../cycle/README.md). The public bits are exactly the chronological window there. The same preparation works on all eight addresses. It needs no phase input.

With only a fixed sequence of F18 actors on one live profile, **no finite sequence works** from a common private start. These statements price different operations in the existing language. The first counts each distinct product once under [F11](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md). The second permits only linear updates of the live state. Computing an answer and moving a profile to that answer require separate proofs.

| What is available | Nine signs | General $k\ge3$ |
| --- | --- | --- |
| Shared products, prescribed window | 258 | [Appendix C](Orders.md) |
| Shared products, free assignment within sign | 255 | $M-1$ |
| Fixed actor slots, external holds allowed | 257 | $M+1$ |
| Same with private constant already placed | 255 | $M-1$ |
| Fewest affine questions, then fixed turns | 8 then 4 | $k-1$ then 4 |
| Resolve the full word, then fixed turns | 9 then 2 | $k$ then 2 |

Here $M=2^{k-1}$. Placement counts use the original one-pair implementation, from blank unless specified. Holds, question routing and expression reuse are access assumptions. The [reversible compiler](transfer.py) also gives a direct implementation by profile expressions using the existing listeners. Its cleanup operations are recorded separately. No minimum total expression length for that whole circuit is claimed.

## 2. What the raw word already determines

Use the [Obelisk algorithm](../../../algorithm-20261223/ALGORITHM.md). Specify the question, retain every continuation it must answer, test determination, then ask what the permitted operations can construct. In this case the question is to install the actual boundary state so that every later sign can be read after repetitions of the same 527-turn block. **One uniform loader must work on every raw word.** Picking a single prepared start would remove the problem.

Keep [all 4,382 words](../signed/atlas/partition1.csv). At each of eight fixed addresses the centre reads the parity of twelve leaves. That bit and eight further public leaves encode the window. Every nine-bit word occurs exactly once. The window identifies the phase, hence every future answer. The decoder has no ambiguity.

Yet there is a four-word test for failure of affine preparation. In order of the two varying inputs $00,10,01,11$ the raw codes and first required private bit are
$$
 (142,134,158,150)\quad\longmapsto\quad(0,0,0,1).
$$
The XOR on the left vanishes, including the fixed hub and address. The XOR on the right is one. Every fixed word of turns preserves the cancellation. [Appendix F](native/Native.md) realizes the obstruction in `.obl`. One shared product suffices on this section. The whole cube imposes a much stronger condition.

The original 286 flats stay inert. Their supplied count is 512 each and each active word counts once. In the original cone and cylinder coordinates
$$
 (d,1-d,U,r^2)=(6/7,1/7,4/147,16/21),\qquad
 4(4/\sqrt3)^2(r^2-d^2)=r^4 .
$$
The cone $r=d$, cylinder $r=1$ and folded radius $\sqrt U$ are unchanged. So is the [signed compression](../gluing/README.md) with defect $PT(I-P)TP=L^*L$. The binary orbit dimension counts shifts of a sign bit under the repeated block. It gives no new mass on a record, transition between addresses, or repair of the real signed operator.

## 3. Why three products buy no immediate output

Put two windows together when their phases differ by 256. The 256 pair indicators are all linear readings of the required state. Together with the nine raw bits they span the entire future bank. The starting affine bank already contains the constant, leaving 255 independent invariant directions to acquire.

A fresh product either raises the dimension of the invariant readings or adds an independent pattern of differences between opposite endpoints. In the latter case it consumes space outside the target. **The minimum excess is exactly three.**

* For sufficiency, three explicit products on the nine bits allow a fourth to recover even phase after linear correction. The remaining 254 products each split a cell of pairs. [The circuit](support/upper.json) gives every operand and all 255 output masks.
* For necessity, two auxiliary products would leave the third obliged to produce a cubic or quartic invariant after correction. In the cubic case all 32 remaining banks forbid another independent product. In the quartic case the 8,969 remaining candidate spaces each trap at least 192 pairs. The allowed reads on the trapped pairs would span at most twelve dimensions. Arbitrarily deep circuits cannot escape these exclusions.

[Appendices D](Cubics.md) and [E](support/Bounds.md) give the reductions and exhaustive integer checks. [Lean](lean/Lean.md) proves the general dimension bound and the necessary and sufficient closure criterion. The finite case exclusion is checked externally.

[Appendix A](Loading.md) then writes the state. It gives the sharp comparison and slot costs as well as a reversible expression using `other` and `turn`. The prescribed circuit can borrow three existing listener directions, transfer the results into their final coordinates and uncompute the temporary values. Every loaded word advances and reverses correctly under the original actor list.

## 4. How much of the cost belongs to the assignment?

Keep the very same sign trace and all signs and addresses of raw words. Allow the placement of each word among phases of its sign to change. The corresponding executor may change too. Then the minimum for $k\ge3$ is exactly
$$
 \boxed{2^{k-1}-1}.
$$
[Appendix B](Design.md) gives a single construction attaining the dimension bound for every order. At nine it attains the minimum depth three at the same time. The assignment changes at 511 of 512 phases per address. Private support in these two implementations rises from 384 to 488. Thus saving three products has a concrete consequence for later readings of the same input. It does not improve the cost of the original assignment.

For Report 23's prescribed family [Appendix C](Orders.md) gives the exact counts at orders one through nine
$$
 0,\quad 0,\quad 3,\quad 7,\quad 15,\quad 33,\quad 65,\quad 130,\quad 258 .
$$
For every $k\ge8$ the count is $M+1$ or $M+2$. The test for which one holds needs only the first two product planes, then repeated linear systems on cells of pairs. Its running time is polynomial in the number of raw words. A saving at any order would persist forever. Whether this happens beyond nine remains open. The general test has not been run there.

The distinction survives all these changes. The word determines its future. The allowed comparison operations decide how much work it takes to place that future in a reusable state. Neither an invocation nor its repetition follows from the comparison table.
