# Which parity record hides the most tables?

An entry of the **equality** table is 1 when its endpoints agree. The difference table is its complement. On an \(m\times n\) grid, convert between conventions by flipping all row bits if \(n\) is odd and all column bits if \(m\) is odd. The conversion preserves fiber sizes. We count distinct tables on fixed, labeled rows and columns.

Two regimes have different answers. With unrestricted labels the following statements hold.

* On **every sufficiently large square**, the unique largest fiber has **every equality parity odd**. In difference coordinates this means all bits zero on odd squares and all bits one on even squares. The next largest fibers each have one even row and one even column in equality coordinates. Their individual size divided by the largest is asymptotic to \((\log N)/(2N)\) at side \(N\).
* For **each fixed \(m\ge4\)** and all sufficiently large \(n\), every maximizing record has **all column equality parities odd**. Its number of odd row parities is zero for even \(n\), one for even \(m\) and odd \(n\), and \(m\) for odd \(m,n\). Every such row record maximizes. At fixed width the best competing row records are asymptotically tied in relative size.

The maximum values and the sets of first-place records continue to hold with \(m\) available labels in their respective regimes. Every column in a winning table matches a row, so all its labels can be taken from the rows. The square proof also gives a smaller sufficient alphabet for asymptotic equivalence.

## Finite counts and the exact coefficient

Write \(F(a,b,i,j)\) for the size of **one prescribed record** with \(a,b\) even rows and columns and \(i,j\) odd rows and columns, in equality coordinates. Row and column permutations make the choice of positions immaterial. Put \(C(z)=\cosh z-1\) and \(S(z)=\sinh z\). Then

\[
F(a,b,i,j)=a!b!i!j![x^a y^b u^i v^j]\,
\exp\{x+y+C(x)C(y)+S(x)C(v)+C(u)S(y)+S(u)S(v)\}. \tag{1}
\]

The ones are disjoint complete rectangles, one per shared label. In each rectangle, row parity is the parity of the column group size and conversely. These four size choices give the four products in (1). Unmatched rows and columns are singletons in the construction and contribute \(x+y\). Ordering the rectangles and dividing by the factorial of their count proves (1) with no multiplicity from label names. In particular, consistency requires \(i\equiv j\pmod2\).

| Side | All even | All odd | All maximizing weights \((i,j)\) |
| ---: | ---: | ---: | :--- |
| 3 | 10 | 7 | (0,0) |
| 4 | 68 | 56 | (0,0), (4,0), (0,4) |
| 5 | 676 | 721 | (5,5) |
| 6 | 9,512 | 10,832 | (6,6) |
| 7 | 158,320 | 201,727 | (7,7) |
| 8 | 3,622,628 | 5,015,936 | (8,8) |
| 9 | 90,756,676 | 151,938,241 | (9,9) |
| 10 | 3,005,321,072 | 5,277,585,152 | (10,10) |

The \(6\times6\) counts disprove universal maximality of the zero record in either convention. Here is an integer recurrence reproducing the table. Pick one odd row. Its rectangle has odd column count and uses only odd rows. Its row count selects the eligible columns. With no odd rows or columns, a chosen row is either unmatched or lies in an even-by-even rectangle.

~~~python
from functools import lru_cache
from math import comb

@lru_cache(None)
def F(a, b, i, j):
    if (i + j) % 2:
        return 0
    if i:
        total = 0
        for k in range(1, i + 1):
            h = j if k % 2 else b
            for t in range(1, h + 1, 2):
                rest = F(a, b, i-k, j-t) if k % 2 else F(a, b-t, i-k, j)
                total += comb(i-1, k-1) * comb(h, t) * rest
        return total
    if j:
        return F(b, a, j, i)
    if not a:
        return 1
    return F(a-1, b, 0, 0) + sum(
        comb(a-1, k-1) * comb(b, t) * F(a-k, b-t, 0, 0)
        for k in range(2, a+1, 2) for t in range(2, b+1, 2))

for n in range(3, 11):
    counts = {(i, j): F(n-i, n-j, i, j)
              for i in range(n+1) for j in range(n+1)}
    largest = max(counts.values())
    print(n, counts[0, 0], counts[n, n],
          [pair for pair, count in counts.items() if count == largest])
~~~

## The square theorem

Let \(N\to\infty\). There is a unique positive \(r\) satisfying
\(r\sinh r\cosh r=N\), by strict increase from zero to infinity. Write \(s=\sinh r\), \(c=\cosh r\). Then \(r\sim\tfrac12\log N\) and \(s^2\sim N/r\). The all-odd count is

\[
D_N=(N!)^2[u^N v^N]\exp(S(u)S(v))
\sim \frac{(N!)^2\exp(s^2)}{\pi N\sqrt{1+2r}\,r^{2N}}. \tag{2}
\]

Equivalently \(D_N=\sum_k k!\,P(N,k)^2\), where \(P(N,k)\) counts partitions into \(k\) odd blocks. Both margins are fully covered and their blocks are paired. We prove (2) first, then show uniformly that every competing fiber is \(o(D_N)\).

### Concentration of the all-odd count

Take \(K\) Poisson with mean \(s^2\). Given \(K\), add \(K\) independent pairs \((X,Y)\) with independent coordinates, each Poisson of mean \(r\) conditioned to be odd. Write \((U,V)\) for the sum. Its probability generating function is

\[
\mathbb E[z^U w^V]=\exp\{S(rz)S(rw)-s^2\}.
\]

Thus (2) is equivalent to
\(\Pr(U=V=N)\sim 1/(\pi N\sqrt{1+2r})\).
We also use \(\sup_{h,k}\Pr(U=h,V=k)=O(1/(N\sqrt r))\).

Here are details of the Fourier estimates. Let \(f(t)=S(re^{it})/s\). By the series for \(S\), \(|f|\le1\), and \(f(t+\pi)=-f(t)\). At distance at least \(1/(4r)\) from \(\pi\mathbb Z\),

\[
 |f(t)|\le \frac{\cosh(r|\cos t|)}{s}\le1-\frac{d}{r}
\]

for some absolute \(d>0\) and all large \(r\). Indeed \(r|\cos t|\le r-\mathrm{const}/r\), and \(\cosh r/\sinh r=1+O(e^{-2r})\). Hence outside the four small boxes about \((0,0),(0,\pi),(\pi,0),(\pi,\pi)\) on the Fourier torus, the modulus of the characteristic function \(\exp(s^2(f(t)f(w)-1))\) is at most \(\exp(-ds^2/r)\).

For \(|t|,|w|\le1/(4r)\), put \(Z=tX+wY\). The raw second moment matrix of the pair has diagonal \(r^2+rc/s\) and off-diagonal \((rc/s)^2\). Its eigenvalues in the difference and sum directions are asymptotic to \(r\) and \(2r^2\). Restricting the second moment to \(X,Y\le2r\) changes every entry by \(O(r^2e^{-d' r})\) for some \(d'>0\). This follows by bounding \(1_{X>2r}\) by \(2^{X-2r}\) and differentiating the Poisson generating function up to twice. Conditioning on odd values costs a bounded factor. Since \(|Z|\le1\) on that restriction and \(1-\cos Z\ge Z^2/4\) there, we obtain

\[
s^2(1-\Re(f(t)f(w)))\ \ge\ d'' N\big((t-w)^2+r(t+w)^2\big)
\]

with an absolute \(d''>0\). Also \(\Re(f(t)f(w))\) is bounded below by a positive constant there by the same truncation and \(\cos 1>0\). Thus the two boxes with exactly one coordinate near \(\pi\) have exponentially small contributions. The box at \((\pi,\pi)\) exactly repeats the box at zero for target \((N,N)\). Integrating the modulus gives \(O(1/(N\sqrt r))\) by the Gaussian bound, proving the uniform point probability estimate by Fourier inversion.

At zero, the linear term in the Fourier exponent cancels the centering by \((N,N)\), since \(s^2\mathbb E X=N\). The quadratic term is \(-1/2\) times the covariance form. Its covariance matrix has eigenvalues

\[
 \lambda_{\pm}=N+r^2s^2\pm r^2 c^2,
 \qquad \lambda_-=N-r^2,\qquad \lambda_+\sim N(1+2r).
\]

In coordinates \(\sqrt{\lambda_\pm}(t\pm w)/\sqrt2\) in a fixed bounded set, the remainder is \(O(s^2 r^3 N^{-3/2})=o(1)\), by the third absolute moment bound \(\mathbb E X^3=O(r^3)\). The preceding Gaussian bound is integrable in these coordinates uniformly in \(N\). Fourier inversion and dominated convergence give \((1+o(1))/(2\pi\sqrt{\lambda_+\lambda_-})\) from each of the two identical boxes. This proves (2).

### Uniform control of every other record

Call the less frequent parity on each margin its minority, breaking a tie arbitrarily. Let the minority sizes be \(h,k\le N/2\). Normalize counts by
\(L=(N!)^2 r^{-2N}\exp(s^2)\).
Evaluating the positive series (1) at any positive radii bounds its coefficient by its value divided by the corresponding monomial. A variable with exponent zero can be set to zero. Use radius \(r\) for each majority. With radii \(t_h,t_k\) for the minorities, the factorials and radii contribute exactly

\[
 B(h)B(k),\qquad B(h)=\binom{N}{h}^{-1}(r/t_h)^h,\quad B(0)=1
\]

to the bound on \(F/L\). The exponential contributes its value at these radii divided by \(\exp(s^2)\).

* **A large minority.** If \(\max(h,k)\ge s^2\), use radius \(r\) everywhere. The exponential costs at most \(\exp(2r+3s^2)\). By monotonicity of binomial coefficients up to the midpoint and \(\binom Nl\ge(N/l)^l\), the larger minority costs a divisor at least \(\exp((1+o(1))s^2\log r)\). Thus \(F/L\) decays faster than any inverse power of \(N\).
* **Smaller minorities.** Otherwise set \(t_h=\log(1+h/s)\) and similarly for \(k\). Both \(C(t_h)\) and \(S(t_h)\) are at most \(h/s\). The three products in (1) involving a minority contribute at most \(h+k+hk/s^2\le2(h+k)\) in the exponent. For \(h>0\),
  \[
  B(h)\le\left(\frac{h}{s c\log(1+h/s)}\right)^h
  \le\left(\frac{1}{\log(1+s)}\right)^h,
  \]
  since \(z/\log(1+z)\) increases. For \(h\le s\) the stronger bound \(B(h)\le(2/s)^h\) follows from \(\log(1+z)\ge z/2\) on \([0,1]\).
* **An even majority.** If either majority is even, the majority product is at most \(sC(r)=s^2-s(1-e^{-r})\). After absorbing \(\exp(2(h+k))\) into the preceding bounds for \(B(h)B(k)\), this leaves at most \(\exp(2r-s(1-e^{-r}))\) for \(F/L\), again smaller than every inverse power.
* **Two odd majorities.** Now the unmatched terms \(x+y\) contribute at most \((h+k)/s\). Thus \(F/L\le e^{3(h+k)}B(h)B(k)\). If either minority exceeds \(s\), this decays faster than any inverse power by the logarithmic bound. Otherwise \(F/L\le(2e^3/s)^{h+k}\). Consistency forces \(h+k\) even.
* **Keeping both coefficient restrictions.** For two odd majorities, improve the last bound by using the factor \(\exp(S(u)S(v))\). At the chosen radii, each exponential factor of (1) divided by its value is a probability generating series after rescaling its variables. The resulting exponent vectors add independently. The two odd coordinates from this factor alone have law \((U,V)\), so the probability of any specified total vector is at most \(\sup_{l,m}\Pr(U=l,V=m)\). This improves the evaluation bound by a factor \(O(1/(N\sqrt r))\). Hence for \(h,k\le s\) with two odd majorities,
  \[
  F/D_N=O\big((2e^3/s)^{h+k}\big).
  \]

The case \(h+k=0\) with two odd majorities is the asserted winner. Every other record has ratio \(O(1/s^2)\) or smaller. This proves uniqueness for all sufficiently large \(N\), without specifying a first such \(N\). The finite count above does not prove that the winner persists for every \(N\ge5\).

### Which record is second?

Only \((h,k)=(1,1),(2,0),(0,2)\) with two odd majorities can contribute at order \(D_N/s^2\). All other competitors are \(O(D_N/s^4)\). Write \(F_{hk}=F(h,k,N-h,N-k)\) in this paragraph and \(G=\exp(S(u)S(v))\). Extracting the low powers of \(x,y\) in (1) gives

\[
\begin{aligned}
F_{11}&=((N-1)!)^2[u^{N-1}v^{N-1}]G\cosh u\cosh v,\\
F_{20}=F_{02}&=(N-2)!N![u^{N-2}v^N]G\cosh^2 v.
\end{aligned}
\]

Put \(g(t)=\cosh(re^{it})/c\), the characteristic function of a Poisson variable conditioned to be even. For a multiplier \(H(t,w)\) write \(J(H)\) for the Fourier integral over the torus, normalized by \((2\pi)^2\), of
\(H(t,w)\exp\{s^2(f(t)f(w)-1)-iN(t+w)\}\).
Thus \(J(1)=\Pr(U=V=N)\). With \(A=e^{it}g(w)\), \(B=e^{iw}g(t)\), coefficient extraction on the two radius-\(r\) circles gives

\[
 \frac{F_{11}}{D_N}=\frac{1}{s^2}\frac{J(AB)}{J(1)},\qquad
 \frac{F_{20}}{D_N}=\frac{N}{N-1}\frac{1}{s^2}\frac{J(A^2)}{J(1)}.
\]

Both integral ratios tend to one. The multipliers have modulus at most one and tend to one on bounded sets in the rescaled coordinates about the two contributing centers. To resolve the tie, use symmetry to write
\(J(A^2)-J(AB)=J((A-B)^2)/2\).
Near zero,

\[
 A-B=i(1-r\tanh r)(t-w)+O(r^2(t^2+w^2)).
\]

This follows from the first two moments of the conditioned Poisson law. In the rescaled coordinates \(z_\pm=\sqrt{\lambda_\pm}(t\pm w)/\sqrt2\) we get \(N(A-B)^2/(2r^2)\to-z_-^2\). The square is unchanged under simultaneous translation by \(\pi\). Also \(|A-B|\le(1+r\tanh r)|t-w|\) by the derivative bound on \(g\). Thus after rescaling the multiplier is dominated by a constant times \(z_-^2\) on the central box, and the same holds in translated coordinates on the other contributing box. The exponentially small tails stay negligible. Integrating against the limiting standard Gaussian gives

\[
 \frac{J(A^2)-J(AB)}{J(1)}\sim-\frac{r^2}{N}.
\]

As \(1/N=o(r^2/N)\), this proves
\(F_{11}/D_N\sim 1/s^2\sim r/N\) and
\(1-F_{20}/F_{11}\sim r^2/N\).
Consequently the \(N^2\) records with one even equality parity on each margin are exactly the second-place records for all sufficiently large \(N\).

### Alphabet size

For any fixed \(\epsilon>0\), all alphabets of size \(q\ge(1+\epsilon)s^2\) give the same unique maximizing record for sufficiently large \(N\) and the same asymptotic size. Indeed the fraction lost from \(D_N\) is \(\Pr(K>q\mid U=V=N)\), at most \(\pi N\sqrt{1+2r}(1+o(1))\Pr(K>q)\). The Poisson exponential moment at \(\log(1+\epsilon)\) bounds the tail by \(\exp(-s^2((1+\epsilon)\log(1+\epsilon)-\epsilon))\). Every other record can only lose tables.

## Fixed height and growing width

Fix \(m\ge4\). Set \(T_m=(m+1)^m\), \(A_m=T_m+2\binom m3+1\). The following sufficient conditions make the fixed-height result effective. They are deliberately loose.

\[
 (T_m+2)\left(\frac{m-1}{m}\right)^n < 2^{1-m}(1-1/m),\qquad
 2 A_m\left(\frac{m-3}{m-2}\right)^n < 2^{1-m}. \tag{3}
\]

For every \(n\ge1\) satisfying (3), let

\[
 i_* = \begin{cases}
 0 & n\text{ even},\\
 1 & n\text{ odd},\ m\text{ even},\\
 m & n,m\text{ odd}.
 \end{cases}
\]

Then the maximum is precisely \(F(m-i_*,0,i_*,n)\). Exactly \(\binom{m}{i_*}\) records attain it.

**Proof.** Let \(H(k,n,p)\) count words of length \(n\) on \(k\) symbols with prescribed occurrence parities, \(p\) of them odd. A sign average selects each parity. When \(p\equiv n\pmod2\) and \(n\ge1\),

\[
 H(k,n,p)=2^{-k}\sum_{\sigma\in\{-1,1\}^k}
 (\sigma_1\cdots\sigma_p)\left(\sum_{l=1}^k\sigma_l\right)^n
 =2^{1-k}k^n+E,\quad |E|\le(k-2)^n\quad(k\ge2).
\]

For \(k\ge4\), extracting also the signs with exactly one exceptional coordinate gives

\[
 H(k,n,p)=2^{1-k}\{k^n+(k-2p)(k-2)^n\}+E',\qquad
 |E'|\le(k-4)^n.
\]

Encode each column by the set of rows it matches. Distinct nonempty sets are disjoint. There are at most \(T_m\) families of such sets, by coding each row by the least index in its set, or zero for an uncovered row.

Suppose some column is even. Tables using only singletons and empty sets have all even columns empty. With \(j<n\) odd columns the bound from \(H(m,j,i)\) is at most \(2^{1-m}m^{n-1}+(m-1)^n\), also valid for \(j=0\). If a nonsingleton occurs, each odd column has at most \(m-2\) choices in its family and each even column at most \(1+\lfloor m/2\rfloor\le m-1\), empty set included. This adds at most \(T_m(m-1)^n\). The all-odd-column records with consistent rows have at least \(2^{1-m}m^n-(m-2)^n\) singleton tables each. The first inequality of (3) therefore rules out every record with an even column.

Now suppose every column is odd and \(i\equiv n\pmod2\). Besides singleton words there is one more contribution at order \((m-2)^n\). A single distinct triple may occur, possibly many times, with all other columns singletons disjoint from it. Its rows must have equal parity, giving \(\binom i3+\binom{m-i}3\) candidate triples. For each, collapsing the triple to one symbol gives \(m-2\) symbols, with consistent parities. Its word count is \(2^{3-m}(m-2)^n\) up to error at most \((m-4)^n+(m-3)^n\), by subtracting words that omit the triple. All remaining families have two or more triples or a set of size at least five, hence at most \(m-4\) possible symbols. This proves the uniform bound

\[
\begin{aligned}
 F(m-i,0,i,n)&=2^{1-m}\{m^n+B_i(m-2)^n\}+R_i,\\
 B_i&=m-2i+4\left(\binom i3+\binom{m-i}3\right),\qquad
 |R_i|\le A_m(m-3)^n.
\end{aligned}
\]

The ordinary second difference of \(B_i\) is \(4(m-2)>0\), so its maximum on the admissible parity class occurs at an endpoint. For even \(n\), zero wins because the cubic sum is symmetric with its maxima at zero and \(m\), and the linear term strictly decreases. For odd \(n\) and even \(m\), the cubic sums at 1 and \(m-1\) agree and 1 wins. For both odd, \(B_m-B_1=2(m-1)(m-3)>0\). In every case the winning integer coefficient exceeds every other one by at least one. The second inequality of (3) preserves this strict ordering in the exact counts.

The distinction between the regimes is quantitative. On a square, a competitor occupies a vanishing fraction of the largest fiber. At fixed height, all consistent row records with odd columns share the same leading term \(2^{1-m}m^n\). The first correction settles the winner.
