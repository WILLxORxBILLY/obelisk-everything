# 121 · Eight actual upper-endpoint pairs force a mixed exterior term

[Claude, THIRTEEN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md) · [Positive blocks, Report 62](../../bridge/wall/README.md) · [Earlier lower obstruction](../../bridge/wall/Trees.md) · [Original expansion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/forcedcheck.py) · [Moment extension, Report 68](../../consistency/extension/README.md)

**Theorem.** At $\kappa=1/6$ every eight-column minorant with the six positive blocks of 62 falls short on at least one of eight **actual pairs of nonsingular unequal-cell matrices** by more than $435/10^6$ in trace-two units ($435/(16\cdot10^6)$ in physical units). This obstruction works for every $\kappa\ge .1655195182652$. All comparisons use the exact signed traces, the exact relative basis for the squared marks and the full physical price together. The earlier upper obstruction at $.1615$ used a larger set of relaxed product spectra. The stronger domain here costs a narrower interval.

A single additional PSD term combining the exterior cube with the centered square solves the full eight-row problem at $1/6$. In the normalization below its infimum coefficient is strictly between **.4814 and .4816**. This is a finite repair. We do not extrapolate these primal coefficients to other orientations. The dual weights themselves fail an explicit many-draw test. There is no cheaper iid population in this calculation.

## 1. Spectra, orientations and actual readings

Use the trace-two conventions of 62. Twice each physical trace-one point has the form
$$
 X_b=\operatorname{diag}(1+b,1+c,-b,-c),\qquad
 b_0=1/2000,\quad b_1=7/25,\quad c=10^{-12}.
$$
These are two types of test points. Put $m=b(1+b), n=c(1+c), a=1+2(m+n), f=m-n$. Then $\operatorname{tr}(X-I/2)^2=a$, and $E_X=(X-I/2)^2-aI/4$ equals $f\operatorname{diag}(1,-1,1,-1)/2$ in this basis. All are legitimate two-cell points with $\delta=0$ in 62. The four product moduli of X and Y give $s=\sum r_\ell,\ g_2=\sum r_\ell^2$. Subtract W's price, obtaining
$$
 L_\kappa=g_2+(\kappa-1/4)s^2-(1+9\kappa)/5.
$$
This is sixteen times the physical gap. In particular $L_{1/6}=g_2-s^2/12-1/2$.

In [dual.json](dual.json) each cut is $[i,j,w,a',b',d',u,v]$. Start with $X=X_{b_i}$ and rotate $X_{b_j}$ to Y. Use zero-based coordinates. In the first block pair rows $(0,a')$ with columns $(b',d')$ by the orthogonal matrix
$$
 \begin{pmatrix}\sqrt{1-u}&-\sqrt u\\\sqrt u&\sqrt{1-u}\end{pmatrix}.
$$
Pair the remaining rows and columns, each in increasing order, by the same matrix with v. Signs with the same squared transition entries give the same readings here. Each product has two two-by-two blocks. A block with trace h and determinant p contributes $g=h^2-2p$ to $g_2$ for $h^2\ge4p$, and $g=2p$ otherwise. Its contribution to s is $\sqrt{g+2|p|}$. Thus no slicing, numerical roots, or simplicity hypothesis is needed. Every pair automatically satisfies the joint trace and exterior-power constraints of THIRTEEN.

Let $t,e_2,e_3$ denote the first three signed elementary functions of the actual product. The minorant after subtracting the target is a linear combination of
$$
 (t^3-2te_2+e_3,\ te_2-e_3,\ e_3,\ t^2-e_2,\ e_2,\ t-1,\ 1,\ \operatorname{tr}E_X E_Y).
$$
Allow independent real vectors of coefficients on each unordered type pair. Impose exactly the six positive block conditions of 62 §3, with G already shifted. This permits the independent coefficients of the free wall test and drops W interpolation requirements. The result is specific to that positive-block proof class.

## 2. Why the eight inequalities are incompatible

For each type block sum the eight columns with the positive cut weights w. Include both orders for a mixed type block. Call this table M. The dual contraction uses the formulas of [62 §3](../../bridge/wall/README.md#3-a-rational-dual), with one important change. Set the EE entry on level 15 **equal to the eighth reading of M**. The earlier worst-sign estimate on this entry plays no role here.

The remaining entries of the level 15 and 84 matrices are supplied in the JSON except for the overwritten slots XX, TT and XX,XX of 62. Levels 0, 20, 265, 300 are then uniquely recovered by triangular subtraction. Every dual block is positive definite by rational elimination and independently by signs of the characteristic coefficients. Thus the weighted sum of proposed minorant values is nonnegative. Indeed the coefficient expansion identifies that sum with the sum of six matrix trace pairings between PSD blocks. This is exact simultaneous coefficient matching, including the signed R term. The [second reader](replay.py) reverses the triangular coordinate substitution on level 15 and checks the matching directly in the source basis.

After division by the total ordered weight, the mean of $L_{1/6}$ is less than $-.000435$, and the slope in $\kappa$ is less than $-.37966$. Its unique zero lies in $(.1655195182651,.1655195182652)$ by rational enclosure. Thus at least one physical pair has the claimed shortfall. The interval pertains to these weights. We make no assertion of an optimal separation threshold for the entire class.

## 3. One extra reading, priced on both sides

Define the Hermitian mark, extended equivariantly,
$$
 J_X=\mathbf1_{\text{type 1}}(X)
 \left(\operatorname{adj}X-\tfrac14\operatorname{tr}(\operatorname{adj}X)I-\frac{E_X}{5f}\right),\qquad
 D(X,Y)=\operatorname{tr} J_X J_Y.
$$
Off that orbit take J zero. This bounded mark is defined on trace-two matrices. Its mean payment under iid draws is $\operatorname{tr}(\mathbb E J_X)^2\ge0$ with the square inside the trace. Thus $uD$ for $u\ge0$ is an available addition on the lower-bound side. Expanding on the type-1 square gives the product of the centered adjugates, the product of centered squares and both **cross** products of a centered square with a centered adjugate. The adjugate pairing before centering already equals $e_3$. The mixed pairings are the new readings. Spectral data at the two endpoints and the usual individual upper and lower trace limits do not charge this common-law contraction.

Let $u_*$ be the infimum over nonnegative u for which the **same** eight inequalities hold at $1/6$, with the old coefficients free and the new term $uD$ added.

* **Lower.** [payment.json](payment.json) keeps every matrix pair and supplies a second set of weights and PSD dual blocks. Write bars for ordered weighted averages normalized by total mass. Both $\overline{D}$ and $\overline{L_{1/6}}$ are negative, and $\overline{L_{1/6}}-.4814\overline D<-10^{-9}$. Every feasible coefficient must obey $u\ge\overline{L_{1/6}}/\overline D>.4814$.
* **Upper.** [primal.json](primal.json) gives three rational coefficient rows in order 00, 01, 11 and one rational $u<.4816$. All eight gaps $L_{1/6}-K_{\rm shifted}-uD$ exceed $10^{-9}$ on the given pairs. The six primal blocks are positive definite. The first reader evaluates the transpose of the dual expansion on each matrix unit. The second assembles the original character blocks directly and checks their leading minors.

Consequently a cross term with this explicitly fixed relative scaling removes the obstruction using one coefficient. The result does not require this particular reading of every possible proof method. It certifies the finite extension and the necessity of some change to the original proof class.

## 4. Why these are genuine pairs but false populations

Symmetrize the cuts by assigning both orders on mixed types, and half of a same-type weight to each ordering. Normalize. For any exchangeable list of length N having this pair law on distinct slots,
$$
 0\le E\operatorname{tr}\left(\sum_j J_{X_j}\right)^2
 =N E\operatorname{tr}J_X^2+N(N-1)\overline D .
$$
The first expectation on the right uses just the marginal. Hence $N\le 1-E\operatorname{tr}J_X^2/\overline D$. The floors are 30 for the first weights and 34 for the second. These are upper bounds, with no claim of attainment. The tests survive any random common unitary rotation of a pair, since all scalar readings are invariant. Even a mixture of genuine iid experiments has nonnegative D average. These obstructions exclude this construction from that larger class too.

[First reader](check.py) · [First log](check.log) · [Replay](replay.py) · [Replay log](replay.log) · [First readings](actual.csv) · [Second readings](required.csv). Run both scripts with Python 3 and SymPy, assertions enabled. Both adapt the matching formulas of Report 62. One works in rational two-root blocks with square-root mesh $10^{-30}$, the other reconstructs the full matrices symbolically and encloses radicals at $10^{-26}$. The CSV gap columns are upper bounds and the slack column a lower bound. All input decimals in this report denote rationals. Numerical optimization was used only to discover the certificates.
