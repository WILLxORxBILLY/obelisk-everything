# Uniform exclusion of split parity records

Consider distinct equality tables on an \(N\times N\) square with at most \(q\) labels. A record specifies every row and column parity of the equality indicators. Let \(F\) be the number of distinct tables giving one prescribed record. A constant-margin record has a single bit repeated on each margin, with the two bits allowed to differ. A **split record** has both bits on at least one margin. There is no multiplicity for choosing the locations of the minority bits. Complementing the tables converts all results to the difference convention by flipping all record bits for odd \(N\).

## Result

Fix any constant \(A>0\). As \(N\to\infty\), uniformly in integers \(q\ge N/(A\log N)\), the size of every split fiber is

\[
 O_A\!\left(\sqrt{\frac{\log N}{N}}\right)
\]

times the largest constant-margin fiber. In particular, no split record wins in this range for all sufficiently large \(N\). Combined with [the small-alphabet theorem](small.md), this excludes split winners for **every** \(q\ge3\) on all sufficiently large squares. Indeed, take \(A=24\) here and use \(12q\log(2q)\le N\) below the cutoff.

Write \(x=2q\exp(-N/q)\). The unique winner is the all-odd equality record under any of the following sufficient conditions in the same large-alphabet range.

* \(N\equiv q\pmod 2\) and \(x\to\infty\).
* \(N\) even and \(x\ge\log q-\log\log q+\omega(1)\).
* \(N\) odd and \(x\ge\tfrac12\log q+\omega(1)\).

Here \(\omega(1)\) denotes any quantity tending to positive infinity. In particular, all \(q\ge (1+\epsilon)N/\log N\) have the same unique winner for each fixed \(\epsilon>0\) and all sufficiently large \(N\). These estimates leave the comparison of constant margins in the transition windows to separate arguments.

## Count the labels actually needed

Write \(C(t)=\cosh t-1\), \(S(t)=\sinh t\). Variables \(a,b\) mark even rows and columns and \(u,v\) odd rows and columns. Mark the minimum number of labels by \(z\). The exponential generating function in the four vertex variables, ordinary in \(z\), is

\[
 G=(1+z(e^a-1))(1+z(e^b-1))
 \exp\{z[C(a)C(b)+S(a)C(v)+C(u)S(b)+S(u)S(v)]\}. \tag{1}
\]

Every shared label contributes a nonempty rectangle whose row and column sets are disjoint from those of every other rectangle. The parity of one group size determines the bit on the opposite group. Each nonempty set of isolated vertices on one margin needs exactly one additional label, distinct from any label on the other margin. This proves (1) by decomposing a table into its uniquely determined rectangles and isolated sets. To count one prescribed record multiply by its four factorials after coefficient extraction and sum over label degrees at most \(q\).

Let \(r_*\) solve \(r_*\sinh r_*\cosh r_*=N\), and put

\[
 p=\min(q,\sinh^2 r_*),\qquad
 N=p r\coth r,\qquad s=\sinh r,\qquad
 z=p/s^2,\qquad \nu=p/s.
\]

These definitions give \(r\ge r_*\), \(0<z\le1\), \(\nu^2=pz\le p\). In fact \(r\coth r\) increases from one to infinity, and \(r_*\sim(\log N)/2\). Uniformly, \(p\asymp_A N/\log N\), \(r\asymp_A\log N\). If \(p<q\) then \(z=1\). If \(p=q\), then

\[
 \nu=2q e^{-N/q}(1+O(r e^{-2r}))=x+o(1),
\]

because \(e^{-2r}=O(1/p)\). The following scale will be used throughout.

\[
 L=\frac{(N!)^2 r^{-2N} e^p z^{-q}}{N\sqrt p}.
\]

### A local estimate

At the positive radius \(r\), a factor \(S\) induces the distribution of a Poisson variable of parameter \(r\) conditioned to be odd. A factor \(C\) induces that law conditioned to be positive even. Specifically the probability at \(j\) is \(r^j/(j!S(r))\) or \(r^j/(j!C(r))\) on the relevant support.

For \(k\ge p/2\) independent copies of either law, the largest atom of their sum is \(O((kr)^{-1/2})\). For \(k\sim p\) and any admissible target differing from the mean by \(o(\sqrt{kr})\), the probability is \((2+o(1))/\sqrt{2\pi kr}\).

To verify this, the characteristic function \(f(t)\) is \(S(re^{it})/S(r)\) or \(C(re^{it})/C(r)\). Each law has variance asymptotic to \(r\) and absolute third centered moment \(O(r^3)\), by differentiation of its generating series. At distance at least \(1/(4r)\) from \(\pi\mathbb Z\) one has \(|f(t)|\le 1-c/r\) with an absolute \(c>0\). Indeed the numerator modulus is bounded by \(\cosh(r|\cos t|)+1\), and the denominator is asymptotic to \(e^r/2\) with relative error \(O(e^{-r})\). For \(|t|\le1/(4r)\) let \(X,X'\) be independent with the given law. Then

\[
 1-|f(t)|^2=\mathbb E[1-\cos(t(X-X'))]\ge c'rt^2.
\]

For the bound restrict to \(X,X'\le2r\) and use \(1-\cos y\ge y^2/4\) there. The excluded second moment is \(O(r^2e^{-c''r})\), by weighting a Poisson tail with \(2^{X-2r}\) and differentiating twice. Both conditioning events have probabilities bounded below. Integrating \(|f|^k\) gives the atom bound. Since \(k\ge p/2\) and \(r=O_A(\log p)\), the contribution from outside the two arcs, at most \(e^{-ck/r}\), is negligible compared to \((kr)^{-1/2}\). After centering and scaling \(t\) by \(1/\sqrt{kr}\), Taylor expansion gives the standard Gaussian limit with error \(O(r^{3/2}/\sqrt k)\) on each bounded interval. The Gaussian bound just obtained gives dominated convergence, and the arc at \(\pi\) repeats the arc at zero at admissible targets. Fourier inversion gives the stated asymptotic.

### Lower bounds from constant margins

Use the notation \(F_{\rm oo}\) and \(F_{\rm ee}\) for all-odd and all-even equality records. Write \(M_0\) for the largest of the constant-margin counts. Then

\[
 F_{\rm oo}/L\ \gtrsim\ z^{[q\not\equiv N\pmod 2]}. \tag{2}
\]

For \(p=q\) choose \(k=q\) or \(q-1\) of parity \(N\). For \(p<q\) choose an integer \(k\le p\) of that parity within two of \(p\). Use only the term \((z S(u)S(v))^k/k!\) in (1). After evaluation at \(r\), division by \(e^p\) gives the Poisson mass at \(k\) for mean \(p\), of order \(p^{-1/2}\) by Stirling's formula. Conditional on this count, the two coordinates are independent sums of \(k\) odd variables. Their means differ from \(N\) by \(O(r)\). The two target probabilities thus have product of order \(1/N\). Undoing the weight on labels contributes \(z^{q-k}\) relative to \(L\), proving (2).

For \(\nu\le\log p\), necessarily \(p=q\) for large \(N\). In this range

\[
 F_{\rm ee}/L\ \gtrsim\
 \begin{cases}
 e^{-2\nu}&N\text{ even},\\
 \nu^2 e^{-2\nu}&N\text{ odd}.
 \end{cases} \tag{3}
\]

For even \(N\), use \(q\) even-by-even rectangles. For odd \(N\), use \(q-2\) such rectangles and a nonempty odd isolate group on each margin. The extra two groups supply \((zS(r))^2=\nu^2\). In both cases the evaluated rectangle factor, divided by \(e^p\), is the Poisson mass at \(q\) or \(q-2\) for mean \(p\), multiplied by

\[
 (C(r)/s)^{2k}=\exp(-2\nu+o(1)),\qquad
 C(r)/s=1-(1-e^{-r})/s.
\]

Here \(k=q\) or \(q-2\), with error \(O(\nu^2/p+1/s)\) in the exponent. The mean of a positive even group is \(r\coth(r/2)\), exceeding the odd-group mean by \(r/s\). The target displacement is \(O((1+\nu)r)=o(\sqrt N)\). In the odd case restrict the two odd isolate sizes to at most \(2r\), an event of probability tending to one. The remaining target on each side has even parity and the same displacement bound. The local estimate proves (3).

## Upper bounds for an arbitrary record

Let \(h,k\le N/2\) be the numbers of minority vertices on the two sides, breaking ties arbitrarily. Write \(d\in\{0,1,2\}\) for the number of even majorities. Use radius \(r\) on both majorities. For the minority of size \(h\) use radius \(t_h\), with \(t_0=0\), and likewise for \(k\). The ratio of the factorial and radius factors to the corresponding part of \(L\) is \(B(h)B(k)\), where

\[
 B(h)=\binom{N}{h}^{-1}(r/t_h)^h,\qquad B(0)=1.
\]

At these radii, weight each monomial of a factor in (1) by its evaluated value divided by the value of the factor. This gives a probability distribution on its exponent vector. Take these vectors independently, using one exponential factor for each rectangle type. Write \(G_*\) for the value of (1), \(J\) for the sum of the label exponents, and \(E\) for the event that the four vertex totals equal the prescribed counts. The exact identity behind the bounds is

\[
 \frac{F}{L}
 =N\sqrt p\,B(h)B(k)e^{-p}G_*\,
 \mathbb E\big[z^{q-J}\mathbf1_{E}\mathbf1_{J\le q}\big].
\]
 The factor for rectangles joining the two majorities supplies a Poisson count \(K\) of mean

\[
 \mu=p(C(r)/s)^d=p-d\nu+O(1). \tag{4}
\]

Conditional on \(K\), the two majority coordinates are independent sums of \(K\) variables of the appropriate laws. Let \(Y\) be the total label degree of all other factors. After fixing their full exponents, the cap \(K+Y\le q\) and the conversion back to unweighted counts give the factor \(z^{q-K-Y}\) on the allowed terms.

If \(z\le1/2\), for each fixed \(K\) the joint probability of that count and any two specified majority coordinates is \(O(1/(N\sqrt p))\). For \(K\ge p/2\) use the local atom bound and Stirling's bound on the largest Poisson mass. For \(K<p/2\) the Poisson tail is exponentially small in \(p\) by the exponential moment of \(-K\), since \(\mu\sim p\). Summing \(z^{q-K-Y}\) over allowed \(K\) costs at most two. If one or more slots must remain unused, this improves to \(2z\). For \(z>1/2\), just drop the cap and the weight and average the conditional atom bound, obtaining \(O(1/N)\). Thus define

\[
 W=\begin{cases}1&z\le1/2,\\ \sqrt p&z>1/2.\end{cases}
\]

The uniform cost after normalization by \(L\) is \(O(W)\). This reasoning works for **any specified subset of the other factors' exponents**, so one can also use the sum of the evaluated terms of just that subset in the bounds below.

By (4), the majority product divided by \(e^p\) contributes \(O(e^{-d\nu})\). An isolate factor for an even majority costs at most \(1+z(e^r-1)\le1+2\nu\). For \(h,k<p\) put

\[
 w=\max(1,\nu),\qquad t_h=\log(1+h/w).
\]

Both \(C(t_h),S(t_h)\le h/w\). The other three rectangle terms in the exponent are at most \(h+k+hk/p\le2(h+k)\), since \(zs=\nu\) and \(z=\nu^2/p\). The two possible minority isolate factors cost at most \(e^{h+k}\). We have proved

\[
 \frac{F}{L}\ \lesssim\ W(1+2\nu)^d e^{-d\nu}\,D(h)D(k),\quad
 D(h)=e^{3h}B(h)
 \le \left(\frac{e^3h}{p\log(1+h/w)}\right)^h\quad(h>0). \tag{5}
\]

Here \(D(0)=1\), and the last inequality uses \(\binom{N}{h}\ge(N/h)^h\) and \(N\ge pr\). For fixed \(j=1,2\), uniformly on \(j\le h<p\),

\[
 D(h)=O((w/p)^j). \tag{6}
\]

Indeed for \(h\le\log p\) use \(h/\log(1+h/w)\le w+h\le w(1+h)\), then bound the first \(j\) factors by \((e^3 w/p)^j(1+h)^j\) and the remaining ones by \(2^{-(h-j)}\) since \(w\le\sqrt p\). For \(h>\log p\) monotonicity of \(h/\log(1+h/w)\) gives a base at most \(e^3/\log(1+\sqrt p)\), so the bound beats every inverse power of \(p\). This proof of (6) also allows any fixed polynomial in \(1+h\) on the left.

If \(\max(h,k)\ge p\), take radius \(r\) on all four variables. The four rectangle terms cost at most \(e^{4p}\) before normalization and the two isolate terms at most \((1+2\nu)^2\). The larger minority gives a divisor of at least \(\binom{N}{\lceil p\rceil}\ge(N/\lceil p\rceil)^{\lceil p\rceil}\). Thus \(F/L\) is smaller than any inverse power of \(p\). This remains true relative to \(M_0\) since \(\nu\ge p^{-O_A(1)}\) and (2) applies.

## Excluding all split records

We prove the equivalent bound \(F/M_0=O_A(p^{-1/2})\) for split records. In (5) suppose \(h+k>0\). If \(h+k=1\), the two majorities must differ and \(N\) must be odd, because the total odd counts on both sides have the same parity. Thus \(d=1\) in this case.

**When \(z>1/2\).** Equation (2) gives \(M_0\gtrsim L\), and \(\nu>\sqrt{p/2}\). For \(d>0\) the exponential loss in (5) beats any polynomial. For \(d=0\) the minority total is at least two. Equations (5) and (6) give \(F/L=O(\sqrt p\,(w/p)^2)=O(p^{-1/2})\).

**When \(z\le1/2\) and \(\nu\ge1\).** Equation (2) gives \(M_0/L\gtrsim\nu^2/p\). For \(h+k\ge2\) this proves \(F/M_0=O(1/p)\) by (5) and (6). For \(h+k=1\), the upper bound is \(F/L=O(\nu^2 e^{-\nu}/p)\), so \(F/M_0=O(e^{-\nu})\). This suffices for \(\nu>\log p\). Otherwise (3) gives a second bound \(F/M_0=O(e^\nu/p)\). Taking the geometric mean proves the claim.

**When \(\nu<1\).** Now \(p=q\) and \(W=1\) for all large \(N\). Equations (2) and (3) give \(M_0/L\gtrsim1\) unless \(N\) is odd and \(q\) is even, so (5) and (6) suffice except in that case. There \(M_0/L\gtrsim\nu^2\) by (3). We show that every split record also pays a factor \(\nu^2\) in (5), up to a polynomial in \(1+h+k\).

For this last argument recall \(e^{t_h}-1=h\). A rectangle type meeting just the row minority has Poisson mean at most \(\nu h\), and one meeting just the column minority has mean at most \(\nu k\). A type meeting both has mean at most \(z h k\). The probability of a nonempty minority isolate group is bounded by \(zh\) or \(zk\). A nonempty majority isolate group has probability at most \(2\nu\). These bounds refer to the independent factors used in deriving (5), with the probability of a positive Poisson count bounded by its mean.

* If \(h,k>0\), a doubly incident rectangle or a minority isolate already costs at most \(z(hk+h+k)\). In their absence a rectangle type of each singly incident kind must occur. Independence bounds their joint probability by \(\nu^2 hk\).
* Suppose only one minority is nonempty, say \(h>0\). The other margin is constant, so **every active row group has the same size parity**. A minority isolate alone costs at most \(zh\). In its absence at least one singly incident rectangle must occur, costing at most \(\nu h\). If a majority isolate occurs as well, independence supplies the remaining factor \(O(\nu)\). If no isolates occur, using all \(q\) labels would partition the odd number \(N\) of rows into an even number \(q\) of groups of the same size parity. This is impossible. The unused slot improves the geometric sum over the majority count by the factor \(z\) established above. Transposition handles the other orientation.

As \(z=\nu^2/p\), these cases give the asserted extra factor \(O(\nu^2(1+h+k)^2)\). Absorb the polynomial by (6) to obtain \(F/M_0=O(1/p)\). This completes the exclusion.

## Beyond the transition

It remains to compare constant margins, so \(h=k=0\). With \(z>1/2\) the exponential loss for \(d>0\) already proves strict all-odd dominance. For \(z\le1/2\), equations (2) and (5) bound the ratio to the all-odd fiber by

\[
 O\left((1+2\nu)^d e^{-d\nu}
       (p/\nu^2)^{[q\not\equiv N\pmod2]}\right).
\]

Here \(p=q\) and \(\nu=x+o(1)\). At equal parity this tends to zero for \(x\to\infty\). At opposite parity and \(x\to\infty\), the bound is \(O(q e^{-x}/x)\) for \(d=1\) and \(O(q e^{-2x})\) for \(d=2\). Odd \(N\) rules out \(d=1\) for constant margins by consistency. This proves the stated sufficient conditions. Finally \(2q e^{-N/q}\) increases in \(q\) and at \((1+\epsilon)N/\log N\) it grows faster than \(\log N\). Above the unconstrained saddle point \(z=1\) the bound already applies with no upper restriction on \(q\).
