# Report 11 · Overlapping affine witnesses for rare-error circuits

[Exact controls](flats.py) · [Source data](flats.json) · [Checks](flats.log) · [Earlier rare-error reduction](../guard/ONE.md#12-almost-every-seed-can-work-and-the-same-uniform-problem-remains) · [Original paid products](../../ALGORITHM.md)

## 1. What a local gate calculation can buy

Write $H$ for **encoded** circuit bits, $n\le H$ for seed bits and $q=m+1$ for a fixed alphabet. As in [Report 10 §1.2](../guard/ONE.md), suppose **fewer** than $T=2^k$ seeds give a nonblank answer different from a designated colour. Our applications have $k=\lfloor n^\gamma\rfloor$ for a fixed rational $0<\gamma<1$. On total inputs the designated colour is predominant for the large arities in that report. For the version allowing blanks assume it occurs on at least half of the seeds. No other colour can reach $T$ when $k\le n-2$. A colour supported on at least $T$ seeds is therefore safe. A single tested seed generally is not.

**Local hypothesis.** On a uniform seed $x$, a clocked polynomial algorithm reading the gates can return blank or a colour $b$ and a binary affine $d$-flat $A$ through $x$. Every return of a flat must guarantee
$$
|\{z\in A:C(z)=b\}|\ \ge\ (1/2+\delta)M,\qquad M=2^d.
$$
Count blanks against this guarantee. It suffices to have this soundness on the promised inputs. Independent auxiliary coins are allowed. The probability of any flat return is at least $p$. We can require $C(x)=b$ in the examples. The proof needs only $x\in A$. The parameters $d,p,\delta$ are known with polynomial bit complexity, $0<\delta\le1/2$, and $1/p,1/\delta,2^{k-d}$ are polynomially bounded in $H$. No recognizer for these promises is supplied. In particular a high-probability empirical claim of local agreement would fail the soundness requirement.

**Theorem.** Define
$$
L=\left\lceil\frac{2T}{\delta M}\right\rceil,\qquad
\frac{2q(L-1)^3M}{\delta 2^n}\le \frac p2. \tag{1}
$$
When (1) holds, a uniform polynomial-time sampler emits the designated colour with probability at least half and **never** emits another colour. Thus $D_m$ suffices for deterministic exclusion on the restricted class. If the procedure is deterministic and returns a flat on **every** seed, deterministic colour recovery is possible even without $D_m$. The flats may depend on the whole seed, have arbitrary orientations and overlap. There is no need to give a global partition of the circuit.

For $d\le k$, $k=\lfloor n^\gamma\rfloor$ and $n/\log H\to\infty$, the size condition in (1) follows asymptotically. More generally in this regime of $k,d$, if it fails, $2^n$ is polynomial in $H$ since $n-k\ge n/2$ for large $n$. Count directly in that case, using the known polynomial bounds to cap the fallback even off promise. Handle bounded arities by the strict predominance convention. For pure flats, $\delta=1/2$, the list target is $4\cdot 2^{k-d}$ when $d\le k$. At $d=k$ a single pure flat already suffices.

**Scope.** If such a partial local algorithm existed on *all* the always-enabled binary images of bounded-error computations in [Report 10 §1.2](../guard/ONE.md), it would put prBPP in prZPP directly. Amplify the bounded-error bit to probability at least $3/4$, apply the extractor row construction and use the sampler above. The correct bit is its only nonblank answer on a promised input. With $D_m$ this would yield deterministic dense search by [Report 10 §2](../guard/LISTS.md). Nothing here produces the needed local algorithm for those general images. We use $D_m$ only after removing all wrong nonblank outputs. It returns an exclusion, with no guarantee of a seed or a complete model.

## 2. A polynomial overlap test

Keep the previously accepted flats of each colour. For the $j$ flats $A_i$ of one colour, let $U$ be their union. Use the ordered triple count **with multiplicity**
$$
R(x)=\sum_{i,h,l\le j}|\{(a,b,c)\in A_i\times A_h\times A_l:a\oplus b\oplus c=x\}|.
$$
On a proposal of that colour require $2R(x)<\delta M^2$. Suppose the new flat $A$ overlaps $U$ in a fraction $u>1/2+\delta/2$. Put $B=U\cap A$. For each $a\in B$, translation by $x\oplus a$ preserves $A$. Thus $|B\cap (x\oplus a\oplus B)|\ge (2u-1)M$. Each point of this intersection gives a triple. Consequently
$$
R(x)\ge u(2u-1)M^2>\delta M^2/2.
$$
An accepted flat contributes at least $\delta M/2$ **fresh seeds of its colour**, even subtracting every point in all earlier same-colour flats. At $L$ admissions for that colour its support is at least $T$. Return it. This argument is one-sided for every transcript, even a contrived sequence of minority centres.

For each fixed history, $\sum_x R(x)=j^3M^3$. The fraction of seeds vetoed by **any** colour is at most the left side of (1), by summing this identity over colours. No independence of the proposed flat from the seed is required. Each fresh trial therefore makes progress with probability at least $p/2$, conditional on any unfinished history. Use $qL$ blocks of $\lceil4qL/p\rceil$ fresh trials, keeping only the first admission per block. An empty block before completion has conditional probability at most $e^{-2qL}$. With probability at least $1-qLe^{-2qL}>1/2$ some colour finishes. On expiry emit blank. Halting early can be implemented by latches and padding to the clock.

**Computational cost.** Supply a flat by its $n$-bit offset and $d$ independent $n$-bit columns, checking independence and incidence. Each term in $R$ is zero or $2^{3d-r}$ by consistency and rank $r$ of a binary linear system with $3d$ unknowns and $n$ equations. Per trial at most $q(L-1)^3$ systems suffice, with $O((n+1)^3)$ field operations each and $O(n+\log(qL+1))$ bits for counts. Compare rational thresholds by integer arithmetic. A prefix restriction on $x$ simply keeps the corresponding equations. When every seed yields a flat deterministically, begin with the sum of all colours' scores and successively choose the bit with smaller conditional expectation, breaking ties toward zero. The two equal-size child sums are computable by those truncated systems. The final total score is below the veto threshold by (1), so that centre succeeds. This adds at most $2n+1$ score evaluations per admission. There are at most $qL$ admissions. No flat points are enumerated by this algorithm.

For randomized compilation with $a$ auxiliary bits per trial, at most $(a+n)qL\lceil4qL/p\rceil$ random bits are needed. Use the [clocked simulation and reference widths](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) charging the local procedure, ranks and controller. A circuit with $r$ seed bits, $A$ ANDs, $N$ NOTs and $b$ payload bits uses
$$
\sum_{j\in(r,A,N,b)}g(j+1)+A+N+(2A+N+1+b)\lceil\log_2(r+2+A+N)\rceil,
\quad g(t)=2\lfloor\log_2 t\rfloor+1,
$$
including repeated header fields. This is polynomial in the original $H$ for the stated fixed clocks. The arithmetic and control are ordinary charged computation.

## 3. An alternative without finding any flats

[BIAS §B3](BIAS.md#b3-packing-without-a-partition) treats unknown **pure error** flats. Here is a variant allowing local imperfections, or no flats at all. It imposes structure on the *errors*, different from the algorithm of §§1–2 which can work entirely with certificates on good seeds.

Let $S$ be all nonblank errors, $s=|S|$, $N=2^n$ and
$$
R_S(x)=|\{(a,b,c)\in S^3:a\oplus b\oplus c=x\}|.
$$
Suppose, for every $x\in S$ except at most $J$ exceptions, that $R_S(x)\ge\rho s^2$. The algorithm needs only the bounds $k,J,\rho$ with $J,1/\rho$ polynomial in $H$, not the set, counts, exceptions or predominant colour. Take $0<\rho\le1$. For every law $\mu$ whose nonconstant parity biases are at most $\epsilon$ in absolute value,
$$
\boxed{\displaystyle
 \mu(S)\le\frac{s/N+\epsilon}{\rho}+J(1/N+\epsilon).}
$$
For $s=0$ this is immediate. For positive $s$ use normalized Fourier coefficients $\widehat f(v)=N^{-1}\sum_y f(y)(-1)^{v\cdot y}$ of $f=\mathbf1_S$. Character orthogonality gives $\sum_v\widehat f(v)^2=s/N$ and
$$
R_S(x)=N^2\sum_v\widehat f(v)^3(-1)^{v\cdot x}.
$$
The constant term is $s^3/N$. The remaining terms in expectation have absolute total contribution at most $\epsilon N^2(s/N)\sum_v\widehat f(v)^2=\epsilon s^2$. Divide the upper bound on the expectation by $\rho s^2$. The exceptions add at most $J(1/N+\epsilon)$, by the parity expansion of each singleton. This is a pointwise richness condition, with no requirement that a triple can be exhibited.

Use $\epsilon=1/[16(1/\rho+J)]$. If $T/(N\rho)+J/N\le1/16$, every translate of the explicit small-bias multiset of [BIAS §B3](BIAS.md#b3-packing-without-a-partition) has error fraction at most $1/8$. Its size is the square of the least power of two at least $\max(2,n/\epsilon)$. Otherwise, for $k\le(1-\eta)n$ with fixed $\eta>0$, one has $2^{\eta n}<16(1/\rho+J)$ and can count directly. On total circuits take the strict majority of a fixed multiset. With blanks, take a uniform translate and return a colour only if it exceeds $1/8$ there. Only the true colour can do so. Its expected fraction is at least $1/2$, hence the probability of exceeding the threshold is at least $3/7$. Two independent translates, using the first nonblank, succeed with probability at least $33/49$. This is a legal input to $D_m$. Use the gate and bit charges in [BIAS §B6](BIAS.md). The multiset is fixed from the bounds, independent of the gates.

**Impure error flats suffice.** If each nonexceptional $x\in S$ has some $d$-flat through it with at least $(1/2+\delta)M$ errors of any colours, the translation calculation in §2 gives
$$
 R_S(x)\ge (\delta+2\delta^2)M^2,\qquad
 \rho=\min\{1,(\delta+2\delta^2)(M/T)^2\}.
$$
Thus the quantitative majority condition buys deterministic probes even if these error flats are unknown. This is different from probing for a majority of matching outputs at a sampled centre, which has no such pointwise guarantee. A supplied uniform $d$ may be replaced by a lower bound on the dimension, using the actual larger flat directly in this inequality.

For an example beyond the pure-flat hypothesis take even $k$, $n=k^2$, and let $S$ consist of seeds with the first $n-k$ bits zero and the remaining weight at most $k/2$. This has a disclosed polynomial-size circuit by a zero test and a threshold counter as in [Report 10 §4](../guard/LISTS.md#4-paying-for-almost-unanimous-outputs). All errors have the same $k$-flat, with local margin $\binom{k}{k/2}/2^{k+1}\ge1/[2(k+1)]$. Yet any pure error flat has dimension at most $k/2$. Indeed, projection onto suitable pivot coordinates of its direction is surjective, so some point has at least that dimension in ones. This separates two sufficient hypotheses. The enclosing flat also gives an easy direct solution. At $k=6$, there are 42 errors among 64 points of the enclosing flat. Direct enumeration gives a minimum of 1,174 triples on the errors, and the code checks inversion at all 64 points. Outside that flat all triple counts vanish.

**Why even near-maximal average richness can fail.** Fix any polynomial number of syntax-independent probes at arity $n=k^2$, with support $Q$. Put $d=k-1$, take a coordinate $(d-1)$-space $W$ and let $S=W\cup Q$, adding one outside point if necessary. For large $k$ this has fewer than $T$ points and every probe is wrong. Every outside error $x$ lies in $W\cup(x+W)$ with at least $M/2+1$ errors. Any such flat also serves the core points. The mean of $R_S(x)/s^2$ over the errors is at least $(|W|/s)^3$, tending to one, since every triple of core points sums into the core. At a point outside $W$ any such triple must use an outside summand, so $R_S(x)\le3|S\setminus W|s$. Equality gates and a subspace test implement this in polynomial size. If a probe generator instead depends on its target bit length, this particular construction does not ensure a size-consistent fixed point. It is an obstruction for the specified probes, with no hardness implication for a circuit reader. With a known uniform polynomial bound on the exceptions the boxed estimate still applies, using a multiset sized for that bound.

## 4. A syntactic supply of pure flats

In the [affine bank](../../Algorithm.lean), propagate affine expressions in the seed coordinates on a current flat through the given point. Free constants and XOR need no restriction. At a paid product with both operands nonconstant, fix one affine operand to its value at the point. This costs one dimension and makes the product affine. Keep the substitution at every fanout, including operands of later products. When at least one factor is constant the update is already affine. Finally fix the nonconstant output wires to their values. All substitutions are binary elimination on explicit vectors, polynomial even with unrestricted reuse. A polynomial algorithm can also work backwards from a requested zero AND output by fixing just one zero operand, dropping the other subcomputation if unused. A one output requires both factors. This latter option is a sufficient test by direct replay of the retained subcomputation.

With $s$ products and $b$ payload bits plus enable, at most $s+b+1$ dimensions are lost, often fewer. If the remaining dimension is at least $d$, truncate to any $d$-flat through the point. Reject a blank or a smaller flat. In particular on always-enabled inputs, $s+b+1\le n-k+O(\log H)$ suffices with a known constant in the logarithm, by choosing $d$ accordingly. More generally the successful rank bound need hold only on inverse-polynomial nonblank mass for the sampler. Arbitrarily many dormant products may occur elsewhere. This is a sufficient test on a disclosed bank, with no assumption that a minimum-cost equivalent bank can be found. An unrestricted width panel with a free decoder does not give those output wires.

**Existence and verification differ.** For $k=\lfloor n^\gamma\rfloor$ and $d\le k$ at large $n$, a random $d$-flat through a correct seed of a total circuit is pure with probability at least $1-(T-1)(M-1)/(2^n-1)$ by symmetry of the other points and a union bound. A positive failure probability is still dangerous. Checking purity of an arbitrary supplied flat is coNP-hard even on the promise and with a known correct centre. Given a CNF $F$ on $v$ variables, take $k=v+2$, $n=k^2$, $d=k-1$. Inside a coordinate $d$-flat with all other bits fixed to zero, output zero exactly on $(1,z)$ with $F(z)=1$. Output one everywhere else. The zero centre has colour one, the number of errors is at most $2^v<T$, and the flat is pure exactly for unsatisfiable $F$. The gates are the formula evaluation plus an AND of the guard, selector and formula output and a final complement, of polynomial encoded length after renumbering variables. A violating seed witnesses impurity. This reduction addresses arbitrary candidate verification. It gives no lower bound on finding *some* easy flat or checking a sufficient syntactic proof.

## 5. Exact controls and limits

**Overlapping charts on a disclosed family.** Take integer $k\ge4$, $n=k^2$, $h=n-k+1$ and $d=k-\max(1,\lfloor\log_2 k\rfloor-1)$. Output the OR of the first $h$ bits with constant enable. The $2^{k-1}$ errors grow faster than every polynomial in $H=\Theta(n\log n)$. The complement-of-product serialization uses $h-1$ paid products and $h+1$ NOTs. For each bad seed free the last $d$ bits. For a good seed $x$, write $y$ for the all-ones word and $W$ for the span of the last $d-1$ axes. Use
$$
y+\operatorname{span}(W,x\oplus y),
$$
substituting the next unused trailing axis if $x\oplus y\in W$. The chart fixes a live input one because both $x$ and $y$ have that bit. Distinct good charts share the same $M/2$-point core and have disjoint other halves. Thus $j$ distinct charts cover $(j+1)M/2$ seeds. The two-term inclusion-exclusion lower bound $jM-\binom j2M/2$ never exceeds $3M/2<T$. The full direct expansion has $2^j-1$ nonempty terms, exponential in $j$ when the schedule grows. One could simplify that expansion using the special core, or read the OR directly. The triple method needs neither observation. It tests arbitrary overlaps uniformly.

At $n=16,k=4,d=3$, the controller starts with a minority centre. Its next eight proposals pass and jointly certify 36 majority seeds by explicit union, at least 16 by the general guarantee. The raw circuit has 292 bits. Its tagged CNF has 69 clauses and 1,285 bits by [Report 09 §1.4](../factor/COMPILE.md#14-cost-and-verification). The two models in the data witness **both** payloads, so this source CNF is outside the unique-prefix promise. Verification flips each prefix with the rest held fixed and demands rejection. The code checks all 65,536 inputs against the serialized gates, independently compares each selected triple score with point enumeration and records the two conditional sums per bit. The larger size rows are formula evaluations only.

**Reversals.** In $\mathbb F_2^4$ use three old hyperplanes $x_i=0$ for the low three bits. The incoming hyperplane with high bit zero has centre 0111 outside the union but overlap $7/8$. Its score 768 rejects it. Merely checking for a new centre would not certify the fresh mass bound. A separate exhaustive check runs over every ordered pair of affine planes in $\mathbb F_2^3$, every incoming plane and each of its four centres. All 392 admissions among 10,976 cases obey the pure-flat bound.

**Strict majority without a quantitative margin.** Let $n=k^2$, $d=k-1$, and $W$ a coordinate $(d-1)$-space. For any fixed polynomial number $J$ in $n$ of centres choose distinct cosets $e_i+W$ with each new projected centre outside the sums of three prior projected centres or zero, allowing repetitions and zero as a summand. There are at most $(J+1)^3$ forbidden cosets at each step. Scanning the first $(J+1)^3+1$ suffices for large $n$. Set the wrong-colour set to $W\cup\{e_1,\ldots,e_J\}$, of size $M/2+J<T$. Each new chart $W\cup(e_i+W)$ has triple score zero against the previous charts. Its centre and a **strict majority** of the chart are wrong globally, with local fraction $1/2+1/M$. This realizes a polynomially long misleading transcript. It rules out counting strict-majority charts as pure or relying on a new centre and zero score alone. A circuit reader could recognize this family immediately.

The explicit circuit tests the zero projected word and $J$ full equalities, ORs the results and complements. Using nonzero single-axis centres for $k=6,n=36,d=5,J=8$ gives 319 ANDs, 337 NOTs and 10,474 bits. Each chart has 17 wrong points among 32, all eight scores vanish, and the union of minority points has size 24, short of 64. The stored source and tagged CNF parse independently. Finally, if $k-d=\omega(\log H)$, even polynomially many pure flats of dimension at most $d$ have union size below $T$. This last limitation applies to counting just their covered points. It says nothing about other deductions from the gates.

Run in this directory. Generation uses only the standard library and the pinned local source encoders.

```bash
set -eo pipefail
python3 -IB flats.py | diff -u flats.log -
```

The code also checks the complete JSON by regeneration in memory. Use `--write` to regenerate it on disk. The overlap argument is a written proof with finite controls. The gate semantics come from the cited original definitions. No new inference rule or unproved derandomization premise is introduced.
