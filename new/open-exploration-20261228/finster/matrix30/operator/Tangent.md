# 200b · The sharp coefficient survives arbitrary infinitesimal tilts and radius changes

[Main report, especially (3) and (4)](README.md) · [General contact derivative, 17](../../support/split/README.md)

Take the ten W signs with equal masses. At each sign perturb by $vR_{is}$ for bounded conditionally random traceless Hermitian $R_{is}$. The velocity may have **all fifteen components**, including arbitrary correlated radius, tilt and split. Split the grades
$$
 R_{is}=\Gamma(u_{is})+A_{is}+B_{is}
$$
into the five-vector part, the six bivectors avoiding i and the four bivectors containing i. Use the transformed split averaged over signs and marks,
$$
 a_i=\mathbb E_{s,\text{mark}}\left[(I-s\Gamma_i/\sqrt2)A_{is}\right].
$$
This is a six-vector in the coordinates of (3). Then the actual iid one-sided price derivative satisfies
$$
 \boxed{\displaystyle L'(0+)\ \ge\ \frac{8}{5(2+\sqrt3)}\frac15\sum_i\|a_i\|.} \tag{6}
$$
The constant is sharp by §3.3 of the main report. Sign averaging is essential here. For example, the null deformation of [17 §2](../../support/split/README.md) with common bivector B has split part $-2(I+s\sqrt2\Gamma_i)B_{\parallel i}$. After the transformation it is $-s\sqrt2\Gamma_i B_{\parallel i}$, so it cancels in the average, although the separate split sizes need not vanish.

## 1. The edge functional

Use the pencil compression of [17 §1](../../support/split/README.md), in the order of (3), with R on each endpoint. For a Hermitian compressed matrix with scalar part r and traceless part of norm d, its two eigenvalues are $r\pm d$. At W the coefficient $\theta$ of 17 is $17/40$ since $a=2,q=1,e=4/5,N=10,\lambda=.14$. The contribution after summing over edges is
$$
 L'(0+)=\frac4{25}\sum_{i<j}\mathbb E
 \left[(r+d)_+ +(r-d)_+-2\theta r\right]
 =\frac4{25}\sum_{i<j}\mathbb E\left[\max(|r|,d)+.15r\right].
$$
Here the conditional edge expectation uses independent uniform signs and independent conditional marks. The derivation for deterministic displacements in 17 also applies to the random marks. At self contacts it uses the smooth bilinear first variation for the two draws, opposite contacts have zero excess slope, and at edges the expansion holds uniformly on bounded velocity sets by the polynomial continuity argument there and compactness. Thus integration is valid. The bracket is convex in the scalar and three traceless coordinates together.

Take the three common Pauli coordinates of (3) on each edge. Vector perturbations compress to scalars, since components outside i,j anticommute with the projection involution and have zero compression. The mean scalar is $x_i+x_j$, where $x_i=-\mathbb E_{s,\text{mark}} s(u_{is})_i/\sqrt2$. In fact the coefficients at the first vertex for coordinates i and j are respectively $-s/\sqrt2$ and $t/\sqrt2$ by sandwiching with $U^{-1}$, and at the second vertex they are $s/\sqrt2$ and $-t/\sqrt2$. Cross terms average to zero. A bivector containing both axes anticommutes with the projection involution and its compression vanishes. A first-site bivector containing i and a third axis anticommutes with $\Gamma_i$, so its sandwich with $U^{-1}$ is its negative. By the Clifford volume relation it equals up to sign $\Gamma_j$ times one of the three common bivectors. Its compression therefore has coefficient proportional to the *other* sign t and averages to zero. The same argument with signs swapped treats the second site. This leaves exactly $D_{ij}$ of (3) computed on $a_i,a_j$ as average traceless coordinates. Jensen now gives the lower bound
$$
 L'(0+)\ge\frac4{25}\sum_{i<j}\big(\max(|x_i+x_j|,\|D_{ij}\|)+.15(x_i+x_j)\big).
$$

## 2. A capacitated matching inequality

Choose $y_i$ in the Euclidean unit ball attaining $\langle a_i,y_i\rangle=\|a_i\|$. Transpose the triangle inverse (4). Put $K=2+\sqrt3$. Then
$$
 2\sum_i\|a_i\|=\sum_{i<j}\langle b_{ij},D_{ij}\rangle,\qquad
 b_{ij}^{kl}=y_i^{kl}+y_j^{kl}-y_m^{kl},\qquad m=\widehat{ijkl}.
$$
Each $\|b_{ij}\|\le K$, because the two endpoint projections have norm at most one each and the three other coordinates have norm at most $\sqrt3$. Define capacities $c_{ij}=1-\|b_{ij}\|/K$. We claim
$$
 \sum_{i<j}c_{ij}|x_i+x_j|\ \ge\ .6\left|\sum_i x_i\right|. \tag{7}
$$
Equivalently these capacities can route signed edge weights of absolute value at most $c_{ij}$ giving row sums $.6$, by separation of the linear image of a box. Only (7) is needed.

By integrating the thresholds $\operatorname{sgn}(x_i){\bf1}_{|x_i|>u}$ over $u\ge0$, it suffices to consider $x_i=0,\pm1$. Indeed each edge absolute sum equals the integral of the threshold absolute sums, including on edges of opposite signs. Exchange all signs as necessary and call the larger sign set A and the smaller B. It suffices to show
$$
 \sum_{i\in A}\sum_{j\ne i,\ j\notin B} c_{ij}\ \ge\ .6(|A|-|B|).
$$
Only $|A|>|B|$ requires work.

* If $|B|\le1$, set $n=4-|B|$. In each row the sum of the n norms $\|b_{ij}\|$ is at most $\sqrt{2n}+n+\sqrt{4n}$. For the first endpoint each of its six coordinates occurs at most twice, giving the first term by Cauchy. The other endpoints contribute at most one each. For the negative terms each of the four other vertices supplies distinct coordinates as j varies, so the squared norms sum to at most four. For both $n=3,4$, $\sqrt{2n}+n+\sqrt{4n}\le (n-.6)K$, proving the claim.
* Otherwise $|B|=2$ and $|A|=3$. On the three internal edges of A, the endpoint norms contribute at most six. For the negative terms each of all five vertices again contributes distinct coordinates, so their total norm is at most $\sqrt{15}$. Therefore the internal capacities sum to at least $3-(6+\sqrt{15})/K>.3$, and each occurs twice.

To finish, each maximum in §1 is at least
$$
 (1-c_{ij})\|D_{ij}\|+c_{ij}|x_i+x_j|.
$$
The second terms pay the entire scalar debit by (7), since $\sum_{i<j}.15(x_i+x_j)=.6\sum_i x_i$. The first terms sum to at least $2\sum_i\|a_i\|/K$ by the transposed inverse. This proves (6) without spending any of the sharp leading coefficient on independent radius or tilt motions.

The matching inequality concerns five real vector spaces and ten edges of actual W contacts. It uses the joint conditional law, without specifying a physical source or a matching operation on an instrument. It is a first-order theorem. The scalar estimate leaves unsigned-mean-zero split modes for which second-order or additional contact information is needed. No implication for arbitrary finite displacements is claimed beyond (2).
