# 113 · A relative stopping rule on the actual price

[Compact problem and variance, 72](../../consistency/charge/README.md) · [Strict insertion, 34](../../boundary/probe/README.md) · [Cloud coercivity, 107](../../oneside/jets/README.md) · [Constrained rounding, 99](../../assembly/global/README.md) · [Absolute test, 94](../../population/scalar/README.md) · [Polynomial test, 108](../../oneside/minorant/README.md)

**Theorem.** The unrestricted W/D sign **and equality** conjecture is equivalent to passing the following tests at some finite level. The second test uses a pivoted part of the actual price table. It allows an error proportional to the *next squared pivot*, however small. No fixed spectral separation, polynomial degree, cap on physical norm or auxiliary pair law is needed. We have not shown that a level passes.

On compact Z use $K,I$ of [72](../../consistency/charge/README.md). Write $K(x,q)=\int K(x,y)dq(y)$. For a scalar $c\le0$ put $G=K-c\mathbf1\mathbf1^\top$. Use ordinary Euclidean Gram vectors v when G is PSD. A pivot means distance to the **linear** span of previous vectors, with the first pivot equal to length.

## 1. Two finite tests

* **Short.** Check lists through size 16. Require $I\ge0$, with equality only for W or D up to common unitary. Sizes through 10 follow from [23](../../joint/rank/README.md). It suffices to test strictly positive weights on distinct shapes with constant rows c, $G\succeq0$ of rank exactly size minus one. Indeed a nonunique minimizing weight vector in a flat direction splits into minimizing proper faces. A mixture using either model and having all rows c must be that model by 34. Apply this argument at the least offending size, including if the minimum is negative.
* **Long.** Choose integers $k\ge1,\ s\ge0$, and set
$$
 b=\min\left(1,\frac{1+16/(s+1)}k\right).
$$
Forbid the following finite system. Take 16 marked shapes and a probability q on at most $k+16+s$ shapes, possibly using some of the marks. On their union require $G\succeq0$ for some $c\le0$. In the order listed the marks must be greedy pivots, each maximizing residual length over the whole union. Write r for pivot 16. Require $r>0$ and
$$
 K(x_i,q)=c\quad(1\le i\le15),\qquad
 0\le I(q)-c\le b r^2 . \tag{1}
$$
When $b=1$ use at most 16 priced points. Thus the first long search has at most **32** shapes, including the unpriced witnesses. The first fifteen pivots determine a nonsingular $15\times15$ principal block. In particular the squared residual at y after those pivots is
$$ h_y^2=G_{yy}-G_{yA}G_{AA}^{-1}G_{Ay},\qquad A=\{1,\ldots,15\}. $$
In particular (1) forces
$$
 |K(y,q)-c|^2\le h_y^2[I(q)-c]\le b r^4 \tag{2}
$$
for **every listed y**, by orthogonality to the first fifteen. All constraints, including orbit membership, are semialgebraic over the rationals by 72. The generic degree-96 rank allowance in 108 alone was $\binom{113}{17}$ before any upper approximation. Here the allowance grows with requested *relative* accuracy. Neither count predicts the first successful level.

## 2. Necessity of a surviving system for any failure

Take a global offending minimum on compact probabilities. Then c is its price, all supported rows are c and G is PSD there by 72, since one can subtract the mass times the minimizing probability before testing a signed mass. These statements apply also to a finite minimizing list when every weight is active and the variations are confined to its support. The Gram feature is continuous on the compact support by the distance identity. Its mean vanishes.

If its rank is at most 15, Carathéodory gives at most **16** points with zero mean. If the compressed law is a model, every original supported row against it vanishes, by its zero Gram mean. Strict insertion forces the original support into the same model and its masses are uniform by the model table. In applying 34 on compact Z, rescale both arguments by homogeneity. The lower bound for the row is $\min_X\|z-t_z X\|^2/(200\ell)$ with the trace-four model points X and $\ell=3,7/2$ respectively, also at zero trace by continuity (approximate equal positive and negative trace magnitudes by increasing the positives).

Otherwise take sixteen greedy pivots. The maximum exists at each step by compactness. Apply 99 with projection onto the first fifteen, tests the constant and their fifteen G rows, and the constant upper envelope r for every residual. The rank allowance is 16. This gives (1). For the cap $b=1$ simply match the projected mean by Carathéodory. The residual mean has length at most r. The retained witnesses are still greedy on the reduced set. This argument works on singular supports too. In particular a smallest strict defeat of size above 16, optimized over its weights, produces this system at **every** level.

## 3. No false savings at arbitrarily small relative error

Suppose the conjecture holds and there are long survivors with $b\to0$. Pass to a weak limit of q. The bound $r^2\le\max K(y,y)-c$, (1) and $I(q)\ge0$ imply $-c\le b\max K(y,y)/(1-b)$ and $I(q)\to0$. Thus q tends along a subsequence to a model P. Every listed point approaches its anchor set **uniformly over the list**. Otherwise take a convergent subsequence of offending points, apply (2) and continuity of K on the compact square, and contradict strict insertion. The cloud masses tend to $1/N$ where $N=10,16$.

Here is the part that prevents collapse of the pivots. For any two listed shapes,
$$
 0\le\|v_z-v_y\|^2\le (172/25)\|z-y\|^2=:B\|z-y\|^2. \tag{3}
$$
Indeed [72 equation (1)](../../consistency/charge/README.md) applied to their equal mixture gives the upper bound $.215\|z^{\otimes2}-y^{\otimes2}\|_{HS}^2=6.88(1-(\tau zy)^2)$ after discarding the nonpositive terms. Use $1-x^2\le2(1-x)$.

For each mark y in a cloud let ρ be the conditional law of q in that cloud. Set $q'=q+\theta(\delta_y-\rho)$ with fixed $0<\theta<1/64$. Then
$$
 I(q')\ge \lambda\theta D_y,\qquad
 D_y=\int\|y-z\|^2d\rho(z),\qquad \lambda=10^{-7} .\tag{4}
$$
To check the constant, eventually each original cloud has mass above $1/32$, and all $t^2$ lie between $1/5$ and $1/2$. Pass to trace-four shapes by weighting by $t^2$. Those laws still converge to P since all points stay in shrinking clouds with unchanged compact cloud masses. Apply [107 (2)](../../oneside/jets/README.md) and multiply by $(E_{q'}t^2)^2\ge1/25$. Its squared error includes at least the conditional trace-four variance in this cloud, regardless of alignment. This variance is half the two-copy mean squared distance. Both conditional densities after tilting are at least $2/5$ times their original values. Unit normalization is 2-Lipschitz on vectors of norm at least one. Before tilting the conditional compact variance is at least $(\theta/p)(1-\theta/p)D_y\ge\theta D_y/2$ for cloud mass p. The product $.0005(1/25)(2/5)^2/8$ exceeds λ.

Conversely, independence, (2), Jensen and (3) give
$$
 I(q')\le (b+4\theta\sqrt b)r^2+B\theta^2D_y .
$$
Take $\theta=\lambda/(2B)$. Then $D_y\le 2(b+4\theta\sqrt b)r^2/(\lambda\theta)=o(r^2)$ uniformly. If two marks lie in one cloud their squared Gram distance is $o(r^2)$ by (3) and averaging through ρ. Greedy order gives distance at least r. So there must be sixteen occupied clouds, each with one mark. In this last case write $p_i$ for the corresponding q masses. Then
$$
 p_{16}r\le\Big\|\sum p_i v_{x_i}\Big\|
 \le \sqrt b\,r+\sqrt{B\sum p_iD_{x_i}}=o(r).
$$
The left inequality projects off the first fifteen marks. This contradicts $p_{16}\to1/16$. The argument proves finite stopping, **including** at the singular limit of the reference table where direct division by a limiting pivot would be invalid. It uses no differentiability of the spectral roots.

## 4. Cost of using the criterion

[117 §5](../reduce/README.md) improves b to $1/(N_{\rm priced}-15)$ without changing the proof of §3. In particular relative squared error $1/10$ needs 25 priced points plus sixteen marks. The first allowance, at most 32 shapes, need not succeed. A failed long test can have **positive** independent energy. There is no inference of an actual cheaper population from just the pivots.

[Elimination](check.py) · [Determinant replay](replay.py) · [Model pivots](greedy.csv) · [Initial search budgets](allocation.csv) · [Lean scalar lemmas](Relative.lean) · [Dependencies](lean.log). The convergence, geometry and compactness arguments above are written proofs.
