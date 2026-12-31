# Report 11 · Purifying a union of unknown affine flats

[Original shared products](../../Algorithm.lean) · [Exclusion contract](../sensitivity/COLOURS.md) · [Prior count threshold](../guard/ONE.md#14-what-changes-when-blanks-are-permitted) · [Small-bias source and earlier use](../replace/SLICE.md#42-a-criterion-with-no-bound-on-the-number-of-outputs)

## B1. A local geometric hypothesis

Use an explicit circuit of bit length $H$ on $r\le H$ raw seed bits, with colours $0,\ldots,m$ for fixed $m\ge1$ and a separate blank. Let $a$ be a colour occurring on at least half of all seeds. Let $S\subseteq\mathbb F_2^r$ be the set giving a nonblank colour different from $a$. Use the following bounds, with $r\ge2$ and $0\le k\le r-2$.

* $|S|\le 2^k$.
* Through every $x\in S$ passes an affine $\ell$-flat $F_x$ contained in $S$, where $0\le\ell\le r$. The direction can depend arbitrarily on $x$.

A flat is a translate of a linear subspace, and its dimension is over $\mathbb F_2$. A larger flat can be restricted through the given point. If $\ell>k$ the error set is empty. Otherwise put $L=2^\ell$ and $C=2^{k-\ell}$. Assume $C$ is at most a fixed polynomial in $H$. The algorithm needs only the bounds $k,\ell$, supplied or computed uniformly, and the original circuit. It needs neither $a$ nor a test for $S$ nor any of the flats. There is no premise of a common partition or a short list of flats.

**Theorem B.** Suppose $k\le(1-\eta)r$ for any fixed rational $0<\eta\le1$. In deterministic polynomial time one can produce a multiset $Q$ of raw words such that
$$
  |(u+Q)\cap S| \le |Q|/8\qquad\text{for every }u\in\mathbb F_2^r,
$$
counting indices, or solve directly by polynomial-size exhaustive counting in the exceptional small-cube case. With no blanks, deterministic majority gives the heavy colour. With blanks one can uniformly construct a circuit with just the heavy colour or blank and success probability at least $33/49$. An original $D_m$ program applied to this legal circuit excludes a wrong colour. Only for $m=1$ does this single exclusion specify the answer in general.

The [companion flat theorem](FLATS.md) studies discovery from local proposals and the extension to majority flats using additive triples. Here the pure-flat hypothesis permits a direct weighted estimate and a sharp rank law. Section B3 proves the theorem by a weighted packing estimate. Section B4 gives a second construction by evaluation rank, often with fewer probes when $k$ grows sublinearly. Section B5 gives sharp reversals for restricted probe methods. These are new arguments here under an extra **structural hypothesis** on the given inputs. No rule tests that hypothesis for free.

## B2. How shared products imply the hypothesis

In [Algorithm.lean, §38](../../Algorithm.lean) each Build step adds an AND of two affine combinations of the current wires. Suppose the actual enable and $b=\lceil\log_2(m+1)\rceil$ payload bits are affine outputs of a common bank of $s$ such products starting from the raw bits. For any wrong $x$, start on the full cube. At the next gate restrict the first operand to its value at $x$. This is one affine equation on the current flat because every earlier wire is affine there. The gate now returns zero or its second operand, so every wire remains affine. After all $s$ products fix the enable and one payload bit differing from $a$ to their values at $x$. The resulting flat lies in $S$ and has dimension at least
$$
 \ell=\max(0,r-s-2).
$$
For always-enabled circuits take $\ell=\max(0,r-s-1)$. In particular $s+k\le r+O(\log H)$ suffices for the polynomial bound on $C$ when errors exist. This conclusion holds with a uniform upper bound on $s$, even if an optimal bank is unknown. It charges the actual outputs. A panel followed by a free arbitrary decoder in PCovers supplies no such bound on the decoded bits. If a width-$w$ panel in this model determines all outputs, one can instead fix all $w$ readings after the products, giving $\ell=\max(0,r-s-w)$.

**Simpler argument for a common bank.** Split recursively into both values of the chosen operand, discarding empty branches, then split on the enable and all $b$ affine payload bits. The leaves partition the seeds into affine cells. Each nonempty cell has size at least $2^{r-s-1-b}$, even when this lower bound is fractional. There are at most $2^{k+s+1+b-r}$ wrong leaves. For a small-bias distribution each leaf has mass at most its uniform density plus the bias, as proved below. Disjointness makes the sum of the uniform terms exactly $|S|/2^r$. Thus when $k\le r-4$, bias $1/(16\max(1,2^{k+s+1+b-r}))$ suffices for the $1/8$ test, with no fractional-gap requirement. This argument has the advantage of a simultaneous partition and bypasses both packing and discovery. If $k=r-3$ or $r-2$, the same choice gives at most $5/16$ wrong mass. Use a strict $5/16$ threshold and three trials instead of two in B6. The success per trial is at least $3/11$ and $1-(8/11)^3>1/2$.

## B3. Packing without a partition

**An explicit covering bound.** Take a maximal family among the witness flats with pairwise intersections of size less than $L/(4C)$. The family has at most $2C$ members. Indeed, $2C+1$ of them would cover at least
$$
  (2C+1)L-\binom{2C+1}{2}L/(4C)>CL,
$$
by the first two terms of inclusion-exclusion. Each witness flat meets a selected flat $F$ in at least $L/(4C)$ points. Every coset of the direction of $F$ which meets that witness flat intersects it in the same number of points, by translation within the witness flat. At most $4C^2$ cosets for each $F$ can have that much of $S$. Consequently $S$ is contained in a union of at most $8C^3$ affine $\ell$-flats. These covering flats may contain good points. The proof gives no efficient enumeration.

**A stronger bound for weighted probes.** For every probability law $\mu$ on the raw cube,
$$
 \boxed{\ \mu(S)\le C^2\max_{\dim F=\ell}\mu(F).\ }
$$
Write $\alpha=\mu(S)>0$, condition $\mu$ on $S$ to obtain $\nu$, and draw independent $x,y$ from $\nu$. Finite Cauchy–Schwarz gives
$$
 \mathbb E |F_x\cap F_y|
 =\sum_{z\in S}\Pr[z\in F_x]^2
 \ge L^2/|S|\ge L/C.
$$
Write $V_y$ for the direction of $F_y$. If $z\in F_x\cap F_y$, translation by $x+z$ takes this intersection injectively into $F_x\cap(x+V_y)$, which lies in $S\cap(x+V_y)$. The empty intersection also satisfies the resulting cardinality inequality. Now draw $x$ from $\mu$ independently of $y\sim\nu$. Keeping just the event $x\in S$ gives
$$
 \alpha L/C
 \le\mathbb E_{y\sim\nu,x\sim\mu}|S\cap(x+V_y)|
 =\mathbb E_{y\sim\nu}\sum_{z\in S}\mu(z+V_y)
 \le CL\max_{\dim F=\ell}\mu(F).
$$
This proves the bound, including the trivial case $\alpha=0$.

**Uniform construction.** A law of bias at most $\epsilon$ has absolute expectation at most $\epsilon$ for every nontrivial parity sign. This persists under translation. The indicator of $z+V$ is the average of $(-1)^{v\cdot(x+z)}$ over $v\in V^\perp$, since the terms cancel in pairs outside the coset. Every affine $\ell$-flat therefore has mass at most $2^{\ell-r}+\epsilon$. Take
$$
 \epsilon=1/(16C^2),\qquad
 q=\text{least power of two at least }\max(2,r/\epsilon).
$$
Enumerate all $q^2$ pairs $u,v\in\mathbb F_q$ and use the $r$ bits $\langle v,u^i\rangle$ for $0\le i<r$ in a fixed binary basis, with $u^0=1$. Here the brackets denote the binary vector dot product. Any nonempty parity averages to zero over $v$ unless a nonzero polynomial of degree at most $r-1$ vanishes at $u$, on at most $r-1$ field elements. This gives the required bias with repetitions included. This construction is from [Alon, Goldreich, Håstad and Peralta, *Simple constructions of almost k-wise independent random variables*](https://www.wisdom.weizmann.ac.il/~oded/PSX/aghp.pdf), also used in [Report 07, §4.2](../replace/SLICE.md#42-a-criterion-with-no-bound-on-the-number-of-outputs). One can find a field representation in time polynomial in $q$ by enumerating monic binary polynomials of degree $\log_2 q$ and trying monic divisors through half that degree.

Whenever $16 C^2 2^\ell\le2^r$, the weighted bound gives wrong fraction at most $1/16+1/16=1/8$ on every translate. Otherwise $2^{r-k}<16C$. Under $r-k\ge\eta r$ the whole cube has size less than $(16C)^{1/\eta}$ and can be counted directly. Without the fractional gap the first inequality alone still suffices. The empty-error case uses the singleton zero probe.

## B4. Exact evaluation rank and translated Hamming balls

For nonnegative integer $t$, put $h_t(d)=\sum_{i=0}^{\min(t,d)}\binom di$. Let $v_t(x)$ be the vector of all square-free monomials through degree $t$ in the coordinates of $x$, including the constant one. Write $R_t(A)$ for the binary rank of the rows $v_t(x)$ with $x\in A$.

**Rank law.** For a union of arbitrary affine $\ell$-flats,
$$
  R_t(S)\le \frac{|S|}{2^\ell} h_t(\ell) \le C h_t(\ell).
$$
An invertible affine change of variables preserves evaluation rank. Substitution followed by $x_i^2=x_i$ never increases degree, and the inverse gives the other inequality. An $\ell$-flat $F$ has rank $h_t(\ell)$ by transforming to the coordinate flat. In that flat the points of weight at most $t$ form a basis of evaluation rows. Indexing monomials and points by subsets in order of increasing size gives the triangular containment matrix with diagonal one. Every translate of this basis inside $F$ is also a basis. Hence for $J\subseteq F$,
$$
  R_t(J)\ge |J| h_t(\ell)/2^\ell
$$
by averaging the size of its intersection with a uniformly translated basis. Add the witness flats one by one to a union $U$ starting empty. For $J=F\cap U$, the row spans of $F$ and $U$ intersect in a space containing the span of $J$. The rank gain is at most
$$
 h_t(\ell)-R_t(J)\le |F\setminus U| h_t(\ell)/2^\ell.
$$
Summing gives the law irrespective of how many times points are covered. A single flat attains equality. For $t=1$ and $C(\ell+1)\le r+1$, divide $C(\ell+1)$ affinely independent points into groups of $\ell+1$ and take their affine spans. The spans are disjoint since an intersection would give an affine dependence. Their union attains rank $C(\ell+1)$.

The same basis argument in the ambient space gives a deterministic test. For $Q$ the Hamming ball of radius $t$ about zero, every translate meets $S$ in at most $R_t(S)$ points. Thus it suffices that $8C h_t(\ell)\le h_t(r)$. More generally a bound $8R_t(S)\le h_t(r)$ alone suffices, even without witness flats. For example $r=64,k=8,\ell=7$ gives $C=2$. The first-degree bound is $16/65$, while radius two gives $58/2081$.

**Polynomial size with variable radius.** Suppose $k\le r^\gamma$ for fixed rational $0\le\gamma<1$. For $r^{(1-\gamma)/2}<3$ use exhaustive counting on a bounded cube. Otherwise put
$$
  t_0=\left\lceil\frac{2\log(8C)}{(1-\gamma)\log r}\right\rceil .
$$
Compute the least positive integer satisfying $r^{(1-\gamma)t_0}\ge(8C)^2$ by integer powers after clearing denominators. For $1\le t\le\ell$,
$$
  h_t(\ell)\le(e\ell/t)^t,\qquad h_t(r)\ge\binom rt\ge(r/t)^t.
$$
The first inequality follows by weighting the binomial expansion of $(1+t/\ell)^\ell$ and the second by multiplying $(r-i)/(t-i)\ge r/t$ for $0\le i<t$. If $t_0\le\ell$, the ratio is at most $(e\ell/r)^{t_0}\le r^{-(1-\gamma)t_0/2}\le1/(8C)$. Moreover $h_{t_0}(r)\le(r+1)^{t_0}\le r^2(8C)^{4/(1-\gamma)}$ by padding ordered index lists and using $r+1\le r^2$. If $t_0>\ell$, then $2^k=C2^\ell<C2^{t_0}$ is polynomial in $H$ by the same bound. Take any $8\cdot2^k$ distinct probes, or count the whole cube if smaller. This treats a possibly very large encoding relative to $r$ without assuming $H$ is polynomial in $r$.

## B5. What a short probe list can miss

**Sharp one-hit reversal.** Suppose an oracle only reports whether a seed is good, and the task is to obtain one verified good probe, charging the final check. Any list of at most $C(\ell+1)$ probes can be partitioned into at most $C$ groups of size at most $\ell+1$. Each group lies in some affine $\ell$-flat by extending its affine span. Their union contains all probes and satisfies the error bound and local geometry. The all-bad transcript works also against deterministic adaptive probing. When $C(\ell+1)+1\le r+1$, this lower bound is exact. That many affinely independent probes suffice by the rank law at $t=1$. The claim is for a verified hit. It does not give a matching lower bound for determining a colour without a verifier.

**Reversal for higher-degree balls.** For $1\le t\le\ell$, covering the entire radius-$t$ ball by permitted errors requires $C\ge h_t(r)/h_t(\ell)$ by the rank law. Conversely partition the $r$ coordinates into
$$
  p=\left\lceil r/\lfloor\ell/t\rfloor\right\rceil
$$
blocks of size at most $\lfloor\ell/t\rfloor$. Here $p\ge t$. For each choice of $t$ blocks, extend their union to $\ell$ coordinates and use the corresponding coordinate flat through zero. Every point of weight at most $t$ is covered. Thus $\binom pt\le(3tr/\ell)^t$ flats suffice whenever the error budget permits this many flats. The necessary bound is at least $(r/(e\ell))^t$ by B4. For fixed $t$ the dependence on $r/\ell$ matches up to constants, and the construction is uniform in polynomial time. Translation gives the same reversal at any fixed centre.

These are genuine circuits. A union of $j$ affine $\ell$-flats can be tested using $r-\ell$ affine equations per flat, AND within each flat and OR across flats. With $r-\ell\ge1$ and $j\ge1$, this uses at most $j(r-\ell-1)+(j-1)=j(r-\ell)-1$ shared products with free affine combinations. Explicit ordinary circuits can form all the equations with $O(jr(r-\ell))$ gates. The error output can be a single wrong colour on the union, with the heavy colour everywhere else. The cost need not fit the small-bank condition in B2. In particular a disclosed circuit may reveal every flat immediately. The reversals constrain prescribed probes or oracle transcripts, with no computational lower bound on algorithms reading a whole encoding.

## B6. Converting the bound into a legal query

Let $M=|Q|>0$ and take a uniform raw $r$-bit shift $u$. Count the enabled occurrences of each colour over $u+Q$. Return a colour if its count is strictly greater than $M/8$, and blank otherwise. Every returned colour equals $a$ by the pointwise bound. If $p$ is the probability of returning a colour, uniform marginals give
$$
  1/2\le\mathbb E[\text{fraction returning }a\text{ among probes}]
     \le p+(1-p)/8,\qquad p\ge3/7.
$$
Two independent shifts with the first nonblank retained give success at least $1-(4/7)^2=33/49$. No independence between probes within a shift was used. With no blanks the zero shift already suffices deterministically. In the exhaustive case count and use a constant circuit returning the uniquely heavy colour. A returning probe and its original raw seed can also be retained by indexing a matching occurrence. A blank never supplies a seed certificate.

For explicit size accounting use the [Report 05 serialization](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization). Let the input have $A$ ANDs and $B$ NOTs. For a threshold $\theta=1/8$ or $5/16$, let $d=\lfloor\theta M\rfloor+1$, $n=m+1$, and $z=2$ or $3$ independent shifts respectively. One concrete implementation keeps unused gates.

* For each shift make $M$ circuit copies with input XOR by constants, keeping $r$ complements per copy. For every colour in every copy form a conjunction of the enable and $b$ matching literals using $b$ ANDs and $b$ complements, retaining unused complements.
* For each colour compute all $Md$ entries for “at least $j$ occurrences by step $i$” with $1\le i\le M,1\le j\le d$. Set the boundary column $j=0$ to one and the boundary row $i=0,j>0$ to zero. Each entry ORs the previous entry in its column with the AND of the new match and the preceding column's previous entry. This uses two ANDs and three NOTs per entry.
* Across the $n$ threshold bits use $b+1$ ORs of arity $n$, substituting zero for omitted terms to encode the payload and retaining all terms for enable. Use the first-nonblank fold in the serialization reference.

Consequently one may take exactly
$$
\begin{aligned}
 A' &= z\big[M(A+nb)+2nMd+(b+1)(n-1)+1+3b\big],\\
 B' &= z\big[M(B+r+nb)+3nMd+3(b+1)(n-1)+3+4b\big].
\end{aligned}
$$
With $w=\lceil\log_2(zr+2+A'+B')\rceil$ and $g(j)=2\lfloor\log_2 j\rfloor+1$, the encoding has
$$
  \sum_{v\in(zr,A',B',b)}g(v+1)+A'+B'+(2A'+B'+1+b)w
$$
bits. These are ordinary circuit counts for creating a query. They impose no extra panel rule. All loops can be capped by the proved polynomial bounds for the chosen family and malformed inputs rejected before expansion. Legal inputs require valid nonblank colour codes. No claim relies on the answer of an exclusion program outside its promise.

The remaining issue for arbitrary almost-unanimous circuits is the geometry itself. A sparse set can have small or isolated local pieces. Sparsity alone does not imply the flats, the rank bound, or a uniform algorithm locating a safe translate. The construction therefore leaves the general implication from $D_m$ to equality of Promise-BPP and Promise-ZPP open.
