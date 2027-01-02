# How much error can hide an impossible coloring?

**A quantitative three-message theorem.** For the optical channel below, a connected graph with $m\ge1$ edges admits a proper three-coloring if and only if three equally likely messages with exactly the same input diagonal can be decoded with mean error

$$
\varepsilon\le \frac{10^{-6}}{m^2}.
$$

Whenever this is possible, zero error is possible. Conversely there are infinitely many graphs without a three-coloring on which the error can be as small as $160\pi^2/(243m^2)$. Thus the exponent two is sharp. The constants leave room for improvement.

The proof allows mixed inputs and any measurement of the output, with no reference or ancillary system. It requires exact equality of the old diagonals. The error refers to decoding probabilities, with no statistical estimation or apparatus noise model assumed.

## The channel

Let $G=(V,E)$ be a finite connected simple graph. Use one input mode per vertex and one more mode $\xi_e$ per edge. Set $d_u=\deg(u)$ for a vertex and $d_{\xi_e}=1$. An arbitrary ordering of the ends of each edge $e=uv$ fixes the order of the three output ports. Define

$$
K_e=\frac{|1\rangle\langle u|}{\sqrt{d_u}}
     +\frac{|2\rangle\langle v|}{\sqrt{d_v}}
     +|3\rangle\langle\xi_e|,\qquad
\mathcal N(\rho)=\sum_{e\in E}|e\rangle\langle e|\otimes K_e\rho K_e^\dagger .
$$

Each vertex splits its amplitude equally among its incident edges. Each extra mode enters just its own triple. Therefore $\sum_e K_e^\dagger K_e=I$. The edge flag is readable and classical. Because the output is block diagonal, compressing any three-outcome POVM to each flag gives the same probabilities. Write $F_{a,e}$ for those effects, with $a=-1,0,1$ and $\sum_a F_{a,e}=I_3$. Any classical decision rule can be absorbed into them.

Let $\rho_a$ be the three input states. Their common diagonal is $p_j$, indexed by all input modes. Write

$$
x_j=p_j/d_j,\qquad T_e=(u,v,\xi_e),\qquad q_e=\sum_{j\in T_e}x_j .
$$

The flag probability $q_e$ is the same for every message and $\sum_e q_e=1$.

## A coloring gives perfect decoding

Write $\omega=e^{2\pi i/3}$. Give each vertex its color $z_u\in\{1,\omega,\omega^2\}$ and each mode $\xi_e$ the color missing from its two ends. Choose

$$
p_j=\frac{d_j}{3m},\qquad \psi_a(j)=\sqrt{p_j}\,z_j^a,\qquad a=-1,0,1 .
$$

The weights sum to one because the vertices contribute total degree $2m$ and the extra modes contribute $m$. Every flag has probability $1/m$. Its normalized vectors are $(z_u^a,z_v^a,z_{\xi_e}^a)/\sqrt3$. They are orthogonal by $1+\omega+\omega^2=0$. Measuring in that basis reads the message.

## Small error forces every branch to matter

For $q_e>0$ let $\sigma_{a,e}=K_e\rho_a K_e^\dagger/q_e$ and set

$$
D_e=3-\sum_a\operatorname{Tr}(F_{a,e}\sigma_{a,e}),\qquad
\sum_e q_e D_e=3\varepsilon .
$$

Put $D_e=0$ on zero-probability branches. In an occupied branch suppress the index $e$ and let $w_j=x_j/q_e$ for $j\in T_e$. These are the three diagonal entries of every conditional state.

Since $\operatorname{Tr}\sigma_a^2\le1$ and $\operatorname{Tr} F_a^2\le\operatorname{Tr} F_a$, the Frobenius norm satisfies

$$
\sum_a\|\sigma_a-F_a\|_F^2\le 2D,\qquad
\left\|\sum_a\sigma_a-I_3\right\|_F\le\sqrt{6D}.
\tag{1}
$$

The second inequality uses Cauchy–Schwarz. Taking a diagonal entry gives $|3w_j-1|\le\sqrt{6D}$. Divide the difference of squares by $\sqrt{w_j}+1/\sqrt3\ge1/\sqrt3$ to get

$$
\left|\sqrt{x_j}-\sqrt{q_e/3}\right|\le\sqrt{2q_eD_e}.
\tag{2}
$$

This holds also when $q_e=0$, since then $x_j=0$ throughout the triple.

Connect any edge to one of maximum flag probability by a sequence of distinct edges in which successive edges share a vertex. Apply (2) twice at each shared vertex. Each edge contributes at most twice, so

$$
\sqrt{q_{\max}}-\sqrt{q_e}
 \le 2\sqrt6\sum_f\sqrt{q_fD_f}
 \le \sqrt{72m\varepsilon}.
$$

Assume now $\varepsilon\le10^{-6}/m^2$. Since $q_{\max}\ge1/m$ and $\sqrt{72\cdot10^{-6}}<1/2$, we obtain

$$
q_e\ge\frac1{4m},\qquad
\sum_e D_e\le12m\varepsilon\le12\cdot10^{-6},\qquad
w_j\ge\frac{1-\sqrt{6D_e}}3>\frac14 .
\tag{3}
$$

In particular the encoder cannot evade a difficult edge by assigning it negligible weight.

## From mixed states to edge phases

All $p_j$ are now positive. By positivity of the input matrices write

$$
\rho_a(j,k)=\sqrt{p_jp_k}\,\langle g_{aj},g_{ak}\rangle
$$

with unit vectors $g_{aj}$, using an inner product linear in its second argument. For example take the columns of $\rho_a^{1/2}$ divided by their lengths. These vectors factor the matrices mathematically. They are unavailable to the decoder.

In a branch $e=uv$, let $\gamma_a=\langle g_{au},g_{av}\rangle$. Every message has conditional success at least $1-D$. Since each success is at most $\operatorname{Tr} F_a$, the two other effects together have trace at least $2-D$. Thus $\operatorname{Tr} F_a\le1+D$, and

$$
\lambda_{\max}(\sigma_a)\ge\frac{1-D}{1+D}\ge1-2D.
$$

The purity deficit is a sum of nonnegative terms over pairs of modes, because $|\sigma_a(j,k)|^2\le w_jw_k$ and $\sum_jw_j=1$. In particular

$$
2w_uw_v(1-|\gamma_a|^2)\le1-\operatorname{Tr}\sigma_a^2
 \le 1-(1-2D)^2\le4D.
$$

By (3), $1-|\gamma_a|\le32D<1$. Define $\eta_a=\gamma_a/|\gamma_a|$. The error in matching the two vectors by a phase obeys

$$
\|g_{av}-\eta_a g_{au}\|^2=2(1-|\gamma_a|)\le64D .
\tag{4}
$$

The $(u,v)$ entry in (1) gives $|\sum_a\gamma_a|\le4\sqrt{6D}$. Replacing each correlation by its phase yields

$$
\left|\sum_a\eta_a\right|\le4\sqrt{6D}+96D\le11\sqrt D,
$$

where the last step uses $D\le12\cdot10^{-6}$. In particular, for $z_e=\eta_1/\eta_0$ we have $\big||1+z_e|-1\big|\le11\sqrt D$, since the third phase has modulus one. Therefore

$$
|(z_e-\omega)(z_e-\omega^2)|
 =\big||1+z_e|^2-1\big|\le33\sqrt D.
$$

The equality uses $|z_e|=1$. One factor has magnitude at least $\sqrt3/2$ by the distance between the roots. The nearer root $r_e$ thus satisfies

$$
|z_e-r_e|\le (66/\sqrt3)\sqrt{D_e}<40\sqrt{D_e}
\quad\text{if } D_e>0 .
\tag{5}
$$

At $D_e=0$ the distance is zero. The choice is unique because $40\sqrt{12\cdot10^{-6}}<\sqrt3/2$. Reversing the edge inverts $\eta_a$, $z_e$ and $r_e$.

## Closing the cycles

On a directed traversal of any simple cycle $C$, apply (4) successively. Multiplication by a phase preserves distances and the initial unit vector returns to itself. Hence

$$
\left|1-\prod_{e\in C}\eta_{a,e}\right|\le8\sum_{e\in C}\sqrt{D_e}.
$$

Taking the ratio for messages 1 and 0 doubles this bound. Replacing the ratios by the nearest roots costs at most the sum of (5), by telescoping products of unit complex numbers. With (3),

$$
\left|1-\prod_{e\in C}r_e\right|
 \le56\sum_{e\in C}\sqrt{D_e}
 \le56\sqrt{12}\,m\sqrt\varepsilon
 \le56\sqrt{12}\cdot10^{-3}<\sqrt3 .
$$

The product is a cube root of unity. Both nontrivial roots are exactly $\sqrt3$ from one, so the product is one on every cycle. Give a root vertex color $1$ and multiply the $r_e$ along paths in a spanning tree. Every other edge agrees with this assignment by its fundamental cycle. All ratios are nontrivial, so adjacent vertices have different colors. This proves the converse.

## Graphs that attain the inverse-square order

Take $n=3r+1\ge7$ and join each vertex $u$ modulo $n$ to $u+1$ and $u+2$. This is the square of the cycle, with $m=2n$ undirected edges. Every three consecutive vertices form a triangle. A three-coloring would repeat with period three around the cycle, impossible for this $n$.

Set $z_u=\exp(2\pi i r u/n)$. For each edge oriented $u\to u+s$, $s\in\{1,2\}$, set $z_{\xi_e}=z_u\omega^{-s}$. Use the same degree weights and centered messages $\psi_a(j)=\sqrt{p_j}z_j^a$ as in the perfect construction. Since

$$
z_{u+s}=z_u\omega^s e^{-2\pi i s/(3n)},
$$

the actual conditional vector differs from $z_u^a(1,\omega^{as},\omega^{-as})/\sqrt3$ only by a phase $e^{-2\pi i as/(3n)}$ on its second coordinate. The three ideal vectors form an orthonormal basis. Measuring in that basis gives success $|2+e^{-2\pi i as/(3n)}|^2/9$ for that message and edge.

Both step sizes occur equally often, all flags are equally probable, and $a=-1,0,1$ are equiprobable. Writing $\theta=2\pi/(3n)$ and using $1-\cos x\le x^2/2$ gives

$$
\varepsilon=\frac4{27}\big[(1-\cos\theta)+(1-\cos2\theta)\big]
 \le\frac{40\pi^2}{243 n^2}
 =\frac{160\pi^2}{243m^2}.
$$

The old diagonals still agree exactly. Even though perfect decoding is impossible on these graphs, the best error tends to zero at precisely the inverse-square order.

