# What happens between neighboring side lengths?

Write \(b_{\rm t}(N)\) for the corrected terminal boundary and \(b_{\rm a}(N)\) for the earlier boundary on even sides from [Theorem C](switches.md). Use natural logarithms. All claims concern sufficiently large side lengths unless a limit is stated.

## Theorem D. Plateaus and an exact two-step law

Within each parity subsequence the last switch never goes backwards and cannot skip an allowed index:
\[
 \boxed{Q_{N+2}-Q_N=J_{N+2}-J_N\in\{0,2\}.}
\]
For even \(N\), the last odd alphabet size \(P_N\) with sole equality winner \(E\) obeys the same two-step law. Consequently, the long-term increases within each parity coexist with the diverging drop between adjacent even and odd sizes.

For any large admissible \(q\), the number of side lengths in the corresponding parity subsequence with \(Q_N=q\) is
\[
 \log q-\log\log q+O(1).
\]
For the earlier boundary the number with \(P_N=q\) is \(\log q+O(1)\).

**Proof.** Write \(U_N\) for either discrete index and \(b(N)\) for the corresponding real boundary. The proof of Theorem C gives
\[
 b(N)-2-\eta_N\le U_N\le b(N)+\eta_N,\quad
 \eta_N=O(\log^7 N/N),\qquad b'(N)\sim 1/\log N.
\]
Thus \(U_{N+2}-U_N\) is an even integer strictly between \(-2\) and 4. This proves the step law and ensures that every sufficiently large allowed \(q\) occurs. The first side of that parity with \(U_N\ge q\) differs from \(b^{-1}(q)\) by at most \(2+o(1)\). Indeed the uncertainty in real side length from the error term is \(O(\eta_N\log N)=o(1)\), before rounding to the side-length lattice. The length of the plateau is therefore
\[
 \frac{b^{-1}(q+2)-b^{-1}(q)}2+O(1).
\]
In the notation \(N=r f(r)\), \(b(N)=r+B(r)/D(r)\) of Theorem C, its inverse has derivative \((f(r)+rf'(r))/(1+O(1/r))\). Here \(r=q+O(\log q)\), \(r f'(r)=O(1)\), and the displayed three functions \(f\) give the claimed lengths.

## Theorem E. The two rounding errors become independent

Along the even integers, the pair
\[
 \left(\frac{b_{\rm a}(N)-P_N}{2},\quad
       \frac{b_{\rm t}(N)-Q_N}{2}\right)
\]
has limiting uniform distribution on the unit square. Along odd integers the second coordinate has limiting uniform distribution on the unit interval. The probability convention here is the proportion of side lengths of the stated parity up to a growing cutoff. The sequence itself is deterministic. The conclusion includes independence of the two limiting rounding errors, even though the derivatives of their real boundaries are asymptotically equal.

**Proof.** By exact rounding on a set of density one it suffices to work modulo one with \((b-p)/2\), where \(p\) is the parity of the allowed alphabet sizes. The omitted side lengths have zero limiting proportion. Put \(s=\log N\). From \(N=r f(r)\) and the three explicit functions in Theorem C,
\[
 b_{\rm a}'=\frac1s+\frac{\log s+O(1)}{s^2},\qquad
 b_{\rm t}'=\frac1s+\frac{2\log s+O(1)}{s^2}.
\]
Indeed \(f(r)=s-\log s+O(1)\) or \(s-2\log s+O(1)\), \(rf'=O(1)\), and the derivative factor arising from \(B/D\) is \(1+O(1/r)\).

Take any fixed nonzero integer frequency vector \((j,k)\), with \(j=0\) on the odd subsequence. For integer \(m\) and \(N=2m+\delta\), \(\delta\) fixed, set \(g(m)=(j b_{\rm a}(N)+k b_{\rm t}(N))/2\), ignoring the absent term on odd sides. Constant phase shifts do not affect the argument. On the dyadic interval \(Y\le m\le2Y\),
\[
 g'(m)=d_Y(1+o(1)),\qquad
 d_Y=\begin{cases}
 (j+k)/\log Y & j+k\ne0,\\
 k\log\log Y/\log^2 Y & j+k=0.
 \end{cases}
\]
The estimate is uniform, and \(d_Y\ne0\) since the frequency vector is nonzero. In the second case the difference between the two derivative expansions is essential.

For any subinterval of this dyadic interval, replacing the exponential sum of \(e^{2\pi i g(m)}\) by the integral costs \(O(1+Y|d_Y|)\), by bounding each unit interval by the supremum of the derivative. The change of variable \(u=g(m)\) bounds that integral by \(O(1/|d_Y|)+o(Y)\), since the Jacobian is \((1+o(1))/d_Y\) and a complex exponential has bounded primitive. Both bounds are \(o(Y)\). Summing dyadic intervals proves vanishing of every nonconstant Fourier average. This gives uniform distribution by the Fourier criterion: trigonometric polynomials have the claimed averages, continuous periodic functions follow by uniform approximation, and rectangles follow by upper and lower continuous approximations to their indicators.

### A consequence for the number of tied pairs

Let \(H_N\) count alphabet sizes with winner set exactly \(M\) at even \(N\). Outside a zero-density set, \(H_N=(Q_N-P_N)/2\). Hence
\[
 H_N-\frac{b_{\rm t}(N)-b_{\rm a}(N)}2
\]
has limiting triangular density \((1-|t|)_+\) on \([-1,1]\). It is the difference between the two independent limiting uniform coordinates. This describes the order-one residual after centering by the **corrected** window length.
