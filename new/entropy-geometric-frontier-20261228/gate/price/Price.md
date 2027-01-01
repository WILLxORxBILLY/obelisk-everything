# What target occupation knows about the sign

[Gate and chart data](charts.json) · [All 44 histories](prices.json) · [Proof controls](price.py) · [Log](checked.log) · [Source digests](pins.txt)

## The moving target has a graph of its own

After any needed preparation in the [actual gate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8dfdc649bb62e8e2a3e82062dee3bf76f96f97f0/new/joint-acquisition-frontier/NINE-ROLE-JOINT-GATE-20270101.md), the target $x$ hits just $A,C$ among the five axes. Write $ij=i+j$ for an edge. Then $z=x+AC$ is silent to every axis, and the target always has the form $z+y$ with the same $z$. The readings against the fixed axes and between any two captured target grades equal the readings of their $y$ values by bilinearity and alternation. Thus these comparisons descend even if $z$ is hidden. This calculation confers no ability to identify or transfer a resident.

A singleton $i$ hits just the other axes. Edge $ij$ hits just $i,j$. Hence the $y$ values alternate between incident edges and singletons on successful writes. On a closed trajectory the successful actor word has the following invariant. Its sign relative to grouped squares equals $(-1)^k$ where $k$ counts changes of **singleton** along the cyclic sequence of singleton visits. Indeed, rotate the word to start on a singleton. Cyclic rotation preserves parity because every multiplicity is even. A stay $i,ij,i$ emits $j,j$ and a change $i,ij,j$ emits $j,i$. Remove the adjacent squares and swap each changing pair once. The remaining walk now groups into squares including its closing pair. This proves the formula for any chart with these edge transitions, even counts and pairwise anticommuting actors under the supplied signed lift.

If each participating actor occurs twice, each change uses both copies of its departing actor over the cycle, one on exit and one on the previous entrance. No departure can repeat. There is a change here because a constant singleton never emits itself and belongs to the four used actors. Thus $k$ is exactly the number of distinct singleton labels. Among four visits, a negative sign means multiplicities $2,1,1,0$ up to permutation. A single scalar detects this, the sum of squared singleton counts being six. Even if one pools all target grades without timestamps, the full squared-count sum is ten precisely for a negative word, thirteen if also counting the refusal. These last two equivalences are finite lemmas on the 44 words verified by listing every multiset permutation, retaining exactly legal paths. An order-blind **actor** histogram misses the sign. Obtaining the **target** histogram requires seeing intermediate states.

## The entropy locus after the halves have been separated

Now require a distinct first four successes. In the incidence picture each history is two paths from $AC$ to $BD$, the second read backwards,
$$
 AC\ \longrightarrow\ R\ \longrightarrow\ RS\ \longrightarrow\ S\ \longrightarrow\ BD,
 \qquad R\in\{A,C\},\quad S\in\{B,D\}.
$$
The attempted E at $BD$ refuses. The [joint supplement](https://github.com/WILLxORxBILLY/obelisk-everything/blob/40fa2e77f9288faac73d25504a345b3588a7a494/new/joint-acquisition-frontier/NINE-ROLE-HISTORY-FIBRE-20270101.md) gives all sixteen ordered pairs of paths and their parity. Encode each middle grade by $(r,c)$, row and column signs positive for A and B respectively. Set $Y=rc$. The signed prediction $\sigma$ of a block is the product of its two $Y$ values. Use $r$ for a row bit and $r_{\rm geo}$ for the folded radius below.

**Declared visit experiment.** Credit each actual middle visit once (successful cuts 2 and 6), associating the same block sign to both. Retain only the selected reading of that visit. In particular the other half, the pairing and chronological position are omitted from this record. Credit presupposes acquired grades and a sign to score against, even if only retrospective algebraic prediction. Retaining both checkerboard readings together instead determines $\sigma$ with certainty. No random choice of a half is needed.

Write $p_{rc}$ for relative visit counts and $m_{rc}$ for the cell mean of $\sigma$. Then the **exact feasible body** of empirical limits is
$$
 p_{rc}\ge0,\qquad\sum p_{rc}=1,\qquad |m_{rc}|\le1,\qquad
 \sum p_{rc}\,rc(1-m_{rc})=0.
$$
Every negative block has one visit of each checkerboard sign. Conversely pair the negative portions $p_{rc}(1-m_{rc})/2$ across the two checkerboard classes, which is possible exactly by the equation. Put the remaining portions into positive paths that retrace themselves. Rational data can be cleared to integer counts, doubling if needed for loops. For real data on the resulting finite word list, concatenate stages of length $j$ rounding each word allotment to within one. The cumulative error is $O(j)$ in $\Theta(j^2)$ blocks, and even the last incomplete stage is negligible. This proves feasibility if arbitrary legal words can be concatenated. It does not issue them.

Let $u=\sum p_{rc}rc$ and let $\delta$ be the negative fraction of the blocks. One has $0\le\delta\le1-|u|$ sharply, since the smaller checkerboard cell limits pairing. Retaining only $Y$ gives
$$
 m_y=1-\frac{2\delta}{1+yu},\qquad
 U_Y=4\delta-\frac{4\delta^2}{1-u^2}.
$$
Omit unoccupied cells and set $U_Y=0$ for $|u|=1$. At zero axial bias $\delta=1/2$, so $U_Y=r_{\rm geo}^2\ge2/3$. Even the limiting $1/2$ equilibrium is excluded under this reading.

**Sharp balanced checkerboard maximum.** At $\delta=1/2$ the positive blocks have checkerboard mean $2u$, and negative blocks have checkerboard mean zero. The chain rule gives $C_Y=3/2+g(2u)/2-g(u)$. Put $y=u^2$, $v=(1-2y)/(1-y)$ and $\psi(x)=\sum_{j\ge0}x^j/(2j+1)$. Then the maximum of $g(\sqrt v)+C_Y$ occurs precisely at the two choices of $u$ with
$$
 \psi(v)=(1-y)^2[2\psi(4y)-\psi(y)],\qquad 0.21288310<y<0.21288311 .
$$
The left side minus the right side is the derivative in $y$ multiplied by $2(\ln2)(1-y)^2$. The left side decreases from infinity. The right side increases to infinity. Indeed the coefficients of $2\psi(4y)-\psi(y)$ are $c_j=(2\cdot4^j-1)/(2j+1)$, with $c_j>2c_{j-1}$ for $j\ge1$. Multiplication by $(1-y)^2$ thus leaves positive coefficients. The bracket follows from the first 180 terms and the tail bound $x^{180}/[361(1-x)]$. This is about 1.15425 bits at $r_{\rm geo}^2\simeq0.72954$, strictly below the original balanced equilibrium maximum. This claim fixes zero axial bias.

**The missing coefficient.** At uniform middle occupancy the exact feasible body reduces to
$$
 m_{rc}=w+a r+b c,\qquad |w|+|a|+|b|\le1 .
$$
Indeed the sole missing coefficient in the four-character expansion is $rc$, by the displayed cancellation, and the bound is the largest absolute cell mean. Orthogonality here is cancellation of four finite sums. Under the F09 conditional record calculation,
$$
 U_{\rm full}=1-w^2-a^2-b^2=U_{\rm row}+U_{\rm col}-U_{\rm empty},\qquad
 U_Y=U_{\rm empty}=1-w^2.
$$
Here “full” means both coordinates of **one** middle visit. The erased quantities are the normalized signed prediction defects. The geometry uses this same empirical record.

**Same grade counts, entire equilibrium section.** In a group of four blocks use each middle grade once as first middle. On one row repeat it on the second half, and on the other switch column. Thus each second middle occurs once too. This balances $\sigma$ in each group. Interchange rows to reverse the prediction. Use the variant positive on A exactly $\lfloor j(1+x)/2\rfloor$ times through group $j$, by first differences, for any $0\le x\le1$. Every completed group has identical target occupation and identical actor counts. The row alone, read by the unchanged A actor at a middle cut, now gives the two limiting biases $\pm x$. Hence
$$
 d=0,\qquad U=r_{\rm geo}^2=1-x^2,\qquad C=g(x),\qquad S_{\rm spectral}=g(\sqrt{1-x^2}).
$$
The conditional maximum, spectral maximum and maximum of their sum occur respectively at $x=0,1,1/\sqrt2$. In the last case integer square comparisons suffice to compute the floor. The displayed family is a countermodel to selection by grade occupancy. A fixed sign read through the complete chronological record has zero conditional entropy. A physical anchored read remains a separate operation.

## Where the price argument applies

The [participation–price proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/40fa2e77f9288faac73d25504a345b3588a7a494/new/joint-acquisition-frontier/PARTICIPATION-PRICE-20270101.md) concerns a supplied valuation with two independent draws, conditional signs and radii. We evaluate that functional on counts only as a mathematical diagnostic. Its optimized signs differ from the block sign variable. Let $S_0$ be the collision fraction and $Q$ the ordered hit fraction. At $\beta=7/50$ the optimized signed costs for fixed squared radius two and for projection radii are
$$
 L_2=\beta+4 S_0+(5-2\beta)(1-S_0-Q),\qquad
 L_0=3-2\beta-(1-2\beta)S_0-(2-2\beta)Q.
$$

For a class-uniform census with mass $t$ on the five axes and the remainder on the ten edges, [Report 125](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9f4fcd880d0dee715d0aca6818236e1c5b74b3f8/new/open-exploration-20261228/finster/closure20/complement/README.md) gives the free optimum
$$
 \frac{658}{375}-\frac{208}{375}\left(\frac{3t-1}{2}\right)^2+
 \min\{0,t(60-73t)/50\}.
$$
The complete-pair output map $f(t)=4t(1-t)/(3-2t+3t^2)$ multiplies the distance to $1/3$ by $|3-5t|/(3-2t+3t^2)<1$ for $t>0$. It sends all inputs below $1/2$. The correction above the switch $60/73$ increases when moving down toward the switch and otherwise stays zero. Thus any positive retained fraction of new output strictly **increases** the optimized price except at the fixed points. This is the anti-Lyapunov result. The gate updates one target reversibly. It neither retains all parents and children as an inventory nor generates the exchangeable classes. In particular the rank-four participation test of Report 38 needs its own process and strict $3/4$ service floor alongside the growth test. The rank-six-and-up $2/3$ floor refers to the corresponding full birth families.

## Sharp prices at the gate

For the distinct-prefix histories count each successful target arrival once ($N=8$) or include the refused arrival at $BD$ ($N=9$). Installation, reversal of installation and any preparation are not among these target visits. The axis fraction is $4/N$. In order $A,C,B,D$ the singleton counts per block are twice the row and column marginals of $p$. The $AC,BD$ counts are $1,N-7$, and the four cross-edge counts are $2p_{rc}$. Let $h=\sum p_{rc} r$, $k=\sum p_{rc}c$, $J=h^2+k^2$. Squaring and summing gives
$$
 N^2 S_0=6+(N-7)^2+3J+u^2,\qquad N^2 Q=22+8(N-6)+2J-2u^2 .
$$
For the second identity, write $n_i$ for singleton counts and $d_i$ for weighted edge degrees. The ordered hit numerator is $16-\sum n_i^2+2\sum n_i d_i+\sum d_i^2-2\sum_{\rm edges} n_{ij}^2$ by incidence. Thus even the two scalars $S_0,Q$ determine $u^2$ by eliminating $J$.

Throughout this family **the free-radius minimum is exactly $L_0$**, proved below. Subtract the corresponding value at uniform middle occupancy. The differences times $N^2$ are
$$
 -\frac{58}{5}J+\frac{218}{25}u^2 \quad (L_2),\qquad
 -\frac{28}{5}J+\frac{68}{25}u^2 \quad (L_0).
$$
For either expression $-aJ+b u^2$ the exact range at given $\delta$ is
$$
 [-a-(a-b)(1-\delta)^2,\ b(1-\delta)^2].
$$
Indeed $|h\pm k|\le1\pm u$ gives $J\le1+u^2$. Take $u=1-\delta$, with one row pure for the lower bound or both marginal biases zero for the upper. Interpolation preserves feasibility and spans the interval. At uniform middle occupancy $L_0$ is $81/50$ for successful arrivals and $134/81$ including refusal. Both stay fixed across the whole equilibrium section above.

**Radial certificate.** Use the [Mark 24 kernel](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6727a1458da266be12b495abdffc410d06424a48/new/open-exploration-20261228/finster/joint/mark/README.md#3-the-sharp-radial-switch-at-a-given-axis-law). At squared radius $1+x$ the sign penalty above the optimized signed average is a sum of squares. After dropping it, the increase over $L_0$ times $N^2$ is
$$
 \beta\left(\sum n_i E_i x\right)^2+
 2\sum_i n_i(N-D_i)E_i x
 -\sum_{i\sim j}n_i n_j E_{ij}\min(1,xy),
$$
where now $i,j$ index all ten grades, $D_i=\sum_{j\sim i}n_j$ and the last sum is ordered. It suffices to exhibit positive $v_i$ with $2(N-D_i)v_i\ge\sum_{j\sim i}n_j v_j$. Indeed
$\min(1,xy)\le\sqrt{xy}\le(xv_j/v_i+yv_i/v_j)/2$.
The first square then forces all occupied radii to be projections at equality, with balanced signs in the valuation.

Order grades as $A,C,B,D,AC,BD,AB,CB,AD,CD$. For pure middle $AB$, take
$$
 v^{(8)}=(3,3,3,3,2,2,4,5,5,1),\qquad
 v^{(9)}=(3,2,4,3,2,2,5,6,6,1).
$$
Permute rows and columns for the other three pure middles. Take their $p$ mixture. For the finite verification write $F(n,v)_i=2(N-D_i)v_i-\sum_{j\sim i}n_jv_j$ with $N=\sum n_i$. By bilinearity it is enough to verify $F(n_j,v_l)+F(n_l,v_j)\ge0$ componentwise for the ten unordered pairs of pure middles including repetitions. The integer checks are in `certfamily` in [the replay](price.py).

## The same growth operation can reverse direction

Collect the target records and **only as a diagnostic** apply one round of positive pair production to that list. The output for a hit is the XOR of the two projected labels because the common $z$ cancels. This costs a new join. It is not another target write. For the following successful words insert the E refusal after letter four.

* Hit clock. Both `ABCDBADC` and `ABCDDCBA` have positive sign and the same actor counts. The exact changes of the free optimum are respectively $-121/32400$ and $509/10000$. The fixed-radius changes are $-323/16200$ and $659/10000$. The outputs pass the radial certificate with vectors $(1,1,1,1,1,1,1,1,1,1)$ and $(2,3,3,2,3,3,2,2,1,2)$.
* Attempt clock. Both `ABCDBCDA` and `ABCDDABC` have negative sign and $S_0=13/81,Q=48/81$. Even their starting prices coincide. Their fixed-radius increments are respectively $-109/5400$ and $401/5400$.

All values use captured target grades conceptually, with counts verified against the installed matrices. No assumption that an attained occurrence is equally likely has entered the gate. The only independent draws in this appendix are inside the separately supplied valuation.

Run `bash verify.sh` for the finite arithmetic. `bash verify.sh --full` also checks pinned input bytes and extracts the 270 chart records afresh. Each row of [prices.json](prices.json) is indexed by successful word, then hit and attempt exposures, and lists sign, collision numerator, hit numerator, fixed price, projection price and their changes after one diagnostic join. Entries called projection price make no claim to be free optima outside the proved cases.
