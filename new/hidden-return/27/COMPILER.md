## 27.18 · If attainable, the optimum permits almost complete refresh

**Theorem.** Suppose any finite rational device attains the value. There is a fixed finite classical dimension in which, for every rational $0<\epsilon<1$, another rational optimum has both stochastic matrices of the form
$$
            (1-\epsilon)\omega\mathbf1^t+\epsilon W_l
$$
with the same strictly positive rational distribution $\omega$ and rational stochastic $W_l$. At $\epsilon=0$ attainment is impossible because the forecast after any wait would be one rational number. This is a conditional sharp distinction. The decision to replace the private state by $\omega$ is an optional implementation of a supplied stochastic law. It gives no right to reset the physical source.

We strengthen the compiler in [26.12–15](../26/SYNTHESIS.md). Use the morphism
$$
                S(A)=AAB,\qquad S(B)=AB .
$$
It fixes $L$. Indeed the $j$th B in $S(L)$ ends block $j$ at $3j-\lfloor j\gamma\rfloor=\lceil j/\gamma\rceil$. The images under $S^2$ have length at least five and begin with the same three letters.

Use $V_0$ from 27.14 with rational $\delta\downarrow0$. Rearranging its absolutely convergent sum gives
$$
 V_0(x)=\sum_{n\ge1}\delta^n\sum_{j=1}^{k_n}Q(n,j),
$$
where $k_n$ counts B's through position $n$. Indeed $H(n,j)=\sum_{r\ge0}\delta^r Q(n+r,j)$. The integer score loss at a first wrong count is at least one and the loss at any length is at most $n^3$. If $x$ matches $L$ for exactly $k$ letters, $S^2x$ matches at least $5k+3$. Therefore for sufficiently small $\delta$
$$
 \delta^{k+1}/2\le V_0(S^2x)-V_0(x)\le 2(8\delta)^{k+1}.
$$

<!-- page -->

## 27.19 · A fixed-dimensional construction as precision increases

By [26.9 and 26.14](../26/EXTRACTION.md) with [its stable reduction](../26/SYNTHESIS.md), take an affine rational vector recursion $Y(lx)=b_l+D_lY(x)$ with exponentially decaying products, and affine read $J(L)=m$. Here $J$ reads $Y$ and the input is an infinite string. If $x$ matches $k$ letters then $S^t x$ matches at least $h_t(k+1)$ letters for some $h_t\to\infty$, by common initial images and minimum lengths. Choose $t\to\infty$ fast enough to ensure $|J(S^t x)-m|\le\delta^{k+1}/4$. Define
$$
 Q_*(x)=J(S^t x)+V_0(x)-V_0(S^2x).
$$
Its deficit below $m$ is at most $3(8\delta)^{k+1}$ and nonnegative. At $L$ it is zero.

Use rational squares $\delta$ and put $\tau=\sqrt\delta$. For $x=(\operatorname{rev}w)A^\infty$ and $n=|w|$, take
$$
        q(w)=Q_*(x)+\tau^n(5/8-Q_*(A^\infty)).
$$
The bracket lies between $1/16$ and $1/8$ for small $\delta$. For $k<n$ apply [26.10](../26/SYNTHESIS.md), since $3(8\delta)^{k+1}<2^{-19}8^{-k}$. For $k\ge n\ge1$ the added term dominates the deficit. It is at most $2^{-n}/8\le a_w/8$. The initial read is exact, so this is an optimum by the full error strip.

The raw vector consists of $Y$, two four-coordinate score vectors, and a last coordinate initialized at one and multiplied by $\tau$. The three string recursions use respectively $S^t$, the identity and $S^2$ on each newly issued letter. Composition over longer finite words changes no dimensions. Preparation uses the rational fixed point of the all-A update on each block.

<!-- page -->

## 27.20 · Why positivity and a common reset survive

As $\delta\to0$ both vector updates converge uniformly on bounded sets to the same constant $c=(Y(L),0,0,0)$. Indeed the composed linear products for the first block vanish and its two image prefixes approach $L$. The score blocks have linear parts and translations tending to zero. The preparation tends to $c+e_{\rm last}$. The affine reads converge to an affine functional taking values $m$ and $5/8$ at these two points.

Choose a fixed rational simplex containing both points strictly inside and reading strictly between zero and one at all vertices under this limiting functional. To see existence, enclose the segment in a thin full-dimensional simplex by putting a small transverse base just before one endpoint and an apex just beyond the other. Perturb the vertices to rational coordinates. For all sufficiently small $\delta$ the simplex still contains the initial point and both images of every vertex in its interior, and the reads remain interior. Take barycentric coordinates. All entries are rational. Each transition column converges to the same interior column, the coordinates of $c$.

For given $\epsilon$, sum the row minima over **both** letter matrices and all columns. The sum tends to one, so eventually exceeds $1-\epsilon$. Normalize this vector of minima to obtain $\omega$. Entrywise subtraction gives the claimed stochastic representation. Every choice can be found by searching rational data with the strict finite tests once the arithmetic witness and its decay certificate are supplied.

**Consequence.** Any two private distributions moved by the same $n$ commands under this compiler have total variation distance at most $\epsilon^n$ times their initial distance. The distinction between histories can survive in the fresh input at each step. The bound concerns two preparations given the same wait history. It does not say that two different histories give the same forecast.

<!-- page -->

## 27.21 · Exact specialization to commuting updates

Define $\mathcal P_L$ to be the rational constants plus finite sums evaluated at $L$ of
$$
    \sum_{n\ge0} u^{n-k_n}v^{k_n} P_{x_{n+1}}(n,k_n),
$$
where $P_A,P_B$ are rational polynomials of arbitrary finite degree, $k_n$ counts B's in the first $n$ symbols, and $u,v$ are nonzero rational numbers of magnitude below one.

**Equivalence.** A finite rational optimum with commuting difference maps, rational spectra and exponentially fading products exists exactly when $m\in\mathcal P_L$. Classical and quantum existence again coincide in this class. If a witness has degree $r$, the compiler requires degree at most $\max(r,2)$.

For necessity take the common generalized eigenspace decomposition of 27.16. On each nonzero block expand powers of the two commuting unipotents by the binomial theorem. The coordinates are polynomials in the two counts times the corresponding scalar products. Blocks with a zero multiplier contribute only a rational prefix on $L$. Fading and the extreme suffix force value $m$ there.

For sufficiency take one basis of all monomials through the degree of each term. Right translation of the polynomial row by $(1,l)$ is a rational unipotent matrix. Both translations commute. Multiply by the corresponding discount and take the coefficient vector of the immediate reward as translation of the affine state, reading the constant monomial as in 27.15. The maps of 27.19 use compositions of these same linear parts. Commutation, rational spectra and the degree bound survive substitution. The two extra scores have degree two and the pad has degree zero. Barycentric change on the full simplex is an affine isomorphism on the difference space. The diagonal quantum implementation adds a common zero block on coherences.

This separates two tasks. The arithmetic witness needs to hit one exact value. The compiler supplies the global maximum and the finite-word constraints. Section 27.13 excludes degree one for the **finished optimum**. It does not exclude every linear reward as an arithmetic witness before compilation.
