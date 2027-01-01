# 135 · A near-demicube survives 99,988 and why the other fifteen points matter

[Two-point rule, 134](../pack/README.md) · [Conditional quotas, 133](../cells/README.md) · [Balanced star, 16](../../support/codes/README.md) · [Independent price, 72](../../consistency/charge/README.md)

**First branch obstruction.** The explicit two-point alternative of 134 is insufficient for early stopping. There is a genuine sixteen-point law whose table and two exact rows pass that branch all the way through level **99,988**, although **no weighting** of this support can defeat the conjecture. The positive price below is the actual iid excess in compact units. The level refers to the allowance, not the size of the population.

## 1. Turn only one point

Take the equal-radius D Clifford star at $a=5/2$. Before division by $\sqrt5$, rotate just the all-positive vertex y to
$$
 (A-B,A+B,1,1,1),\qquad
 B=2n/(n^2+1),\quad A=1-B/n,\quad n=1500 .
$$
Then $A^2+B^2=1$. Among the fifteen other even signs, the three having a minus in the first position, a plus in the second and one more minus have cosine $1/5+2B/5$ against y. Choose one as z. The marks y,z are separated by more than one in compact distance and miss the D cosine tolerance because $2B/5>1/2000$. They miss the W trace band too.

By 16 a cosine m costs $(4/49)(63/200+[(1+5m/2)^2-9/4]_+-47/50)$ in compact excess. Thus the full K divided by $k=40/49$ equals
$$
 I-J/16+e_y w^\top+w e_y^\top .
$$
Here $w_y=0$, the three specified vertices have $w_j=h=B(3+B)/10$, the vertex with its first two signs negative and the others positive has $w_j=l=(1-A)(4-A)/10$, and all other entries vanish. Indeed only these four previously contacting cosines increase. Pairs starting at $-3/5$ remain inside the zero hinge.

**Every weighting loses.** The lower fifteen block has inverse $I+J$. With $W=3h+l$ the remaining Schur complement is $2W-W^2-3h^2-l^2>0$ by the rational substitution, or simply $0<W<1$ and $3h^2+l^2\le W^2$. Hence K is positive definite.

Take probabilities x at y, u at z and r at each other site. Solve
$$
 u=1/16-hx,\qquad r=(1-x-u)/14,\qquad x+hu+(2h+l)r=1/16 .
$$
All are positive. The marks have **exactly zero** rows against the same q, so take $c=0$. Directly,
$$
 E=I(q)=k[x^2+u^2+14r^2-1/16+2x(hu+(2h+l)r)],\qquad
 \sigma(q)=15k/16-E.
$$
The [exact fractions](check.log) give $99983 E\le\sigma(q)<99984 E$ and $E>0$. The physical excess in $S+(7/172)T$ is $E(7/2)^2(1+4\cdot7/172)/64$. Both forms are positive. This passes precisely through the stated level of 134 branch 1. It says nothing about the sign of the unrestricted minimum. The [150 controls](turns.csv) include even longer survivors. No claim is made that 99,988 is maximal.

## 2. Keep the separated points together

A strictly stronger necessary test can keep the original 26-site limit on each queried table. The extra cost is that **more than one table** must be considered. Use the following disjunction at each $N\ge26$.

* If the actual support has no seventeen quarter-separated points, require the small-groups test of 134, with exactly the same constants. This follows by maximal packing even when some pair would fail the compatibility test.
* Otherwise require **one common list** of seventeen quarter-separated marks and c, with $G=K-cJ$ PSD on them. Among them select an incompatible pair y,z by 134. Require both the two-mark test of 134 on those marks and the following additional packet, possibly with different weights or sites, at the same c. Keep all seventeen marks and at most $N-17$ priced sites with G PSD on their union. Require exact rows c against the new q at y,z and the **average** row of all seventeen also equal to c. Require
$$
 0\le I(q)-c\le \sigma(q)/(N-21).
$$

For proof use 127 with four tests, the mass and the three stated rows. The measured variance calculation of 133 gives divisor $(N-17)-4$. The hypotheses are true of one actual minimizing law, independent of which packets are chosen. Each search table has at most N sites. When testing their joint existence the total number of distinct site variables across the two can exceed N. The first packet can instead be omitted if only a single N-site test is desired. Convergence still follows by 133 §3 since seventeen separated points cannot approach the same model with at most sixteen anchors. All statements allow the extra linear penalties in 133 §4.

For a stronger finite menu keep **every** linear combination of the seventeen row readings in the third row slot in place of the average. For each such choice a packet must exist against the same list. This requires no extra principal sites. It does not say that one packet matches every combination.

The displayed rotated support cannot supply the seventeen points. Every within-group variance vanishes on it, since all distinct sites are farther apart than $1/2$. The joint criterion therefore rejects that support as a whole. This does not preclude other supports containing these sites. The unrestricted problem remains open. The example accounts for the cost of forgetting that the incompatible pair arose in a larger packing.

[Full products and leading minors](check.py) · [Independent Schur arithmetic](replay.py) · [Results](replay.log). The rational turn parametrizes candidate laws, with no claim of a physically enacted rotation.

[Formal scalar checks](Rotation.lean) · [Dependencies](lean.log) · [Plate](../atlas/146-turn.png)
