# A sharp limit for dense cubic phase circuits

This is a written theorem for a restricted family. Work in the original basis of a component, with $P_{ij}=i Z_i X_{B_j}$. In signs $z\in\{\pm1\}^M$, the star action flips all $z_i$ for $i\in B_j$. Distinct stars meet in zero or two sites. Let
$$
 \psi(z)=2^{-M/2}\exp(i f(z)),\qquad
 f(z)=Q(z)+b\sum_j\sum_{\{i,h,l\}\subset B_j}z_i z_h z_l,
$$
where $Q$ is any real polynomial of degree at most two. There is no bound on the number, size or geometry of its coefficients. All cubic coefficients use the same real angle $b$, which may depend on dimension. Angles use radians. Take odd $r\to\infty$.

**Result.** The supremum of the scaled uniform response in this family, including arbitrary signings, is between $p_r=(1-1/r)^{(r-1)/2}$ and $p_r+O(r^{-1/2})$. For $b=0$ the supremum is exactly $p_r$ in every dimension. In particular arbitrary pair phase gates on the entire register do not change the product ceiling. The same finite bound at $b=0$ holds for product magnitudes with arbitrary such phases.

## A single star

Fix a star $B$ and signs $s_i$ chosen independently on its incidences. Write $h=r^{-1/2}\sum_{i\in B}s_i z_i$ and $D=f(z)-f(z^{B})$ for the change on flipping $B$. Its signed scaled contribution is $\mathbb E h\sin D$. This follows by taking the real part of $i\exp(-i D)$. The full score averages the star scores. For any real shifts $u_i$,
$$
 \left|\mathbb E_{z_B} h\exp(i\sum u_i z_i)\right|
 =r^{-1/2}\left|\sum_i s_i\sin(u_i)\prod_{l\ne i}\cos(u_l)\right|\le p_r .
$$
This is the elementary symmetric bound in the earlier Lean theorem Star.envelope. The difference of $Q$ is linear in the inside signs conditional on the exterior, since terms with two inside variables cancel. With product magnitudes the two antipodal amplitudes on $B$ multiply to a constant in the inside variables, yielding an extra multiplier $\prod_{i\in B}2|\psi_i(+)\psi_i(-)|\le1$. The common linear phase $u_i=\arcsin(1/\sqrt r)$ attains the bound for positive signs. More generally, the same proof covers arbitrary additional phase monomials whose intersection with every star is even or one.

## The outside variables force resonance

By a cube translation identify the sites of $B$ with coordinate singletons $u$; use $z_u$ for their spins. Each star meeting $B$ in $u,v$ has remaining spins $y_{uvw}$, with indices unordered triples of distinct directions. These are independent uniform signs, shared between the three possible pairs in the triple. The cubic part of $D$ is exactly
$$
 2b\left[e_3(z_B)+\sum_{u<v}(z_u+z_v)
 \sum_{a<b'\,;\,a,b'\notin\{u,v\}} y_{uva}y_{uvb'}\right],
$$
where $e_3$ sums distinct triple products. The $Q$ part is at most linear in the exterior spins after fixing $z_B$.

Fix the inside assignment. At least half of its spins agree. Select two disjoint groups $U,V$ among these, each of size $l=\lfloor r/8\rfloor$. From the remaining coordinates take disjoint $W,W'$ each of size $m\le l$. The only bilinear terms crossing the two lists of exterior spins indexed by $U\times V\times W$ and $U\times V\times W'$ join the same $(u,v)$. Their coefficient is $\pm4b$. Condition on every other spin. Two applications of Cauchy–Schwarz bound the fourth power of the modulus of the remaining phase average by
$$
 \left[\mathbb E\cos(16 b X Y)\right]^{l^2},\qquad
 X=\tfrac12\sum_{w=1}^m(\epsilon_w-\epsilon'_w)
$$
with $Y$ independent of the same law. Indeed for the two lists $A,B'$ the fourth-power bound is the expectation of the phase of the mixed difference
$D(A,B')-D(A',B')-D(A,B'')+D(A',B'')$. The one-list terms disappear and the surviving expression factors by pair. The single-block expectation is nonnegative by conditioning on $X$ and taking the squared modulus of a characteristic function.

Put $d=\operatorname{dist}(16 b,2\pi\mathbb Z)\le\pi$. If $0<d\le1$, choose $m=\min(l,\lfloor 1/d\rfloor)$. We have $\mathbb E X^2=m/2$ and $\mathbb E X^4\le3m^2/4$ by expanding independent signs. Then
$$
 1-\mathbb E\cos(d X Y)\ge d^2m^2/8-9d^4m^4/384\ge d^2m^2/10.
$$
For $1<d\le\pi$ take $m=1$, giving $(1-\cos d)/4$ for this loss. Thus the conditional modulus is bounded by $\exp[-c l^2\min(1,d^2l^2)]$ for an absolute $c>0$. The same bound holds on the star contribution since $\mathbb E|h|\le1$. A contender scoring at least $p_r$ must therefore satisfy
$b=q\pi/8+\eta$ with integer $q$ and $|\eta|=O(r^{-2})$. This argument is uniform in the lower-degree phase, all edge signs and the exterior assignments left fixed in the Cauchy–Schwarz step.

## At resonance

Keep the exterior spins fixed. All exterior terms of the displayed cubic difference are linear in the inside spins, even away from resonance. Replacing $2b e_3$ by $q\pi e_3/4$ costs at most $2|\eta|\sqrt{\binom r3}=O(r^{-1/2})$ by Cauchy–Schwarz, orthogonality and $\mathbb E h^2=1$.

If $t$ inside signs are negative, expansion in their indicators gives
$$
 e_3=\binom r3-2\binom{r-1}2 t+4(r-2)\binom t2-8\binom t3.
$$
Modulo a constant and a linear phase, the remaining factor for even $q$ is one. For odd $q$ it is
$$
 (-1)^{\binom t2}=\tfrac{1-i}2 i^t+\tfrac{1+i}2(-i)^t .
$$
The two linear phases differ by $(-1)^t=\prod_{i\in B}z_i$. One of their two star contributions is exponentially small. In the single-star formula their sine and cosine magnitudes are interchanged. Either at least half the cosine magnitudes are at most $1/\sqrt2$, or the same is true of the sines. That branch is bounded by $\sqrt r\,2^{-(r/2-1)/2}$ and the other by $p_r$. Odd resonances thus give at most $p_r/\sqrt2+O(r^{-1/2})$. Even ones give the claimed ceiling with error. Together with the linear witness this proves the limit.

## Finite witnesses

[phase.py](phase.py) enumerates exact histograms for all $2^M$ configurations of one star before floating trigonometric evaluation, with $Q=a\sum z_i$. At $r=3$, every other star meets the chosen one twice and has only one exterior spin. Thus $D=2a\sum z_i+2b\prod z_i$. Taking $a=\pi/8,b=-\pi/8$ realizes the sign of $\sum z_i$ as $\sin D$ for every assignment. The scaled uniform response is $\sqrt3/2$, exceeding $2/3$. At $r=5$, $a=\tfrac12\arcsin(1/\sqrt5),b=-1/80$ gives approximately $0.66006052$ versus $0.64$. A [rational Taylor check](check_cubic.py) uses the exact histogram and the identity $e^{2ia}=(2+i)/\sqrt 5$ to enclose the second value. These are witnesses for the uniform-edge objective. The estimate for the optimized law is asymptotic and does not transfer these finite gains.

The proof so far used a common cubic coefficient. The extension below relaxes it. Nonproduct magnitudes and general spectral states remain outside this result.

## Strengthening to one independent angle per star

The common-angle restriction above can be removed **between stars**. Replace $b$ by arbitrary $b_j$, still using the same coefficient on all triples of the individual star $B_j$. With this convention
$$
 \sup_{Q,(b_j),\sigma}\text{scaled uniform response}
       =p_r+O(r^{-1/2}).
$$
The proof also allows mixtures of such states. The coefficient may vary arbitrarily with location and dimension. The amplitudes are uniform.

For each star let $v_j$ be the absolute value of its signed contribution at a fixed signing and let $d_j=\operatorname{dist}(16b_j,2\pi\mathbb Z)$. We have $v_j\le1$ by Cauchy–Schwarz. The **inside** argument above is unchanged, since every other cubic star enters its conditional phase linearly in the inside signs. For all sufficiently large odd $r$ the odd-resonance branch is below $p_r$ before the replacement error. Thus
$$
 v_j\le p_r+2(d_j/16)\sqrt{\binom r3}\le p_r+d_j r^{3/2}.
$$
Fix $x\in(0,1]$ and let $S_x=\{j:v_j>p_r+x\}$. All these centers have $d_j>x/r^{3/2}$.

Fix a center in $S_x$ and write $g$ for the number of other centers of $S_x$ meeting its star. They correspond to $g$ distinct pairs of inside coordinates. For random inside signs, the number of these pairs with equal spins has mean $g/2$ and variance $g/4$ because equality indicators on distinct pairs are pairwise independent, even if one endpoint is shared. For $g>0$ the chance of fewer than $g/4$ such pairs is at most $4/g$. Their exceptional contribution is bounded by $2/\sqrt g$ since $\mathbb E h^2=1$.

Otherwise choose four disjoint coordinate groups $U,V,W,W'$ of size $l=\lfloor r/8\rfloor$, retaining at least a fixed positive fraction of $g$ equal-spin pairs across $U,V$. This follows by averaging a random permutation, which retains each pair with probability $2l^2/(r(r-1))$. For each retained pair separately, take the first $m_{uv}$ elements of $W$ and $W'$ as prescribed by its own $d_{uv}$ in the one-block argument. Condition on all other spins. The selected lists are disjoint because the first two coordinates determine the pair. A cross interaction must share two indices and therefore comes only from that very pair. All terms within just one list disappear from the mixed difference. The product bound now yields
$$
 v_j\le 2/\sqrt g+\exp(-c' g x^2/r)
$$
for an absolute $c'>0$. Indeed each retained block contributes loss at least a constant times $\min(1,d_{uv}^2l^2)\ge c''x^2/r$. The fourth root changes the constant. Since $p_r$ is bounded below, necessarily $g\le C r/x^2$ for every center of $S_x$, also for bounded $g$.

Set $a=|S_x|/M$ and let $z_i$ count selected stars at site $i$. Averaging over sites gives $\mathbb E z=ar$ and $\mathbb E z(z-1)\le 2aCr/x^2$ because each ordered pair of distinct intersecting stars shares exactly two sites. Thus for $a>0$ the mean square bound gives
$$
 a\le 1/r+2C/(rx^2).
$$
Integrating the minimum of this and one over $0<x\le1$, splitting at $1/\sqrt r$, bounds the mean positive excess by $O(1/\sqrt r)$. This proves the upper claim, and zero cubic coefficients give the matching limit. The estimates for one block and incidence counting are arithmetically checked by `cosineLoss` and `crowd`. The phase decomposition, two Cauchy–Schwarz steps, geometric selection and integration are written arguments.

Arbitrary coefficients on individual triples inside the same star are a genuine further extension. The rectangular sum above can then have a different coefficient on every entry, and the resonance phase inside is no longer just a function of the number of negative spins.
