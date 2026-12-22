# The last switch and every switch before it

## Statement

Fix \(N\) named rows and \(N\) named columns. Label their \(2N\) positions from a common alphabet of size \(q\), allowing repeats and unused letters. A difference table \(X\) has entry 1 when its two labels differ. Its record consists of the \(2N\) row and column sum parities. Count each distinct table once. Let \(\mathcal A_q\) be the **set** of records attained by the largest number of tables, so ties are included. Define

\[
 J_N=\#\{q\ge3:\mathcal A_q\ne\mathcal A_{q+1}\},\qquad
 Q_N=\max\{q\ge3:\mathcal A_q\ne\mathcal A_{q+1}\}.
\]

Use zero for an empty maximum. The sequence stabilizes, since \(N+1\) labels suffice to realize every possible table. Give each distinct row label its own name and use one more name for any columns that match no row.

**Theorem A.** For all sufficiently large \(N\), the changing indices form exactly the interval \(\{3,4,\ldots,Q_N\}\). In particular
\[
\boxed{J_N=Q_N-2,\qquad
Q_N=\frac{N}{\log N-2\log\log N+c_N+o(1)},\qquad
c_N=\begin{cases}\log 4&N\ \mathrm{odd},\\\log 2&N\ \mathrm{even}.\end{cases}}
\]
All logarithms are natural. In particular the leading constant for both counts is **one**. The two subsequences have distinct second-order behavior. In adjacent even and odd sizes,
\[
 Q_{2n}-Q_{2n+1}\sim\frac{2n\log 2}{\log^2(2n)}.
\]

**Theorem B.** Here is the complete order of the winners, valid simultaneously for all \(q\ge3\) once \(N\) is sufficiently large. Use **equality** bits for the proof, obtained from the difference record by flipping every bit if \(N\) is odd. Let \(O\) mean the singleton set consisting of the all-odd equality record, \(E\) the singleton all-even record and \(M\) the pair of constant-margin records with opposite bits. The two members of \(M\) tie by transposition.

- For \(q\equiv N\pmod2\), the answer is always \(O\).
- Along the opposite parity of \(q\), for **odd** \(N\) the answer goes from \(E\) to \(O\).
- Along the opposite parity of \(q\), for **even** \(N\) the answer goes from \(E\) to \(M\) to \(O\). Each of these three intervals occurs. The number of alphabet sizes giving exactly \(M\) is asymptotic to
\[
 \boxed{\frac{N\log\log N}{2\log^2 N}}.
\]

At each transition on the opposite-parity subsequence a tie between the adjacent sets may occur at one integer. This convention includes the union of the sets at a tie. There are no other possibilities. In the original difference coordinates, the repeated early winners are all zeros for odd \(q\), all ones for even \(q\). The permanent winner is all zeros at odd side lengths and all ones at even side lengths.

**Theorem C.** Each transition can be located to a window of width tending to zero on the real alphabet-size axis. The formulas below give an exact integer answer outside a sparse exceptional set of side lengths. No unproved assumption excluding ties is needed.

## The three real boundaries

For a positive real \(q\), use
\[
 \lambda=N/q,\qquad x=2q e^{-\lambda}.
\]
For each row of the following table let \(r\) denote the large real solution of \(L(q)=0\). In each formula evaluate \(x,\lambda\) at the displayed argument \(q\).

| Boundary | \(L(q)\) | \(D(q)=-qL'(q)\) |
| --- | --- | --- |
| Odd side, \(E\) to \(O\) | \(\log q-2x\) | \(2x(1+\lambda)-1\) |
| Even side, \(E\) to \(M\) | \(2\log(1+x)-\log x-x\) | \((1+\lambda)(1+x^2)/(1+x)\) |
| Even side, \(M\) to \(O\) | \(\lambda-\log 2-x\) | \(\lambda+x(1+\lambda)\) |

The early even-side boundary equivalently solves \(x=\xi\), where \(\xi e^\xi=(1+\xi)^2\) and \(\xi=1.416444649642\ldots\). The other two solve \(x=\frac12\log r\) or \(x+\log x=\log r\), respectively. Existence and uniqueness in the large-\(q\) range follow from strict increase of \(x\), of \(x/\log q\) for \(q>e\), and of \(x+\log 2-\lambda\), with opposite signs of each comparison at \(q=N/(2\log N)\) and \(2N/\log N\).

In the same order define
\[
\begin{aligned}
 B_{\mathrm{o}}&=(4+3\lambda)x+(1-\lambda)x^2-1,\\
 B_{\mathrm{a}}&=-\frac{\lambda}{2}(x^2-x)
 -\frac{1-x}{1+x}\left((1+\lambda)x-\frac{\lambda}{2}\right)
 -\frac{x^2}{(1+x)^2},\\
 B_{\mathrm{e}}&=\frac{\lambda}{2}+(1+3\lambda/2)x+(1-\lambda/2)x^2 .
\end{aligned}
\]
Our corrected real boundary is
\[
 \boxed{b(N)=r+\frac{B(r)}{D(r)}.}
\]
At opposite-parity integers below this number the earlier side of the indicated comparison wins, and above it the later side wins, apart from possible ambiguity within
\[
 |q-b(N)|\le C\frac{\log^6 r}{r}
\]
for an absolute constant \(C\) and all sufficiently large \(N\). This is a sign assertion about **which set wins at a transition**. For the two even-side boundaries the other crossing is far away. There is no assertion comparing losing records beyond the range where the proof needs them.

For intuition, the three corrections \(B(r)/D(r)\) are, in the same order,
\[
 2-\tfrac14\log r+o(1),\qquad
 -\frac{(\xi-1)(\xi^2-\xi+1)}{2(1+\xi^2)}+o(1),\qquad
 \tfrac72-\tfrac12 x(r)+o(1).
\]
The rational corrections above are more accurate. A diverging shift, even one only logarithmic in \(r\), matters when predicting the last integer switch.

## Proof of the reduction

The ones in an equality table are rectangles with mutually disjoint row sets and mutually disjoint column sets. A record is split if at least one margin has both bits. An isolated group on a margin needs one label reserved for that margin. The distinction between label assignments and tables enters here.

We use three estimates proved separately in this collection.

1. The [small-alphabet bound](small.md) gives the asserted early winner for \(N\ge 12q\log(2q)\), in particular for \(q\le N/(24\log N)\) at large \(N\).
2. The [uniform exclusion bound](exclude.md) rules out every split record for the rest of the range, simultaneously in \(q\). It gives the unique winner \(O\) once \(x\ge 2\log q\) there. The upper range includes arbitrarily large alphabets.
3. In between, \(q\to\infty,\ x\le2\log q,\ \lambda\le 48\log q\). The [coefficient lemma and corrected sum](uniform.md) apply uniformly. We write \(F_{11},F_{00},F_{10}\) for the counts per record in \(O,E,M\). The two records in \(M\) are compared individually. Write \(T=(2^{1-q}q^N)^2/q!\) and \(z=x^2/q\).

For odd \(N\), \(M\) is impossible because the two parity totals must agree. At odd \(q\) the ratio \(F_{00}/F_{11}\) is \((1+o(1))x^2 e^{-2x}\le(1+o(1))e^{-2}\). At even \(q\) the ratio is \((1+o(1))q e^{-2x}\).

For even \(N\) and odd \(q\), the three counts \(F_{00},F_{10},F_{11}\) divided by \(T\) are
\[
 (1+x)^2 e^{-2x},\qquad xe^{-x},\qquad x^2/q
\]
up to uniform relative errors \(o(1)\). The first-to-second and second-to-third log ratios have leading terms \(L_{\mathrm a}\) and \(L_{\mathrm e}\) in the table. At the first crossing the third count is negligible, and at the second the first is negligible. Between the crossings \(M\) dominates.

### An exact comparison for even \(N,q\)

Leading estimates alone would be inconclusive when \(x\to0\). We give an elementary comparison that works for **every even \(q\ge4\) and even \(N\ge q+2\)**. The proof of [the coefficient comparison](small.md) already gives \(F_{10}=F_{01}>F_{00}\) for even \(N\ge6\). It also shows that \(F_{11}-F_{10}\) is strictly positive if, for every even \(2\le k\le q-2\),
\[
 [w^N] S(w)^k\left(k C(w)^2-2 C(w)\right)>0,
 \qquad S=\sinh,\quad C=\cosh-1 .
\]
Indeed multiply its last coefficient inequality by \(2(k+1)\) and use \(S^2=C^2+2C\).

The bracket begins \(-w^2+(k/4-1/12)w^4\), with all higher even coefficients nonnegative by \(C(w)^2=(\cosh(2w)-4\cosh w+3)/2\). Put \(a_j=[u^j]f(u)^k\), \(f(u)=\sum_{j\ge0}u^j/(2j+1)!\). Coefficientwise \(f'\le f/6\), whence \(j a_j\le k a_{j-1}/6\). With \(j=(N-k-2)/2\ge1\), the desired coefficient is at least
\[
 -a_j+(k/4-1/12)a_{j-1}>0
\]
since \(k>1\). This proves strict dominance in the transition range as well. It completes the matched-parity cases.

## Proof of the corrections and the order of switches

For every relevant opposite-parity comparison let \(R\) be the log of the earlier count divided by the later count. The corrected sum in [the coefficient calculation](uniform.md) gives
\[
 R(q)=L(q)+B(q)/q+O(\log^6 q/q^2). \tag{1}
\]
For reproducibility, the following are the correction coefficients in the individual log counts after removing the leading entries and \(T\). Put
\[
 a=-x^2/4,\qquad c=a+\lambda(x-x^2)/2,\qquad
 d=(1+\lambda)x-\lambda/2 .
\]

| Count on opposite parity | Coefficient of \(1/q\) |
| --- | --- |
| \(F_{11}\), either side parity | \(2a-\lambda\) |
| \(F_{00}\), odd side | \(2(c+d+x)-1+x^2\) |
| \(F_{10}\), even side | \(a+c+d+x^2\) |
| \(F_{00}\), even side | \(2c+2xd/(1+x)-x^2/(1+x)^2+x^2\) |

For the first row the first allowable rectangle count is \(q-1\). In the second, two unmatched groups are compulsory and one further unused label contributes the \(x^2\) term. For the third, at full budget the isolated even group in the odd-size margin contributes \(-x\) to the correction. The no-isolate term with \(q-1\) rectangles contributes \(+x\), cancelling it. In the last row the four full-budget terms have relative weights \(1,x,x,x^2\). An isolate shifts the opposite side's letter count by one, contributing \(d\) each time. Two isolates give the additional factorial correction \(-1\). The one-unused-label contribution again adds \(x^2\). Terms quadratic in the relative corrections are \(O(\log^6 q/q^2)\). Subtracting rows now yields the three \(B\)'s.

Fix one of the boundaries. The leading \(L\) is decreasing near its root \(r\). The two even-side roots diverge from each other, since at the first \(x=\xi\) while at the second \(x\sim\log r\) and \(dx/dq=x(1+\lambda)/q\). To make the sign argument uniform, put \(H=(\log r)^2\). On \(|q-r|\le H\),
\[
 |L''(q)|=O(\log^3 r/r^2),\qquad
 |(B(q)/q)'|=O(\log^4 r/r^2),\qquad
 D(r)\gtrsim\log r .
\]
These follow by differentiating with \(q x'=x(1+\lambda)\), \(q\lambda'=-\lambda\). The correction \(B(r)/D(r)\) is \(O(\log r)\), and is bounded at the early root. Thus (1) implies
\[
 R(q)=-\frac{D(r)}r\big(q-b(N)\big)+O(\log^7 r/r^2). \tag{2}
\]
For distances at least \(H\) from the leading root, the sign agrees with \(L\). Indeed throughout the intermediate range \(q\asymp r\asymp N/\log N\), with \(|R-L|=O(\log^3 r/r)\). For the terminal boundaries the change in \(|L|\) already reaches order \(\log^4 r/r\) at distance \(H\), since \(D(r)\asymp\log^2 r\). For the early boundary the local change reaches order \(\log^3 r/r\), whereas \(|R-L|=O(\log r/r)\) when \(x\) stays in a fixed neighborhood of \(\xi\). Outside that neighborhood \(|L|\) is bounded away from zero. The two even-side functions decrease throughout. On the odd side \(L_{\mathrm o}\) decreases for \(x\ge1\), and for \(x\le1\) it is at least \(\log q-2\), larger than the error. The other alphabet ranges were settled by the small-alphabet and exclusion results.

It follows from (2) that only an interval of radius \(O(\log^6 r/r)=o(1)\) about each corrected boundary can be undecided. In particular **at most one opposite-parity integer** can need a separate comparison at each boundary. Whichever adjacent set wins there, even allowing a tie, the sequence on this parity cannot return to its earlier winner after leaving it. This proves the order in Theorem B. Expanding \(B(r)/D(r)\) at each root gives the stated simpler shifts. At the odd terminal root use \(x=(\log r)/2,\ \lambda=\log(4r/\log r)\). At the even terminal root use \(\lambda=x+\log 2\).

Let \(b_{\rm t}\) be the terminal corrected boundary for the applicable side parity. The last index on the opposite parity whose winner set differs from \(O\) satisfies
\[
 b_{\rm t}-2-o(1)\ \le\ Q_N\ \le\ b_{\rm t}+o(1).
\]
At every smaller opposite-parity index the winner set differs from \(O\), and each neighboring matched-parity index has winner \(O\). Thus a change occurs at **every** index from 3 through \(Q_N\), and none later. This proves the exact identity \(J_N=Q_N-2\).

At either terminal root \(r\), \(\lambda=N/r=\log r-\log\log r+c_N+o(1)\). Because \(r\sim N/\log N\), substitution gives \(N/r=\log N-2\log\log N+c_N+o(1)\). Replacing \(r\) by \(Q_N\) changes that expression by \(o(1)\), proving Theorem A. The adjacent-size difference follows by subtracting the two expansions. At the early root \(r_{\rm a}\) for even \(N\),
\[
 N/r_{\rm a}=\log N-\log\log N+\log(2/\xi)+o(1).
\]
Subtracting the locations of the even-side roots and dividing by two for the spacing of the opposite-parity integers yields the asserted number of \(M\) winners.

## Exact rounding for almost all side lengths

For \(p=1-(N\bmod2)\) let
\[
 \lfloor y\rfloor_p=p+2\left\lfloor(y-p)/2\right\rfloor.
\]
This rounds down to an integer of parity opposite to \(N\). For all but \(O(X/\log X)\) side lengths \(N\le X\) the formula
\[
 \boxed{Q_N=\lfloor b_{\rm t}(N)\rfloor_p,\qquad J_N=\lfloor b_{\rm t}(N)\rfloor_p-2}
\]
is exact. At even \(N\), the same statement holds for the last opposite-parity index with winner \(E\) alone, using \(b_{\rm a}\). Outside that exceptional set no transition tie is possible.

To see this, extend each boundary smoothly to large real \(N\) using its own defining equation. As a function of the leading root \(r\),
\[
 N=r f(r),\quad
 f(r)=\begin{cases}
 \log(4r/\log r) & \text{odd terminal},\\
 \log(2r/\xi) & \text{early},\\
 W(r)+\log 2 & \text{even terminal}.
 \end{cases}
\]
Here \(W(r)>0\) solves \(W e^W=r\). For all three, \(f\sim\log r,\ r f'=O(1)\). The corrections are smooth functions of \(r\) with derivatives \(O(1/r)\), directly from the rational expressions using \(rW'=W/(1+W)\). Hence \(b'(N)\sim1/\log N\). On a dyadic interval \([Y,2Y]\), each boundary passes \(O(Y/\log Y)\) integers. A window of radius \(O(\log^7 Y/Y)\) about any one of them contains the image of at most one integer side length for large \(Y\), by the mean value theorem. Summing over the three boundaries and dyadic intervals proves the claim. This argument concerns the explicit corrected locations. It does not assume any stochastic rounding law.
