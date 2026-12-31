# 97 · One common law for the marked sectors

[Actual prices and support, 93](../../population/door/README.md) · [One probe, 94](../../population/scalar/README.md) · [Cross cuts, 90](../../population/compression/README.md) · [Star prices, 16](../../support/codes/README.md) · [Shared reuse question](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/FOCUS.md)

**Result.** The simultaneous stationarity, support positivity and lower cross-price problem has an exact dual in Euclidean distances. It applies to any number of sectors and any finite common probe panel. Already at **five** sectors it requires planar information missed by every scalar distance, even with a feasible polygon of the sector norms. This is minimal for that separation. In the example every pair of conditional prices can actually be realized on admissible compact matrices with the same supported probe passing Report 94 (1). The simultaneous obstruction persists when the cross prices are relaxed to lower bounds.

This characterizes the stated relaxation, not the entire matrix realizability problem. It gives necessary tests on **every** global minimizer with arbitrary splitting, orientations, radii and weights. No unrestricted sign decision follows here.

## 1. The marked projection

Work on the compact space and normalized excess K of 93, with $\delta$ the compact global minimum. Every minimizing probability $\nu$ satisfies $K(z,\nu)=\delta$ on its support and K is positive semidefinite on signed measures of mass zero there. Hence $K-\delta$ is PSD on that support by subtracting total mass times $\nu$ from each signed measure. This assertion uses stationarity. It need not hold on an arbitrary finite trial in 94.

Take any supported anchors $y_a$. For a non-model minimizer one may include a maximal spectral defect mark as in 94. Decompose $\nu=\sum_{i=1}^m p_i q_i$, $p_i>0$, into arbitrary conditional laws. Overlapping supports are allowed. Let
$$
 A_{ab}=K(y_a,y_b)-\delta,\quad k_{ia}=K(q_i,y_a)-\delta,\quad
 T_{ij}=\delta+k_i A^+ k_j^\top .
$$
Constants subtracted from kernels here apply to every entry. Check $A\succeq0$, $k_i^\top\in\operatorname{range} A$, $\sum p_i k_i=0$. These are necessary even if A is singular. Indeed the Gram vectors for the anchors span a subspace and orthogonal projection onto it accounts for the displayed pseudoinverse term. The remaining Gram matrix
$$
 H_{ij}=p_i p_j(K(q_i,q_j)-T_{ij})
$$
is PSD with $H\mathbf1=0$. Conversely these conditions give a Gram realization with the fixed anchors and zero weighted mean by adjoining orthogonal residual vectors with Gram H and dividing by $p_i$. The same statements hold with no anchors, dropping k and using $T_{ij}=\delta$.

Keep the diagonal $d_i=H_{ii}$ and any certified lower bounds $L_{ij}\le K(q_i,q_j)$ for distinct sectors. These can incorporate determinant, angular and hinge charges on the actual conditional laws. For instance 93 gives $L_{ij}=.14 E_{q_i}g\, E_{q_j}g-.94 E_{q_i}t^2 E_{q_j}t^2$, $g=\sqrt{\det z}$. Define signed capacities and degrees
$$
 b_{ij}=p_i p_j(T_{ij}-L_{ij}),\qquad
 r_i=\sum_{j\ne i} b_{ij}-d_i .
$$
There is no assumption $b_{ij}\ge0$. Use unordered distinct edges throughout.

**Dual theorem.** There is a simultaneous completion $H\succeq0$, $H\mathbf1=0$, $H_{ii}=d_i$, $H_{ij}\ge-b_{ij}$ iff
$$
 \boxed{\quad \sum_i r_i f_i\ \le\ \sum_{i<j} b_{ij}\|u_i-u_j\|^2
 \quad\text{whenever}\quad f_i+f_j\le\|u_i-u_j\|^2\ (i<j).\quad} \tag{1}
$$
The $f_i$ are arbitrary reals and the vectors may be taken in $\mathbb R^{m-1}$. Thus any single violation excludes the proposed sectors at that price. Equivalently on putting $s_{ij}=\|u_i-u_j\|^2-f_i-f_j\ge0$ one has the explicit cross-sector payment
$$
 \sum_{i<j}p_i p_j s_{ij}(L_{ij}-T_{ij})\ \le\ \sum_i d_i f_i .
$$
This controls the *same* edge prices that participate in the anchored projection.

**Proof.** Let $\mathcal L$ denote the weighted graph Laplacian, $B$ the unsigned degree map, and set $h_{ij}=b_{ij}+H_{ij}$. Then $h\ge0$, $Bh=r$ and $H=\mathcal L(b)-\mathcal L(h)$. Equivalently $(r,\mathcal L(b))$ belongs to the cone of $(Bh,\mathcal L(h)+S)$, $h\ge0,S\succeq0$. This cone is closed because bounded degrees bound every nonnegative edge, hence a converging image sequence admits convergent witnesses along a subsequence. A separating functional has the form $(-f,U)$, with $U\succeq0$ from testing S. Testing a single edge gives $f_i+f_j\le U_{ii}+U_{jj}-2U_{ij}$. Factor U as a Gram matrix and translate its vectors into affine dimension at most $m-1$. Testing the target is exactly (1). This proves both directions, including equality and zero capacities.

For $u=0$ the tests are equivalent to nonempty $\{h\ge0: Bh=r\}$ by finite cone separation. At fixed u the largest left side of (1) is then the minimum $\sum h_{ij}\|u_i-u_j\|^2$ on this polytope by ordinary linear programming duality. Scalar tests allow that minimizing assignment to depend on a single direction. The full test forces one assignment for all directions. Dropping the floors entirely gives the independent necessary and sufficient polygon test $d_i\ge0,\ 2\max\sqrt{d_i}\le\sum\sqrt{d_i}$ for the prescribed diagonal and zero-sum PSD conditions. Indeed the vectors of those lengths must sum to zero, and successive planar sums of segments of lengths $l_i$ attain every length between $\max(0,2\max l_i-\sum l_i)$ and $\sum l_i$ by the triangle inequality and continuous rotation, inducting on the number of segments.

## 2. Why four sectors never need more than the scalar and polygon tests

For $m\le3$ the degree equations determine all edges if feasible. Scalar tests give feasibility and then test all quadratic forms of the one residual matrix. At $m=4$ group opposite edges into three perfect matchings. The degree equations fix the difference of the two weights in each matching since $2(h_{ij}-h_{kl})=r_i+r_j-r_k-r_l$. Subtract the nonnegative forced differences on the larger edges, denoting the subtracted vector by $h^0$. All remaining nonnegative solutions put equal weights $t_a$ on both edges of matching a, with $t_a\ge0,\ \sum t_a=R$ for fixed $R\ge0$ by feasibility.

The orthonormal basis of $\mathbf1^\perp$ formed by
$$
 (1,1,-1,-1)/2,\quad(1,-1,1,-1)/2,\quad(1,-1,-1,1)/2
$$
diagonalizes these three matching Laplacians with eigenvalue zero at the matching coordinate and two at the others. Thus the candidate H on this subspace is $F+2\operatorname{diag}(t)$ for fixed F. If PSD completion fails, separate this compact convex set from the PSD cone to get $U\succeq0$ with $\langle F,U\rangle+2R\max U_{aa}<0$. Scaling gives $U_{aa}\le1$ and $\langle F,U\rangle<-2R$. Minimize that linear functional at an extreme point of $\{U\succeq0:\ U_{aa}\le1\}$. At rank j at least $j(j+1)/2$ diagonal constraints must be active. Otherwise some nonzero symmetric perturbation inside the range preserves all active diagonals and works in both directions for a small step.

Rank one would contradict the scalar tests by the preceding linear program. Rank two requires all three diagonals equal to one. But the polygon test supplies a zero-sum PSD matrix with the prescribed d ignoring floors. It has the same parameterization with signed $t_a$ summing to R. Pairing it with U gives $\langle F,U\rangle+2R<0$, impossible. Higher rank cannot occur. This proves sufficiency through four.

## 3. Five sectors, one obstruction

The following are dimensionless data, scaled in §4. Use the prescribed diagonal of the displayed trial $H_0$ and capacities b:
$$
 H_0=\begin{pmatrix}
 249&-35&37&181&-432\\
 -35&9&13&13&0\\
 37&13&45&121&-216\\
 181&13&121&333&-648\\
 -432&0&-216&-648&1296
 \end{pmatrix},\qquad
 b=\begin{pmatrix}
 0&105&33&1&433\\
 105&0&57&57&1\\
 33&57&0&1&216\\
 1&57&1&0&648\\
 433&1&216&648&0
 \end{pmatrix}.
$$
All two-by-two principal blocks of $H_0$ are strictly positive definite, its rows sum to zero, and all floor inequalities hold. The polygon closes strictly since $36<15+3+6+18$. Here $r=(323,211,262,374,2)$. To check *every* scalar test, put 210 on both edges of any one of the three matchings on the first four vertices, zero on other edges, then add the fixed edge vector
$$
 h^0_{14}=112,\quad h^0_{15}=1,\quad h^0_{25}=1,\quad h^0_{34}=52
$$
and zero elsewhere. These three h have degrees r. Put $a=(12,0,6,18,-36)$. In the orthonormal matching coordinates x of the first four scalar readings u, the three quadratic forms $u^\top\mathcal L(b-h)u$ are
$$
 (a^\top u)^2+144\big(-\|x\|^2+(\textstyle\sum x_i)^2/3\big)+420 x_j^2
$$
for the respective matching j, by direct expansion. At least one is nonnegative: $\|x\|^2-(\sum x_i)^2/3\le(8/3)\max_i x_i^2$ by convexity on the cube and its eight vertices. Therefore every scalar dual test passes.

Now put $u_1=0$ and take $u_2,u_3,u_4$ unit vectors spaced by 120 degrees in a plane. Set $u_5=(u_3+3u_4)/6$ and $f=(-1,3,3,3,-4)/2$. The ten squared distances in lexicographic order are
$$
 1,\ 1,\ 1,\ 7/36,\ 3,\ 3,\ 67/36,\ 3,\ 49/36,\ 13/36.
$$
All constraints on f hold, but (1) requires $1105\le19765/18$. The **strict gap is $125/18$**. Even allowing *any* cross prices above the proposed floors, no anchored stationary completion exists.

## 4. Local realization with an actual common probe

The local controls can be honest iid matrix populations. Use the five Clifford generators and ten directions of [34](../../boundary/probe/README.md). Replace each compact W point by
$$
 z_{\pm i}=\frac{I\pm\sqrt2\,s\Gamma_i}{\sqrt{l}},\qquad s=1+10^{-12},\quad l=1+2s^2 .
$$
Use $y=z_{-5}$ as common probe. These admissible compact points have identical scalar defect from 94, equal to $[(1-3/l)(2-7/l)]^2>10^{-1028}$. Their actual compact K is
$$
 A I+B\mathbf1\mathbf1^\top ,\qquad
 A=\frac{8s^2}{l^2},\quad
 B=\frac{.14(2s^2-1)^2-.94}{l^2}
$$
using the balanced star formula with equal radii. The orthogonal hinge is clipped, and the two aligned hinges are $(1\pm2s^2)^2-(2s^2-1)^2$ before scaling.

Set $p_i=1/5$, $\delta=0$, $k_i=0$, and scale $d,b,H_0,r$ from §3 by $\lambda=10^{-8}$. Thus the local prices requested are $K(q_i,q_j)=25\lambda(H_0)_{ij}$, with floors $-25\lambda b_{ij}$ on distinct sectors. The following construction works for each pair separately. Set $t=-B/A$, and let w have weight t at the last two points and $(1-2t)/8$ at each of the other eight. Then $K(y,w)=0$. A zero-sum perturbation x on just the first eight points keeps that row unchanged. For any two such perturbations,
$$
 K(w+x,w+x')=e+A x\cdot x',\qquad e=B+A\|w\|^2 .
$$
On the two indices of interest take the perturbations with Gram matrix
$$
 (25\lambda H_0-e\mathbf1\mathbf1^\top)/A
$$
restricted to those indices. Such perturbations exist by ordinary two-vector Gram factorization into the seven-dimensional space. Indeed $A>4/5$, $A+10B>0$, $0<e<10^{-10}$ and all w entries exceed $.09$. The ten restricted determinants before dividing by $A^2$ exceed $10^{-12}$, the diagonals are positive and the resulting two vector norms are below $.03$ by exact substitution. Thus both perturbed laws are positive on all ten points. The mark has zero row against both and is supported. The full price matrix is positive definite, and every mixture of either pair passes all the marked feasibility conditions of 94 (1), including spectral order. Homogeneous transfer as in 93 gives actual positive-trace populations.

The individual pair requests allow different perturbations on different trials. There is no single joint choice satisfying the proposed stationary profile at zero. Indeed §3 excludes even the relaxed floors for **any** stationary geometry at that price with those masses, self prices and anchor rows. Strict positivity of the ten-point block by itself rules out a zero price if restricted to that block. Every displayed local realization has positive excess, so none is a counterpopulation. The number five is minimal for the separation of §2, without any assertion of minimal physical support. The precise shared-implementation issue here is the quantifier order between the assignment and the tested directions. Scalar success permits different assignments. Passing the vector dual entails a single residual Gram completion. Additional spectral realization, source and execution information are outside this equivalence.

[Exact generator](check.py) · [independent replay](replay.py) · [edge data](edges.csv) · [generator log](check.log) · [replay log](replay.log). The finite inequalities use rational arithmetic. The cone duality, minimum-order and probability arguments are written proofs.

## 5. A quantitative descent certificate without stationarity

The dual also gives a reweighting of actual laws. Let $\nu=\sum p_iq_i$ satisfy support positivity on zero-sum changes, as in 94. Use no anchors and replace $\delta$ in the definitions of §1 by any trial value c. For a dual test first translate the u vectors so that $\sum_i p_i u_i=0$, preserving all distances. Put
$$
 \Delta=\sum_i r_i f_i-\sum_{i<j}b_{ij}\|u_i-u_j\|^2,\quad
 \theta_i=\|u_i\|^2-f_i,\quad x_i=p_i(K(q_i,\nu)-c).
$$
Now H has row sums x and is PSD on directions orthogonal to p. With $h_{ij}=b_{ij}+H_{ij}\ge0$ as before, $Bh=r+x$ and $H=\mathcal L(b-h)+\operatorname{diag}(x)$. Testing against the Gram matrix of u gives
$$
 0\le\sum_{i<j}(b_{ij}-h_{ij})\|u_i-u_j\|^2+\sum_i\|u_i\|^2 x_i
 \le \sum_i\theta_i x_i-\Delta .
$$
Thus a positive violation bounds the required weighted row discrepancy.

Set $m=E_p\theta$, $V=\operatorname{Var}_p\theta$, $v=\sum p_i(\theta_i-m)q_i$. Then $K(v,\nu)\ge D_*=\Delta-m(I(\nu)-c)$. If $D_*>0$ we necessarily have $V>0$. For $0<s\le1/\max_i(\theta_i-m)$ the law $\nu-sv$ preserves nonnegativity and mass. The bound $|K|\le68/25$ and Cauchy's inequality imply $K(v,v)\le(68/25)V$. Therefore
$$
 \boxed{\quad \delta\le I(\nu-sv)\le I(\nu)-2sD_*+(68/25)s^2 V.\quad}
$$
Choosing $s=\min\{25D_*/(68V),1/\max(\theta_i-m)\}$ gives a strict decrease. The pair prices of the reweighted law still come from independent draws. Maintaining a prescribed mark on the reweighted law is unnecessary to upper bound the unrestricted minimum. For $c=I(\nu)$ one may use $D_*=\Delta$ directly.

In §§3–4 at $c=0$ the translated witness gives $m=52/225$, $V=23749/22500$ and $\max(\theta_i-m)=142/75$. Thus even allowing the relaxed floors, any actual conditionally PSD assembly with those diagonal data and nonpositive excess would yield a strictly negative law by reweighting. No such assembly has been supplied.
