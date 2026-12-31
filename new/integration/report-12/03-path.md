# 03 · The extremal geometry at minimum edge count

## Theorem 3 · Paths win for every saving and every degree

Fix $k\ge1$, $r\ge3$ and $n=(r-1)k+1$. Consider the step for saving $k$ dimensions. At its largest feasible bias **the internal tree is necessarily a path on $k$ hubs of degree $r$, each saving one**, up to relabeling and the reductions of Report 10. Conversely this path attains the step. Thus a single real semidefinite test determines the step, with linearly many slots in $k$ regardless of $r$. In particular the theorem applies at **every odd case count** in the degree-three band. It concerns this exact edge budget. Adding even one case changes the set of candidates.

Here and below $v=1/q-(r-1)$ in the band $0<v\le1$. A path of one hub has the star price and the two-hub pair reaches saturation by [10 §03](../report-10/03-breaks.md). For all longer paths the following proof compares a uniform construction against a finite list of strict obstructions. [Chapter 04](04-certificates.md) proves the obstructions and short-path bounds by explicit, replayable matrix certificates.

### The reduced test

In a tree of degree-$r$ single savers, write $l_i$ for internal degree. At each hub with $1\le l_i<r$ retain $l_i$ coordinates and one private leaf, with required squared norm $q(l_i-1+v)$. At $l_i=r$ retain $r-1$ coordinates and no private leaf. Every internal edge requires squared norm $p$. This is precisely [private compression](../report-10/04-certificate.md). All deleted coordinates return at execution.

The one-relation gauge of Chapter 01 applies to this compressed diagram. If there is a private edge, the sum of all squared demands at this hub is $l_i-q(1-v)$. Dropping a link of squared demand $p$ leaves more than $l_i-1$. Dropping the private edge leaves $l_i p>l_i-1$ since $l_i\le r-1$. The same projection argument as in Chapter 01 forces every proper subset to be independent. The case without a private edge was already proved there.

For a path on $k\ge2$ this gives a Gram test of order $3k-2$. At fixed $p$ simply use (1) with the indicated edge-specific square roots. No optimization over the geometry or rank of the readout remains. In the original uncompressed variables the step is monotone in bias, even though the rescaled tests have two types of demands.

### The uniform path construction

Set
$$
 t=\sqrt{\frac{1-\beta}{1+\beta}},\qquad z=t^2,\qquad
 q=\frac{4z}{(1+z)^2}.
$$
For $r=3$ choose $v_0=.6562$. For $r\ge4$ choose $v_0=.636+.110z$ at the unique intersection
$$
 4z(r-1+.636+.110z)=(1+z)^2,\qquad 0<t<.289 .
$$
Existence and uniqueness follow by monotonicity of $q$ and the decreasing reciprocal target on this interval, with the worst upper endpoint at $r=4$. At this bias **every finite path is feasible with strict margin**.

Use the bilateral integer line to specify a contraction. Each site has two hub coordinates (symmetric and antisymmetric) and a private coordinate. Regard the multiplier below as a map between two copies, retaining at even sites the hub rows and private column, and at odd sites the hub columns and private row. Restriction cannot increase its norm. Take one cell per site with normalized Fourier measure on $[-\pi,\pi]$. For $|\theta|\le\pi/2$, put $c=\cos\theta$, $s=\sin\theta$, $h=(1+c)/2$ and
$$
 x=1-(1-c)z d,\quad y=1+(1+c)z d,\quad
 u=(\cos(\theta/2)x,\ i\sin(\theta/2)y,\ t\cos(\theta/2)g)^t .
$$
Use the reflection $K(\theta)=2uu^*/N-I$ where
$H=h g^2,\ N=\|u\|^2=1+zH+z^2s^2d^2$.
Extend over the remaining half-circle by $K(\theta+\pi)=-J K(\theta)J$ with $J=\operatorname{diag}(1,1,-1)$. Boundary values of measure zero are immaterial. The extension doubles the contribution from the half-circle for the required odd-distance hub blocks and even-distance bank blocks. All coefficients are real by conjugation symmetry.

Write $\langle\cdot\rangle$ for the normalized average on the half-circle. The private block has first entry $\sqrt q\langle(1+z)h g x/N\rangle$, second entry zero. For a link at distance one, integration gives opposite off-diagonal signs; flipping one endpoint's second coordinate and choosing its sign convention gives the symmetric matrix
$$
 \begin{pmatrix}I-zC&J_1\\J_1&I+zC\end{pmatrix},\quad
 C=\langle Hc/N\rangle,\quad J_1=\langle s^2xy/N\rangle,\quad
 I+J_1=1-z\langle(H+2zs^2d^2)/N\rangle .
$$
Indeed the two diagonal entries before the flip average $c(2hx^2/N-1)$ and $c((1-c)y^2/N-1)$, and the absolute off-diagonal contribution is $J_1$. These formulas concern block norms and do not require the independent endpoint conventions to be a simultaneous basis change.

Test the link in direction $(1-zL,1+zL)$. The two strictly positive gaps needed, dividing the link's unnormalized quadratic excess by $2z$, are
$$
\begin{aligned}
 &(1+z^2L^2)\left(\frac2{1+z}-\left\langle\frac{H+2zs^2d^2}{N}\right\rangle\right)
      +2zL(C-LJ_1),\\
 &\left\langle(1+z)h g x/N\right\rangle-\sqrt{1+v_0}.
\end{aligned}
$$
The exact coefficients at degree three are
$$
 d=-.77967-.25191c,\qquad
 g=1+z(6.31266+1.91142c-1.25074c^2),\qquad L=1.874 .
$$
For every higher degree use
$$
\begin{aligned}
 d&=-.61-z(.3+8z+2.2c),\\
 g&=1.563217+z\big(.47034+z(5.86031+2z+110z^2)
                  +c(1.4+6z-10zc)\big),\\
 L&=1.39+z(2.5+18z).
\end{aligned}
$$

**Rigorous integration.** [wave.py](wave.py) verifies both gaps exceed $3/100000$. The interval $0\le z\le .084$ covers every higher degree. On 40 cosine boxes and 24 parameter boxes, interval arithmetic gives $|1-N|<1/2$, both numerators of the averaged fractions below 20 in magnitude, and each integrand's second $z$ derivative divided by two bounded by 2,000, including the subtracted square root. At 501 nodes replace $1/N$ by the first 32 geometric terms, with integrated error at most $40/2^{32}$. Integrate the resulting polynomial in $c$ exactly up to directed rounding with moments $m_0=1,\ m_1=2/\pi,\ m_j=(j-1)m_{j-2}/j$. Linear interpolation on spacing $\Delta$ costs at most $2000\Delta^2/4$. Degree three uses just the specified point with the same moment check. No sample extrapolation is involved.

Compress to the finite interval. At each end keep the witnessing line of the next outside hub as an additional private leaf. A length-one path can use the same rule at both ends. Restore the $r-3$ removed matched directions per site and equalize each bank. For a site retaining two internal links the bank total is $(r-3)+q(1+v_0)=(r-2)p$. Each deleted link contributes at least $p$ extra on its own line. The resulting finite device uses the charged coordinates of the tree. The bilateral line serves only to calculate entries.

### Why this forces the optimizer

At the minimum count, $1+\sum(d_i-1)=(r-1)k+1$ forces one component with $d_i=(r-1)s_i+1$. Since $v_0>1/2$, $s_i v_0\le1$ forces $s_i=1$. A branching degree of four or more is excluded already at $v_0$ by restricting to four neighbors, using [10 §05](../report-10/05-stars.md) and $4/7<v_0$. The same argument excludes degree three whenever $v>2/3$.

For $r=3$ the fork of arm lengths $(3,1,1)$ fails at $v_0$. Hence from any branching vertex every other hub is at distance at most two. Two branching vertices at distance at least two would each have an outward neighbor making the other distance at least three. Thus there are at most two, necessarily adjacent if two, with at most six hubs in that case. A single branch has at most seven hubs. The path of seven is feasible strictly above $2/3$, so all these competitors lose by the three-neighbor bound.

For $r\ge4$, at $v_0$ the following diagrams fail.

* A branch with arms $(11,1,1)$.
* Two branches joined by a path of length $1,\ldots,9$, each with two additional hub neighbors.
* A branch with arms $(3,3,1)$.

Thus a branching vertex has eccentricity at most ten. If there were two, their distance would be at most nine by taking one outward step. A single branching vertex has arms of lengths at most $10,2,2$ in descending order. Hence at most fifteen hubs. Through ten hubs the path of ten is feasible above $2/3$. At eleven to fifteen hubs the longest arm must have length at least six. At $v=.652$ the path of fifteen passes and the fork $(6,1,1)$ fails. Here $.652>v_0$. These comparisons exclude every remaining branch.

All restrictions used here retain total degrees by replacing each cut neighbor with its edge witness line. If several are cut, the outside vertices are distinct by acyclicity. Every comparison at a smaller bias is valid by monotonicity on the uncompressed original diagram. In particular no branch reaches the optimal path threshold.
