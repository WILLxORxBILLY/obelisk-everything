# 49 · An exact F18 separation in the mixed-radius cubic moment

[Experiment](../../../beal/Experiment.md) · [Frame transport](../../frames/README.md) · [Shared-count filtration](../../descent/mark/README.md) · [Sixteen comparison rows](../wide/Modes.obl) · [Cubic threshold](../wide/README.md) · [Direct walk](check.py) · [Graph replay](replay.py) · [Lean](History.lean) · [Rational ranges](ranges.csv)

## 1. A controlled test

At two pairs let $u$ run through all 16 binary profiles. The native comparison of u with the five members of the fixed frame gives five bits. As in [47 §6](../wide/README.md#6-a-sharp-limitation-on-the-actual-sixteen-rows) write $s_i(u)$ for the corresponding signs. Use these five signs divided by $\sqrt5$ in a common Clifford star. Define the label function
$$
 h(u)=(s_1-s_3)(s_2-s_4)/4 .
$$
It is supported on four profiles, two with value 1 and two with value $-1$. This is a declared mathematical probe of radius–orientation dependence. The original Beal experiment has no radius mark.

Use exactly the independent uniform F18 actors including zero, with count N independent of actors. Let T be the product of these transvections. Require the original exact two-pair law, equivalently $F(3/8)=3/28$ and $F(-1/8)=1/28$ for $F(t)=\mathbb E t^N$. Allow any a.s. finite count. In the size-weighted law $\nu$ choose a uniform profile u independently and mark its direction by $x=\rho h(Tu)$, $0<\rho\le1/40$. Thus $i=.2+x$ and $a=2/(1-i)$ are within Report 47. Return to the shape measure by $d\mu=(5/2)a^{-1}\,d\nu$. This normalizes even conditional on T, since every history permutes the labels and $\mathbb E x=0$. In every case $A=5/2$, $V=\rho^2/4$.

The ratio $B_3/V$ of Report 47 has these **sharp ranges**, taking an expectation over retained context where applicable.

| History protocol for the two slots | Range | Sufficient test $B_3/V\le1/1300$ |
|---|---|---|
| Independent counts and independent actors | $\{27/49000\}$ | Pass |
| Shared count, conditionally independent actors | $[364617/200704000,99/28000)$ | Fail |
| One common retained history | $(242/6125,36/875]$ | Fail |

The slots always have independent starting profiles. The first row prices independent samples from the averaged measure. The second and third give averages of measurements on conditional measures. They use different couplings with the **same** one-point law. The threshold applies to each individual law or, by averaging the inequality, to these conditional averages. **All actual prices are strictly higher than the crossing**, even conditionally. The failure only concerns how much a lower bound sees. No extra execution, retention or resampling rule is asserted.

## 2. Proof and exact endpoints

The products of signs are characters because the comparison is bilinear. The five single signs are the edges from vertex 0 of $K_6$, and their ten pair products are the other edges. A uniform actor on the nonconstant characters has transition $P=I/2+A/16$ where A joins edges sharing one endpoint. This follows from [the native frame calculation](../../frames/README.md) or by direct transvection enumeration. The alternating four-cycle h has incident coefficient sum zero at every vertex, so $Ah=-2h$ in character coordinates and $Ph=(3/8)h$. The kernel $K_3$ under uniform labels is diagonal with values $a_1=16/875$ on spokes and $a_2=6/125$ on the other edges.

Put $x_0=3/8,y_0=-1/8,z=5/8$. With fresh histories the conditional mean mark is $\rho F(x_0)h$ or $\rho x_0^n h$ at fixed count n. Hence the first ratio is $a_2F(x_0)^2$ and the second is $a_2 F(9/64)$. In a common history the four characters are permuted together, retaining orthogonality. Each starts outside the spokes and is in the spokes after n steps with probability $(1-z^n)/3$ by the two-class transition (2 of 16 actors enter and 4 of 16 leave). Inverting the actor order has the same distribution. The third ratio is therefore
$$
 a_2-(a_2-a_1)(1-F(z))/3 .
$$

For $t=9/64$ the exact range of $F(t)$ is $[121539/3211264,(3+8t)/56)$. For the lower bound interpolate on counts $0,2,4$ using
$$
 t^n\ge -17/28672+(1241/32768)x_0^n+(220825/229376)y_0^n.
$$
The [two checks](check.log) verify the first eight values exactly, with equality only on these counts. The absolute sum of all exponential terms at eight is below the magnitude of the constant, hence the whole tail is strict. The exact weights $(15,268,256)/539$ give equality. The upper bound follows from interpolation in t at $x_0,y_0$ as in [Report 29](../../descent/mark/README.md). For $n\ge2$ the error is $(t-x_0)(t-y_0)$ times the coefficient of degree $n-2$ in $1/[(1-x_0s)(1-y_0s)(1-ts)]$, which is strictly positive apart from that prefactor because $x_0>|y_0|$. Some mass must lie above one. The weights on $0,1,M$ solving the two moment constraints and normalization tend to $(3/56,1/7,45/56)$ as M grows, proving sharpness. Convex mixing fills the interval. At z the same open interpolation bound reverses and the maximum $4/13$ occurs on $0,2,3$ with weights $(3,24,64)/91$, independently verified in the [replay](replay.py). These are moment statements about selection, with no entropy or execution-cost identification.

## 3. Price check independent of the sufficient test

Fix any mixture of transported marks as above, including a single history. The direction marginal in $\nu$ is uniform, and the mark frequencies are unchanged. On equal directions
$$
 g(1)=2-i-j-\tfrac12(\sqrt{1-i}-\sqrt{1-j})^2\ge2-i-j-\rho^2 .
$$
Indeed the sum of square roots exceeds $\sqrt2$. After averaging, these pairs contribute at least $.1-\rho^2/16$ since either marginal conditional on equality still has mean mark .2. For a negative root mark, adjacent directions have probability $10/16$ and zero leaf displacement has probability $12/16$, so their intersection has probability at least $6/16$. The two orders combined have mass at least $3/32$ because negative displacement has probability $2/16$. Such pairs give
$$
 g(.2)\ge .04+.2\sqrt{(.8+\rho).8}-(.4-\rho)/2\ge\rho/2 .
$$
All other J contributions are nonnegative. Since $\mathbb E G=.1$, this proves $L-.94\ge (25/4)(3\rho/64-\rho^2/16)>0$. The proof applies to every conditional law before averaging. This is a test of joint sampling on a supplied geometry. It does not transfer the Finster objective to the Beal primitives.
