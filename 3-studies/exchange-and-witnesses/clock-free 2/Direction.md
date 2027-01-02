# Which way does the recovered path run?

An unordered panel can reveal its neighbors and still have two equivalent ends. Even when the ends differ, the same panel can describe two experiments running in opposite directions. The distinction is visible with three tests.

Compare **complete** sets of possible records. Each test may rename its reports independently. A row still means one common preparation across all tests. Except in the boundary calculation use open cells and discard trajectories that hit a grid cut. For probabilities take the initial direction uniform on the circle. A restricted sample can omit possible pairs.

## What the apparatus does

Write $y$ in units of $\pi$ modulo one. Read $y,y+1/2,-y,1/2-y$ in $Q\ge2$ equal bins each, using $q(z)=\lfloor Q\{z\}\rfloor$. Put $P=\operatorname{lcm}(Q,2)$ and $Py=j+t$ with $0\le t<1$. For even $Q$ the first bin gives $j$. For odd $Q$ it gives $\lfloor j/2\rfloor$, and the second bin minus the first modulo $Q$ is $(Q-1)/2$ or $(Q+1)/2$ according as $j$ is even or odd. The cuts of these two wires form the $P$-grid. Since $q(z)+q(-z)$ vanishes modulo $Q$ precisely at a cut of $q$, the reflected wires distinguish $t=0$ from the interior.

One partner round multiplies $y$ by $-3$ modulo one. Two passive rounds give $9(j+t)$ in cell units modulo $P$. In the other protocol retain $1/9$ of the offset from the midpoint, then apply four rounds. The new coordinate in cell units is

$$
81\big[j+1/2+(t-1/2)/9\big]=81j+36+9t\pmod P.
$$

Thus with $u=\lfloor9t\rfloor$ the next report and residual are

$$
k=Aj+b+u\pmod P,\qquad t'=9t-u.
$$

The passive parameters are $(A,b)=(9,0)$. The four-round parameters are $(81,36)$. The digits $u=0,\ldots,8$ can be chosen freely by choosing the initial residual. Fixing the first cell and $L-1$ digits cuts out an interval of length $1/(P\cdot9^{L-1})$, up to discarded endpoints and later cuts. For $P\ge9$ a legal word fixes its digits uniquely.

## Nine bins under both protocols

Modulo 18 the two formulas coincide. By [The Mirror Theorem](Support.md#the-mirror-theorem) the complete open language and all uniform history probabilities survive reversal with a single relabeling shared by every test.

## The Boundary Direction Theorem

At $Q=9$ admit **every** initial direction, including the cuts and their preimages. Two tests now suffice to distinguish earlier from later, even with independent report names.

**Proof.** A test has 18 open cells and 18 singleton cuts. Use the cell on the right at a cut. The update on the entire circle is multiplication by nine in either protocol. A source cut has one target. Each source open cell reaches nine opens and eight internal cuts. Each target has nine possible source reports. In particular the cuts numbered 0 and 9 have nine cut predecessors each, while every other cut has nine open predecessors. The adjacent support therefore has $18+18\cdot17=324$ pairs. At distance at least two each open cell covers all 36 targets, giving $18+18\cdot36=666$ pairs. In either case only the earlier test has reports with exactly one partner, and there are 18 of them.

The additional reports occur on a set of uniform probability zero at any finite horizon. This direction requires access to exact possibilities, including those missed almost surely by ordinary uniform sampling.

## The Unit Slope Theorem

Consider any $P$ reports with transitions $k=Aj+b+u\pmod P$ for free digits $0\le u<m$, where $2\le m\le P-2$ and $A$ is invertible modulo $P$. At least three consecutive tests are present, in unknown order. Minimum pair support recovers their path. Among models with the same $P,m$, two ordered languages of slopes $A,B$ agree up to independent report permutations exactly when $B\equiv\pm A\pmod P$. For agreement after reversal the criterion is $B\equiv\pm A^{-1}$. In particular a model admits its own reversal exactly when

$$
 A^2\equiv 1\ \text{or}\ -1\pmod P.
$$

**Proof.** Let $D=\{b,\ldots,b+m-1\}$. The possible offsets after one step form $D$. Each subsequent step replaces an offset set $S$ by $AS+D$. Its size grows strictly until full, since $A$ is invertible and two consecutive translates of a nonempty proper set cannot coincide. The support of a pair has $P$ times the offset count, so only neighbors attain $Pm$.

At a middle test join two symbols when their sets of possible predecessors overlap in $m-1$ symbols. These edges form a cycle of step $\pm1$. Using successors instead gives a cycle of step $\pm A^{-1}$. Indeed two cyclic intervals of length $m$ displaced by $v$ overlap in $m-\min(v,P-v,m,P-m)$ places for $0\le v<P$. Predecessor sets are inverse images of intervals under multiplication by $A$, and successor intervals are displaced by $A$ times the symbol difference.

Any matching of the first cycles is a rotation or reflection. Matching the second cycles as well forces $B=\pm A$ modulo $P$. Conversely write $B=\epsilon A$ with $\epsilon=\pm1$. Relabel test $i$ by $j\mapsto e_i j+f_i$ starting at $e_0=1,f_0=0$ and taking $e_{i+1}=\epsilon e_i$. The new offset set is $e_{i+1}D+f_{i+1}-Bf_i$. Choose $f_{i+1}$ to translate that interval onto the desired interval, possible even when reflected. This works simultaneously along the whole path. Finally reverse the path and multiply every symbol by $-A$. The equation $k=Aj+d$ becomes $-Aj=A^{-1}(-Ak)+d$. This proves the reversed criterion and its converse.

## The Seven-Bin Direction Theorem

At $Q=7$, $P=14$. Each protocol admits 126 adjacent pairs and all 196 pairs at greater distances. Neither admits its own reversal. In fact $81\equiv11$ and $9$ are inverses modulo 14, and their squares are 9 and 11 respectively. Both squares differ from $\pm1$.

Choose a direction through three consecutive tests. For each pair of middle reports count the common reports on the first side and the last side. The maximum on either side is eight. Read the overlap on the **other** side for pairs attaining that maximum.

| Protocol in its generating direction | Last overlap when first is 8 | First overlap when last is 8 | Difference |
|---|---:|---:|---:|
| Four rounds after retention | 6 | 4 | $+2$ |
| Two passive rounds | 4 | 6 | $-2$ |

**Proof.** Two translates of a nine-symbol interval displaced by seven cover all 14 symbols. Such a displacement occurs among the offsets at distance two because multiplication by either odd slope preserves a shift of seven modulo 14. For the four-round protocol the two cycles in the preceding proof have short steps 1 and 5. For a step of 1 the outgoing intervals shift by 3, leaving six common symbols. For a step of 5 the incoming intervals shift by 5 before taking inverse images, leaving four. The passive protocol exchanges the two overlap values. Each maximum is attained by 14 unordered pairs.

## The Opposite Protocols Theorem

With seven bins the same unordered open data, including every joint probability at any finite length, fit both protocols with opposite directions.

**Proof.** One common permutation $\tau(j)=3j+1\pmod{14}$ suffices. For every four-round transition $k=81j+36+u$,

$$
 \tau(j)=9\tau(k)+u\pmod{14}.
$$

Thus reversing and renaming maps each four-round record bijectively to a passive record of equal weight. The sign above distinguishes the two orientations of the panel. Inferring which end was physically first also needs a choice of protocol.

[Exact checks](verify.py) · [Recorded output](verify.log). The function `test_open` checks open support through 33 lags and exact cuts at gains 9, 81 and 729. The function `test_direction` checks both overlap scores, all 196 reversed pair tests and full support at distance two. The general arguments above are written proofs.
