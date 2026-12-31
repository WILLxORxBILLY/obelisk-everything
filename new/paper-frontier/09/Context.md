# Three entries in an arbitrary exterior

Here is the dimension-independent step. A local Euclidean comparison alone would not justify appending the same arbitrary tail to both rows. Throughout, logarithms are natural. Write R for [Nguyen v1 (1.3)–(1.4)](https://arxiv.org/pdf/2612.40351v1#page=2), extended by zero at the origin. We use his random-order formula, strict concavity and ordinary permanent bound, together with [08's polar and grouping lemmas](../08/Cuts.md). None of the decimal estimates in Nguyen's stability results enter.

## The assertion

Let $u$ be a nonnegative triple of R-norm one and $m=\max u_i$. Let $h=(h_1,h_2)\ge0$ with
$$
 \|h\|_2\le1,\qquad h_1+h_2\le g(m),\qquad
 g(m)=\begin{cases}\sqrt2&m\le1/\sqrt2,\\
 m+\sqrt{1-m^2}&m\ge1/\sqrt2.\end{cases}
$$
For **every** finite exterior row v,
$$
 \boxed{R(h,v)\le R(u,v).}
$$
The hypograph constraint is convex in $(u,h)$ on the unit cube because g is concave and nonincreasing. This permits interpolation of finitely many transports. Without the sum constraint, take $u=(1,0,0), h=(1,1)/\sqrt2,v=(1/\sqrt2)$. The left side is $6^{1/3}/\sqrt2$ and the right side is $\sqrt{3/2}$.

## Optimizers flatten on appending exterior weights

For a positive row x on its support let q maximize $\Lambda(q)+q\cdot\log x$. Each positive coordinate has positive marginal by [06's small-mass insertion](../06/Row.md). Let $B_i(q)$ be the mean log suffix mass starting at i. Then
$$
 x_i/R(x)=q_i e^{-B_i(q)},\qquad \partial_i\log R(x)=q_i/x_i .
$$
The first identity is the first variation from [08](../08/Cuts.md). For the second, sandwich the increment by evaluating at the old and new maximizing probabilities, which vary continuously by uniqueness and compactness. Order is preserved by rearrangement, with ties by symmetry. For $x_1\ge x_2\ge x_3>0$, let q be the optimizer on those three coordinates alone and p the optimizer after appending v. We claim
$$
  p_1/p_2\le q_1/q_2,\qquad p_2/p_3\le q_2/q_3.
$$

Put $(z,1,k)=(p_1,p_2,p_3)/p_2$ and $(Z,1,K)=q/q_2$. For the three coordinates alone define
$$
 A(z,k)=\tfrac23\log z-\tfrac16\log((z+k)/(1+k)),\qquad
 C(z,k)=-\tfrac23\log k-\tfrac16\log((1+z)/(k+z)).
$$
The suffix equations give
$$
 \log(x_1/x_2)=A(Z,K)=A(z,k)+\delta_{12},\qquad
 \log(x_2/x_3)=C(Z,K)=C(z,k)+\delta_{23}.
$$
Here $\delta_{ij}$ is the **loss in $B_i-B_j$** on adding external masses to the triple $(z,1,k)$, using the same scaling $p_2$ throughout. To compute it, couple suffixes with independent Bernoulli(t) inclusions, integrating $0\le t\le1$. For a pair of masses $a\ge b$ the integrand of the difference is
$$
 (1-t)\,\mathbb E\log\frac{a+W+Y}{b+W+Y}.
$$
W is the retained third mass, Y is the retained total of exterior masses $p_l/p_2$. When both tested letters occur the log difference cancels. This is [Nguyen §2, pp.5–6](https://arxiv.org/pdf/2612.40351v1#page=5) applied to a difference of two forced inclusions. In particular both losses are nonnegative.

Write $F(t)=\mathbb E[Y/(1+Y)]$ and $I=\int_0^1(1-t)F(t)\,dt$. We have the simultaneous estimates
$$
 \delta_{12}\le(z-1)I,\qquad
 \delta_{23}\ge(1-k)\int_0^1(1-t)^2 F(t)\,dt\ge (1-k)I/2 .
$$
Indeed the first log loss before the factor $1-t$ is
$\log(1+(z-1)Y/((1+W)(z+W+Y)))\le(z-1)Y/(1+Y)$.
For the second keep only $W=0$, giving log loss at least $(1-k)Y/(k+Y)$ by $\log(1+s)\ge s/(1+s)$. The function F is concave. Its second derivative is a sum of expected two-coordinate discrete second differences of $y/(1+y)$, each nonpositive by concavity. Thus $F(t)/t$ decreases. Under the probability density $6t(1-t)$ the decreasing functions $1-t$ and $F(t)/t$ have nonnegative covariance by averaging the product of their differences on two independent draws. The first has mean one half. This proves the last inequality, including an empty exterior.

## Why the lower two coordinates are the delicate pair

A increases strictly in z and weakly in k, while C increases weakly in z and decreases strictly in k. If $z>Z$ the first equation forces $k<K$, contradicting the second. If $k<K$, choose $z'\ge z$ with $A(z',k)=A(Z,K)$. It exists by monotonicity and divergence in z, and $z'\ge Z$. Differentiate with respect to $\log z$ at fixed k. The slope of A is at least $1/2$ and the slope of C at $w\ge z$ is
$$
 \frac{(1-k)w}{6(1+w)(k+w)}\le\frac{1-k}{6(1+z)}.
$$
Hence
$$
 C(z',k)-C(z,k)
 \le\frac{1-k}{3(1+z)}\delta_{12}
 \le (1-k)I/3\le\delta_{23}.
$$
This contradicts $C(z',k)>C(Z,K)$. This step accounts for the effect of the largest letter becoming less dominant, which could otherwise increase the lower-pair suffix difference. The ratio claim follows.

## From ratios to transport

Along the R-unit surface of triples, decrease a smaller coordinate and increase a larger one to compensate. The exterior log price cannot increase. Indeed the ratio of exterior to internal partial derivatives is $p_i/q_i$, nondecreasing from largest letter to smallest by the ratio claim. The internal derivative contributions sum to zero, with positive contributions on the larger letters.

Sort u. Drain the third letter into the second at fixed internal R until the third vanishes or the first two tie. In the latter case increase both equally while draining the rest. Such paths exist by strict coordinate increase on positive faces, continuity and the implicit function theorem there. Stop at zero by continuity. The result is a unit Euclidean pair with largest entry $\max(m,1/\sqrt2)$. Increase that entry further at fixed Euclidean norm if desired. The derivative comparison for two letters follows immediately from the nonnegative suffix loss for that pair with no third letter. This also handles input pairs. Singletons need no path.

Every point of the admissible region for h is dominated by a unit arc point so obtained or by a convex mixture of the two endpoints of the cut chord. To see this, put the Euclidean quarter disk under the line of sum $g(m)$. Its upper boundary consists of the two retained arcs and the chord joining them, with the limiting cases of a full arc or a straight segment. R is a monotone norm, so taking convex combinations with the **same exterior** proves the assertion. Rescale both local rows and the exterior together for general $R(u)>0$. A zero internal row maps to zero.
