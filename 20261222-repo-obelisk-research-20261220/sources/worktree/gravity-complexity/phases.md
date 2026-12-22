# Can the source be a quantum code?

[Try the two-input comparison](phase-test.html) · [Check the detector](Dark.lean) · [See the exact formula results](compare.log)

The three-register theorem introduces passive counters. There is another conditional route that uses no counters. It starts with the three-message phase problem in the neighboring Obelisk study *What every successful code must agree on*. The new step is an explicit comparison of two preparations, followed by a proposed coupling to the port. We can compute what this comparison is sensitive to without choosing a gravitational coupling.

## The source constraints

Take a connected family of $m>0$ triples of distinct labels. Each label $x$ occurs $d_x>0$ times. Use the phase equations
$$
|z_x|=1,\qquad z_x+z_y+z_w=0\quad\text{on every triple}.
$$
These are the conditions for a concrete encoding. Set $p_x=d_x/(3m)$ and take three normalized input vectors $\psi_j(x)=v_x z_x^j$ for $j=0,1,2$, where $|v_x|^2=p_x$. All have the same input probabilities. Split a label's amplitude equally across its occurrences, retaining coherence within each triple. In each block the phases sum to zero, as do their squares. Consequently the three conditional vectors are orthogonal. Each block has probability $1/m$. The analysis here needs only this explicit code family.

For unit phases summing to zero, $|1+z_y/z_x|=1$ forces $\operatorname{Re}(z_y/z_x)=-1/2$. Their ratios are nontrivial cube roots of unity. Connectedness propagates a common cube across the whole system. Even for two sites that never share a triple,
$$
g_{xy}=|z_x-z_y|^2=
\begin{cases}0&z_x=z_y,\\3&z_x\ne z_y.\end{cases}
$$
Conversely, assigning the three cube roots once each in every triple gives a solution. A global common phase has no effect on $g_{xy}$. [Phase equations](Phase.lean) · [Squared difference](PhaseGain.lean)

## An actual two-input statistic

Use one independent preparation of $\psi_0$ and one of $\psi_1$ before the splitting channel. For two distinct named labels $x,y$, compare the paths $|xy\rangle,|yx\rangle$. Assume the effect is supported on this pair, gives zero on equal amplitudes and fully passes the opposite-amplitude input. It is then uniquely the projector onto
$$
\frac{|xy\rangle-|yx\rangle}{\sqrt2}.
$$
Positivity and zero intensity on $(1,1)$ put that vector in the kernel. Only the orthogonal line can respond. The upper bound by the identity restricts its weight to $[0,1]$, and full transmission fixes the weight at one. [Dark.lean](Dark.lean) proves the classification.

The two amplitudes are $v_xv_yz_y$ and $v_yv_xz_x$. The unconditional probability of a click is therefore
$$
P_-=\frac12p_xp_y g_{xy}.
$$
This uses every trial. Conditioning on just those two paths would instead give $g_{xy}/4$. In particular the value three is a squared difference, never a probability. With unequal phases the unconditional probability is at least $1/(6m^2)$. [TwoInputs.lean](TwoInputs.lean)

## What the extra coupling does

Suppose a click activates a unit glide of fair sign at one hidden address in a row and silence leaves the input unchanged. The expected increment at that address is $P_-D$. The variance of the operator there is the same for every choice of address. The location argument in [the prediction theorem](prediction.md) now gives $u=P_-/n$. This is the optimal prediction for the given code before seeing the trial's result. It uses the **mean matrix before taking its determinant**. With the same spherical interpretation its predicted scaled invariant is $12(P_-/n)^2$. A code with nonzero click probability still allows silent trials. Even the interpretation of an ensemble predictor as physical geometry needs its own law.

A second, explicitly rescaled experiment drives the complex glide directly with $t=\pm(z_x-z_y)$ of equal sign weight. The two signs here refer to reversal of the comparison. [ComplexPort.lean](ComplexPort.lean) checks that every unpooled glide preserves the determinant and the averaged operator shifts it by $g_{xy} b^2/n$ after dilution across the row. At $n=6$ the scaled invariant is exactly $0$ or $3$. Access to a phase amplitude as a control is an additional resource. The two experiments agree about zero. Their positive magnitudes differ by the known factor $(2/(p_xp_y))^2$ at the level of the scaled invariant. Neither calibration follows from complexity.

## A reduction with the same two named inputs

**Claim.** Given the connected list of triples, a valid baseline phase assignment encoded by colors and the two labels, deciding whether every solution has positive predicted response is coNP-complete, even with $n=6$. Thus a polynomial decision procedure exists exactly if $P=NP$. This applies to either coupling above. A failed universal assertion has a finite certificate because common cubes permit a three-color encoding.

For hardness use [3-SAT](https://www.claymath.org/library/monographs/MPPc.pdf#page=88). Here is the construction from the neighboring phase study, with the **negated** switch as the second probe input.

1. Make a graph with a palette triangle $r,t,b$ naming false, true and spare. Join each Boolean vertex to spare. An edge between two Boolean vertices enforces negation. Give each variable and a shared switch $s$ a negated partner.
2. For Boolean vertices $i,j,k$ add a fresh triangle, joining its corners to them respectively. It extends exactly when the three Boolean colors are not all equal. Write this test as $T(i,j,k)$. Unanimity leaves two colors for three corners. Otherwise the minority corner can take the majority color and the remaining two can take the other two colors.
3. For each clause $a\lor b'\lor c$ introduce two fresh Boolean pairs $u,\bar u$ and $v,\bar v$. Require
$$
T(\bar s,a,u),\qquad T(\bar u,b',v),\qquad T(\bar v,c,r).
$$
The [finite truth table](Inevitable.lean) gives exactly $\neg s\lor a\lor b'\lor c$. For example, set $u=\neg(\neg s\lor a)$ and $v=\neg(\neg u\lor b')$ whenever the clause is enabled or bypassed successfully. If $s$ is true with all literals false, the first two tests force $u,v$ true and the third fails.

Replace each edge by its endpoints and a fresh third label. The triple equations enforce precisely different colors at the endpoints. The graph stays connected and has linear size. A baseline is available by setting $s$ false and every variable false and extending each clause. The alternative $s$ true is possible exactly when the formula is satisfiable.

Compare $x=r$ and $y=\bar s$. In the baseline they differ, so the predicted response is positive. A zero alternative occurs exactly when $s$ is true. Thus **every code gives a positive prediction exactly when the formula is unsatisfiable**. This decides a universal property of the admissible sources, with a fixed coupling. It cannot select the actual code that was prepared.

[compare.py](compare.py) tests all 4,161 ordered two-variable formulas through two three-literal clauses, with repeated literals allowed. An independent graph search with each switch value yields only positive response in four cases. In the other 4,157 cases a zero response is also possible. The checks use exact arithmetic in the basis $1,\omega$ and the actual unit glide arms. [Results](compare.log)

The first phase preparation supplies a reference. A device seeing only the individual label probabilities cannot perform this comparison. A passive quantum measurement of two preparations and a rule that makes its mean control a common spacetime metric are physically different steps.
