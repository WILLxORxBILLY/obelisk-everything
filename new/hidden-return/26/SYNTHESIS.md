## 26.10 · A quantitative cost for leaving the extreme history

**First disagreement lemma.** Suppose $\operatorname{rev}w$ first differs from $L$ after $k$ matching letters, with $k<|w|$. Then
$$
                       C-a_w\ge 2^{-16}8^{-k}.
$$
This deliberately conservative bound protects every off-path word in the construction below. For $k=0$ the last letter is B, so $a_w\le b$.

Let $K$ be the closure of all $M_v e$, empty input included. Put
$$
        g_n=e^t M_{\operatorname{rev}(L[:n])}=(d_n,d_n t_n).
$$
For $n\ge1$, $g_n x\le C$ on $K$. Equality holds at some $x_n\in K$ of slope $\sigma(L[n:])$. Indeed cut the last $n$ letters off the high words of 25.5 and pass to a cluster point. Their next reversed letters converge to this tail. The slope intervals shrink by [24.24](../24/MINIMAX.md) and equality excludes zero. Also $d_n\ge u^n>2^{-n}$.

Let $T=\sigma(\bar z)$. A bar exchanges letters. We claim
$$
 L[n]=B\Rightarrow t_n>T,\qquad L[n]=A\Rightarrow t_n<T,\qquad
                 |t_n-T|\ge 4^{-n}/50 ,
$$
using zero-based indexing. The row slope is the slope of the complemented reversal of the first $n$ letters, with terminal input zero. Before complementation, the counts of its first $j$ letters are
$\lfloor j\gamma+1-\{n\gamma\}\rfloor$ for $1\le j<n$. At $j=n$ the count is $\lfloor n\gamma\rfloor$ exactly. Compare with $\lfloor j\gamma+\gamma\rfloor$ for $z$. If the next letter is B the former counts are smaller or equal, strictly smaller at $j=n$. If it is A they are larger or equal. A full tie gives the smaller slope after the terminal zero. This proves the signs.

<!-- page -->

## 26.11 · The two contacts at the separating slope

All runs in $L,z$ and their complements have length at most two by the three-letter counts. Thus every true tail slope is in $[1/4,4]$ and separated from one by at least $1/5$. At the first unequal slope branch, or at terminal zero, the two residual slopes differ by at least $1/5$. More precisely their distance after mapping $s\mapsto s/(1+s)$ is at least $1/20$. For opposite branches compare with $1/2$ and use $s\le4/5$ or $s\ge5/4$. Terminal zero gives at least $1/5$. A common prefix of length $j$ has unweighted determinant one and entries at most $2^j$. The ordinary output slope difference is therefore at least $4^{-j}/20$ by the fractional linear difference formula. This proves the weaker constant in 26.10.

As $\{n\gamma\}$ tends to $1-\gamma$ from either side, the reversal counts converge on every fixed prefix to those of $z$. Thus $t_n\to T$ on both sequences. Irrational rotation supplies such visits. By boundedness pass to limits of $g_n,x_n$. Each limiting row supports $K$ at level $C$ by equality, so their identical slope gives the same row. We obtain two maximizing columns $y_A,y_B$ with slopes $s_A\le4/5$ and $s_B\ge5/4$, respectively. Their first coordinates are at least $1/25$, since the limiting first row entry is at most one and $C>0.81$, $1+Ts_i\le17$.

For a mismatch at $k\ge1$ take $y$ on the expected side and $x$ the actual column before the matched suffix. Its slope is on the opposite side of one, possibly equal to one. The support at $T$ gives $x_1(1+Ts_x)\le y_1(1+Ts_y)$. Hence
$$
 C-g_kx\ge g_k(y-x)\ge d_k y_1
        \frac{(t_k-T)(s_y-s_x)}{1+Ts_x}.
$$
The slope factor $|s_y-s_x|/(1+Ts_x)$ is at least $1/25$ on either wrong half-line. Multiplication proves 26.10.

<!-- page -->

## 26.12 · A rational penalty that vanishes exactly on L

Let $\delta=2^{-32}$ and, for an infinite string $x$, let $j_n$ be its B count through $n$ letters. Define
$$
 W(n,k)=\sum_{j=1}^{k}(j^2-3nj+n^2),\qquad
 V(x)=\sum_{n\ge1}\delta^n W(n,j_n).
$$
At every $n$, the unique maximizer on $0\le k\le n$ is $\lfloor n\gamma\rfloor$ by the two quadratic roots. Every wrong count costs at least one. For $x$ first differing from $L$ after $k$ letters,
$$
 \delta^{k+1}\le V(L)-V(x)\le 2(8\delta)^{k+1}.
$$
Indeed each marginal has absolute value at most $n^2$, so the count loss is at most $n^3\le8^n$. This score has a rational linear representation by translating the monomials of total degree at most three in the two counts and multiplying by $\delta$.

Let $\varphi$ denote the substitution $A\mapsto AB,B\mapsto A$. It fixes $z$. To check this, its B positions in $z$ (one-based) are $\lfloor j/\gamma\rfloor$. The A positions are $\lfloor j/(1-\gamma)\rfloor$, since the numbers of the two sequences through $n$ add to $n$. In $\varphi(z)$ the $j$th B therefore occurs at $\lfloor j/(1-\gamma)\rfloor+j=\lfloor j/\gamma\rfloor$.

Put $Sx=A\varphi^4(x[1:])$. This fixes $L$. The two images under $\varphi^4$ have length at least five and share the first five letters. Thus $Sx$ matches at least $1+5k$ letters, including when $k=0$. Consequently
$$
 G(x)=V(Sx)-V(x),\qquad
   \tfrac12\delta^{k+1}\le G(x)\le 2(8\delta)^{k+1}.
$$
Use $2(8\delta)^{2+5k}\le\delta^{k+1}/2$. This difference replaces the unknown calibration $V(L)$ by a calculation on the input itself.

<!-- page -->

## 26.13 · Accelerating any arithmetic witness

Suppose $m\in\mathcal D_L$. Evaluate the witness of 26.4 at arbitrary strings, writing $J(x)=\sum_{n\ge0} f(x[:n])$. Use
$$
     J_t(x)=J(A\varphi^t(x[1:])).
$$
If $x$ matches $k$ letters, the argument matches at least $1+h_t\max(1,k)$ letters, where $h_t=|\varphi^t(B)|$ for $t\ge1$. Therefore
$$
          |J_t(x)-m|\le \frac{2K\lambda^{2+h_t\max(1,k)}}{1-\lambda}.
$$
Choose $t$ so the right side is at most $\delta^{k+1}/4$ for all $k$, possible by geometric comparison. The desired history function is
$$
                         Q(x)=J_t(x)-G(x).
$$
Only the finite linear updates are required to be rational. It equals $m$ on $L$ and elsewhere satisfies
$$
                0<m-Q(x)\le3(8\delta)^{k+1}.
$$

Compute on a finite nonempty word of length $n$ with
$$
        x=(\operatorname{rev}w)A^\infty,\qquad
        q(w)=Q(x)+16^{-n}.
$$
Padding is a fixed preparation. If $k<n$, the deficit is covered by 26.10 since $3(8\delta)^{k+1}<2^{-19}8^{-k}$. If $k\ge n$, $16^{-n}$ covers the whole deficit. In both cases $16^{-n}\le 2^{-n}/8\le a_w/8$ for $n\ge1$. Thus the full strip holds. Use $q(\varnothing)=5/8$ separately. All these answers are uniformly inside $(0,1)$.

<!-- page -->

## 26.14 · From scalar bounds to rational affine maps

A recognizable series bounded by $K\lambda^{|v|}$ on all words has a rational representation whose **matrix products** decay at that rate, up to a constant. Reduce to reachable and observable spaces by rational elimination. Choose bases of prefix rows and suffix columns. Each entry of the product in these two frames is a fixed extension value $f(avb)$. Inverting fixed basis changes proves the bound. Zero series can be dropped.

Thus a sum over prefixes is represented by the vector recursion
$$
                   Y(ix)=d+D_i Y(x).
$$
It converges uniformly, since its $n$th term is $D[x[:n]]d$. A letter substitution is implemented by composing these affine maps over each image. Fixed output prefixes and discarding the first input letter preserve this class. For the latter, keep $Y(x)$ and the delayed coordinate $Y(x[1:])$ whose new value is the old $Y(x)$. The enlarged homogeneous products still decay. Direct sums handle differences. These operations implement 26.12–13 with exponentially contracting products over **all** command strings.

Initialize at the constant string $A^\infty$ by solving the rational fixed point equation. Prepending each newly issued letter then gives the padded reversed history in exactly the required chronology. Add a coordinate initialized at one and multiplied by $1/16$ each step. Add another initialized at one and sent to zero on either letter for the rational empty-input correction. A rational affine output gives $q$. No infinite tape or infinite-precision irrational initial state is supplied.

The growth estimate in 26.4 has a finite certificate once a minimal representation is given. Search for a block size such that every matrix product of that size has norm below one in the rational maximum row-sum norm. Blocking gives a rational decay certificate, and 26.14 ensures the search terminates on promised witnesses. Equality of the resulting infinite sum to the specified $m$ is a separate issue.

<!-- page -->

## 26.15 · A finite positive compiler

Let $F_i$ be the two rational affine updates just obtained and $D_i$ their linear parts. We give the positivity step since a signed rational recurrence alone would not answer this question.

Choose a rational $\rho<1$ above the exponential rate and a block size $N$ with all length-$N$ products smaller than $\rho^N$ in the infinity norm. The equivalent norm
$$
             \|x\|_*=\max_{|w|<N}\rho^{-|w|}\|D[w]x\|_\infty
$$
has a rational polytope unit ball $U$ and both updates contract differences by at most $\rho$. Let $R$ be the closed orbit of the prepared point, meaning the closure of its forward reachable set. It is compact and invariant. Its affine read is uniformly interior.

Choose a small positive rational $\epsilon$ so $\operatorname{conv}(R)+\epsilon U$ still reads strictly between zero and one. Choose a finite set $S$ of actual reachable points including the preparation within distance $(1-\rho)\epsilon$ of every member of $R$. All points of $S$ are rational. Then
$$
                  P=\operatorname{conv}(S)+\epsilon U
$$
is a rational polytope mapped into itself. Indeed the center images are within $(1-\rho)\epsilon$ of $S$ and the ball shrinks to radius $\rho\epsilon$. This construction can be found by increasing finite orbit depth and testing the rational inclusions.

Take the vertices as classical alternatives. Express the preparation and each updated vertex by rational convex weights on the vertices, using rational linear feasibility. Reading the affine output on vertices reproduces every forecast by barycentric propagation. Repair reinitializes the distribution. A diagonal measure-and-prepare quantum channel has the same rational entries as a superoperator. Even rational Kraus representatives can be obtained by splitting a rational weight $a/b$ into $ab$ copies of $(1/b)^2$.

This completes the equivalence. The compiler may increase dimension substantially. It proves equality of **finite existence** across the two physical models.
