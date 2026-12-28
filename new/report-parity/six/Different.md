# Independent draws with different preparations

This is a hand proof for the translated seven-point support. [Mixed.lean](Mixed.lean) checks the numerical example below, including its exchangeable version. [MixedFamily.lean](MixedFamily.lean) checks the gap equations for a symmetric family of integer weights. The full classification here allows arbitrary nonnegative real probabilities.

## What independence still forces

Assume independent draws, with possibly different laws $p,r$. Require a common **positive** probability $k$ for each nonzero XOR gap. Write $C_0$ for the collision probability. Then

$$\frac1{16}\ \le C_0=1-15k\ \le\frac16.$$

The highest collision probability forces both preparations to be uniform on the same six noncentral points. At the lowest, the entire gap distribution is uniform, including zero. For example, draw uniformly from the first coordinate plane and independently from the second. The two components of the difference can then be read separately.

Strictly positive laws on all seven points can achieve every collision probability strictly between the endpoints. The two centre probabilities can even be chosen independently anywhere in $(0,1/4)$. The condition that both preparations have the same law is decisive for the six-state conclusion.

Use the row order of [SixLaw](SixLaw.lean). The two triples are the nonzero points of the two coordinate planes. Write

$$p=(z,a_1,a_2,a_3,b_1,b_2,b_3),\qquad r=(w,c_1,c_2,c_3,d_1,d_2,d_3).$$

The nine mixed gaps and the three first-plane gaps respectively require

$$a_i d_j+c_i b_j=k,\qquad zc_i+wa_i+a_jc_\ell+a_\ell c_j=k,$$

where the second equation uses the three distinct indices $i,j,\ell$. Interchanging $(a,c)$ with $(b,d)$ gives the other three equations. These are all unordered representations, with both orientations counted using the appropriate preparations.

## All solutions

**1. Constant triples with small centres.** Choose $0\le z,w<1/4$. Set

$$s=\frac{1-z}{3},\quad t=\frac{1-w}{3},\quad
 m=\frac{z}{z+s},\quad n=\frac{w}{w+t},\quad
 u=\pm\sqrt{\frac{m+n-2mn}{2}}.$$

Take each triple constant, with entries given by

$$a,b=\frac{s\pm(z+s)u}{2},\qquad c,d=\frac{t\mp(w+t)u}{2}.$$

There are two choices unless both centres vanish. The two triples within a preparation favor opposite sides across the two preparations. The gap weight is

$$k=\frac{2+z+w-4zw}{36}.$$

**2. One preparation uniform on a plane.** Up to interchanging planes and preparations, $p$ gives weight $1/4$ to the centre and each first-plane vertex, and zero elsewhere. The law $r$ gives weight $1/4$ to each second-plane vertex and distributes the remaining $1/4$ arbitrarily over the centre and first triple. Here $k=1/16$.

**3. Zero centres with one exceptional vertex.** Pick any one of the six vertices and choose $-1\le e\le1$. Give the other five weights $1/(6+e)$ in $p$ and $1/(6-e)$ in $r$. Give the exceptional vertex weights $(1+e)/(6+e)$ and $(1-e)/(6-e)$ respectively. Here

$$k=\frac{2}{36-e^2}.$$

The choice $e=0$ reproduces case 1 with both centres zero.

## Why these exhaust the possibilities

Suppose a pair $(a_i,c_i)$ differs from $(a_j,c_j)$. The mixed equations force the other triple to be constant. Indeed every $(d_h,b_h)$ is perpendicular in the ordinary real two-coordinate calculation to the nonzero difference, and has dot product $k>0$ with $(a_i,c_i)$. The two equations have at most one solution. This is elimination of two real unknowns, with no metric imposed on Obelisk. Write the constants as $b,d$.

If $b=0$, then $d>0$ and $a_i=k/d$ for all $i$. The other plane's pure gaps give $zd=k$, so $z=a_i=1/4$. The first-plane equation now reads $(1-3d)/4=d/4$, giving case 2. The case $d=0$ follows by interchanging preparations.

If $b,d>0$, let $\ell$ be the third index. Both rows $(d,b)$ and $(w-c_\ell,z-a_\ell)$ annihilate $(a_i-a_j,c_i-c_j)$ by subtracting the mixed equations and then the pure equations. Their determinant vanishes. Therefore

$$d(a_\ell-z)=b(c_\ell-w).$$

The sum of these two quantities is $2bd$, by the mixed gap at $\ell$ and the pure second-plane gap. Thus $a_\ell=z+b$ and $c_\ell=w+d$. Substituting into the first-plane gap equation at $i$ and cancelling the mixed gap at $j$ leaves

$$z(c_i+c_j)+w(a_i+a_j)=0.$$

Both parenthesized sums are positive, since the two pairs differ and $d,b>0$. Hence $z=w=0$. The remaining index of **every** differing pair has values $(b,d)$. At most one vertex can have other values. At that vertex the mixed equation is $d a_i+b c_i=2bd$. So $a_i/b=1+e$, $c_i/d=1-e$, and normalization gives case 3. A varying second triple is handled by swapping planes. Conversely, the mixed and pure gaps in case 3 all have weight $2bd$, since any pure gap uses one remaining pair of vertices when the centre has zero mass.

It remains to solve the constant-triple case. Set $s=a+b$, $t=c+d$, $A=a-b$, $D=c-d$. Both $s,t$ are positive because $k>0$. Adding and subtracting the two pure-plane equations after equating each to the mixed gap yields exactly

$$(z+s)D+(w+t)A=0,\qquad zt+ws=-2AD.$$

Consequently $u=A/(z+s)=-D/(w+t)$ satisfies the formula in case 1. Nonnegative entries require $|u|\le1-M$ with $M=\max(m,n)$. If $M>1/2$, then $u^2\ge M(1-M)>(1-M)^2$, impossible. If $M=1/2$, then $|u|=1/2$ and the corresponding preparation is uniform on a plane. This is case 2 by the same gap equations. If $M<1/2$, equivalently $z,w<1/4$, then $u^2<1/4$ since $(1-2m)(1-2n)>0$. All six noncentral entries of each preparation are strictly positive. Substituting into $k=ad+bc=(st-AD)/2$ gives case 1.

Across these cases $1/18\le k\le1/16$. In case 1 use $z+w-4zw=z(1-4w)+w$ and $1-4(z+w-4zw)=(1-4z)(1-4w)$. The lower bound is attained only with both centres zero and all other masses equal. Case 2 attains the upper bound. Case 3 gives the lower bound exactly at $e=0$ and stays below the upper bound since $2/35<1/16$. Setting $z=w$ in case 1 and varying the common centre over $(0,1/4)$ covers the entire open interval continuously and strictly monotonically.

## A checkable example and its exchangeable version

Set $p=(1,3,3,3,6,6,6)/28$ and $r=(1,6,6,6,3,3,3)/28$. Each nonzero gap has probability $45/784$ and the zero gap has probability $109/784$. Swapping the laws does not alter the XOR. Consequently the joint distribution

$$\tfrac12(p\otimes r+r\otimes p)$$

has the very same gap law, is exchangeable and assigns positive probability to all 49 ordered pairs. Both marginals equal $(2,9,9,9,9,9,9)/56$. They are dependent, since the joint probability at the first noncentral vertex twice is $36/1568$, strictly less than $(9/56)^2$.

Thus **independence alone** and **equal marginals with exchangeability** each permit full support and flat positive gaps. Requiring both independence and equal marginals recovers the six-state law.

## Formal coverage of the reduction

[Different](Different.lean) proves constancy of the opposite triple when a pair varies, the determinant consequence, and constancy of all four triples under full support, starting at the fifteen equations displayed above. [DifferentScalar](DifferentScalar.lean) verifies the constant-triple reduction, the closed formula for $k$ and the strict bounds for full support. In particular $(1-4z)k=2(1+2w)ab$ follows from the equations. The exhaustive boundary case split, parametrization and attainment of the interval are hand proofs.

[DifferentAttain](DifferentAttain.lean) also proves the existence of positive normalized solutions of the scalar equations for **each** independently chosen pair of centre weights in $(0,1/4)$.
