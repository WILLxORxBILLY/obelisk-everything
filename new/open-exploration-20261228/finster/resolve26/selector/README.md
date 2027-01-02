# 172 · A period-four winner at the crossing, and a reversal under mean trace

[Exact acquisition law](../../../beal/Proof.md) · [Decoder theorem 151](../../frontier24/beal/README.md) · [Full 42-ray theorem](../rays/README.md) · [Scalar controls](check.py) · [Data](period.csv)

## 1. What is forced

At $7/172$ fix the December 21 intersection experiment at $m=2$ and use h independent exact-mixture readings. Retain **only** their ordered final intersection dimensions. Assign one actual matrix deterministically to every record, using the **entire 42-ray family** of 170, including both parities, all admissible radii, repetitions and arbitrary dependence. Evaluate the physical independent-product price on two fresh records. There is no additional trace or norm weighting of the source distribution in this experiment.

**For every $h\ge15$ the minimizing site family is determined exactly as follows.** D permits either one parity. The letters indicate the geometric sites after trace normalization. Their weights are described below and are never exactly uniform at finite h.

| h modulo 4 | Trace one at each record | Only mean trace one | Fixed D minus W | Variable D minus W, leading term |
|---|---|---|---:|---:|
| 0 | W | W | $87/40$ | $252061/185420$ |
| 1 | W | W | $1863/40$ | $4943789/185420$ |
| 2 | D | D | $-5673/40$ | $-9629219/185420$ |
| 3 | D | **W** | $-57/40$ | $1650029/185420$ |

Entries are differences of best normalized prices multiplied by $49^h$. The variable-trace column has absolute error at most $2\cdot10^9/7^h<.001$. The signs are rigorous. Even with arbitrary radius adjustments the finite selector breaks the tie. Even with identical data changing the trace constraint reverses the answer in one residue class. The switch is a deterministic consequence of the selector and hypotheses. It does not imply a period in physical time.

## 2. What is supplied

Use the original F8 comparison, F18 acting on the whole first-member span, four-bit independent uniform actors including zero, independent request count from the positive mixture and fresh blocks. By [151 §1.1](../../frontier24/beal/README.md) the three record probabilities are $(3,3,1)/7$. All history weights are positive multiples of $1/N$, $N=7^h$. One numerator is one and all others divisible by three. The grouping theorem [151 §4](../../frontier24/beal/README.md) ensures that on $k\le h+1$ bins any such total integer allocation with a single bin congruent to one modulo three and all others zero modulo three is realizable. The threshold here is sufficient. We do not assert minimal h. The supplied embedding, pricing and source rules differ from sampling arbitrary frames or using an extra random decoder. The unrestricted joint variational problem has no constraint of finite record denominators.

## 3. Why no other labels or radii help

Write $c=47/50$, $\beta=7/50$. Fixed W and D assignments from 151 have excess less than $200/N^2$ (see below). Consider any competitive law. If any trace is nonpositive, the positive traces have total original probability at most $1-1/N$, so the 170 reduction gives price at least $c/(1-1/N)^2$, impossible. Let t be trace and $H=E t^2=1+V$. By 170, $cH^2\le c+200/N^2$, whence $V=E(t-1)^2\le110/N^2$. Each $|t-1|<.001$ as $N>4\cdot10^{12}$. Under the trace-square probability $\mu$ every record has mass at least $.99/N$. The normalized shape cost is still at most $c+200/N^2$.

From (1) of 170, the probability of different families plus the within-family expectation of $(x-1)^2+(y-1)^2$ is at most $6250\cdot200/N^2$ because $x^2 y^2\le25/4$. Different families alone would cost at least $.99/(2N)$ in this probability, impossible. Only one family occurs. Write $u=x-1$. Then every $|u|<.01$ and $E_\mu |u|\le1120/N$. Replacing all radii by nominal values changes the scaled price by at most $500 E_\mu |u|$. Indeed in this square each coordinate derivative of the determinant term has modulus below 10 and that of the unclipped angular expression below 100 by the denominator formula in 170 ($|o|\le5/2$). Clipping preserves the Lipschitz bound. The nominal price is $c+\alpha\sum_i(q_i-1/k)^2$ for the label masses q under $\mu$, with $(k,\alpha)=(10,8)$ or $(16,10)$. Thus each $|q_i-1/k|<.001$.

**Exact radial optimality, even for separate radii on a single label.** Write a for the nominal squared radius (2 or $5/2$). The graph of orthogonal axes or distance-two signs has respective degree $m=8,10$, nominal dot $o=0,1/2$, and let $\theta=17/40,67/150$ respectively. The expectation of the determinant term is bounded below by its tangent at nominal radius since $E(a/x^2-1)$ is nonnegative and convex. On a same-label pair the angular term $a(1/x+1/y)^2$ is convex too. On graph edges the angular term obeys
$$
 \frac{[H_{xy}]_+}{x^2y^2}\ge 2(a+o)\big(\theta(u+v)+.4|u+v|\big),\quad v=y-1,
$$
since the hinge numerator is $2(a+o)(u+v)$ plus a nonnegative quadratic form and $(1.01)^{-4}\ge\theta+.4$. Other angular costs are nonnegative and vanish nominally. The sum of the linear coefficients per slot at uniform masses is exactly
$$
 -2\beta a(a-1)-4a/k+2(a+o)\theta m/k=0 .
$$
Perturbing the masses costs at most $2(4a+2(a+o)\theta m)\cdot.001 E|u|<.1 E|u|$. Meanwhile every ordered edge is in the same positive number of triangles by symmetry. Under uniform labels, sample a uniform triangle and independent conditional radii. The inequality $2|u|\le |u+v|+|u+w|+|v+w|$ shows that the conditional edge average of $|u+v|$ is at least two thirds of the uniform vertex average of $|u|$. Actual edge weights are at least $.98^2$ times uniform, and vertex weights at most 1.02 times uniform. Thus the absolute-value payment is at least
$$
 .4\cdot 2(a+o)\cdot .98^2 (m/k)\cdot(2/3)E|u|/1.02>.4 E|u|.
$$
The expectation on the right is under $\mu$. Restoring the trace factor preserves strictness. Any optimizer therefore uses **only nominal radii**.

## 4. Discreteness, trace adjustment and cost

Let p now be the original label masses and $\delta_i=p_i-1/k$. For the fixed-trace case the excess is exactly $\alpha\sum\delta_i^2$. Write $(N-1)/3=kb+r$ with $0\le r<k$. The unique multiset minimizing the squared deviation consists of r copies of $3b+3$, one $3b+1$ and the rest $3b$, divided by N. This is the transfer-of-three argument of 151. It has
$$
 N^2\|\delta\|^2=U_k=9r+1-(3r+1)^2/k .
$$
Any other multiset costs at least one more unit of squared numerator norm, since the total is fixed.

When only the mean trace is fixed, Jensen within each label shows all its traces must agree at a minimum. Indeed reducing any second moment strictly decreases the cost $(c-\alpha/k)H^2+\alpha\sum_i(p_i t_i^2)^2$ since both coefficients are positive. There is a unique positive minimizing trace vector for each positive p by strict convexity and the mean constraint. At a zero coordinate transferring a small amount of trace from a positive one strictly helps. Equivalently solve
$$
 (c-\alpha/k)Ht_i+\alpha p_i t_i^3=\text{constant},\qquad\sum p_i t_i=1.
$$
Write $w_i=t_i-1$. For a competitive law $p_i>1/20$ by the q and trace bounds, hence $|w_i|\le50/N$. The centered masses $p_i t_i^2-H/k$ have magnitude below $6/N$ by the exact price. Consequently $|\delta_i|\le110/N$.

The excess is exactly $c(2V+V^2)+\alpha\sum_i(p_i t_i^2-H/k)^2$. Up to error $10^9/N^3$ it equals
$$
 (2c/k)\sum w_i^2+\alpha\sum(\delta_i+2w_i/k)^2 .
$$
Indeed the omitted inner residual $2\delta_i w_i+p_i w_i^2-V/k$ is below $14000/N^2$ in absolute value, and the two compared inner quantities have sum of magnitudes at most $250/N$. The V terms cost at most $(2\cdot16\cdot110\cdot2500+110^2)/N^3$. Completing squares gives lower bound $A_k\|\delta\|^2-10^9/N^3$ with $A_k=\alpha c/(c+2\alpha/k)$. For the balanced numerator multiset above, take
$$
 w_i=-\alpha(\delta_i-\|\delta\|^2)/(c+2\alpha/k).
$$
This has mean zero under p. Here $|\delta_i|\le3/N$, $|w_i|\le16/N$, $V\le256/N^2$. The same error budget holds including the shift from the square minimum. Explicitly $V^2\le256^2/N^4$, the inner residual is below $610/N^2$, the shift costs at most $16(2c/k+4\alpha/k^2)(5\cdot16\cdot9)^2/N^4$, and the same $250/N$ bound suffices. Thus the gap to any other multiset dominates both error bounds since $A_k>2$. This proves the exact optimizer classification. The fixed-trace minima per family are below $200/N^2$ above c, so the competitive comparison works separately in each family as well.

Finally $7^4\equiv1$ modulo both 30 and 48. Substitution gives the table by [rational replay](check.py). Reading h records costs at most $3h$ actor requests for the 151 selector, expected $240h/91$ requests and $180h/91$ changed subspaces per draw. Two fresh samples double these expectations. The residue computation takes polynomial time in h with O(h)-bit integers. A literal table lists $3^h$ histories, though a decoder can rank a record within a weight class and follow the greedy capacity allocation of 151 using polynomially many integer operations. Keeping the original record for both slots invalidates the product formula. The result neither asserts occurrence nor translates entropy into a clock.
