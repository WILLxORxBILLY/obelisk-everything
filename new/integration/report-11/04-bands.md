# 04 · One band per step, independent of the case count

This gives a second closed staircase. Its size is controlled by the dimensions saved. It has a further consequence for the geometry of arbitrarily large devices in [Chapter 05](05-limit.md).

## Theorem 4 · The location and price of every step

Suppose $1/2<p\le1$ and put $q=1-p$. For each $1\le k\le\lfloor(n-1)/2\rfloor$ set
$$
 r=1+\left\lfloor\frac{n-1}{k}\right\rfloor,\qquad
 j=n-(r-1)k\in\{1,\ldots,k\}.
$$
These $r,j$ depend on the step $k$, independently of the input bias. The squared-bias breakpoint for saving at least $k$ dimensions is
$$
 p_k(n)=1-\frac1{r-1+V_{k,j}(r)},\qquad
 j/k\le V_{k,j}(r)\le1 .
$$
If $2j\ge k$ then $V_{k,j}(r)=1$. Otherwise $V_{k,j}(r)<1$. The step includes its right endpoint. In particular there is never a need to check two different degree bands for a step.

For an explicit formula using **only signs** at the input, let $A_k=0$ when $rq<1$, and $A_k=1$ when $(r-1)q\ge1$. In the remaining band set $A_k=1$ if $2j\ge k$ or $nq\ge k$. Else use (5) below. Then
$$
 \boxed{\displaystyle D_Q(n,\beta)=2n-\sum_{k=1}^{\lfloor(n-1)/2\rfloor}A_k .}
$$
Terms after the last successful saving are zero. Several breakpoints can coincide. At $0<p\le1/2$ retain Chapter 02's separate answer.

**Locating the step.** At $rq<1$ each hub of saving $s$ requires degree at least $rs+1$. A nonempty forest saving $k$ then needs at least $rk+1>n$ edges. Conversely a single star on $n$ edges with $n-k$ central dimensions realizes $p=1-k/n$. Use that many rows of the unitary Fourier matrix as its contraction. This is the point $v=j/k$ in $v=1/q-(r-1)$. At $v=1$, [saturation](../report-10/03-breaks.md) gives $\lfloor2n/(2r-1)\rfloor$ savings, at least $k$ exactly when $2j\ge k$. Compactness at a fixed charged dimension and monotonicity in $p$ now give all claims on the location and endpoint. The same counting argument with degree at least $2s+1$ gives the upper summation index.

### The bounded list in (5)

Consider all labelled forests on $h=1,\ldots,k$ **internal** vertices, with $c$ components including isolated vertices. Use each unordered pair at most once. Color each component from its least index. Write $l_i$ for internal degree. Attach integers
$$
 1\le s_i\le k,\quad \sum_i s_i=k,\qquad
 0\le \lambda_i\le j,\quad c+\sum_i\lambda_i\le j.
$$
Define
$$
 d_i=(r-1)s_i+1+\lambda_i,\quad
 a_i=d_i-l_i,\quad h_i=d_i-s_i,\quad b_i=\max(0,a_i-s_i).
$$
Omit a template if some $a_i<0$. Its compressed diagram has a hub of size $h_i-b_i$ and an opposite private bank of size $a_i-b_i$ per vertex. Include empty blocks. Use a single complex contraction $K$ between the two colors, a Hermitian slack $Z$ with $K^*K+Z^2=I$, and the following residual equations.

* For each internal edge block $E$ impose $\|x\|^2=1,\ y=Ex,\ \|y\|^2=p+t^2$, with its own complex vectors and real slack.
* For every private block $F_i$ impose $\|F_i\|_{\rm HS}^2=a_i p-b_i+u_i^2$ with its own real slack. All other blocks are free.

Let $P_\tau$ be the sum of squared real and imaginary residuals for this template. Apply Chapter 02, (2)–(3), to that polynomial, denoting the two resulting signatures by $S_{\tau,0},S_{\tau,1}$. Use
$$
 \boxed{\displaystyle A_k=1-\prod_{\tau}
       \left[1-\operatorname{sgn}(S_{\tau,0}+S_{\tau,1})\right].}
 \tag{5}
$$
All index sets are bounded by functions of $k$. The product includes every admissible template without any sequential choice of a predecessor. The empty product is one. When a direct sum of components is feasible, its rectangular compression is feasible. Conversely the diagonal component blocks of any feasible matrix can be used separately.

**Why this suffices.** If a device saves more than $k$, reduce integral savings to $k$ by increasing hub multiplicities. A vertex reduced to zero savings can be split into separate leaves by the line restriction in [10 §01](../report-10/01-normal.md). Remove all perfect single-edge components for this test. The remaining degrees satisfy $d_i\ge(r-1)s_i+1$ in the band, and the edges used number exactly $(r-1)k+c+\sum_i\lambda_i$. This gives the stated list. [Private compression](../report-10/04-certificate.md) gives the displayed equivalent residuals. For the converse restore every removed matched pair and use a separate two-dimensional exact bit for each unused case. The cost is $2n-k$. Thus (5) handles multiple savings at a vertex, extra degree, different tree shapes and all interactions in a common read. It makes no extremal-path assumption.

**Size proof.** The combined rows and columns number at most $\sum_i(l_i+s_i)=2(h-c)+k\le3k-2$. Hence the matrix and norm slack use at most $(3k-2)^2$ real coordinates. Each edge needs at most $2(l_i+l_{i'})+1$ more. The edge and bank terms together require at most $2\sum_i l_i^2+h-c+h\le4(k-1)^2+2k$. This gives at most $13k^2$ coordinates in all. Each sum of squares has degree at most four with bounded unit sublevel, by the same column and slack bounds as in Chapter 02. Neither the number of signs per step nor their degrees need increase with $n$ at fixed $k$. Only the integer coefficients change. For rational $p$ this gives a bit complexity bound of the form $f(k)$ times a fixed polynomial in the input bit length for **testing** the step. Indeed each intermediate coefficient in the bounded products has bit length at most a function of $k$ times one plus that input length. The function $f$ can be enormous.

### A consequence at high precision

Put $q>0$. If $nq$ tends to a finite nonintegral $\alpha$ as $n\to\infty$, the saving is eventually exactly $\lfloor\alpha\rfloor$. The star gives $\lfloor nq\rfloor$ and the degree bound gives at most $(n-1)q/(1-q)$. At an integer $\alpha=k\ge1$ the only alternatives eventually are $k-1$ and $k$. The exact boundary for the latter, in the residue $j=1+((n-1)\bmod k)$, is
$$
 q\ \ge\ \frac{k}{n-j+k V_{k,j}(r)}.
$$
In particular $nq=k$ itself suffices. For bounded $nq$ only boundedly many steps are needed, regardless of the number of cases. [Chapter 05](05-limit.md) identifies the second-order coefficient without any growing Hilbert spaces.
