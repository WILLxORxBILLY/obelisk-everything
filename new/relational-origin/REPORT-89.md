# 89 · Two moving residents force a unit translation

[Previous question](HANDOFF-88.md) · [Formal lemmas](interlock/Pair.lean) · [Original-root calculation](interlock/core.py) · [Independent link calculation](interlock/odd.py) · [Shortest preparation](interlock/prep.cpp)

**A single live comparison suffices to coordinate two separately changing expressions. Under the contract below, it forces their relative motion.** On the E and U roots exactly one seven-actor geometry survives. The two residents traverse it in opposite strides of three. Every seven actual hits advance **both by one neighboring place**. One resident reverses sign on each local lap. Its partner makes that error cancel on the joint orbit. The only free binary choice in the resulting policy is which physical side takes which role.

This is a conditional rigidity theorem. We derive the order of productive writes. There is no derivation that a write takes place.

## 1 · The test before choosing a route

Work over the binary comparison space with symmetric alternating B, quadratic charge Q polarizing to B, and the signed right product of [84](REPORT-84.md). A charged actor squares to −1. When comparison is one, the ordinary forward F18 command on x has grade x+a and word xa. Assume a fixed set A of distinct charged actors spanning nondegenerate S and two charged residents x and y independent modulo S. In this experiment their replacements use A only. If A is a circuit, preserving each dependency size as in [87](REPORT-87.md) rules out writing any actor. It does **not** forbid using one mobile as an actor on the other. The separate fixed work menu is a hypothesis.

We impose the following reuse test.

1. Allow a finite nonempty product X × Y of independently admissible resident grades, each side in one coset of S. A local decision sees its own actor comparisons and the current shared bit M(x,y)=B(x,y). No other mutable state, sign oracle or remembered entry phase. Each side may have its own fixed decision function.
2. At each pair exactly one side grants a single effective forward hit on itself. The resulting map is a permutation of X × Y. Every orbit uses every actor on each side. These are safety, reversible reuse and a coverage specification for the resulting map. No lap, ratio, order, length, single orbit or fairness of activation is prescribed.
3. Require **joint signed return** when a pair of grades first repeats. This last test is applied after the unsigned classification. It permits multiple signed meanings of one local grade at different joint cuts. A stronger local requirement would change the answer.

The test does real work. Reversibility of each separate F18 command does not imply reversibility of a state-dependent selection. A single correlated orbit does not entitle us to recombine its local states. A role assignment is not an absolute name.

## 2 · Rigidity before geometry

**Theorem.** Under 1–2, the granted side is M or its complement globally. Each side follows a permutation of its own states when granted. Each local cycle has exactly |A| steps, one per actor. On any rectangle of two local cycles of length m the contact has the form

$$M(x_i,y_j)=w_{i+j\bmod m},\qquad
 B(a_i,b_j)=w_{i+j}+w_{i+j+2}.$$

Here a and b are the respective enacted actor orders. In particular the actor graph is regular, its rows and columns can be independently ordered to give a cyclic matrix, and the XOR of all actors is zero. A bank without a dependency cannot pass. An irregular seven-circuit such as the [E6 overlap](REPORT-88.md) fails even with arbitrary local logic and arbitrarily long proposed tours.

**Proof.** The differences of either set span S since realized differences include every actor. Neither a row nor a column of M can be constant. Such a resident would be perpendicular to S and unable to take its own required turns. The actor comparisons separate local grades by nondegeneracy.

Write Fₓ for X's grant and Gᵧ for the complement of Y's grant. They agree at M. Every row must have an X grant and every column a Y grant, since an entirely inactive row or column traps a run with that resident fixed. If one row always grants X, every column function must be sensitive to its bit. Some row function is sensitive too. Its agreement with all columns fixes their common polarity since two sensitive Boolean functions agreeing at even one point coincide. Now the always-granting row of M would be constant. Exchanging sides finishes the argument. All functions are sensitive and agree in polarity. These are applications of F15–16 on actual fibres. [Lean](interlock/Pair.lean) proves the sensitive-row and polarity steps.

On a grant the bit is now fixed, so the local actor and successor depend only on the local grade. Write f and g for these successors. They are surjective since each row and column occurs on a periodic trajectory with actual moves on both sides. Restrict to any two local cycles, lengths p and q. The only candidate incoming edges at (i+1,j+1) are the X move from (i,j+1) and the Y move from (i+1,j). Exactly one arrives iff

$$ M_{i,j+1}=M_{i+1,j}.$$

This diagonal argument is the classical directed product-of-cycles argument (Trotter and Erdős, *When the Cartesian product of directed cycles is Hamiltonian*, JGT 2, 1978). The new restriction here comes from making the matrix the actual live pairing of the operands used in those moves.

If a displacement repeats at i and k, then

$$ M_{i,j}+M_{i,j+1}=B(a_i,y_j)=B(a_k,y_j)=M_{k,j}+M_{k,j+1}.$$

The two rows differ by a constant. Hence xᵢ+xₖ belongs to S and annihilates the differences in this Y cycle. Those span S by coverage on the restricted product. Thus xᵢ=xₖ and i=k. The same proof applies to Y. This proves p=q=m=|A| and the contact formula. The mixed difference over a unit square cancels the two linear terms and leaves the actor comparison. This uses exactly the [Observer 49 update](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5c6077d232184316b2e803095edc933c444563c3/new/observer-composition/REPORT-49.md) on each edge. Summing local displacements gives zero.

**Converse test.** For proposed effective cycles covering the local sets with each actor once, the diagonal equality suffices for unique reversible service with the grant chosen by M, provided both bit values occur in each block. Each move advances i+j by one. If X has a grants per m steps, the return translation is (a,m−a) in local indices. There are gcd(a,m) orbits of length m²/gcd(a,m). Over an orbit the two local word products must have powers a/gcd(a,m) and (m−a)/gcd(a,m) equal to the identity respectively. This is necessary and sufficient for 3 by cancellation. The mixed difference alone would miss the boundary terms, so check the actual M. The diagonal equality is also a local four-cut falsifier.

## 3 · The odd circuit forces a neighboring translation

Suppose the actor graph is a chordless odd ring Cₘ, m≥3, and the two external components are independent in a nondegenerate two-plane perpendicular to S. Label the ring for the proof only. Identify S with even subsets of m links, with dot pairing, Q equal to half the weight modulo two, and actor aᵤ the two endpoints {u,u+1}. Indeed the Gram matrix has kernel exactly the constants by the two-step recurrence. The actor sum is zero, charges agree on generators, and this realizes the full induced quadratic space.

**Classification.** In every admissible block, for some unit t modulo m, X calls successive actors with stride t and Y with stride −t. Define k to be the even one of the two integers in 1,…,m−1 representing ±1/t modulo m. The projections of the residents onto S are translates of the same interval of length k in **stride order**. Conversely these cycles work whenever the exterior components give charge one. For X granted on M=1 the service counts per block are

$$\#X=m-k,\qquad \#Y=k,\qquad
 \Delta_{\rm ring}X=\Delta_{\rm ring}Y=-kt=\pm1\pmod m.$$

There is one joint orbit of length m². No coprimality test beyond the actor stride remains. If the grant polarity is exchanged, the translation is +kt.

**Proof.** Two actor rows share a neighbor precisely at ring distance two (including the triangle case). A cyclic shift of the X order preserves row intersections by the mixed difference identity. On this distance-two cycle an m-cycle automorphism is a rotation, since a reflection has order two. This gives a unit stride t. The column shift is then forced to be −t by distinct neighborhoods. Fixing one opposite cycle fixes the same stride for all local cycles on this side.

For each actor the hit requirement determines its initial comparison as one plus the parity of its earlier neighbors. All actors occur, so the starting projection p is unique. Starting a step later translates the order by t. Thus p plus its shift by t equals {0,1} when actor zero starts. On the cyclic sequence in stride order the indicator changes exactly at 0 and 1. The two complementary solutions are intervals. Exactly one is even and its length is k. This also proves sufficiency, since exactly one of those two endpoints lies in p, and proves that reversing the order gives the same set of translates. Distinct translates give distinct phases. There is only one such cycle per side in a fixed coset.

Index both projections in the same direction by r and s. Thus X advances r, Y decreases s and d=r−s advances on **either** actual move. Two different nonzero exterior components in the plane pair to one. For δ the shorter distance from d to zero,

$$ M=1+(\min(\delta,k,m-k)\bmod 2).$$

Indeed the number leaving an interval on translation is that minimum and k is even. For k<m/2, exactly k offsets have odd distance below k. For k>m/2, the saturation value m−k is odd. The even distances strictly below it, counting both directions and zero once, give m−k ones. This second case matters. Dropping the saturated tail gives a false orbit count. In either case exactly k zeros occur. After m hits the common displacement in stride units is −k. In the actor ring it is −kt, a unit step. This proves the claim, including transitivity without assuming it.

**The sign selects the grant.** The opposite actor products are reversed up to cyclic shift. Their grades sum to zero so each is scalar. Reversing multiplies by −1, either by counting m anticommuting edges or by replacing each of m inverses by the negative of the forward actor. Exactly one direction is clean. The odd number m−k of complete local laps must go to the clean direction and the even number k to the other. Thus the clean side takes M=1. This forces the polarity given a directed role, yet preserves two role assignments. The joint signed requirement is impossible if each resident must also return clean after one local lap.

## 4 · Actual E and U force stride three

Require eight independent charged roots reached by effective turns, six as the independent part of an actor circuit, two mobile, and one dependent seventh actor. The roots have plus type, with 120 charged meanings. Positive closure is invariant under each turn since the same hit recovers the old grade. Both original closures have size 120. No choice of basis, order or initial directions is supplied to the rejection tests below.

Regularity forces C₇ or K₇. Degrees are even by the dependency and the number of edges is odd by Q of its sum. Thus degree two or six. In degree two disconnected cycles contradict rank six. Both quadratic spans have 28 charged vectors (even links of weight two or six for C₇, coefficient weights 1,2,5,6 on six independent generators for K₇). Their orthogonal complement is a plus plane by counting charged sums. Thus both projections cannot have charge zero, since that would require two independent charged exterior vectors in a plane with only one.

* K₇ forces alternating initial replies 1010101 in any actor order. The projection is the sum of the three even-numbered actors in one-based order. Its Q is zero. Both projections fail the plane test.
* C₇ has k=6,4,2 for absolute strides 1,2,3. At stride two, Q=k/2 modulo two is zero. At stride one the six path roots and two residents have the comparisons of eight tree edges on nine vertices. Each mobile attaches a fresh leaf at the unique missing link position of its six-subset. The two mobile edges meet exactly when those positions agree, just as the exterior term requires. Positive production stays inside pairs of ends, at most 36. This contradicts 120. It is the [Lincoln 58 link obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/318be64bbdbc024411fa591f0e539aa2194cdb06/new/start-fork/README.md) applied to an entire proposed execution.
* Stride three leaves two-subsets. The comparison is zero exactly at d=±1. Both closures remain 120. The following positive preparations establish attainability.

| Bank | Actor→destination prewrites | X,Y slots | Six cap factors in order | X local lap | Y local lap |
|---|---|---|---|---|---|
| E | 01 12 25 67 72 | 1,7 | 0 4 6 5 2 3 | 1526304 | 1403625 |
| U | 01 07 23 25 | 0,2 | 1 4 6 3 5 7 | 5261403 | 4162530 |

Here both local words index factors from zero, with the ordered product at index 6. Every prefix extension is a positive production. The use of the product as an actual seventh available actor is an extra incidence. Six independent actors alone cannot pass section 2. Eight stored basis rows and nine usable roles suffice with this one incidence. Permanent storage of the product is optional if its repeated genuine delivery is available. Its sign and the signs of the roots are linked, never seven freely chosen signs.

[Exact BFS](interlock/prep.cpp) takes full eight-role comparison tables modulo permutation. It sorts by degrees and multisets of neighbor degrees, then minimizes the triangular bit string over all ties. Every move and the endpoint test commute with permutations. The goal is an induced path on six, with each mobile's path row extended by its parity to a rotation of 27 in ring coordinates. The preceding proof shows this goal is necessary and sufficient, independently of derived signs, since the sides can be assigned after construction. Thus 5 and 4 are minimum prewrites for this interface, excluding five cap products and the additional access. The labels in the table are witnesses. There is no claim of a unique preparation. Enumeration is finite graph search, at most 2²⁸ labeled tables, 56 ordered turns per table and at most 8! tie orders per canonicalization. [Exact layer counts](interlock/prep.txt).

**What is measured.** [Core](interlock/core.py) matches the columns of all possible second orders for every first order, checking the necessary mixed matrix for 7!² pairs per geometry. Of 294 cycle pairs only 98 have the surviving stride. The clique has 35,280 mixed passes and no charged full realization. E6 has zero. For each prepared bank the exact policies on the product number two, exchanged by swapping the roles. The 49 writes include 35 and 14, each actor used five and twice. Each single deletion corrupts the frozen replay. A repeated grant on the same actor restores grades and negates its target. Swapping only polarity returns all grades with a wrong sign. Exact inverse order with inverse factors restores both. The checks use all 256 root sign assignments in parallel. The independent link implementation checks 8,282 strides through 201, including direct traversals through 35. The general proof does not depend on that range.

## 5 · Where the derivation stops

At equal projected rows, the two current comparison profiles against the actors coincide, and exchanging the residents preserves the whole comparison table. Their exterior components can be exchanged by an isometry fixing S. The signed actor product does not distinguish them. Even a comparison-equivariant centralized selector cannot choose exactly one at this cut. Two complementary fixed roles suffice, and a retained distinction with two values is necessary if both assignments are to remain available in identical local hardware. This can be a wired difference. It is not a new per-step instruction. Choosing the initially different rows as a reference without retaining anything fails on these seven cuts.

One effective call modifies d by one, an entirely relational coordinate. The map is a consequence of the stated preservation and coverage test. The empty trace and indefinitely stalled pending grant satisfy the static word laws. An immediate second hit is also an effective F18 command. The added rule excludes it when it disagrees with the decision. Neither activation, one-use delivery, the required ninth working connection, nor identity of an equal-profile bearer is established by this theorem.
