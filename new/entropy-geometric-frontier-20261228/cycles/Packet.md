# Two cancelling readings reconstruct the clock

## What the experiment actually credits

The [4,382 source words](../marked/packet.csv) are unchanged. On each of eight active names take the low bit of raw rank at lags $(0,4,2,8,6,10)$ modulo 512, in that order from bit zero, as $x_i$. Let $\chi_a(x)=(-1)^{a\cdot x}$ with binary dot product. The archived sign is $\chi_1$. The target is the [attached four-slide answer](../fibres/Packet.md) $\sigma=\chi_{51}$. Call the bit of $\chi_a$ by $b_a$. The 16 routes have four successful outward letters, the stationary E refusal, then four successful return letters. Every route restores grade AC. Starting at either sign, the ratio of final to initial sign is $\sigma$. Each of the 512 steps below counts one such **relative** answer. This is a declared event boundary. One chronological lap is an actual ordered list of occurrences in the archive. It is no proof that the system elects to run that lap.

The [replay](tape.py) verifies each rank permutation, tap, sign, issued route and successful guarded call. The [prior quota replay](../fibres/append/Append.md) handles E and suffix legality. In the order ABCD, ADCB, CBAD, CDAB the outward index is $b_2+2b_1$. The first return letter is B when $b_{32}=1$, D otherwise. Thus $Q=b_3+2b_{32}$ names the signed sixth cut, with $b_3$ the inversion bit of the outward prefix. The exact reversible prefix is equivalently $b_1+2b_2+4b_{32}$. Including the next letter determines the sign. This is one test of the [earlier undo distinction](../rollback/Charge.md).

The [05:27 and 05:47 reconstruction](../centre/Replay.md) separates a fixed centre from cancellation of a weighted sum. The determinant of the derivatives of $-uv,v^2-u^2$ is $-2(u^2+v^2)$. Projective normalization in the historical representation gives $I/2$ orthogonal to differences of normalized states, with overlap $1/2$ on each state. Here the supplied four-direction chart is
$$
 A=\chi_9,\quad B=\chi_{36},\quad ((A+B)/2,(A-B)/2).
$$
The chart labels $R=b_9+2b_{36}$ have stocks $208,48,48,208$. Requiring the **directional centre** means cancelling $A,B$. Requiring the sign to remain **fair within each direction** means cancelling the four coordinates $\sigma e_R$. These are different tests.

## The exact geometry of the controller

Compute the integer height before every phase under each demand. The [exact counts](tape.log) and the [finite judgments](height.log) give the following results. Here $H$ is the full potential, $F$ the displayed reading in that experiment and $Z_i$ the carried sign before route $i$, initialized to plus. Width counts distinct attained values. Ambiguity is always for $\sigma$ under one credit per phase.

* **One scalar charge.** The 512 phases visit 60 different heights. The maximal compatible extension on the same sites has 6,362 ordered edges. Exactly 58 height cells are mixed. Seeing the minimum controller leaves $U=11381845327/12023531520$. Its $C$ lies in $[62847/65536,491/512]$ bits.
* **Directional centre only.** The pair of prefix sums of $A,B$ needs just 17 values. Adding the signed cut balance raises this to 462. Keeping $Z$ with those 462 already separates all 512 phases.
* **Signed cut six.** The four charges $\sigma e_Q$ vanish over the lap. The minimal controller needs 444 values, giving 660 compatible edges on the original sites. Seeing $(H,Q)$ gives 497 cells. Exactly eight are mixed pairs and every other cell is pure. Thus $U=C=1/32$. Keeping $(H,Q,Z)$ gives 509 cells, only one mixed pair and $U=C=1/256$. Just seeing $Q$ gave one bit. Heights are needed at the boundaries of repeated whole-route tests. These results do not make them a free observation at the historical cut.
* **Within-direction balance.** The four charges $\sigma e_R$ vanish too. They give 434 heights and 684 compatible edges. $(H,R)$ has 474 cells, all pure. Anyone with the visible direction and a faithful enforcing state can reconstruct the sign on this lap.
* **Both marginal demands.** Concatenating the two charge vectors gives eight coordinates with one redundant total. There are **512 different heights**. No proper nonempty cyclic interval balances both. The only compatible successor of each original site is its chronological successor. In particular a menu retaining that ring and these charges on those sites cannot contain a different permutation. This is a conditional rigidity theorem. It does not authorize the ring, enforce both requirements, or rule out splitting sites into new copies.
* **Their intersection.** Cancelling $\sigma e_{(Q,R)}$ would be strictly stronger. All 16 cells contain both signs, yet their charges are $2,-3,7,-6$ each four times. The given ring already fails. Likewise exact undo gives four charges of each sign of magnitude four. Neither requirement can be repaired by a finite controller preserving unrestricted repetitions of this lap.

Passage to the carrying experiment is substantive. From $Z_{i+1}=Z_i\sigma_i$ the 256 negative answers imply exact sign return. Yet $\sum Z_i=-4$ at the positive opening. Counting the carrier itself is biased even on the unmodified cycle. Reversing the installation negates this sum. The truth of relative charge cancellation survives either installation. Global product return is a parity condition and does not imply an additive zero.

## How few tests can force the same separation?

Use the [same-case parity identity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50740f89973ad3a0b74fc61343142f8845bf7458/new/joint-acquisition-frontier/SAME-CASE-PARITY-PROBES-20270101.md). Applying the four binary characters to the cut-charge vector replaces its four coordinates by the signs with masks $51,48,19,16$. For the directions use $51,58,23,30$. The transformations are invertible over the rationals. Thus the equality classes of every cumulative vector are unchanged. The new [pair elimination](tape.py) records for each balanced mask all pairs of positions where its prefix sums agree. Intersection tests every proposed subset. Among these seven tests the least size separating all phases is five, with six solutions. Among all 48 balanced linear masks on the six taps the least size is four and the unique unordered solution is
$$
                         \{20,23,40,60\}.
$$
It forces the chronological order on the fixed ring by the same potential argument. This prices separately specified parity tests with unit increments. A single large integer encoding could pack bounded coordinates. Computing each bit with `other` from supplied taps gives no right to take those samples, count them or demand their cancellation. In particular the four-mask test is an alternative order constraint, not a claim that four marginal balances imply every other balance on arbitrary new populations.

## The original fold

Use the [original ledger](../Geometry.md) with $d=|E\sigma|$, $r^2=d^2+U$. The cone feet $(d,1-d),(r,1-r)$ meet the right-angle corner $(r,1-d)$. The folded radius is $\sqrt U$, preserving annulus area $\pi U$ since $s\,ds=r\,dr$. If all names keep their 512-credit budgets including the 269 positive and 17 negative inactive names, then
$$
 d=6/7,\qquad U_{\rm all}=4\bar U/147,\qquad r^2=36/49+4\bar U/147 .
$$
Here $\bar U$ averages the active residuals. At $k=4/\sqrt3$ the first crossing $4k^2(r^2-d^2)=r^4$ occurs only at $r^2=16/21$ on this segment, by strict decrease of $3r^4-64U_{\rm all}$. This requires every active cell fair. With the minimum controller and signed cut visible, $r^2=865/1176$. With the carrier added it becomes $6913/9408$. Both requirements together, with state visible, give $36/49$. Without the inert calibration these named coordinates need recomputation.

The [historical entropy bound](../gate/Geometry.md) uses $f(x)=g(\sqrt x)$, strictly concave. The axial reading is $g(d)$, spectral $S=g(r)$, conditional $C=E g(m)$ and joint $H(F)+C$. Jensen twice gives $S+C\le2 f((1+d^2)/2)$. Absolute equality needs $d=0,r^2=1/2,|m|=1/\sqrt2$. The radius alone is insufficient and finite integer counts cannot attain that irrational bias. No cyclic balance test here replaces this continuous optimum.

For the lower point on [plate 5](atlas/05-geometry.svg), read every translate of $\chi_{45}=AB$ on the original panel. Its response classes pair $i$ with $i+256$ as [previously verified](../fibres/Packet.md). There are 64 pure pairs of each sign and 128 fair pairs. Therefore $U=C=1/2$ at zero depth. The entropy chord $g(m)\ge1-m^2$ follows from concavity of $f$ and its endpoint values. This attains the chord at the equilibrium radius while failing the required bias magnitude.

## The return boundary changes the conclusion

At phase 3 the archived route ADCBEDCBA has relative sign minus. At phase 5 the route CBADEDABC has relative sign plus. Both have $Q=1,R=3$. The first repeated twice and the second repeated twice each restore AC and the incoming sign, yet the relative sums would be $-2$ and $+2$. This test is conditional on replenishing quotas and permitting such repeated route choices. An isolated fixed quota need not have any recurrent walk. The original chronological ring instead requires the actual successors. Its total is zero. A static sign or a fifth refusal by itself cannot decide between these service contracts. Nor can cancellation by itself determine the weights. For example duplicating each positive phase once keeps all original per-phase answers, changes the credited total to $+256$, and changes the conditional sign mean within each originally fair cut cell to $1/3$. This is a changed exposure contract, excluded by the fixed inventory.

The signed cut is a reading in the supplied installation. The absolute historical sign after the sixth attempt with a carried input is relative sign at that cut times the incoming sign. Reading both the cut and that input permits conversion in either direction. Reading the absolute sign alone can merge different relative histories. The $Z$ panels show explicitly which comparison is being retained.
