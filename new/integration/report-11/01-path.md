# 01 · The four-center path and the complete nine-case staircase

## Theorem 1

Use [Report 10, Theorem 1](../report-10/01-normal.md) at c0710437. Load case $i$ and bit $b_0$ once. One specified unitary per command, every finite word allowed including the empty word, one common terminal binary measurement. The desired bit changes by the parity of the selected row of a full-row-rank binary command table. The bias $\beta=1-2e>0$ is required on every input and every word. All dimensions of all summands count. There is no receipt, intervening readout, decoder history, free clock, external flag or reload. Initial states can be mixed. Put $p=\beta^2$.

Let $B$ be the unique real root in $(0.80089909,0.80089910)$ of the following polynomial, with $b$ the bias variable.
$$
\begin{aligned}
G(b)={}&133299128 b^{20}-488809408 b^{19}+311754644 b^{18}
+910256784 b^{17}\\
&-1245603378 b^{16}-479871360 b^{15}+1418220237 b^{14}
-109144480 b^{13}\\
&-800618444 b^{12}+214715012 b^{11}+252476488 b^{10}
-90749684 b^9\\
&-46016314 b^8+16897272 b^7+4928321 b^6-1063448 b^5\\
&-303460 b^4-91900 b^3+3038 b^2+15068 b+796 .
\end{aligned}
$$
Then
$$
\boxed{
D_Q(9,\beta)=
\begin{cases}
10 & 0<p\le1/2,\\
14 & 1/2<p\le B^2,\\
15 & B^2<p\le2/3,\\
16 & 2/3<p\le4/5,\\
17 & 4/5<p\le8/9,\\
18 & 8/9<p\le1 .
\end{cases}}
$$
The [exact enclosure](certificates/path.json) is
$$
0.641439361502515499741806 < B^2 <
0.641439361502515499741807 .
$$

### What survives stripping the implementation

For $p>1/2$ Report 10 reduces arbitrary, possibly noncommuting implementations to a forest. The reduction uses the parity quotient of the closure of the physical words. Each sign needs a witnessing block of the common readout. Twists of higher-dimensional irreducibles cost at least two dimensions per assigned case at these biases. The remaining characters give a forest by independence. Conversely on a feasible tree one can realize all updates by fixed commuting sign involutions. A vertex $v$ of degree $d_v$ and dimension $h_v$ saves $s_v=d_v-h_v$ relative to separate perfect bits. Every internal vertex can be taken to save at least one, leaves have size one, and $s_v\le (1-p)d_v$. With opposite vertex colors as rows and columns, feasibility means a **single rectangular contraction** whose block on every edge has norm at least $\beta$. Nonedges are unrestricted.

For $1/2<p\le 2/3$ the integer count gives at most four savings on nine edges. Near the possible upper end for four, $p>5/8$, equality in the count requires a single tree with $d_v=2s_v+1$ at every hub. This implies $s_v=1$, since $2/5>1-p$. There are only two four-hub trees, both with total degree three at every hub. The branching star stops at $p=5/8$ by [10 §05](../report-10/05-stars.md). The path decides the question. Above $B^2$ through $2/3$ a pair and an isolated star save three on eight edges. Pad by one perfect case. The bounds in [10 §03](../report-10/03-breaks.md) coincide for every higher band at $n=9$. Below the new crossing use the same attaining path through every smaller high bias. At and below $1/2$ apply the Pauli result of [09 §05](../report-09/05-toggle.md).

## 1. Cutting the middle edge

Write the path $A-L-R-D$, four centers of dimension two with two private leaves at each end and one at each middle vertex. Apply the [leaf-bank compression](../report-10/04-certificate.md) at both ends. Remove one matched dimension on each end and on its private bank. This reduces the feasibility test from 14 dimensions to 10, with all four removed dimensions restored for execution. Write $b=\sqrt p$, $q=1-p$, $t=2p-1$.

Order the row half as $L$ (two coordinates) and the surviving private leaf of $A$ (one). Order its column half as $A$ (one) and the private leaf of $L$ (one). The opposite half is the transpose layout. Each half is a contraction
$$
 Z=\begin{pmatrix}F\\g\end{pmatrix},\qquad
 F\in\mathbb C^{2\times2},\quad g\in\mathbb C^{1\times2},\quad
 \|F_1\|^2,\|F_2\|^2\ge p,\quad |g_1|^2\ge t ,
$$
where subscripts denote columns. Write $P$ for projection onto the two center coordinates. Place the two halves as $Z,W^*$ in the upper right and lower left corners of the full matrix. The top left $3\times3$ corner $Y$ has just one demand, $\|PYP\|\ge b$.

**Reflection lemma.** It is necessary and sufficient that one admissible half satisfy
$$
  \|P\sqrt{I-ZZ^*}P\|\ge b .
$$
Indeed for a full contraction, $YY^*\le I-ZZ^*$ and $Y^*Y\le I-WW^*$. Polar decomposition and Cauchy–Schwarz give
$$
 |\langle u,Yv\rangle|^2
 \le \langle u,\sqrt{YY^*}u\rangle\langle v,\sqrt{Y^*Y}v\rangle
$$
for every pair of unit vectors in the respective center spaces. By monotonicity of the positive square root at least one half passes. Conversely the unitary reflection
$$
 U=\begin{pmatrix}
 \sqrt{I-ZZ^*} & Z\\
 Z^* & -\sqrt{I-Z^*Z}
 \end{pmatrix}
$$
passes the entire test. Its square is the identity by singular value decomposition. Thus identical reflected halves are sufficient even though no symmetry was imposed on the adversarial carrier. This argument works for any tree consisting of two identical rooted halves joined at their roots, in the corresponding rectangular layout.

## 2. The residual two-by-two problem

Let $S=\sqrt{I-Z^*Z}$ and $u=1-b$. The compressed top left of the reflection is $I_2-F(I+S)^{-1}F^*$. Because $F$ is square, its greatest eigenvalue is at least $b$ precisely when $F^*F-u(I+S)$ has some nonpositive direction. Equivalently
$$
 \lambda_{\max}\big(S^2+g^*g+uS\big)\ge b .
$$
Set $\delta=q-t$. The diagonal of $S^2+g^*g$ is bounded by $q$. For its first coordinate this implies $|S_{11}|^2+|S_{12}|^2\le\delta$. For a fixed actual $x_0=S_{11}$ and $y=|S_{12}|$, the off-diagonal magnitude of the tested matrix is bounded by
$$
 y(x_0+z+u)+\sqrt{q-y^2-x_0^2}\ h,\qquad z=S_{22},\quad h=|g_2|,\quad z^2+h^2\le q-y^2.
$$
One must justify replacing the first-column inequalities by equalities. In particular, increasing $x_0$ while holding $y$ fixed can decrease the second term. The following normalization avoids that error.

**Normalize the whole private row first.** Scale $g$ by $\sqrt t/|g_1|\le1$. Only its first entry is requested. This decreases $Z^*Z$ in positive order, increases $S$, and therefore increases the compressed $I_2-F(I+S)^{-1}F^*$ in positive order. In particular a strict central inequality stays strict. Now $|g_1|=\sqrt t$. We can bound $x_0$ above by $x=\sqrt{\delta-y^2}$, including inside the off-diagonal bound with the normalized $g_1$.

Take absolute values of the test direction, with ratio $\eta\ge0$ of the second modulus to the first. With $w=y^2=\delta-x^2$ the upper bound on the unnormalized excess over $b$ is
$$
 -A+2\eta\sqrt w(x+u)-C\eta^2+
 2\eta\sqrt{(q-w)\big(t+(\sqrt w+u\eta/2)^2\big)},
\quad A=b-q-u x,\quad C=b-q.
$$
Here Cauchy–Schwarz maximizes the $(z,h)$ terms against the disk of squared radius $q-w$. The omitted direction with first entry zero has strictly negative excess at the crossing because $C>u\sqrt q$. All steps permit arbitrary phases. Equality can be checked afterwards against the positive matrix constraints that were relaxed.

## 3. A polynomial certificate at the contact

From here to the end of the proof take $b=B$. For $w>0$ write $\eta=k\sqrt w$. Define
$$
 \begin{split}
 H&=A-2kw(x+u)+Cwk^2,\\
 f(x,k)&=H^2-4wk^2(q-w)\big(t+w(1+uk/2)^2\big).
 \end{split}
$$
We show $H>0$ and $f\ge0$ for all $0\le x\le\sqrt\delta,\ k\ge0$. This excludes every strict improvement, including $w=0$ by continuity in $(x,\eta)$ before rescaling. If a higher bias worked, the half test at $B$ would be strict by the reflection lemma and normalization.

The only algebraic inputs to [path.py](path.py) are the coefficients of $G$ and two rational polynomials $X,K$ in $B$ of degree below 20 in [coords.json](certificates/coords.json), in increasing power order. In formulas involving $f(x,k)$ the capital letters $X,K$ denote numbers. The letter $K$ here is the contact parameter, not the device. The [discovery replay](discover.py) regenerates all three input polynomials from the quartic by two discriminants and the linear subresultants. The following is a reproducible sign certificate. No numerical minimization is used to verify it.

* The root lies in the stated isolating interval and $\sqrt\delta<0.276$. On $0\le x\le0.276$ one has $A>3/8$, $C>2/5$. Therefore $AC>w(x+u)^2$ throughout the physical range and $H>0$.
* The quartic discriminant in $k$ factors exactly as
  $$
  \operatorname{disc}_k f=256t\,A^2(t+x^2)^2w^6D(x)
  $$
  with $D$ of degree ten. In the field $\mathbb Q[B]$, $D=(x-X)^2D_8(x)$, where $D_8$ is strictly positive on $[0,0.276]$.
* Write the quartic in $\eta$ using $k=\eta/\sqrt w$ for $w>0$. Its leading coefficient exceeds $9/50$, its quadratic coefficient is in $(-1/10,0)$, and its constant term is $A^2$. Both odd coefficients are negative by expansion. For negative $\eta$ even the even part is positive, since $(1/10)^2<4(9/50)(3/8)^2$. For positive $\eta$ there are at most two roots by Descartes' rule. Away from $X$ the discriminant is strictly positive. Two simple real roots and a conjugate pair would give a negative discriminant. Four real roots have been excluded. Thus the quartic is positive away from $X$, and nonnegative at $X$ by continuity.
* For each polynomial sign assertion the verifier converts power coefficients to Bernstein coefficients on four or eight rational subintervals. On $[a,a+h]$, if the polynomial in $z=(x-a)/h$ has coefficients $c_i$ and degree $m$, its Bernstein coefficients are $\sum_{i\le j}c_i\binom ji/\binom mi$. Each is positive by rational enclosure of $B$ after reduction modulo $G$. The [receipt](certificates/path.json) gives strict lower bounds, in trillionths, for the named polynomials. Exact substitution gives $f(X,K)=f_x(X,K)=f_k(X,K)=0$.

## 4. Attainment on the original fourteen dimensions

Use $x=X,\ k=K,\ y=\sqrt w$ and
$$
 L=\sqrt{\frac{q-w}{t+w(1+uk/2)^2}},\quad z=Ly(1+uk/2),\quad h=L\sqrt t,
 \qquad S=\begin{pmatrix}x&y\\y&z\end{pmatrix},\quad g=(\sqrt t,h).
$$
The certificate gives $x,k,w,z^2,h^2>0$, $x^2 z^2>w^2$ and $x^2+z^2+2w<1$. Thus $S$ is positive and contractive. The matrix $I-S^2-g^*g$ has both diagonal entries $p$, and the absolute value of its off-diagonal entry is
$$
 y(x+z)+\sqrt t\,h<1/8+3/10<p.
$$
The first upper bound uses $2w(x^2+z^2)<1/64$, the second $th^2<9/100$. Take $F$ to be the positive square root of this matrix. Then $Z$ has precisely the claimed residual square root $S$. Every relaxed bound in the test direction $(1,k\sqrt w)$ is attained. Since $H>0$ and $f=0$, the central projection has top eigenvalue at least $B$, hence exactly $B$. The reflection is a feasible five-by-five compressed contraction.

At both endpoints restore a perfect matched direction across the endpoint and its leaf bank. Apply the two-coordinate Hadamard change of basis within each private leaf bank, so that each leaf sees squared norm $(1+t)/2=p$. The final rectangular block is seven by seven. Use its Hermitian off-diagonal dilation as the **actual fourteen-dimensional** readout observable. Assign signs along paths from one root, prepare the two singular directions of the loaded edge with relative sign $(-1)^{b_0}$, and apply each command's diagonal signs as in [10 §01](../report-10/01-normal.md). This is one uniform device. The direction selection occurs at loading. Neither the hidden edge nor the previous commands are available at readout. [Witness replay](witness.py) constructs the matrices and verifies all parity classes separately from the exact certificate.

## 5. Why a radical formula is impossible

The square-free modular factor degrees of $G$ at primes $47,67,19$ are respectively $(20),(1,19),(1,1,2,5,11)$. The first proves irreducibility over the rationals. The Frobenius cycle theorem for square-free reductions gives a 19-cycle and an element whose 55th power is a transposition. Transitivity and the 19-cycle make the group doubly transitive. Conjugating the transposition gives all transpositions. Thus the Galois group is $S_{20}$. In particular $B$ cannot be expressed by radicals over $\mathbb Q$. Neither can $B^2$, since taking one more square root would give $B$.

This rules out a universal list of exact breakpoints built from rational constants by arithmetic and radicals, even with finite choices among such values for each fixed $n$. It does not exclude a closed sign formula for evaluating the dimension at a supplied real bias. [Chapter 02](02-staircase.md) gives that formula. There is no assertion of impossibility for arbitrary special functions.
