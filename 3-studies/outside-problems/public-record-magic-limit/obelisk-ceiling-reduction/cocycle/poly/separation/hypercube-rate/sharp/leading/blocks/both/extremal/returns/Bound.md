# A uniform loss at the rotation ceiling

For every sufficiently large dimension, for every common unit state, the scaled uniform-edge response satisfies
$$
             p_r\sqrt r\,E_r \le 1-10^{-10}.
$$
Here $E_r$ denotes the supremum over states. The same inequality holds for any individual response in its place. This is a written theorem. The Lean declarations used in the arithmetic are listed at the end. The loss is small and the constants are conservative.

## 1. Signed adjacency and the overlaps of return paths

Let $A$ be any symmetric signing of the edges of a binary $r$-cube, divided by $\sqrt r$. Disjoint copies with different signs are allowed. Write $m_j=\tau(A^j)$ for the normalized trace, $d=1/r$, and $f$ for the probability of a negative square from a uniform vertex and two independent uniform directions. Equal directions count as positive. Then
$$
 m_2=1,\quad m_4=3-2d-2f,\quad
 m_6\ge15-30d+16d^2-30f,\qquad m_8\le105.
$$

A return has each direction an even number of times. Its weight relative to a positive signing is a sign. At length four the only possibly negative pattern is $ijij$. Its exact loss is $2f$. There are $r+6\binom r2=3r^2-2r$ unsigned returns. At length eight, pairing equal occurrences covers all returns and gives the upper count $105r^4$.

At length six the unsigned count is
$r+30\binom r2+90\binom r3=15r^3-30r^2+16r$.
To bound the **loss** overcount the returns by pairing equal letters and independently assigning a direction to each pair. Slide the left endpoint of a pair to its right endpoint then cancel, starting with the pair that closes first. Each crossing of two chords costs one interchange, and nested or disjoint chords cost none. An interchange multiplies the sign by one square product at the current vertex. For each fixed assignment the displacement to that vertex is independent of the starting point, so averaging the starting point and the two assigned directions gives expected loss $2f$ at each interchange. Distinct interchanges can visit the same square. The inequality
$1-\prod q_i\le\sum(1-q_i)$ for signs needs no independence. Across 15 pairings there are 15 crossings in total, since each choice of four positions gives one crossing with the remaining two positions paired. This proves the bound, including repeated directions.

For every real $x$,
$$
4000|x|\ge4040x^2-720x^4+48x^6-x^8 .
$$
[Moments.lean](Moments.lean) proves this by a factorization into nonnegative terms around $1.591$ and $4.57$. Apply the scalar inequality to the eigenvalues. Both the $f$ term and the linear $d$ term cancel. Thus every signing satisfies
$$
\boxed{\tau|A|\ge (2495+768/r^2)/4000.}
$$
This matrix lives on the cube labels. It is different from the exponentially larger quantum Hamiltonian $K$.

## 2. Near saturation controls both endpoint averages

Let $N=2^r$. Use the real Hilbert vectors $L_x=Z_xu$, $R_y=i X_{H_y}u$ from the [previous rotation argument](../README.md). They are unit vectors and their real cross Gram matrix $C$ vanishes off the incidence edges, because a commuting product has real expectation before multiplication by $i$. The argument below works for any two such lists. Set
$$
\sigma_e=\operatorname{sign} C_{xy},\quad
 w_e=\sqrt r\,|C_{xy}|,\quad \mu=\mathbb E_e w_e,\quad
 p=(1-1/r)^{(r-1)/2},\quad \delta=1-p\mu .
$$
Choose either sign on zeros. Edge expectations are uniform on the $Nr$ ordered left-to-right incidences. Write $g_x,g_y$ for the incident means of $w$ on the two sides.

Start with arrays $(0,R)$ and apply one matching rotation per direction in any order. On edge $e=(x,y)$ the rotation sends
$(a_x,b_y)$ to $(c_e a_x+\sigma_e t_e b_y,c_e b_y-\sigma_e t_e a_x)$ with $c_e^2+t_e^2=1$, $c_e,t_e\ge0$. For the inner product of final first array at $x$ with $L_x$, each contributing path switches exactly once. Distinct directions cannot cancel, so more switches force an off-edge endpoint. The unique-switch coefficient is $\sigma_e t_e$ times the cosines at $y$ before the switch and at $x$ after it.

Take $t_e=1/\sqrt r$. The projection at $x$ equals $p g_x$. The total squared norm is $N$, hence $\mathbb E_x(p g_x)^2\le1$. Reversing the roles, or transposing the orthogonal product, gives the same for $y$. In particular $\delta\ge0$ and
$$
 \mathbb E_x(p g_x-1)^2,\quad \mathbb E_y(p g_y-1)^2\le2\delta .
$$

## 3. Perturb exactly the large edges

Put $h_e=1_{w_e>\mu}$, $D=\mathbb E|w-\mu|$, $d_*=pD$, and $b=\sqrt{2\delta}$. Let $Th(e)$ average $h$ on all other edges at $x$ and all other edges at $y$, with weight $1/[2(r-1)]$ each. Then
$$
 p\mathbb E(wh)=p\mu\mathbb E h + d_*/2,\qquad
 p\mathbb E(w Th)\le p\mu\mathbb E h+b .
$$
Indeed, for endpoint means $\bar h$, Cauchy–Schwarz bounds the covariance of $p g$ and $\bar h$ by $b/2$ using $\operatorname{Var}(\bar h)\le1/4$. Average over the two sides. Omitting the edge itself multiplies this bound by $r/(r-1)\le2$ and subtracts $d_*/[2(r-1)]$. Also $p\mathbb E(wTh)\le1$.

Now set $t_e=(1+t h_e)/\sqrt r$ with $0<t\le1/10$ and $r\ge3$. At every selected edge the relative cosine is
$$
 \sqrt{1-(2t+t^2)/(r-1)}\ge1-(t+2t^2)/(r-1).
$$
The product of relative cosines is at least one minus the sum of losses. Average over direction orders. Each other direction appears before the switch with probability $1/2$, hence the expected sum of losses is at most $(t+2t^2)Th(e)$. The sine supplies $1+t h_e$. Since $(1+t)(t+2t^2)\le t+4t^2$, averaging the projections and using norm preservation gives
$$
 1\ge p\mathbb E[w(1+t h-(t+4t^2)Th)],
 \qquad t d_*/2\le \delta+t b+4t^2 .
$$
Thus near equality forces convergence to uniformity in mean absolute deviation, even for unbounded individual $w_e$ as $r$ grows.

## 4. A bounded trace test with small entries

Let $S$ have entries $\sigma_e/\sqrt r$ on edges and zero elsewhere. Use $A=\left(\begin{smallmatrix}0&S\\S^T&0\end{smallmatrix}\right)$, two signed cubes. For $a=3/200$ set $F(A)=A(A^2+a^2 I)^{-1/2}$ and let $B$ be its upper-right block. Its operator norm is at most one. Moreover,
$$
 |B_{xy}|\le1/(a\sqrt r)\qquad (x\sim y).
$$
To check this, remove the whole matching in the edge direction from $A$ to get $A'$. The norm difference is $1/\sqrt r$. No path in $A'$ crosses that coordinate, hence the entry of $F(A')$ is zero. For self-adjoint $U,V$,
$$
 F(U)=\frac2\pi\int_0^\infty U(U^2+(a^2+s^2)I)^{-1}\,ds,\quad
 \|F(U)-F(V)\|\le\|U-V\|/a.
$$
The identity follows by diagonalization. The integrand is the half sum of the two resolvents at $\pm i\sqrt{a^2+s^2}$. The resolvent identity bounds its difference by $\|U-V\|/(a^2+s^2)$, giving the inequality.

The Gram factorization implies $\langle C,B\rangle_F\le N$ by Cauchy–Schwarz on arrays and contractivity. On the other hand $C_e=w_e S_e$, so the entry bound gives
$$
 1\ge\mu\,\tau(AF(A))-D/a
 \ge\mu(2495/4000-a/2)-D/a .
$$
Indeed $\langle S,B\rangle_F/N=\tau(AF(A))$ and $0\le x-x^2/\sqrt{x^2+a^2}\le xa^2/(x^2+a^2)\le a/2$ for $x\ge0$.

For sufficiently large $r$, $p\le607/1000$. If $\delta\le10^{-10}$ then $b\le15\cdot10^{-6}$. At $t=1/200000$, the perturbation estimate gives $d_*\le 0.00011$. But
$$
 (1-\delta)\,0.61625\le p+(200/3)d_*\le0.614334.
$$
Contradiction. The proof holds uniformly before the supremum. The uniform edge law is admissible for $G_2$ and $p\to e^{-1/2}$, yielding the stated asymptotic improvement.

## Proof boundary

[Moments.lean](Moments.lean) checks the polynomial minorant, spectral sum with supplied moment hypotheses, sign loss under products, smoothing inequality, cosine perturbation, mean square calculation and scalar contradiction. The combinatorial counting, passage to the eigenvalues, nonconstant matching sweep, covariance and resolvent arguments above are written proofs. The kernel has no end-to-end theorem for this improved uniform ceiling.
