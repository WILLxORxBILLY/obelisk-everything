## 24.9 · Selecting the critical pair

The shear example is due to Hare, Morris, Sidorov and Theys ([Theorem 1.1](https://arxiv.org/abs/1006.2117)). Here is a derivation tailored to the probability and interval certificates. It needs no numerical decision about equality of spectral radii.

Let $t$ vary over the reals. Use the pair $U,e^t V$ and define $R(t)$ as the limit of the maximum norm over length $n$ products raised to $1/n$. Submultiplication gives existence and the infimum formula. Equivalent norms give the same limit. Put $f(t)=\log R(t)$. It is convex, nondecreasing and 1-Lipschitz by the limit of the finite maxima of affine log rates, whose slopes are fractions of B's. Repeating a word shows its spectral rate is at most $R(t)$. Moreover
$$
 R(t)>\max(1,e^t).
$$
Indeed $U^j V$ and $V^j U$ have trace $j+2$ and determinant one before scaling. For large $j$, each overcomes the single opposing weight relative to the corresponding pure letter. All pure normalized runs therefore decay.

At this $t$ divide both letters by $R(t)$. Every product has spectral radius at most one. Its diagonal entries are at most one, and prepending a matrix on the left bounds the lower left entry by $R(t)$ and the upper right by $R(t)e^{-t}$. Thus all products are bounded. The absolute monotone norm
$$
 N(x)=\sup_{w}\|M_w |x|\|_\infty
$$
is finite, includes the empty test and makes both normalized letters contractions. Here $|x|$ means entrywise absolute value. The norm and all extremal words in the next two sections are for this fixed $t$.

<!-- page -->

## 24.10 · Order forces balance

Let $X$ be all bi-infinite wait tapes every finite factor of which has operator norm one. It is nonempty by arbitrarily long extremal segments and compactness. For each tape choose at every cut a nonnegative unit vector $x$ propagated forward and a nonnegative dual unit covector $g$ propagated backward with $gx=1$. On each finite segment maximize at a nonnegative input by absoluteness, then take a norming functional at the output and replace its coordinates by their absolute values. Pull it back. All inequalities are equalities. Compactness on growing segments gives the stated simultaneous choices.

Pure runs are bounded, so every sufficiently long segment contains both letters and its matrix is strictly positive. Both vector and covector are interior to the positive quadrant. The right slope $r=x_2/x_1$ is ordered by the reversed past with A before B. Both slope maps are strictly increasing and their images are separated:
$$
 r\mapsto r/(1+r)<1,\qquad r\mapsto 1+r>1.
$$
The left slope $l=g_2/g_1$ has **opposite** order to the future because transpose swaps the shears up to scale. Comparing two cuts, the products of cross evaluations cannot exceed one:
$$
 (1+l_1r_2)(1+l_2r_1)\le(1+l_1r_1)(1+l_2r_2).
$$
Consequently $r_1>r_2$ and $l_1<l_2$ cannot coexist.

Align any two tapes at any offsets. Between two successive mismatches of the same sign the reversed past and forward future would have exactly the prohibited orders. Thus successive mismatches alternate. Counts of B in any two length-$m$ factors across $X$ differ by at most one, for every $m$. This is a joint restriction on actual order, stronger than equal one-letter statistics.

<!-- page -->

## 24.11 · Every parameter has just one extremal density

Write $a_m,b_m$ for the smallest and largest B count at length $m$ in $X$. Tiling long pieces by $m$-blocks puts every limit frequency in $[a_m/m,b_m/m]$. The intervals have widths at most $1/m$. Hence there is just one frequency $\eta(t)$, uniformly over factors.

This extends to finite extremal words even if they do not extend to $X$. For fixed $m$, some finite padding distance $D_m$ guarantees that every $m$-block in a norm-one word at least $D_m$ letters from both ends belongs to the language of $X$. Otherwise a subsequence around one forbidden block would converge to a bi-infinite counterexample. Every subsegment of a norm-one word also has norm one. Tiling the interior and sending length to infinity and then $m$ to infinity proves the assertion.

**Derivative.** Evaluating long factors of $X$ in the same norm at $t+h$ gives $f(t+h)\ge f(t)+h\eta(t)$. Conversely for each fixed length $m$, the maximum log rate at $t+h$ in this norm is an upper bound, exact at $h=0$. In a sufficiently small neighborhood only the finitely many maximizing words at zero can contribute. The difference quotients are therefore bounded on the right from above by the largest of their frequencies, and on the left from below by the smallest. Let $m$ grow. The two bounds meet, giving $f'(t)=\eta(t)$.

A spectral maximizing word at this parameter would make every repetition norm one, since its spectral radius after normalization would be one. Its frequency would have to be $\eta(t)$. Irrational density excludes **all** such words. This argument concerns normalized products. Individual singular values above one in another norm cause no problem.

<!-- page -->

## 24.12 · Forcing a square at every Fibonacci scale

Set $\varphi=(1+\sqrt5)/2$ and $\gamma=\varphi^{-2}$. Choose a minimizer of $f(t)-\gamma t$ on $[-\log4,0]$. At zero the alternating product attains the Euclidean norm bound $\varphi$, giving derivative $1/2$. At the left endpoint the derivative is at most $\log(\varphi)/\log4<\gamma$ by convexity and $f\ge0$. For example $\varphi^8<4^3$ and $3/8<\gamma$. Thus every minimizer is interior, with irrational density $\gamma$. Define $\alpha=e^t,\ R=R(t)$. Uniqueness and computation follow below.

Use Fibonacci numbers $F_0=0,F_1=1$. For $n\ge4$ let $q=F_n,\ p=F_{n-2}$. Induction gives $\gcd(p,q)=1$ and
$$
 |q\gamma-p|=\varphi^{-n},\qquad (q+1)\varphi^{-n}<1.
$$
For the latter use $F_n\le\varphi^{n-1}$. By balance all length-$q$ windows have either floor or ceiling count for $q\gamma$. The long-run fraction with count different from $p$ is $|q\gamma-p|$ by averaging the sliding count, ignoring two bounded ends. The union bound on $q+1$ consecutive starts therefore gives a run of $q+1$ counts all equal to $p$. Subtract adjacent windows. The leaving and entering bits agree for $q$ consecutive steps. Thus there is an actual square $ww$ of an extremal length-$q$ word.

This is a deterministic density argument on a chosen tape. It invokes no choice probabilities, mixing assumption, actual programming of an infinite tape, or observer access to an external clock.

<!-- page -->

## 24.13 · Turning a square into certified intervals

Let $T$ be the trace of the **unweighted** shear product of the lower mechanical word whose bit $i$ is $\lfloor(i+1)p/q\rfloor-\lfloor ip/q\rfloor$ for $0\le i<q$. This is also the trace for $w$. For any $0<k<q$, $k\gamma$ and $kp/q$ have the same floor since their difference is less than $1/q$ and the latter is at least $1/q$ from an integer. Prefix counts $s_i$ of $w$ therefore have heights $s_i-ip/q$ with pairwise differences strictly below one in absolute value, including the equal end heights. Take their maximum $\beta\in[0,1)$. Then $s_i=\lfloor ip/q+\beta\rfloor$. Such a word is a cyclic shift of the lower word, since the fractional residues run through the grid in steps of $p/q$. Trace is cyclic.

Write $Z=R^q/\alpha^p$ and $M=M_w$. Its eigenvalues $r\ge s>0$ satisfy $r\le1$ and $r+s=T/Z$. Thus $Z\ge(T+\sqrt{T^2-4})/2>T-1$ and $d=\det M=Z^{-2}\le D=(T-1)^{-2}\le1/9$. The last inequality uses $T\ge4$ from the length-three mixed product and entrywise monotonicity. The square gives $\|M^2\|_N=\|M\|_N=1$. Cayley–Hamilton yields
$$
 1\le r+s+d,\qquad r\ge(1-d)/2,\qquad s=d/r\le3d.
$$
Consequently $r\ge1-4D$ and
$$
                 T-1\le Z\le T/(1-4D).
$$
Only integer traces and rational arithmetic are required.

<!-- page -->

## 24.14 · Pinning the real inputs without an oracle

For a previous pair $(Q,P)$ with enclosure for $Z_0$, the determinant $b=qP-pQ$ is $+1$ or $-1$ by the Fibonacci recurrence. Thus
$$
 \alpha=Z_0^{-qb}Z^{Qb},\qquad R=Z_0^{-pb} Z^{Pb}.
$$
These are interval operations on positive rational endpoints. Their log widths go to zero. Indeed $T\ge (1-4D)Z\ge(5/9)R^q$, $R>1$, so each input log width is $O(1/T)$ and multiplication by the adjacent lengths still gives convergence to zero. This proves uniqueness of the minimizing parameter and supplies an algorithm for **arbitrary precision** by continuing until the desired width. The two reals are exact via these nested enclosures. No rational or algebraic claim is made.

[The integer computation](switch.py) intersects successive bounds through $q=610$. The final decimal intervals, rounded outward, have width $10^{-46}$:
$$
\begin{aligned}
 \alpha&=0.7493265463303675579439619480913446720913273702\ldots\\
 R&=1.4092472220583487407043107717592591357469222744\ldots
\end{aligned}
$$
The optional initial lower bound $R>21/20$ follows already from $U^4V$ at $\alpha=1/4$, since $(3+2\sqrt2)/4>(21/20)^5$. Either these enclosures or the much shorter coarse bounds in 24.4 suffice for the static fit.

**Why the infinite effect matters.** A length-$n$ extremal product has norm one. Its norm cannot be accounted for solely by unobservable directions. Two independent prefix differences form a basis, and empty and A are independent suffix functionals. By equivalence of finite-dimensional norms, some such prefix and suffix detect a difference bounded below independently of $n$. Repeating any fixed nonempty block instead drives every difference to zero. Thus every periodic test separately misses the failure of uniform forgetting.
