# The comparison budget at the actual crossing

Use the [December 21 coordinate ledger](../marked/Arc.md) and [original packet](../marked/packet.csv). Count each inactive word 512 times and each active word once. This is a **declared panel**, never a consequence of initiation. All 294 names have equal total. The 286 inactive words include 269 positive and 17 negative. For every one of the eight active names use the [same 512 phases](../cycle/winner.txt) with
$$
 X=(s_i,s_{i+4},s_{i+2},s_{i+8},s_{i+6},s_{i+10}),\qquad h=51\cdot X
$$
in low-bit order. This is the [installed six-tap common-start observation](../marked/Bridge.md) with the original address, sign and raw word preserved. The sign studied here is $(-1)^h$ on active words. Its occurrence in the rank-six transport is the difference of two actual middle hits. The following results apply to this sign and phase order. The earlier $(-1)^{s_i}$ is a distinct question. [Replay](filter.py) checks both, every twelve-leaf address, mask, weight and raw rank on all 4,382 rows.

## A general adaptive obstruction

For a binary profile population with positive integer counts on every profile, write $Z(k)=\sum_x n_x S(x)(-1)^{k\cdot x}$, with S the target sign. Suppose its support is a punctured subspace W together with one point t outside W, with $|Z(t)|$ greater than every absolute coefficient in W. Then a deterministic transcript of independent linear questions preserves zero charge on **every** attained fibre exactly when along every path its row span U has
$$
                     U\cap W=0,\qquad t\notin U .
$$
In particular the maximum number of independent replies is the codimension of W for nontrivial W. A complement missing t exists by changing the lift of its nonzero coset. The result holds for adaptive affine questions since the offset is known on each path.

Indeed the indicator of any attained depth-j transcript expands as $2^{-j}$ times the sum of its span characters with signs given by the replies. For a safe span no term contributes. At the first violation a new coset of the old span meets W in at most one point, since the old intersection was zero. It contains t at most once. One or both contributions occur and cannot cancel at either child. Later refinement cannot erase their total on that child. This argument is local and uses no stationarity. A missing coefficient inside W or a tie with t can invalidate it.

For this exact packet [the entire transform](filter.json) has $Z(51)=512$ and, on $2,4,\ldots,30$, the values
$$
 32,-8,-40,-24,72,-32,-32,48,16,24,-40,24,-8,32,320 .
$$
Every other coefficient vanishes. Thus W is the four-space of even masks below 32. There are 47 safe nonzero singletons and $16^2-16=240$ safe planes by choosing a linear section of the two-dimensional quotient and excluding the 16 that lift the specified class to 51. **No third independent reply is possible on even one branch** while keeping every cell balanced.

Among two actual input bits of the four-slide XOR the sole safe pair is lags **0 and 10**. The losses for lag pairs $(0,4),(0,6),(0,10),(4,6),(4,10),(6,10)$ are respectively $1/256,9/1024,0,7/512,1/256,9/1024$. The two-lag receipt of a first XOR in the [exclusive compiler](Logic.md) can therefore be made public with zero loss by exactly one pairing. Publishing both pair addresses or the last XOR address determines h. The assertion concerns the disclosed addresses. Additional timing, scale or attempted-route data must enter the fibre test separately.

## How much the third answer costs

For cells of sizes n and signed totals c on a single active name let $\ell=\sum c^2/(512n)$. Among protocols taking three independent replies **on every path**, the exact minimum is
$$
 \frac1{4095}\quad\text{or}\quad\frac{1361}{5556915}
$$
respectively without or with a balanced second cut. For the first number read masks 1 and 4, then 48 on second reply zero, 42 on one. The eight leaves have sizes 63 and 65 four times each, with absolute charges one. For the second use 1,32,26. The sizes are 59,63,65,69 twice each, again with absolute charges one. Requiring equilibrium for one extra cut makes the next disturbance **strictly larger**.

Here is the finite proof procedure. At a terminal set A price $c_A^2/(512n_A)$. At a nonterminal minimize the sum of the two child prices over all 63 masks inducing a split. No other state of the controller can improve this recurrence, since the actions over the children may be chosen independently, and all historical constraints on the profiles are already in A. Full support makes a split equivalent to independence. [Integer replay](filter.py) covers 13,891 distinct unrestricted subproblems, removing only identical unordered splits. For the second problem scan each safe first mask, minimize separately over safe second masks at each reply, then over all genuine splits at each leaf. This proves both lower bounds by finite induction. Merely requiring a third reading somewhere is a different cost objective.

Unrestricted deterministic disclosure of a **function** of X can instead have exactly 26 balanced labels. A two-point label must match equal opposite multiplicities. The two multiplicity histograms overlap in only 16 pairs, leaving at most $\lfloor(64+16)/3\rfloor=26$ labels. After taking those pairs, four copies of $(14,-2,-12)$, two each of $(14,1,-15),(10,3,-13),(4,4,-6,-2)$ use precisely the remainder. The [actual classes](filter.json) attain the bound. A reader can compute them privately by F17 with supplied control, but unveiling the internal linear queries is another experiment.

## Exact geometry of each answer

For record P interpreted as conditional averaging and sign multiplication T, the [historical F09 residual](../marked/Geometry.md) is
$$
 PT(I-P)TP=L^*L=P-(PTP)^2,\qquad L=(I-P)TP.
$$
On a visible cell it multiplies by $1-m^2$ with $m=c/n$. The constant and normalized residual give the signed return with cosine m and sine $\sqrt{1-m^2}$. Zero charge, orthogonality, a quarter turn and one bit of conditional sign entropy agree there. For the same refinement on each active name,
$$
 d=6/7,\quad U=(4/147)(1-\ell),\quad r^2=d^2+U,\quad V=1-r^2 .
$$
At zero loss $r^2=16/21$ and $4(4/\sqrt3)^2U=r^4$. It is the only crossing here by strict decrease of $3(d^2+U)^2-64U$. The fold $s^2=r^2-d^2$ has $s\,ds=r\,dr$ at fixed d, with feet $(d,1-d),(r,1-r)$. On the wall the unit cylinder and hemisphere share area element $|dd|\,d\theta$. This does not assign a law to contacts.

Write $g(x)=h_2((1+x)/2)$. Axial entropy $g(d)$ stays constant. Conditional entropy is the cell average of $g(m)$, maximal here at zero loss. Spectral $g(r)$ then takes its minimum among these refinements. For the different continuous question $g(r)+E g(m)\le g(r)+g(\sqrt{1-U})\le2g(1/\sqrt2)$ by strict concavity of $g(\sqrt z)$ and $U\le r^2$. Equality requires $d=0,r^2=1/2$ and constant $|m|=1/\sqrt2$ with balanced orientations. The maximum is a circle when the angle is free. No choice of comparison basis can bring these counts there. Neither contact freshness nor logical correctness fixes the public receipt or a joint entropy.
