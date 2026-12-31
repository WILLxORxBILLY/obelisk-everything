# A closed test using the original defect

[Report 28](README.md) · [Exact checks](merge.py) · [Data](merge.json) · [Prior crossing](../mass/Free.md)

## 1. One local question

Keep the 294 names and the one [actual four-slide answer](../mass/native/Native.md). No change of the flat signs is needed. Put a nonempty set of positive flats and a nonempty set of negative flats in one cell $B$. Keep one active address $A$ as another cell. Reveal the sign everywhere else. Compare this four-output experiment with its three-output coarsening that unites $B$ and $A$. Each uses the same input. Only their partitions differ. Equivalently one can calculate the separate and combined contributions by three ordinary mixed-cell readings.

Write $s,t$ for the masses of $B,A$, and $\beta,m$ for their sign means. Let $U$ be the signed compression defect averaged over the law, equivalently folded disk area divided by $\pi$. Then
$$
 \Delta=U_{\rm united}-U_{\rm separate}
 =H(p_B+p_A,q_B+q_A)-H(p_B,q_B)-H(p_A,q_A)
 =\frac{st}{s+t}(\beta-m)^2 .
$$
Here $H(p,q)=4pq/(p+q)$, with $p,q$ the unconditional plus and minus parts of each cell. Expand the square of the weighted mean to prove the formula. Equivalently, the two nested projections lose the squared norm of the difference of predictions. The depth is identical. The change of squared radius is precisely $\Delta$, and the added area is $\pi\Delta$. The conditional answer entropy increases by the corresponding strict Jensen gap for binary entropy. It too stays fixed exactly when $\Delta=0$. This does not preserve the name entropy or the physical information needed to undo a merge.

The new condition is **zero additional loss in this last merge**, tested after the specified controls. There is no requirement that either mixed record cross. Even at the count the cells need not have equal masses. This is a proposed empirical equality, independent of the physical availability of the questions.

## 2. Closure under the admitted words

Keep the [prescribed phase installation](../prepare/install.json), all 4,382 raw starts and a common positive input law. Grant the reversible advance and a bank of phase-restoring address slides. On the active part their words have form
$$
 g(A,i)=(A+\sigma_g(i),i+j_g),\qquad A\in\mathbb F_2^3,\quad i\in\mathbb Z/512 .
$$
All fix the flats. The comparison is made at the output of the word on the original prepared input. No stationarity of that input distribution is assumed. Grab both readings of the *same* output. Moving the comparison back with the payload so it always answers the old question would be vacuous.

Let $K$ be the binary span of $\sigma_g(i)+\sigma_g(l)$ for any two phases and each generator. Composition adds a translated function, and inversion translates its argument, so the span cannot grow under words. Let $C$ be a nonempty matrix of signed rows on the 286 flats, each selecting equally many plus and minus flats with their original signs. Use each row as $B$. Single opposite pairs give an oriented bipartite incidence matrix.

**Theorem.** Require the last merge to be lossless for every $B$, every displayed active address and every word including the identity. This holds exactly when

* the flat weights $x$ satisfy $Cx=0$,
* within each address the 512 phases are uniform,
* the conditional active address weights $w_A$ are constant on cosets of $K$.

**Proof.** Fix an output address after any word, and append the 512 advances. Its mass stays fixed. Its mean sign averages to zero over this test list because the trace is balanced at each input. The flat bias does not move. Thus equality of the two means forces both zero. This gives $Cx=0$. Orthogonality to all translates forces the conditional phase vector constant by the [real rank 511](../triangle/Transport.md) of this exact trace. Apply first to the identity, then to each generator. After a generator the mass at output address $A$ and phase $i+j_g$ is proportional to $w_{A+\sigma_g(i)}$. Independence of $i$ is exactly invariance by its differences. Conversely coset constancy makes this vector constant for every word. The three conditions then suffice.

An unconditional toggle changes no differences, even if its permutations act transitively on addresses. A genuine sign slide $\sigma(i)=h(i)d$ with nonconstant $h$ contributes the direction $d$. Thus **three independent directions** are necessary and sufficient in a bank of such slides. With all three actual four-slide controls one seed address suffices under closure. Indeed the binary span of translated toggle bits contains the constant one by the [Pascal prefix](../mass/Ambiguity.md). Composing the corresponding phase-restoring words supplies each constant address translation. Applying those just before reading sends any chosen address to the seed without changing the answer. The display access used for the general statement remains important for smaller banks.

## 3. Exactly what is missing

Add just **one** original 294-name crossing. Equivalently here require the mean original residual zero, or every such crossing. Write $a$ for active mass and $\rho$ for the signed flat bias conditional on being flat. The previous result makes the signed depth $(1-a)\rho$ and variance $a$. The remaining scalar equation is
$$
 3(a+(1-a)^2\rho^2)^2=64a.
$$
For $\rho\ne0$ it has a unique solution in $(0,1)$ by opposite endpoint signs and residual derivative at most $-58$. For $\rho=0$ no positive solution exists. Thus first choose arbitrary positive *normalized* vectors in the flat kernel and the active coset space, except for zero flat bias. Then solve this one equation. This parameterizes the whole fibre. Near the count its dimension is
$$
 (285-\operatorname{rank}C)+(2^{3-\dim K}-1).
$$
Consequently the full counted prior is forced exactly at rank 285 and dimension three. For paired flats the first condition is exactly connectivity, and 285 edges of any spanning tree attain it. In that case $\rho=126/143$ and the unique solution gives $a=4/147$, signed depth $6/7$, $U=4/147$, $r^2=16/21$. The positive and negative flat counts enter through the signed contrast kernel. Neither aggregate occurred in the test. Without the original crossing even the complete zero-loss family leaves $a$ free. With the source's fair signs already supplied the active conditions are automatic. Only the flat kernel and the one scale equation remain.

If $C$ is empty no such test is imposed. For one seed under the actual full address bank the minimal paired families correspond to spanning trees, with no least tree. The action words do not move the indexed flats, so closing one pair under them never connects different flat indices. Even assuming the result after every composed control on that pair leaves 284 degrees near the count. Forms of reindexing that change the calibration of the flat predicate must be granted separately.

## 4. The exact finite bill

One can certify the closed result with these settings for paired flats.

1. Use one anchor edge and address zero. Test all 512 delays. They force zero anchor bias and uniform phase at that address.
2. With the same anchor test any 511 delays at each other address. The remaining delay is forced by balance. This establishes uniform phase everywhere.
3. Test the anchor after a single four-slide toggle in the appropriate coordinate for each edge of a spanning tree of the three-bit cube, reading one endpoint. Because the toggle bit is precisely the minus bit of this sign, the two active sign masses at the observed address are $aw_A/2$ and $aw_{A+d}/2$. Equality ties the weights.
4. At address zero and delay zero compare with the other 284 flat edges of a spanning tree.

There are $512+7\cdot511+7+284=4380$ last-merge identities plus the one original crossing. Under supplied fairness 285 last-merge identities plus the crossing suffice. Every test has an explicit signed witness $m-\beta$, or can be checked by area differences alone.

**Sharpness.** In the unknown version these signed differences and the crossing have invertible differential at the count on the simplex. In the derivative kernel the anchor mean is fixed by the delay sum. The 511 independent directions fix all within-address conditional differentials. The seven cube differences then fix the relative address weights. The remaining flat edges fix relative flat weights and the monotone scale equation fixes the last degree. With supplied fairness only the last two statements are needed. The inverse function theorem gives nearby positive alternatives if any single test is dropped. The dimension bound makes the counts sharp among differentiable scalar readings with locally Lipschitz inverse. This counts independent equations. A merger comparison by itself needs access to the two defects or their constituents.

If only the unsigned nonnegative losses are read, the local error to the target is bounded by a constant times the largest square root of a loss plus the absolute original residual. Indeed $st/(s+t)$ is bounded away from zero in this finite neighborhood. This exponent is sharp. Transfer mass between two positive flats while keeping all active entries fixed. The original residual stays exactly zero, the law moves linearly, and the affected losses are quadratic. Unsigned losses alone have no locally one-to-one inverse on arbitrary nearby alternatives in this square experiment, since either sign of one small mismatch is possible with every other coordinate fixed.

This is a statement about one explicitly defined closure and equality premise. A chart that never distinguishes the indexed endpoints cannot pose all these questions. [The compressed family](Record.md) handles a different kind of access.
