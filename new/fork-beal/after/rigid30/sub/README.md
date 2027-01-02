# One free factor through gate six is impossible

[Projection](../../price25/PAIR.md) · [Equality](../../price25/derivative/EQUALITY.md) · [Both ranks](../../fives26/saturated/README.md) · [Corners](../../fives26/corners/README.md) · [Five-gate exclusion](../../dual27/TAIL.md) · [Slice retraction](../../shared28/PREFIX.md)

**Theorem.** On the two five-site axes with six actual labels per site, seven products cannot give both class signs if each of the first six has dependent masks on previous products. There is **no restriction at all** on the seventh product. Consequently every admissible ordering and triangular normalization of a putative saving must already have a pair of independent earlier-product masks among its first six gates. This conclusion does not require a probe-rank assumption. It excludes a class of computations and does not by itself determine the unrestricted price.

This is a written reduction with a finite C++17 exhaustion and independent Python checks of the last certificates. Run `bash replay.sh` in this directory. The exhaustion runs on slot masks, without a table of circuit values or an enumeration of unknown free readings.

## 1. Two axes on the same slots

Use binary arithmetic unless an integer score is specified. At each site free readings are even-weight tables on the six labels. The local sign has odd weight. On each axis a free expression is a constant plus a sum of local free readings. Write ≡ for equality modulo free expressions. Normalize at the common origin by removing constants from the factors and passing their corrections forward. Swapping or adding operands of a product changes the result by at most a linear combination of its operands, so dependent masks permit the form

    G_i = (u_i + d_i G) v_i,    0 ≤ i < 6,

with u,v free and d supported strictly earlier. These operations preserve the ranks of later mask pairs through invertible substitutions. A terminal gate can be placed last. If the seventh gate also had dependent masks the three answer weights would sum to at least 15 on seven slots, impossible by Report 26. Its four corner indicators are therefore distinct modulo their formal mask differences.

There is an output xG by cancellation of the last product. Two independent outputs by slot six would give one by slot five, impossible by Report 27. Exchange axes so xG ≡ Q_A on A. On B either xG ≡ 0 (single) or xG ≡ Q_B (mixed). Both projected ranks are six by Report 26. On A the first six are independent modulo free because the other separate output, free on A, uses the seventh. On B the first six are independent in the mixed case, with kernel exactly the line x in the single case. Order gates by longest path from a free-operand gate, sorting equal-depth masks by integer order. The last of these six slots must occur in x, else five gates suffice.

As in Report 26, the separate B output uses the seventh product. Its four indicators C_i, one per input pattern of that product, satisfy

    C_i ≡ t_i G on A,       C_i ≡ Q_B + t_i G on B.

Order the three unoccupied corners at the origin by increasing t. The occupied one has mask t₃=t₀+t₁+t₂. The masks are distinct since the two final operand masks are independent. At least three corners occur on each axis. Indeed on A and mixed B at most one t_i could yield a zero indicator by independence, and on single B no zero indicator is possible because the B kernel is x and does not involve gate seven.

## 2. Recursion before choosing final masks

An inhabited slice cut by h free equations retains at least k−h independently variable genuine sites with the sign up to free correction, by Report 28. One can fix any surplus sites to keep exactly k−h. This statement allows nonzero right sides.

Test n slots of the displayed form giving the (n−1)-site sign modulo free. If the slots are independent modulo free then every v_i takes both values, since a constant factor gives a dependency. Fixing either value removes gate i, replacing it modulo free by 0 or d_i G. The retained sites admit the same problem with n−1 slots and the corresponding substitution in all masks. Both children must pass. Also if the syntactic ancestor cone of the answer omits any gate, its size must be n−1 and all its masks zero with every gate selected by [optimal rigidity](../../price25/derivative/EQUALITY.md).

A recursive child may have dependent gates. At its first dependency i substitute aG for G_i modulo free, with a supported earlier. The remaining n−1 gates must be optimal, so after substitution every d vanishes and the answer selects all remaining gates. If v_i is constant then a is 0 or d_i by independence of the preceding gates. Otherwise on v_i=0 the a subsum is free and on v_i=1 the a+d_i subsum is free. Both masks have weight at most one. Indeed the complementary optimal pivots can each be made free by one equation through any point of that slice, so at least n−1 equations including the slice test are required. This proves the redundant case in `prefixes`. At the root only independence is allowed. Stopping with no constraint at n=1 is safe.

## 3. Signed and occupied-corner tests

At an attained input write p for the v bits on nonzero-d slots, padded by zeros. Starting from a mask z, descend i=5 to 0 and add d_i to the current mask when its i bit and p_i are both one. Call the result Y_p(z). Fixing the v factors on the support of Y_p(z) to their values at that input makes zG free by reverse substitution. For zero-d slots the fixed value can be either bit, since the paid mask is unaffected. In particular |Y_p(x)|≥5 on A and mixed B. At the origin |x|≥5, so even on single B no individual gate can be dependent. Thus every nonzero-d slot must attain v_i=1 on each axis.

If corners i,j are both absent at a point, consider two masks a,b representing Q+C_i,Q+C_j modulo free. On A use x+t_i,x+t_j. On B use t_i,t_j, with optional independent toggles by x on single B. Fix the v's on the union of their two Y supports and impose C_i+C_j=0, now a free equation. The two indicators both vanish by disjointness and Q is free. Therefore the union size is at least four. Failure forces the occupied corner to be i or j.

Fix any h≤4 v factors at the point, in slots J. Define

    D(z) = max_s |Y_s(z) outside J|,

where s agrees with p on J at nonzero-d slots. Set k=5−h. On the retained k sites the integer sign score of zG with any free correction is divisible by 2^(2k−D(z)) when that exponent is positive. Use the [eight-entry test](../../bank24/FOUR.md). In reverse expansion each selected unfixed product costs one denominator of two and either toggles its d mask or leaves it unchanged. A selected fixed gate costs no denominator and obeys the prescribed toggle. The free score is divisible by 4^k. The required sign Q has valuation exactly k even with free correction.

For disjoint C_i,C_j, χ(H)=χ(H+C_i)+χ(H+C_j)−χ(H+C_i+C_j) where χ(F)=(−1)^F. Taking H=Q therefore requires a D value at least k among

* x+t_i, x+t_j, x+t_i+t_j on A
* t_i, t_j, x+t_i+t_j on mixed B.

Also D(x)≥k on either hard axis. On single B use Σ_i χ(Q_B+C_i)=2χ(Q_B). Hence at least one i has min(D(t_i),D(t_i+x))≥k−1. These tests use only actual input orientations, without requiring arbitrary choices of v to be attainable. The maximum in D is an upper bound and can include unattained choices.

## 4. An optimal cube forced by the surviving patterns

The exhaustive [log](check.log) counts 11,622 sorted depth presentations. Of these 114 pass recursion for at least one x using slot five (zero based), giving 220 tested (presentation,x) pairs after the weight test. After the partial origin tests there are 29,554 single and 2,136 mixed corner tuples. Requiring origin occupancy, possible coverage of the nonzero-d slots, three possible occupied corners per axis and the preceding tests leaves **42 single and 246 mixed**. All 288 have the following forms, checked by assertions before the final test.

Let j be the first nonzero-d slot, B₀ the set of slots earlier than j, and D=d_j G. These earlier products are free-operand products. In the single case x selects all six, and every remaining slot l≥j has d_l=d_j of weight at least three. Let L consist of these remaining slots. On A the sum V of their v_l must vanish, since otherwise Y_p(x) loses at least three bits. Pick r last in L. Then

    xG = sum_{i in B₀} G_i + sum_{l in L except r} (u_l+u_r) v_l.

In the mixed case x selects all except j. Here L consists of the slots after j, and each has d_l G = D+G_j with |d_j|≥2. On either hard axis V=Σ_{l in L} v_l can be one only when v_j=1. Otherwise Y_p(x) adds the j bit and loses at least two base bits, leaving weight below five. Consequently V(D+G_j)=Vu_j and

    xG = sum_{i in B₀} G_i + sum_{l in L} (u_l+u_j) v_l.

Each identity is an optimal sum of five free-operand products. By equality rigidity its ten factors fill a full cube, in an invertible affine change of five local two-bit pairs. Every free correction has **affine fibre sum modulo two** on this cube. In fact each local pair has four odd fibres (their multiplicities are 3,1,1,1 by the even local free parities and full support). The sum of a local free reading over each fibre gives an even table of four bits, hence is affine. All other local fibres have odd size. In particular no choice of a representative label is needed.

## 5. Certificates that the remaining corners cannot vanish

Use the hard axis indicated in [each row](reject.csv), with t=t_i on A and t=t_i+x on mixed B. On single A every even-parity pattern of L factors is attained, since all but v_r are independent optimal coordinates. On mixed axes every odd-parity pattern is attained and forces v_j=1. The previous occupancy tests exclude the indicated corner throughout the given pattern. Thus tG plus one free correction vanishes there.

* **Base.** On single A with pattern p the base quadratic coefficients of tG are t restricted to B₀ plus (t·p)d_j. On mixed axes with v_j=1 they are t restricted to B₀ plus t_j d_j. Indeed G_j=u_j+D in the latter case and all later gates reduce to (u_l+u_j)v_l. Other terms have affine fibre sum once the L factors are fixed. The base factors remain independent on the whole slice. A nonzero base mask is impossible.
* **Vary.** On a mixed axis compare two such patterns p,q where the same corner is excluded. The free correction including t_j u_j has the same averaged affine coefficients on the unfixed coordinates. But the coefficient of the independent coordinate u_l+u_j changes by t_l(p_l+q_l). Any nonzero change is impossible.

The CSV records bit positions from zero, axis 0 for A and 1 for B, the whole padded orientations p,q (including j when mixed), and the nonzero mask that contradicts vanishing. The first detected contradiction rejects 42 single and 48 mixed rows by base, and the remaining 198 mixed by variation. This closes the dependent-prefix class. Counts are presentation counts under the specified ordering and filters, not numbers of actual Boolean circuits. No claim about hardware occurrence or unrestricted complexity follows.
