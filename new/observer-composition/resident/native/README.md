# How much of a permuted return can reuse repair?

[Three-turn source](../../ground/peer/Action.md) · [Lean](Slice.lean) · [Live compiler](echo.py) · [Recorded executions](evidence.json) · [Finite panel audit](panel.py) · [Exact panel data](panel.json)

## A local criterion that tolerates changing routes

Use an actual basis $v_i$ with separated alternating comparison $B$. Send the same $y$ through the first actor $v_i$, a common middle actor $x$ and the return actor $w_i=v_{\pi(i)}$. The signals stay in their lanes until the differences from $y$ are summed. For **each call** the return actors are some permutation of the original basis. No multiple use or missing actor is permitted in this positive model. Let

$$
 a_i=B(v_i,x),\quad b_i=B(v_i,y),\quad h_i=B(v_i,v_{\pi(i)}),\quad c=B(x,y).
$$

These are proof coordinates. The executing program does not receive the factor names as observations. Put $Lz=\sum_i B(v_i,z)v_i$. Remove from the sum of the lane differences the public term

$$
 ((n\bmod 2)c+B(Lx,y))x+cLx.
$$

The corrected answer in the actual frame coordinates is

$$
 T(a,b)=\sum_i b_i\big(h_i\oplus a_i a_{\pi(i)}\big)e_{\pi(i)}. \tag{1}
$$

Indeed the three increments in one lane are $b_i v_i$, $(c+a_i b_i)x$ and $(b_{\pi(i)}+b_i h_i+(c+a_i b_i)a_{\pi(i)})w_i$. The first and the $b_{\pi(i)}$ terms cancel across lanes because the same multiset is used. The remaining expression gives (1). An independent frame in the final leg, a copied different launch, extra writers and discarded zeroes need their own model. A zero contribution and a silent failed attempt can be indistinguishable.

**Fixed for one selector only.** Allow $\pi=\pi_a$ to vary arbitrarily with the selector. For each $a$ write $M b=T(a,b)$, reissuing the actual corrected answer $Fb$ as $L^{-1}Fb$ when using it as the next launch. The exact criterion for $M b=a\land b$ for every $b$ is just

$$
 M^2=M,\qquad M a=a. \tag{2}
$$

There is no assumption of linearity in $a$, commutativity or a common permutation over selectors. Each column of $M$ is zero or a single unit, and the nonzero columns have distinct targets. Idempotence forces each target of a nonzero column to be fixed. Thus the source and target of that column agree. At a fixed point of the permutation, (1) has diagonal entry $a_i$. In particular a one on the diagonal is possible only for an active index. Calibration $Ma=a$ now forces all active indices to be retained. The converse is immediate. Moreover (2) holds **exactly** for permutations fixing the selected positions individually and moving only unselected positions to orthogonal unselected positions. Necessity follows from (1) because every moved column must vanish and every selected position must be fixed. These restrictions also suffice.

This gives a distinction between correct reuse and actor continuity even inside a severely restricted physical model. For example, a transposition between unselected orthogonal factors changes no numerical response for that selector on any launch. At the all-hit selector $a=\mathbf1$ the ambiguity disappears. Calibration alone there rules out any moved hitting pair but allows orthogonal permutations. Idempotence alone can delete selected indices via hitting transpositions.

**Even arbitrary input-dependent routing.** Allow $\pi=\pi_{a,b}$. For each fixed $a$ the singleton columns are still zero or a unit, and a diagonal one still implies $a_i=1$. If the exposed map in $b$ is linear and self-adjoint, the rows are as sparse as the columns. Thus (2) remains sufficient. The required assumption about incoming columns is weaker still. A column entering a fixed target must be the target's own column. This assumption, linearity in $b$ and (2) are jointly necessary and sufficient in this model. It is exactly what the argument above uses, and the true meet satisfies all three.

There is also a stronger reduction under the public cubic hypothesis. If $T$ is commutative, linear in its second leg, and calibrated just on the true singleton diagonals $T(e_i,e_i)=e_i$, **no extra reuse tests are needed** to identify the true product in this permutation model. Fix the second input $e_i$. Every output has weight at most one by (1), yet the linear image contains $e_i$. Any other nonzero unit in the image would put a weight-two vector there too. So the output is supported on $i$. By commutativity two distinct singleton inputs give zero. Extend by linearity. The proof needs a single exposed function on all requested inputs. Separated samples on incomparable histories do not establish its hypotheses. Reuse-rigidity on unconstrained mathematical tensors still needs its own tests. This stronger conclusion buys its sparsity from the assumed physical data path.

[Slice.lean](Slice.lean) proves the two general reductions on arbitrary finite coordinate sets, including extension from unit vectors, the column and self-adjoint arguments and the bit identity for the third turn. The aggregation and derivation of sparsity from the wiring are written arguments.

## Two sharp separations

1. **Drift by selector.** In the published nine-edge basis $U=(14,13,11,7,16,32)$ swap return positions 2 and 3 only on $x=16$ (zero-based). Both positions are active and hit each other, so both columns disappear. Every slice is a diagonal projection. Every reuse test passes, even on selectors that are pair sums. At $x=16$, $Ma=a$ fails. For $y=32$ the correct product is 12, the misrouted product is zero, and both answers repeat perfectly on their own reissued value. This behavior is inconsistent with a single symmetric calibrated tensor. Switching the return wiring at **two** positions is minimal since a nonidentity permutation moves at least two. The algebraic checker tests all $64^2$ calls for idempotence. The native counterexample below executes the critical calls.
2. **Drift by launch as well.** In the five-edge basis $E$, use identity except for selector $a=e_0$. There, when $b_2=0$ leave it unchanged. When $b_2=1$ and $b_0=0$ swap 0 and 2. When $b_2=b_0=1$ swap 0 and 1. Positions 0 and 2 hit, while 0 and 1 are orthogonal. Formula (1) gives $(b_0\oplus b_2)e_0$ on that slice. Thus all slices are linear and idempotent and satisfy $Ma=a$, yet the product is false. It merges a second column into a fixed target, violating self-adjointness and the incoming-column condition. Three movable positions suffice and two cannot do it. On two positions a nonzero incorrect column of an idempotent linear response must enter a fixed active target. Calibration forces the other position inactive. To move that column onto the fixed target the two positions must hit. Their sum as input must now give zero there and zero on the inactive coordinate. Identity routing produces the active unit while swapping produces both units, a contradiction. This example uses the mathematical ability to route conditionally on the hit word. [panel.py](panel.py) verifies the full truth table. No native selector for that conditional motion is assumed or costed.

## Sharp calibration panels if the true singleton axes are accessible

This price describes **additional** access. In the actual frame coordinates, take a symmetric trilinear candidate, already calibrated on repeated arguments and on the unit. Relative to the true product, its difference is an alternating tensor. Encode it by an unordered list of triples carrying one. The unit condition says each pair belongs to an even number of those triples. At a pair of distinct singleton inputs the output is the row of incident thirds. Its weight is even. A weight at most one as required by a genuine permutation echo forces the entire row zero.

Thus a panel of unordered singleton pairs certifies the true tensor iff the graph of **untested** pairs has linearly independent binary triangle boundaries. A surviving defect would be precisely a nonempty sum of such triangles with zero edge boundary. Conversely such a sum gives a nontrivial calibrated candidate passing the panel. This equivalence is a criterion in every rank. In particular leaving all possible edges from one vertex to a complete bipartite graph, and all its cross edges, is safe. Every triangle contains its own cross edge. The two within-part cliques are tested.

| Rank | Minimum pair rows | Number of minimum panels |
|---:|---:|---:|
| 4 | 1 | 6 |
| 5 | 2 | 15 |
| 6 | 4 | 240 |
| 7 | 6 | 490 |

[Exhaustion](panel.py) checks the boundary rank for every smaller panel and all panels of minimum size. At six, test 01, 02, 12, 34. The separate tensor enumeration uses the ten boundaries of tetrahedra containing index 5. They parametrize the full kernel since they freely set the ten triples avoiding 5 and edge parity then fixes every remaining triple. Counts are 1,024 calibrated forms, 52 passing basis reuse, 32 passing basis and pair-sum reuse, and one passing the four actual-axis sparsity rows. [All 20 false forms](panel.json) include the four explicit offending output vectors, some of which can be zero. The panel price counts vector rows under these hypotheses. It grants a way to form or identify true singleton inputs and recognize support size. It does not charge four scalar bits or solve the anonymous acquisition problem. The native benchmark below does not use those hidden axes as tests.

## What the native controls exercise

[Five-edge](EGenuine.obl) and [nine-edge](UGenuine.obl) use identical register instructions. The public binary matrix has rows 36,20,11,4,2,1 and here $L=B$ in ambient coordinates. Six public reference axes, six actual residents and six equal-valued duplicate actor positions are installed, with 153 independent off-diagonal header entries. The program can form public masks. The private lane body uses the wired resident only as the first and last actor of the local word. No caller receives a test of membership or a hidden frame index. As in [the published twins](../../ground/peer/Action.md), diagnostic inspection of an entire header or internal trace would grant strictly more access.

Each echo prepares a clean copy of the launch per lane, applies three F18 operations, sums away the initial launch and XORs the six differences. The correction uses $B(s,y)t$. Extract $B(s,y)s=T_s y+y$ by a turn and two sums including the initial copy. To change the one value from $s$ to $t$ use actor $s+t$ if they hit, or pass through a common hitting positive vector. For singular targets distribute the extracted value over the required axes and add the routed terms. To apply $L^{-1}$ to a live result $z$ compute the six terms $B(e_i,z)L^{-2}e_i$ on the public axes. Their sum gives $L^{-1}z$ since the six comparisons give $Lz$. Every nonzero actor used in the program has charge one under the original five-edge law. The two zero-selector controls also include explicit turns by the zero profile. Those are identity calls in a total F18 interface.

The six internal results are the corrected values at $(0,19),(0,38),(15,19),(15,38),(16,32),(16,L^{-1}Y_1)$, where $Y_1$ is the fifth result. No host reload chooses the last launch. The native predicate compares the first four against the public values $0,0,50,30$, and compares the last two to each other. Each of five differences is probed on every reference axis, routed to axis 32 and finally compared with axis 1. A single native Force judgment asks if all 30 comparison answers vanish. The two additional public answer bits compare each of the last two results with 1. A correct positive run would distinguish the two frames by this bit. The predicate has no requirement that the bit be a particular value. In particular it has no access to a supplied truth flag.

| Wire assignment | Five-edge results | Nine-edge results | Test |
|---|---|---|---|
| Genuine | 0,0,50,30,0,0 | 0,0,50,30,12,12 | Pass |
| Orth, swap 0 and 1 | 0,0,49,29,0,0 | 0,0,49,29,12,12 | Refuse |
| Edge, swap 2 and 3 | 0,12,50,18,0,0 | 12,0,62,30,0,0 | Refuse |
| [Drift](UDrift.obl), swap 2 and 3 only at selector 16 | 0,0,50,30,0,0 | 0,0,50,30,0,0 | Pass |
| Clone, replace each returning actor by its copy | As genuine | As genuine | Pass |
| [Shadow](UShadow.obl), copy the live recipient after the middle turn, follow the copy | As genuine | As genuine | Pass |
| Skip every final turn | 50,30,13,33,1,1 | 50,30,13,33,1,1 | Refuse |

Out of the 720 fixed permutations the all-launch zero test accepts 109 on the five-edge fixture and 21 on the nine-edge one. At selector 15 every factor is hit. The two launches 19,38 then accept only identity on each fixture. For the single product at $(16,32)$ and its repeat, the number of fixed permutations returning an incorrect first answer that repeats perfectly is 0 and 96 respectively. These counts are the first, second and third entries in the permutation records. The last entry counts all-launch sentinel successes.

## Cost, rollback and replay

| Trial including inverse | F18 turns | Sums excluding nil | Slots | Directed slot pairs | Changes E / U |
|---|---:|---:|---:|---:|---:|
| Genuine | 450 | 588 | 140 | 403 | 390 / 522 |
| Drift | 450 | 588 | 140 | 407 | 390 / 406 |
| Clone | 450 | 588 | 140 | 439 | 390 / 522 |
| Shadow | 450 | 660 | 176 | 511 | 450 / 594 |
| Skip | 378 | 588 | 140 | 403 | 646 / 670 |

The genuine word has 519 forward calls, 108 of them lane turns. The remaining 117 forward turns implement numerical corrections, inverse routing and tests. Across forward and reverse there are 24 turns by zero. Count one extra self-sum for nil. The 140 slots each permit six binary coordinates, including 18 input slots and nil. Six public diagnostic axes read each written destination and all final slots, 7,068 extra binary checks beyond the 32 public readings. A direct instruction takes 17 bits with two eight-bit indices and a gate bit. A sequential cursor through halt needs 11 bits. The five-byte serialization used for tape hashing gives 5,190 bytes. These are construction costs. No minimization of this compiler is claimed. Source provision, route attachment, issue, preservation of the private resident bank and any publication surviving undo remain physical obligations.

All destinations are restored by literal reverse execution, validated separately against the initial array. If only those final values are visible, their history agrees with no calls at all. The diagnostic transcript and immutable version names are outside that restored subsystem. The harness checks every native projection, the source digest, all 14 judgments and each opposite judgment, requiring failure after the flip. Executing the expression in the language proves the given numerical checks on the supplied arguments. In particular it does not attest the actual placement of any contact. Run `bash verify.sh` with `B` pointing at the native interpreter from the parent replay.
