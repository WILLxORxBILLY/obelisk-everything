# A hard recognition problem inside easy decisions

[Report 11](REPORT.md) · [Bank semantics](../../Algorithm.lean) · [Lean](Cost.lean) · [Control](gap.py) · [Exact disclosures](gap.json) · [Replay](gap.log)

## C1. A simultaneous gap

Use **total** binary circuits on $n$ raw bits, $k=\lfloor\sqrt n\rfloor$, with fewer than $2^k$ wrong seeds and prevailing bit one. Write $s_*$ for the minimum number of binary products starting from constants and inputs with affine combinations free and the answer affine in the resulting bank. Write $b_*$ for the minimum of $s+w$ when a width-$w$ affine reading of the bank determines the answer by any function, even a noncomputable family of decoders. Both minima concern a single seed function on the **entire raw cube**. They are separate from the cost of running a compiler on syntax. There is no assumption that an unrestricted panel on a promise of *formula descriptions* gives such a representation at this price.

Fix any rational $0<\epsilon<1$. There is a polynomial-time transformation of CNF $F$ to such a disclosed circuit with a publicly known correct seed. With $N=n-k+1$ it even supplies a bank of at most $N+O(n^\epsilon)$ products. Let $S$ be the errors and $R_t$ the binary evaluation rank for monomials through degree $t$ as in [B4](BIAS.md#b4-exact-evaluation-rank-and-translated-hamming-balls).

| UNSAT | SAT |
|---|---|
| $S$ is one affine $(k-1)$-flat | $S$ has an additional, very small but superpolynomial part |
| $s_*=N-1,\quad b_*=N$ | $s_*\ge N-1+\Omega(n^{\epsilon/2}),\quad b_*\ge N+\Omega(n^{\epsilon/2})$ |
| $R_t(S)=h_t(k-1)$ | $R_t(S)=h_t(n)$ through a growing degree, including every fixed $t$ eventually |
| Every error has $|S|^2$ internal XOR triples | Superpolynomially many errors have a smaller than inverse-polynomial fraction of that many triples |

Here $h_t(r)$ counts subsets of $r$ coordinates of size at most $t$. Thus even distinguishing these two cases, in the indicated direction, is coNP-hard by reduction from CNF unsatisfiability. For each fixed positive $t$, rank **deficiency** itself is coNP-complete with known prevailing bit on the promise. Full rank is witnessed by $h_t(n)$ errors and checked by evaluating their circuits and eliminating the rows. We make no such upper-class claim about the two cost minima.

In particular a complete deterministic recognition route using a polynomial-time $D_m$ program and deciding this gap would imply $\mathrm P=\mathrm{NP}$. A clocked zero-error recognizer for this gap would put SAT in ZPP. Both are conditional consequences. A sufficient test may simply decline hard cases. The underlying answer on both sides is easy, even without the gate reader. One cannot turn this reduction into a lower bound on recovering the bit.

## C2. Construction and accounting

Let $l$ be the input bit length after handling any fixed small cases, with $v\le l$ variables after renumbering. Choose $r=\lceil(2/\epsilon)\log_2 l\rceil$, $N=2^{2r}-1$, $f=2^r-1$, $n=N+f$, $k=f+1$. Then $k=\lfloor\sqrt n\rfloor$ for $r\ge1$. Round by integer power comparisons. Put $j=\lceil\log_2(l+1)\rceil$, $h=2^j-1\ge l$ and $a=l^2$. The $f$ suffix bits include $v$ disjoint blocks of length $2l+1$, an $a$-bit guard and unused free bits. There is space for all of them for sufficiently large $l$ since $2/\epsilon>2$. Pad to that fixed threshold if necessary. Decode each block by majority to obtain $z$. On prefix $u$ of length $N$ and suffix $y$, emit zero exactly on the union of

* the **core** $U$ where $u=0$, with all suffixes allowed, and
* the **tail** $T$ where $|u|\ge N-h$, the guard weight is at most $l$, and $F(z)=1$.

Here $|u|$ is Hamming weight. A prefix with just one one is always correct. The tail is empty exactly on unsatisfiable inputs. On satisfiable inputs set $u$ to all ones, encode a satisfying assignment by literal repetition and zero the guard. Every change of at most $l$ bits stays in the tail, giving a translated radius-$l$ ball in **all $n$ coordinates**. Thus the rank conclusion follows from the triangular evaluation basis for every $t\le l$. There are also at least $2^{f-a-v(2l+1)}$ tail seeds by varying unused bits alone.

The upper bound is
$$
 |T|\le 2^{f-a} h_l(a) h_h(N)
      \le 2^{f-l^2+O_\epsilon(l\log l)}\le 2^{f-l^2/2}
$$
for large $l$. Use $h_i(d)\le(d+1)^i$. Consequently $|S|<2^{f+1}$ as promised. For $x$ in the tail at least one summand in any XOR triple for $x$ belongs to the tail, because the core is a subspace. Thus there are at most $3|T||S|$ such triples. This defeats the pointwise condition of [FLATS §3](FLATS.md#3-an-alternative-without-finding-any-flats) even after allowing polynomially many exceptional points. The mean normalized triple count tends to one.

**Shared nonlinear work.** Compute the population of $u$ once. An odd column with $2^q-1$ bits uses $2^{q-1}-1$ compressors, each replacing three bits by a sum in that column and a carry in the next. The next column starts with $2^{q-1}-1$ bits. Each compressor uses a single product for $x\oplus((x\oplus y)(x\oplus z))$ and affine sum $x\oplus y\oplus z$. Thus $N-2r$ products suffice by the recurrence checked in [Trace.lean](Trace.lean). The zero and near-all-ones tests are a NOR of all $2r$ bits and an AND of the top $2r-j$ bits. Both share the same population. For each suffix counter pad its inputs with zeros to the next length one less than a power of two. The same recurrence costs less than twice its original length. Comparing the count to a constant costs $O(\log(l+2))$ per counter by scanning from the high bit. The original formula costs $O(l)$ ANDs and ORs. Including joins, the bank uses $N+O_\epsilon(l^2)=N+O_\epsilon(n^\epsilon)$ products. This is an explicit construction independent of satisfiability.

Expanding the four XORs in each compressor as in [A2](ACCESS.md#a2-the-actual-syntax) costs thirteen ordinary ANDs and sixteen NOTs per compressor in total. The other operations are linear size in their stated costs. With the actual counts in A2, the raw bit length and the tagged gate CNF bit length are both $\Theta_\epsilon(n\log n)$. The majority input length is the disclosed circuit length. The raw cube still has only $n$ coordinates. In particular the estimates relative to **every polynomial in $H$** above follow since $n=\Theta_\epsilon(l^{4/\epsilon})$.

## C3. Lower bounds even with free decoding

Through any given input a bank with $s$ products has an affine flat of dimension at least $n-s$ on which every wire is affine, by successively fixing one operand as [proved in B2](BIAS.md#b2-how-shared-products-imply-the-hypothesis). Fixing the $w$ affine readings makes the answer constant there in dimension at least $n-s-w$. A scalar affine output uses $w=1$. In the core-only case this proves the lower bounds and a product of $N$ complemented literals attains them.

In the other case start at a tail point $x$. Let $A$ be a monochromatic affine flat through $x$, hence inside $S$. If $A$ meets the core at $z$, translation by $x+z$ injects its core points into its tail points. Indeed the image stays in $A$, and its prefix is that of $x$. Otherwise all of $A$ is in the tail. Therefore
$$
 2^{n-s-w}\le |A|\le 2|T|\le 2^{1+f-l^2/2}
$$
when $A$ is the flat given by the bank. This yields $s+w\ge N+l^2/2-1$. [Cost.lean](Cost.lean) checks the injection count and conversion to cost using integer powers. Taking $w=1$ gives the scalar bound. The low-cost and high-cost families thus have a genuine gap in the **minimum**, independent of cancelling gates in the particular disclosure.

## C4. Finite equal-length check

[gap.py](gap.py) uses $N=255,f=15$, three majority inputs and twelve guard bits. It compares $z\land\neg z$ and $z\land z$, keeping the unused complement. The tail requires prefix weight at least 254 and guard weight at most one. This is a small instance of the mechanism with parameters chosen directly. It is independent of the asymptotic rounding.

| Quantity | Contradiction | Satisfiable |
|---|---:|---:|
| Source bits / gate CNF bits | 145386 / 609002 | 145386 / 609002 |
| Clauses / variables | 17955 / 7611 | 17955 / 7611 |
| Tail seeds | 0 | $256\cdot4\cdot13=13312$ |
| Total errors out of $2^{270}$ | 32768 | 46080 |
| Rank through degree one | 16 | 271 |
| $s_*$ | 254 | at least 255 |
| $b_*$ | 255 | at least 256 |

Three source bits differ. Each raw seed has a unique complete model with its computed prefix. Both tagged circuits have both prefixes, hence neither is a legal exclusive query. Counts use the factored support. The code parses both exact streams and verifies ten full assignments per variant and their flipped-prefix reversals. It checks the centre and all 270 neighbours with the direct predicate. It never enumerates the cube. The finite figures alone give no uniform separation.

## C5. Sharp order for the raw rank criterion

The logarithmic excess in [B2–B4](BIAS.md) is order-sharp for forcing a rank deficit at some polynomial-size **raw monomial** degree on the power promise. This is independent of the recognition reduction.

Take even $p$, $N=2^p-1$, $h=2^j-1$ with $j$ growing arbitrarily slowly and $h=O(p)$, and $D=\lfloor\log_2 h_h(N)\rfloor+1$. In $n=N+f$ bits use $f=2^{p/2}-D$ free suffix bits, positive for large $p$. Then $k=\lfloor\sqrt n\rfloor=f+D$. Output zero just on prefix weight at most $h$. There are $2^f h_h(N)<2^k$ errors.

The same population compressor, followed by the OR of its top $p-j$ bits, uses
$$
 s=N-j-1,\quad A=13(N-p)+p-j-1,\quad T=16(N-p)+3(p-j-1).
$$
Here $A,T$ count ANDs and NOTs in the serialized version. Any affine flat of errors has dimension at most $f+h$ since projecting onto pivots in the prefix yields a point with that many prefix ones as its projected dimension. Thus $N-h-1\le s_*\le N-j-1$ and
$$
 D-h\le s_*+k+1-n\le D-j,\qquad D=\Theta(h\log H).
$$
The last estimate follows from $(N/h)^h\le h_h(N)\le(N+1)^h$ and $H=\Theta(n\log n)$. The ratio of the excess to $\log H$ can therefore diverge arbitrarily slowly. Use any efficiently computable slow schedule, or treat $j$ as an explicit parameter. The [data](boundary.json) use $j=\lfloor\log_2 p\rfloor-1$ at the plotted sizes.

In degree $t$ the exact error rank is
$$
 \sum_{i=0}^{\min(h,t)} \binom Ni h_{t-i}(f).
$$
Monomials using more than $h$ prefix bits vanish. All remaining monomials have their own supports among the errors, giving an invertible triangular submatrix. Thus the rank is **full through degree $h$** and an entire ball of that radius gives the wrong answer. For $H=\Theta(n\log n)$ any polynomial-size full degree basis has bounded degree, since even the binomial coefficient at any sufficiently large fixed degree would exceed that polynomial. Any known affine change of coordinates preserves the ranks. The weight circuit is still easy to read and the all-ones seed is correct. A nonlinear coordinate change can also help as [the adaptive test](native/RANK.md) illustrates.

[boundary.py](boundary.py) checks a separate small control $N=7,h=1,f=1$ on all 256 words, including complete tagged models. The small control uses the strict count parameter $k=5$, independently of the asymptotic square-root schedule. Its degree-one error rank is nine and its degree-two rank is sixteen out of 37. The larger plotted sizes are **formula counts**, not claims of materialized gate files.

The complexity input used in §C1 is standard NP-completeness of CNF satisfiability, see [Cook, 1971](https://doi.org/10.1145/800157.805047). The proof concerns explicit circuit input. No reduction concerning minimization from a truth table is used or claimed.
