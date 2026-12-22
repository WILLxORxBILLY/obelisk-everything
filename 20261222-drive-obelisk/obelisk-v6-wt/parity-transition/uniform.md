# Constant records in the transition range

On the \(N\times N\) square count distinct equality tables obtained with at most \(q\) labels. Let \(F_{\alpha\beta}\) denote the fiber with constant column bit \(\alpha\) and constant row bit \(\beta\). Thus \(F_{10}=F_{01}\) by transposition. This calculation compares those four records only. For the difference convention of [the parity law](small.md), flip both bits when \(N\) is odd.

Write

\[
\lambda=N/q,\qquad x=2q e^{-\lambda},\qquad
W_h=2^{1-h}h^N,\qquad T=W_q^2/q!,\qquad z_0=x^2/q.
\]

Take \(q\to\infty\), with \(x\le B\log q\) and \(\lambda\le L\log q\) for fixed positive \(B,L\). In particular \(\lambda\ge\log q-\log\log q+O_B(1)\). There is no positive constant lower bound required on \(x\).

The following entries give \(F_{\alpha\beta}/T\) with **relative** error \(O((1+x)^2\lambda/q)\). A zero is exact.

| \(N\) | \(q\) | \(F_{11}/T\) | \(F_{10}/T=F_{01}/T\) | \(F_{00}/T\) |
| --- | --- | ---: | ---: | ---: |
| odd | odd | \(1\) | \(0\) | \(x^2e^{-2x}\) |
| odd | even | \(z_0\) | \(0\) | \(x^2e^{-2x}\) |
| even | odd | \(z_0\) | \(xe^{-x}\) | \((1+x)^2e^{-2x}\) |
| even | even | \(1\) | \((1+x)e^{-x}\) | \((1+x)^2e^{-2x}\) |

For example, at odd \(N\) and even \(q\) the all-even to all-odd ratio is \(q e^{-2x}\) to that relative accuracy. At even \(N\) and odd \(q\) the mixed record has ratios \(x e^x/(1+x)^2\) and \(q/(x e^x)\) against the all-even and all-odd records respectively. The two mixed records have equal counts. These leading comparisons alone leave narrow ranges of uncertainty. The formula below gives a correction with relative error

\[
\mathcal E=(1+x)^4\lambda^2/q^2=O_{B,L}(\log^6 q/q^2)=o(\lambda/q).
\]

## One margin

Use \(C(w)=\cosh w-1\), \(S(w)=\sinh w\). A positive even group contributes \(C\), an odd group contributes \(S\). We also allow a bounded number of even groups that may be empty. For a fixed nonnegative integer \(d\) take

\[
h=q-d,\qquad p=\sigma h+\rho,\qquad s=h-p-c,
\qquad \sigma\in\{0,1\},
\]

where \(\rho,c\) are bounded integers and \(p,s,c\) are nonnegative. Write

\[
A(d,\sigma,\rho)=
-\frac{d^2\lambda}{2}
+\big(\sigma d(1+\lambda)-\rho\big)x
-\frac{x^2}{4}
+\frac{\lambda}{2}\big(\sigma x-\sigma^2 x^2\big).
\]

**Coefficient lemma.** For \(N\equiv s\bmod 2\),

\[
\frac{N![w^N]C(w)^p S(w)^s\cosh(w)^c}{W_q}
=\left(\frac{x}{q}\right)^d e^{-\sigma x}
\left(1+\frac{A(d,\sigma,\rho)}q+O(\mathcal E)\right).
\tag{1}
\]

The implicit constant is uniform for bounded \(d,\rho,c\), with \(B,L\) fixed. The other parity gives zero.

### Proof of the coefficient lemma

Put \(R=N/h\) and factor the product as \(2^{-h}e^{hw}P(w)\), with

\[
P(w)=(1-e^{-w})^{2p}(1-e^{-2w})^s(1+e^{-2w})^c.
\]

On the circle of radius \(R\), the two half-circles contribute equally by the prescribed parity. With \(K(t)=\exp(N(e^{it}-1-it))\), the coefficient divided by \(W_h\) is exactly

\[
\frac{N!e^N}{2\pi N^N}\int_{-\pi/2}^{\pi/2}K(t)P(Re^{it})\,dt .
\tag{2}
\]

We first justify replacing \(P\) by its cubic Taylor polynomial about \(R\). The factor outside the integral is \(O(\sqrt N)\) by Stirling's formula. We have \(R\asymp\log q\), \(h e^{-R}=O(x)\) and \(P(R)^{-1}\le e^{O(x)}\). On this half-circle,

\[
|P(Re^{it})|\le \exp(2h e^{-R\cos t}),\qquad |K(t)|=e^{-N(1-\cos t)}.
\]

* For \((\log q)/\sqrt N\le |t|\le1/R\), the first bound costs at most \(e^{O(x)}\), and the second gains \(e^{-\Omega(\log^2 q)}\).
* For \(|t|\ge1/R\) with \(\cos t\ge1/2\), the positive exponent is \(O(\sqrt{q\log q})\), while the negative exponent has magnitude at least a constant times \(N/R^2\).
* For \(0\le\cos t\le1/2\) the exponents are at most \(2h\) and \(-N/2\), respectively.

Consequently the omitted tails, even divided by \(P(R)\), decay faster than any inverse power of \(q\).

On the remaining arc, the line segment from \(R\) to \(Re^{it}\) stays within distance \(R(\log q)/\sqrt N=o(1)\) of \(R\). On that neighborhood the first four derivatives of \(\log P\) are \(O(x)\), by differentiating the convergent series for \(\log(1\pm e^{-jw})\), \(j=1,2\). Since \(xR(\log q)/\sqrt N=o(1)\), \(P(w)/P(R)\) is bounded there. The fourth derivative of \(P\) is therefore \(O(P(R)(1+x)^4)\). The integrated remainder relative to \(P(R)\) is bounded by

\[
O\left(\sqrt N(1+x)^4R^4
\int_{\mathbb R}|t|^4 e^{-\Omega(Nt^2)}\,dt\right)
=O\left((1+x)^4R^4/N^2\right)=O(\mathcal E).
\]

For the polynomial alone we can extend the integral to the full circle. Outside the central arc the kernel has a faster-than-polynomial tail and the polynomial divided by \(P(R)\) grows at most polynomially. In the normalization of (2), the full-circle integral of \(K(t)e^{ijt}\) is \(N^{\underline{j}}/N^j\), where the numerator is the falling factorial. This follows by extracting degree \(N-j\) from \(\exp(Ne^{it})\). Thus the normalized integrals of \(1,e^{it}-1,(e^{it}-1)^2,(e^{it}-1)^3\) are

\[
1,\qquad 0,\qquad -1/N,\qquad 2/N^2.
\]

The cubic term costs \(O((1+x)^3 R^3/N^2)=O(\mathcal E)\) relative to \(P(R)\). The result for (2) is

\[
P(R)\left(1-\frac{R^2}{2N}\frac{P''(R)}{P(R)}+O(\mathcal E)\right).
\tag{3}
\]

Finally, \(R=\lambda+d\lambda/q+O(\lambda/q^2)\). Expanding the logarithms at \(R\) gives

\[
\begin{aligned}
\log P(R)&=-2p e^{-R}+(2c-h)e^{-2R}+O(h e^{-3R})\\
&=-\sigma x+
\frac{(\sigma d(1+\lambda)-\rho)x-x^2/4}{q}
+O(\mathcal E),\\
\frac{P''(R)}{P(R)}
&=\sigma^2 x^2-\sigma x+O\left((1+x)^3\lambda/q\right),\\
\log\frac{W_h}{W_q}&=d\log(x/q)-d^2\lambda/(2q)+O(\lambda/q^2).
\end{aligned}
\]

For the second line involving derivatives use \(P''/P=(\log P)''+((\log P)')^2\), with \((\log P)'=2p e^{-R}+O(h e^{-2R})\) and \((\log P)''=-2p e^{-R}+O(h e^{-2R})\). Substitution in (3) proves (1), since the square of a correction of size \(O((1+x)^2\lambda/q)\) is \(O(\mathcal E)\).

## Combining the margins

The equality entries form \(k\) nonempty rectangles with disjoint row sets and disjoint column sets. Put \(i=1\) if any rows are unmatched, zero otherwise, and define \(j\) the same way for columns. There is exactly one group of unmatched positions on each margin where they occur. The minimum number of labels is \(k+i+j\). Therefore the unused part of the alphabet in this minimum realization is

\[
b=q-k-i-j\ \ge 0.
\]

For fixed \(k,i,j\), take \(N!\) times the coefficient of degree \(N\) in each margin factor below. Multiply the two counts and divide by \(k!\), which removes the simultaneous ordering of the rectangles. This is exact. The pairs following each factor are \((\sigma,\rho)\) for (1), with \(c=0\).

| Record | Conditions | Row factor | Column factor |
| --- | --- | --- | --- |
| \(11\) | \(i=j=0,\ k\equiv N\bmod 2\) | \(S^k,\ (0,0)\) | \(S^k,\ (0,0)\) |
| \(00\), even \(N\) | \(i,j\in\{0,1\}\) | \(C^{k+i},\ (1,0)\) | \(C^{k+j},\ (1,0)\) |
| \(00\), odd \(N\) | \(i=j=1\) | \(C^k S,\ (1,-1)\) | \(C^k S,\ (1,-1)\) |
| \(10\), even \(N\) | \(i=j=0,\ k\) even | \(S^k,\ (0,0)\) | \(C^k,\ (1,0)\) |
| \(10\), even \(N\) | \(i=1,\ j=0,\ k\) odd | \(S^{k+1},\ (0,0)\) | \(C^k,\ (1,0)\) |
| \(10\), even \(N\) | \(i=1,\ j=0,\ k\) even | \(S^k C,\ (0,1)\) | \(C^k,\ (1,0)\) |

Indeed the row size of an active rectangle has parity \(\alpha\), and its column size has parity \(\beta\). An unmatched vertex always has even equality parity. Its group's size is constrained by the parity of the remaining total. For odd \(N\) mixed records are inconsistent. Transpose the \(10\) cases for \(01\).

**Corrected sum.** For each allowed term with \(b=0,1\) set \(k=q-b-i-j\). Write \((\sigma_r,\rho_r)\), \((\sigma_c,\rho_c)\) for the parameters in the last two columns. Sum the quantities

\[
\begin{aligned}
&x^{i+j}z_0^b e^{-(\sigma_r+\sigma_c)x}
\left(1+\frac{B_{bij}}q\right),\\
&B_{bij}= A(b+j,\sigma_r,\rho_r)+A(b+i,\sigma_c,\rho_c)
-\binom{b+i+j}{2}.
\end{aligned}
\tag{4}
\]

The sum equals \(F_{\alpha\beta}/T\) up to relative error \(O(\mathcal E)\) for every consistent constant record. In particular this prescription also applies when the largest allowed \(k\) falls short of \(q\) by parity.

### Proof and uniform tail estimate

For bounded \(b\), the row and column letter counts are \(q-b-j\) and \(q-b-i\). Apply (1) and use

\[
\frac{q!}{k!}=q^{b+i+j}
\left(1-\frac{\binom{b+i+j}2}{q}+O(q^{-2})\right).
\]

This gives (4) term by term, with \(O(\mathcal E)\) inside the parentheses. Dropping the correction and keeping the leading terms yields the first table. For \(11\) the first \(b\) is zero or one according as \(q\equiv N\bmod 2\) or not. For \(00\) the \(b=0\) contributions sum to the stated expression. For \(10\) the unmatched-row contribution starts with \(xe^{-x}\). Without unmatched rows a term at \(b=0\) exists only for even \(q\). When \(q\) is odd the first such term has relative size \(z_0/x=x/q\) compared to \(xe^{-x}\).

To control unbounded \(b\), an upper bound on each margin with \(h\le q\) groups is the word count with those prescribed group parities but allowing empty even groups. Sign averaging as in [the fixed-alphabet word estimate](small.md) gives the upper bound

\[
W_h(1+e^{-2N/h})^h\le W_h e^{x^2/(4q)}
\]

for \(h\ge1\). A zero-letter word cannot have positive length. For all \(0\le d<q\),

\[
W_{q-d}/W_q=2^d(1-d/q)^N\le(x/q)^d.
\]

Using \(q!/k!\le q^{q-k}\), each normalized summand is thus at most \(O(x^{i+j} z_0^b)\).

Let \(M\) be a fixed integer greater than \(2B+5\). Relative to the leading table, all terms with \(b\ge M\) together cost \(O(e^{2x}z_0^{M-1})=o(q^{-2})\) by a geometric sum. In this comparison the \(11\) case can lose a factor \(1/z_0\). For \(10\) with odd \(q\) and \(i=0\), use \(z_0/x=x/q\le1\). For \(00\) with odd \(N\), the factor \(x^2\) cancels exactly. This handles small \(x\) as well as growing \(x\).

For \(2\le b<M\), (1) restores the exponential factors. The total relative cost is \(O(z_0^2)\). Indeed \(11\) requires increments of two in \(b\), and for \(10\) with odd \(q\) the \(i=0\) terms in this range start at \(b=3\), so \(z_0^3/x\le z_0^2\). In the other cases the bound follows by dividing by the corresponding leading entry. Since \(z_0^2\le\mathcal E\), this proves the asserted relative precision of (4).

## Numerical check near the mixed-record crossing

At \(x\approx1.41644\), the leading \(10\) and \(00\) counts nearly agree for even \(N\) and odd \(q\). To test the correction, take the nearest even \(N\) to \(q\log(2q/1.41644)\). Each entry below is \(100(\text{approximation}/\text{exact}-1)\) for one fiber.

| \(N\) | \(q\) | Leading \(10\) | Corrected \(10\) | Leading \(00\) | Corrected \(00\) |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 294 | 65 | −8.0182% | −0.5651% | −7.2725% | −0.5353% |
| 672 | 129 | −4.3801% | −0.1805% | −3.8636% | −0.1682% |
| 1514 | 257 | −2.3764% | −0.0561% | −2.0517% | −0.0521% |

The exact sums use all \(b\). One way to evaluate the factors for \(h=p+s\) is

\[
N![w^N]C(w)^p S(w)^s
=2^{-h}\sum_{r=0}^{2p}\sum_{t=0}^{s}
(-1)^{r+t}\binom{2p}{r}\binom{s}{t}(h-r-2t)^N .
\]

This follows from the factorization in (2). The resulting integer counts agree with [the exact profile](transition.py) on these examples.
