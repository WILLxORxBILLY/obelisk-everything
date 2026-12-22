# One bit selects a rule. Three changes recover the state.

[Interactive 64-rule experiment](Index.html) · [Native selection](Choice.obl) · [Guard calculation](Pool.obl) · [End-to-end circuit](Linked.obl) · [Lean](Probe.lean) · [Core](Core.json) · [Replay](run.sh)

**Main result.** In the 63-port Γ experiment, take one query produced by a positive pair of original ports and use its contacts to the nine writer templates as the allocation rule. Require only that the parity of the added contacts to A after two preparatory expansions be recoverable from the later A,B permission trace. Exactly six positive pairs work. All six give the same observable action, **021**. Two come from the actual common neighbours tied with the sole sender to T. No minimum-disturbance objective enters. This action preserves the entire predictive distinction structure at arbitrary ages. A decoder needs only the positions of three changes of permission.

The previous **230** theorem survives. A different construction gives it without a cost function as well. Among permutations of the observed supply counts 3,2,0 it alone passes the same parity test. The two rules are a transposition and a three-cycle in one affine four-state representation. They generate all 24 reversible permutations on that record. Consequently the decisive question concerns which constructions the execution law admits.

## 1. What enters the experiment

Use [Γ₀ and the two setpoints](../../obelisk-v7/core/Obelisk/Primitives.lean), the [author's formulation](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md), [force](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md), [state](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md), [recovery](../../obelisk-v7/core/Obelisk/Recovery.lean), and [the compiler's 32 words](../gamma-growth-01a2913b/Words.md). This is the existing graph realization at the interface. No spatial metric or global clock is an input.

The two earlier proofs supply the [63-port construction and joint F19 test](../gamma-growth-01a2913b/Report.md) and the [variable allocation reduction](../gamma-frontier-01a2913b/Report.md). At each expansion, C,D perform a restoring six-turn reciprocal crossing. The enabled sender acts on T. Three R copies of the enabled group and three V copies are committed together. The allocation digit c in 0…3 counts the V0 copies touching A. The rest copy V4. Let t count committed expansions, b count added contacts to A. Write f for the outside degree of z less six. The repeatability test on A,B reduces to

    q(t,b) = [f(t) ≥ b],    f(0) = −1,    Δf = (3,2,0).

The guard reads sender degree minus active sensor degree. A sender has exactly one lower common neighbour iff its own difference is positive and its predecessor's is zero on reachable states. A send consumes one of its own difference and adds two to the successor. This gives runs of lengths 1,2,4,8,… in cyclic actor order. No index is read to choose a sender. Use the analytic count only to prove and independently check the dynamics.

**New construction under test.** For a positive original pair s,k, make p=produce(s,k). Its F8 comparison against each of Rᵢ₀,Rᵢ₁,Rᵢ₂ determines which of the three V writes uses V0. Thus the digit is the number of positive responses. Original ports alone are a control. The first two R templates of each group have equal columns, so a digit has high bit compare(Rᵢ₀,p) and low bit compare(Rᵢ₂,p). The rule is a query evaluated on the writers. The query does not have to be inserted as a new graph vertex. Inserting a new vertex would require recalculating the guard.

The admitted test menu, six writes, preparation family, use of a fixed query restriction, target bit and binding of comparison to writing are hypotheses. F16 computes what follows on a fibre. It does not require that any target be asked.

## 2. The parity theorem

The sixteen two-step preparations have b=0,…,6. The bit is the XOR of the contact answers of the six added V occurrences against A. It is also the XOR of the two allocation low bits. It is an F7 query. No probability law or entropy is required.

Write C(n) for cumulative allocations under a fixed actor rule from birth. At age two, delay h, each permission is the ordered threshold

    qₕ(b) = [b ≤ f(2+h)−C(2+h)+C(2)].

Every response fibre is an interval of integers. If an interval contains two different values, it contains neighbours, hence both parities. Therefore, for any family of threshold tests on a finite integer interval,

    recover parity  ⇔  recover the count  ⇔  expose every adjacent cut.

The first implication is checked for arbitrary N and arbitrary downward-closed tests in [Lean](Probe.lean). The converse uses the count modulo two. Under these tests alternating parity and its complement are the only Boolean targets whose recovery necessarily separates every adjacent pair for every subfamily of all cuts. Any other target has an equal adjacent pair, so deleting just that cut leaves the target recoverable.

For 021 the first delays exposing cuts b=0,1,2,3,4,5 are respectively **5,4,3,2,0,48**. At delay 47 the last cut is still absent. A single threshold cuts at most one neighbouring pair, so six raw permission observations are necessary and sufficient for parity. Their XOR already computes it with zero further F11 products. The rule does not use the observation at 48 as a clock. That number is the observer's worst delay in this small test. [Core replay](Core.json) verifies six probes for either target. If arbitrary encoded bits are allowed, parity itself costs one retained bit and the seven counts take three.

## 3. Why the winner is forced without minimizing cost

[Choice.obl](Choice.obl) forms all 342 unordered positive products and retains the 63 original-port controls. It computes all nine comparisons, verifies the twin identities, derives the enabled actors and tests the six cumulative cuts in signed eight-bit arithmetic. Through delay 48 the threshold stays between −140 and 148 by a loose bound, so no wrap by 256 can counterfeit an equality to 0…5. Only modular equality is used. No preclassified winner or disturbance column enters the test. The first execution discovers the forced bits. A second execution verifies the six F16 judgments against every survivor.

| Allocation | Positive pairs | Exact obstruction for all delays |
|---|---:|---|
| 000 | 25 | Starts at threshold 4 and cannot decrease |
| 021 | 6 | All six cuts by delay 48 |
| 032 | 69 | Misses 0 |
| 102 | 6 | Threshold remains even, misses 5 |
| 203 | 69 | Misses 5 |
| 210 | 6 | Threshold never decreases, misses 0 |
| 222 | 21 | f(n)≤2n, hence threshold ≤4 |
| 320 | 70 | Threshold remains 4 |
| 333 | 70 | Threshold cannot increase, misses 5 |

To verify the exceptional misses, put s=8ᵏ and examine K=f−C at the start of three consecutive runs s,2s,4s. For 032 the values are −s,2s,0,−8s. To expose cut 0 one must hit −3 because C(2)=3. The rise is by threes from −s, the middle segment is nonnegative, and the fall is by twos from zero. Since 3 never divides s, all miss. For 203 the values are −s,0,4s,−8s. Cut 5 requires K=3. The first segment is nonpositive, the next visits only evens, and the last decreases by threes from 4s. This proves permanent failure. The original 63 ports produce only 000,222,333,320,203,032. At the first preparation age alone there are rivals, for example 032 passes the four possible counts there. The two-expansion test matters.

**What happens inside the actual guard.** [Pool.obl](Pool.obl) checks both orders of all 342 edges. It computes the degrees of both candidates by native comparisons against the ports. The fixed T neighbour list and comparison degree thresholds come from the same graph. T has its leaf. The only enabled sender to T is S0, of degree 13. Its common neighbours are:

| Peer | Degree | Query | Parity survives |
|---|---:|---:|---|
| K000 | 12 | 102 | No |
| K010 | 13 | 021 | Yes |
| K020 | 13 | 021 | Yes |

Thus within this common-neighbour fibre, the predicate “degree tied with the admitted sender” agrees exactly with “parity recoverable.” The single lower neighbour enabling the send and the peers providing the successful query have different functions. Either tied peer gives the same writer action. Their whole comparison rows differ at pad2 and pad9 only. If an additional contract requires their identity, either one of those readings is a minimum one-bit repair. [Plane.obl](Plane.obl) refutes recovery of that information from the nine writer columns. The other four global successes are S0 with K011 or K021, and S2 with K200 or K201.

No tied peer is an admitted direct send partner for S0 at the seed in either direction. Positive algebraic production and legal execution are separate here. The operational transaction is still S0 → T. This distinction is exactly where a general claim of inevitable enactment would fail.

## 4. One fixed query versus recomputing the latest query

The writer readings can be recovered without a history tape. The group in which z sees three R contacts identifies the original actor family. Take its sender and the T-facing sensors of that sender whose writer pattern differs from z. At each transaction boundary one twin of each predecessor pair faces T. Both give the same 021 writer restriction. The R contacts of those sensors, z, and the sender to the original R templates are unchanged by turns on T and the restored crossings. This reconstruction uses the retained structure and the declared roles.

If instead one uses the latest enabled sender and its current tied sensors, each such sensor measures the predecessor. It sees exactly two R of the active group, the same two as the sender. Their XOR gives zero in that group. Consequently the instantaneous rule enacts 000 indefinitely. This is an exact negative control. C,D stay reciprocal but the parity test fails. The difference is whether the same relation is transported or the operand roles are changed.

[Graph comparison](Graph.json) checks four policies for 128 expansions each. All finish at 831 ports, rank 50, 159,191 edges, 17,792 T flips and 158,977 new edges. The restoring crossing costs another 2,048 flips. A,B are granted 112 times for 021, 127 for refreshed selection, 69 for 230 and 105 for 102. These counts report immediate availability, not predictive sufficiency.

## 5. Three changes again, with a different inverse

For an arbitrary starting preparation (t,b), put L=b−C(t) for rule 021. This offset is conserved during operation. At future age n the report is [K(n)≥L], with increments +3,0,−1. Let s=8ᵏ and r=(s−1)/7. From the beginning of a block, the endpoint values are

    n       7r       14r+1       28r+3      56r+7
    K     −1−r       20r+2       20r+2     −8r−2.

The first observation of a new value has absolute position

    R = ceil((22r+1+L)/3)   if −1−r < L ≤ 20r+2
    F = 48r+6−L             if −8r−2 < L ≤ 20r+2.

A rise implies the same block's fall, and a fall implies the next rise because r becomes 8r+1. Both occur in all sufficiently large blocks. Discard the starting permission and record the first three positions j<u<w relative to the observation origin.

- Rise first gives 7s ≤ w−j ≤ 8s. Recover t=floor((10s−1−3j−u)/4). The fall is at u+t.
- Fall first gives w−j=48s. Recover t=floor((32s−1−j−3u)/4). The fall is at j+t.

The intervals [7s,8s], singleton 48s, and next interval [56s,64s] are disjoint. The scale and orientation are therefore unique. In the first case 3R+F is 10s−3 plus a rounding residual 0,1 or 2. In the second F+3R_next is 32s−3 plus the same range of residuals. Division by four eliminates the residual. Subtract the fall position from 48r+6 to obtain L, then b=L+C(t).

At (0,0) the positions are (1,6,8). At (3,6) they are (1,6,49). Two positions fail. Three always suffice. Equal (t,b) suffice under any common allocation continuation by the recurrence. The one law separates different (t,b) by this inverse, so the F22 predictive quotient is identical under full control, under 021 and under observation of disagreements only.

Through age H there are (H+1)(3H+2)/2 states. Enumerating all 24,897 through H=128 verifies the inverse and gives worst third delay 28,032. The autonomous seed itself visits only one b per age. The positions consume counter space and observation time. A local count of completed transactions is necessary for this observer. A sequence of unpositioned changes is insufficient.

## 6. Why 230 and 021 belong to one algebra

The earlier result chose 230 by minimizing aggregate disturbance. Remove that cost. Instead require the existing supply counts 3,2,0 to be used once each. Only six permutations remain. [Policies.obl](Policies.obl) builds this fibre directly from all 64 six-bit assignments. Only 230 preserves parity there. It cuts the six adjacent pairs at delays 24,23,22,1,0,7. The previous obstructions eliminate 320,032,203. Rule 302 has only even increments, while 023 starts at 4 and moves by multiples of three. Hence the other five fail forever. Sixteen of the unrestricted 64 rules already pass this parity test by delay 48. Passing the test outside the two named menus is not a proof of full recovery.

Encode counts as 2H+L. The uniquely extended permutations on all four labels are

    f(H,L) = (H,L XOR H)                 230 on 3,2,0
    g(H,L) = (H XOR L,1 XOR H)           021 on 3,2,0.

On a positive plane with axes a=S0 and b=K010, f is turn(b,x). For g translate by a using other, turn by a then by b, and translate back by a. [Plane.obl](Plane.obl) checks both pointwise, including the fourth input. f exchanges 2 and 3. g cycles 0,1,3. Conjugating the transposition by powers of g gives the three exchanges from 2 to the other labels. These generate S₄. [Group.obl](Group.obl) obtains all 24 images by native terms and proves the cases distinct. [Words in f and g](Group.json) give the shortest compositions by breadth-first enumeration. These are reversible maps of the digit record, not symmetries of every edge of the graph.

There is a type distinction with a measurable price. On the six columns H₀,L₀,H₁,L₁,H₂,L₂ the original comparison rows satisfy

    H₀ XOR H₁ XOR L₁ XOR L₂ = 0
    H₀ XOR L₀ XOR L₁ XOR H₂ = 0.

[Span.obl](Span.obl) checks all 63 rows. F7 sums preserve both equations. The four rows 222,333,320,203 are independent, so exactly sixteen masks are available. The 230 mask violates the first equation. It cannot be a single linear comparison profile on these writers. On these same pointwise columns a single paid product suffices:

    230 = 320 XOR ((333 XOR 203) AND (222 XOR 333)).

The AND acts pointwise on the writer contacts. Exhaustion gives all 64 outputs with at most one such product plus linear combinations. Acting on already grouped digit coordinates instead, both maps are affine and require no extra product with constant one available. They are different interfaces under F12. [Explicit span check](symmetry.py)

## 7. From disagreement to the half law

For a bounded preparation family take a common window long enough for all third events. The consecutive XOR map ∂ identifies exactly a word and its complement. Since three positions recover the preparation, the realized set never contains both. On the Hilbert space of all words with equal counting weights, let P project onto realized words and Q onto functions of ∂. With η complement, Q=(I+η)/2 and PηP=0, hence PQP=P/2. The native judgment that the differential covers the starting bit tests precisely the absence of complementary realized words. On the short window through delay 7 the two preparations above have complementary words, so this compression fails there.

The prior [signed defect calculation](../gamma-frontier-01a2913b/Report.md) now applies to 021 as well. Its Gram matrix is I+η, hence the signed transform restricted to the realized span is isometric. Its uniform intermediate stochastic reading cannot determine the distinct normalized coherent returns. This uses the ambient counting measure, sign construction, and for the return the cyclic closing edge. The graph calculation does not assert those are physical necessities. The [angular gravity calculation](../gamma-growth-01a2913b/physics/Report.md) uses a different kernel and its own calibration. The transferable criterion is recovery on the attained domain. No metric, curvature tensor, speed or quantum statistics follows from relabeling a four-element set.

## 8. What was executed

[Run all checks](run.sh) · [Receipts](verify.log) · [Graph and Core log](check.log) · [Lean axiom log](lean.log)

Seven native programs give 86 successful judgments. Choice and Pool determine the selection with native comparisons and Boolean arithmetic. Python takes the successful peer identities from Pool and generates Linked with both actual produce terms. It does not insert a winning digit table. Linked starts with seed degrees, executes preparation choices, computes future permissions, detects three changes by other, captures their positions and runs a finite arithmetic inverse. The expected age and load columns are used only as test targets. The execution uses 11-bit arithmetic and covers the sixteen ordered two-step preparations, the empty and four single-step preparations and one three-step collision control, each with both peers. Its 44 traces through delay 438 agree at all 19,316 observations. Only scales 1 and 8 and ages through 3 are needed by the bounded inverse. The general inverse is proved separately. 52,395 named change nodes belong to the emitted Linked circuit, not a claimed optimum.

The compiler runs a bounded circuit. It does not dynamically allocate a growing matrix or route the output of force directly into a new program. Graph allocation and the join between programs are implemented by the supplied Python harness. The guard computation uses the pinned graph's neighbour list, degrees for its common-neighbour comparisons and the verified leaf. The graph replay independently checks the reductions. The Lean file checks the interval parity theorem, crossing arithmetic, chaining, scale separation, inverse uniqueness, collision and conditional record price through the existing exactRepair theorem. The reduction from the graph, permanent obstructions and signed representation are written proofs with finite checks. The visualization uses exact thresholds and was exercised in a simulated DOM. It was not visually inspected in a browser.

**Remaining premise.** The parity query exists by F7. Requiring future access to it is a contract. Continued C,D composition alone admits the refreshed rule with no ability to recover it. Even when parity is required, one positive-product query and a permutation of the existing counts are different menus with different forced answers. This establishes exactly which observable consequence is forced within each and where the substrate still has to specify an execution law.
