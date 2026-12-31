# 109 · Replacement by an arbitrary matrix and simultaneous price lifts

[Compact minimum](../../consistency/charge/README.md) · [Inverse law](../../matching/inverse/README.md) · [Equal counts](../../population/compression/README.md) · [Physical pair cost](../../support/codes/README.md) · [Aligned table](../../matching/cone/README.md)

An optimal n-atom list imposes an exact family of **one-sided** tests on every external matrix. The same inverse geometry gives a constructive price dual. Minimizing each external row's required norm separately can select incompatible certificates. We exhibit that failure on actual W and D contacts and repair it with sharp simultaneous norm control over two independent rotations.

## 1. All replacements at once

Use compact excess K of 72 on all admissible shapes, allowing all orientations, splits and ranks. Suppose the minimum $\delta_n$ on up to n atoms is strictly below $\delta_{n-1}$, $n\ge2$. It is attained by compactness. Pick any attaining list X with masses p. For a test of strict defeat one may take the **first** n with $\delta_n<0$. Then the inverse matching law of 103 holds too. Define
$$
 A=K-\delta_n,\qquad H=A(X,X),\qquad P=\operatorname{diag}p.
$$
H is PSD with kernel exactly the span of p by support variation, sliding a flat direction to a smaller list. Define G by $G\mathbf1=0$, $HG=I-\mathbf1p^\top$. It is the symmetric PSD inverse form on centered changes, as follows by inverting H on the zero-sum subspace. Equivalently $G=(H-J)^{-1}+pp^\top$ with $J=\mathbf1\mathbf1^\top$. When $\delta_n=-s<0$ it equals $K(X,X)^{-1}+pp^\top/s$. Thus on the first defeat $sG=pp^\top-Q$ for exactly the matching coupling Q of 103.

For any y write $k=A(X,y),\ b=p^\top k,\ c=A(y,y)$. The following test is necessary and sufficient for all nonnegative laws formed from y and **any proper subset** of X to have nonnegative A price:
$$
 \boxed{\quad (k-bP^{-1}q)^\top G(k-bP^{-1}q)\le c
 \quad\begin{cases}
 \text{for every probability }q,& b\le0,\\
 \text{for some probability }q,& b\ge0.
 \end{cases}\quad} \tag{1}
$$
In particular it holds for every y under the optimality assumption. At zero the two statements coincide. In the universal case it suffices to check point masses.

Indeed scale the external mass to one. For arbitrary real w the vector $w-p\min_i w_i/p_i$ lies on the nonnegative boundary and these vectors exhaust it. Hence the test is precisely
$$
 w^\top Hw+2k^\top w+c-2b\min_i w_i/p_i\ge0\qquad(\text{all }w).
$$
For nonpositive b the expression is a minimum over q of quadratics with linear term $2(k-bP^{-1}q)^\top w$. The linear coefficients annihilate p, so square completion proves (1). For nonnegative b it is a maximum of finitely many convex quadratics invariant along p. On $p^\perp$ it is coercive and at a minimum the active gradients have zero in their convex hull, since a separating direction would decrease them all. Their combination q gives a quadratic attaining its minimum at the same w with the same value. This proves necessity and the reverse follows by bounding the maximum below.

## 2. External pricing and sharpness

Let $T=\sum G_{ii}/p_i$, $h=c-k^\top Gk$. If $b<0$, average the vertex tests in (1) with p. Then
$$
 h\ge b^2T,\qquad b\ge-\sqrt{c/T}.
$$
In fact with $d_i=c+H_{ii}-2k_i$ one has
$$
 d_i\ge (k-He_i)^\top G(k-He_i)+2|b|+b^2T .
$$
This follows by $HGH=H$ and $HGk=k-b\mathbf1$. The minimum on the **enlarged menu** drops by exactly
$$
 \frac{b^2}{h-2b}\ \le\ \frac1{T+2/|b|}.
$$
Indeed at external mass a the unconstrained optimum under total mass one has weights $(1-a)p-aGk$ on X and A price $2ab+a^2(h-2b)$. The path cannot reach a boundary up to and including $a=-b/(h-2b)$, since the price is then strictly negative at every positive step. This proves attainment. If $b\ge0$ there is no drop, since subtracting any possible multiple of p from the original masses only lowers or preserves the unnormalized A price until the boundary.

The universal row estimate is sharp. Restrict the universe to W or D and take $2\le n<N$ of its N atoms. In trace-four price units the matrix is $d I+\beta J$ for $(N,d,\beta)=(10,8,.14),(16,10,.315)$. The best n-point law is uniform on its subset. Then $H=d(I-J/n)$ and a missing atom has $b=-d/n$, $h=c=d(1-1/n)=b^2T$. The gain is exactly $d/(n(n+1))$. This also works under the compact rescaling, common within either family.

For unrestricted strictly decreasing negative minima we get a **uniform one-sided external row error** of order $n^{-38/35}$. Indeed T equals the trace of the pseudoinverse of $P^{1/2}HP^{1/2}$ by 103. Its Cauchy estimate gives $T\ge(n-1-r)^2/\sum_{j>r}\lambda_j$ on the positive eigenvalues in decreasing order. The tail proof there uses only centered PSD and the spectral break obtained by stationarity below zero. It gives $\sum_{j>r}\lambda_j\le423000/l^{12}$ for integer $l\ge16$ and the displayed rank budget $r=O(l^{70})$ of 103 §4 with l in place of its h. Choose l of order $n^{1/70}$ with $r\le n/2$. Since c is bounded on compact pairs, the assertion follows. This controls single rows against the chosen optimal list, without equating the gain on a one-point extension with the globally reoptimized gain.

## 3. A one-sided dual and a trap

More generally let H be such a centered menu matrix for a proposed threshold. To adjoin many external y, choose columns $t_y\le k_y$ entrywise with $p^\top t_y=0$. A sufficient test for nonnegative price on the union is copositivity on external laws of
$$
 A(y,z)-t_y^\top G t_z . \tag{2}
$$
This follows by square completion with vectors $Gt_y$ in the H form, keeping the leftover nonnegative cross payments. For general measures require measurable bounded lifts on the compact domain. For one external column the allowed t are exactly $k-bP^{-1}q$ when $b\ge0$. Thus (1) provides the diagonal test for (2). Joint feasibility can require giving up the best individual lifts.

Test this at $.94$ on W with an external D in the same Clifford star, using trace-four units. Write D directions as $U\varepsilon/\sqrt5$, $\varepsilon$ uniform over the sixteen parity signs when testing equality. For a W row $(i,\sigma)$ put $z=\sigma(U\varepsilon)_i$. In the notation of §1, for each external column
$$
 H=8(I-J/10),\qquad k_i^\sigma=-a+f(z),\quad
 a=73/100,\quad f(z)=[(1+z)^2-3/2]_+,\qquad
 A(D,D)=10(I-J/16).
$$
Here G acts as $1/8$ on centered columns. When $\sum k_i^\sigma>0$, the unique column minimizing the individual norm squares is $t=\min(k,\lambda)$ entrywise with $\sum t_i^\sigma=0$. Indeed $(t-\lambda\mathbf1)^\top(t'-t)\ge0$ for every allowed alternative.

Rotate coordinates one and two by cosine $4/5$ and sine $3/5$, leaving the others unchanged. The first two absolute values are $1/5,7/5$ in some order and all others equal one. The cap is $\lambda=3a/2$, since six entries stay at $-a$ and four are capped. Every individual norm cost is $15a^2/8<75/8=c$. Yet the mean of these columns is $-3a/8$ on the first four rows and $a/4$ on the last six. Thus (2) on uniform D gives **negative** $-15a^2/128$, although its true excess is zero.

## 4. A simultaneous repair with sharp norm

Allow independent rotations in any two disjoint coordinate planes, including either angle zero. The following lift matrix T of columns t, reusing the letter T locally, has
$$
 T\mathbf1=0,\quad \mathbf1^\top T=0,\quad T\le k,\quad
 \|T\|_{\rm op}\le8a<\sqrt{80}. \tag{3}
$$
The constant $8a$ is best possible uniformly under these constraints, already with just one angle $\pi/4$.

For each rotated pair the two absolute coordinates are $l=||\cos\theta|-|\sin\theta||$ and $r=|\cos\theta|+|\sin\theta|$. Put $u=[a-f(l)/2]_+$. Assign signed-row entries $-a$ on disagreement. On agreement assign $a-2u$ at the smaller coordinate and $a+2u$ at the larger. At a zero coordinate both entries equal $-a$. At an unrotated coordinate use the same rule with $u=0$. These choices pay no more than the available k. Indeed $f(l)+f(r)\ge1+2(l+r)\ge1+2\sqrt2>4a$ and $f(r)\ge f(1)>2a$. The larger coordinate has strict slack on agreement.

On each pair the even parts under sign reversal of the two corresponding W axes are opposite multiples of the character $\varepsilon_i\varepsilon_j$, of size u. The odd parts on positive W rows are signed functions of the two bits, taking magnitudes $a-u,a+u$ in swapped order. They are linear combinations of the two sign characters by oddness under simultaneous negation. Their inner product vanishes since the product has constant magnitude and opposite signs for the two relative signs of the bits. Equivalently the rotation sends the two diagonals of a square to perpendicular vectors. Thus each has mean square $a^2+u^2$. All characters used across pairs, the unrotated signs and the degree-two characters are mutually orthogonal since a nonempty proper product of the five bits has mean zero. Column and row sums vanish. The nonzero squared singular values contributed by a pair are $64u^2$ if nonzero and $32(a^2+u^2)$ twice. Each single axis contributes $32a^2$. This proves (3).

At angle $\pi/4$ on the first pair every column has two rows at one of those axes capped at $-a$. For any lift satisfying both sum constraints and the entry bounds, the means of the two rows on that axis, conditional on it being nonzero, must each be at least a. Apply the matrix to the character vector distinguishing the two cases. Its sixteen entries are $\pm1$ and its Euclidean norm is four. The first four output magnitudes are each at least $16a$. Hence its operator norm is at least $8a$.

For deviations v,w from uniform conditional shares on W,D respectively, the excess on the union is therefore at least
$$
 8\|v\|^2+10\|w\|^2+2v^\top Tw
 \ \ge\ (9-\sqrt{1+64a^2})(\|v\|^2+\|w\|^2).
$$
If both deviations vanish and both sectors occur, strict cross slack on agreements makes the actual excess positive. Only uniform W or uniform D attain the minimum on each such menu. The proof picks the lift for the whole jointly specified orientation. A mixture of different menus can have additional cross terms. The unrestricted sign remains open.

[Ledger](turns.csv) · [Exact checks](check.py) · [Independent reader](replay.py) · [Checks log](check.log) · [Replay log](replay.log). The ledger uses cosine $(1-t^2)/(1+t^2)$ and sine $2t/(1+t^2)$ with $t=m/40$ on the first pair. Loss is the spurious lowering of the residual at uniform D by the separate optimal columns. The proofs above include continuous rotations and all external replacement arguments.

## 5. Finite comparison control

[Signs.obl](Signs.obl) implements all five signs and ten two-sign products on four free bits by the public alternating comparison. A mask m uses the port vector obtained by swapping the two positions within each alternating pair. The four singletons and their sum give five bits of even total parity. Their ten two-bit sums use exactly the remaining nonzero characters. The [native control](native.py) checks each row, its separate reversal, pair orthogonality and every D shell count. The map from signs to Clifford vectors, common rotation and real price are supplied mathematical interpretations. This finite comparison does not recover a physical source or authenticate execution. [Native log](native.log).
