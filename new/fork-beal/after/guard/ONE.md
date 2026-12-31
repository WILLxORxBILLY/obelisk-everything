# 1 · The exact one-witness boundary

[Phase-list proof](LISTS.md) · [Lean row lemmas](Rows.lean) · [Finite samplers](rows.py) · [Exact data](rows.json) · [Prior promise definitions](../exclusion/PROMISES.md)

## 1.1 The contract and a stronger positive equivalence

Use the ordinary explicit Boolean circuits of [Report 09](../factor/COMPILE.md). All clocks apply on every string, with guarantees on promised inputs. The seed length is polynomially bounded in disclosed syntax. We may assume it is at most the bit length $H$ by adding unused gates in reductions. $S$ asks to find a passing seed when at least half pass.

A **one-witness decomposition** here means a uniform polynomial-time generator of polynomially many polynomial-size routes with a uniform polynomial-time extraction and decoding procedure. The generator and procedure together need to deliver at least one real enabled seed on the promise. A route can fail or give a candidate that fails verification. Never act on it without checking. If every accepted route assignment must be sound, the following equivalence holds as well. Require no coverage beyond one seed. Singleton equality guards are admitted by the earlier gate rules, with their constants charged to the algorithm producing them.

**Theorem 1.** The following are equivalent.

1. Uniform one-witness decomposition, even with one sound rank-one singleton as the requested output.
2. $S$.
3. Deterministic polynomial solution of Promise-BPP.
4. A uniform polynomial-time **prefix test** for a subtree of the raw input tree with the following properties on every dense circuit. The root passes, every passing prefix has a passing child unless full, the passing prefixes are closed under taking ancestors, every passing leaf is a verified witness, and the passing leaves lose at most $\delta$ of the entire raw cube compared to the original enable. The running time is polynomial also in $1/\delta$, for $0<\delta\le1/2$ supplied as a reciprocal integer.

**Proof.** Extract every candidate under its clock and verify. Conversely, on finding a word, AND its matching literals. This uses at most $n-1$ shared products for $n>0$ and has rank one across all cuts. For an empty word use a constant. Fill in all original wires by evaluation. This proves the first equivalence. Items 2 and 3 are [Fortnow, Theorem 2.7](https://lance.fortnow.com/papers/files/hsg.pdf#page=3). [LISTS §5](LISTS.md#5-returning-from-search-to-decision) supplies the two-level cover proof including the case of sparse invalid queries.

To prove item 4 from 3, handle $n=0$ directly. Let $p(v)$ be the true conditional success fraction at prefix $v$. Compute deterministic additive estimates $a(v)$ within $\eta=\delta/(4n+4)$, by inverse-gap comparisons on a mesh of step at most $\eta/2$ with gap radius $\eta/2$, taking the largest yes threshold or zero. The promise algorithm for these comparisons estimates the mean of independent Bernoulli trials by sampling. Only replies inside the gap can be arbitrary, which proves the stated accuracy on **every** prefix, dense, sparse or empty. One program works for all prefixes. No table of estimates is supplied.

For a prefix of length $i$ impose the local guard $a(v)\ge \delta-2i\eta$. Pass it if this holds also along all ancestors, using the original exact bit for full leaves. At the root allow unconditional passage. At the root a child has true density at least $1/2$. At an admitted positive depth the true density is at least $\delta-(2i+1)\eta$. One child has at least that density. Its estimate clears the next threshold. In particular a passing parent of leaves has a real successful child. The first failed prefixes form a disjoint family of cylinders. Each contains a fraction at most $\delta$ of successes, since it first fails at depth at least one. Summing the cylinder masses proves the loss bound without a factor of $n$. Walking this tree proves item 2. The estimates can be implemented by ordinary unrolled circuits with a polynomial number of gates per input length. No assumption about a costless native loader is implicit.

This is one adaptive rule on disclosed syntax. It can be used in any specified order. A polynomial-time prefix test need not have polynomial cut rank as a function of the whole raw word. [The mass theorem](BAND.md) forces large rank for the surviving language on an explicit family for any fixed $\delta<1/2$. Thus a low-rank version of item 4 is false even though the unbounded-rank version costs exactly the original search hypothesis.

## 1.2 Almost every seed can work and the same uniform problem remains

Fix any rational $0<\gamma<1$. Let $r$ be the actual number of seed bits. Consider the stronger input promise that **fewer than $2^{\lfloor r^\gamma\rfloor}$ seeds fail**, with $r$ large enough that $\lfloor r^\gamma\rfloor\le r-2$. For smaller arities one may require half density or handle nonemptiness directly. Lengths use the actual circuits, with $r\le H$.

**Theorem 2.** Even for this promise, uniform recovery of one verified seed is equivalent to $S$. Moreover the following task, for any fixed $m\ge1$, has exactly the same strength. Given an **always-enabled** $(m+1)$-colour circuit, exclude one colour other than its predominant colour when fewer than $2^{\lfloor r^\gamma\rfloor}$ tapes have any other colour. No label for an invalid input is required. The large-arity convention above gives a strict majority. For the bounded small arities require a strict majority.

**Construction.** Use [Guruswami, Umans and Vadhan, JACM 2009, Definition 1.4 and Theorem 1.5](https://salil.seas.harvard.edu/sites/g/files/omnuum4266/files/salil/files/acm2009.pdf#page=4). Fix any small positive rational $\tau<1$. For an original $n$-bit random input choose
$$
 k=\lceil n/(1-\tau)\rceil,\qquad
 r\ge \max(k+2,\lceil k^{1/\gamma}\rceil)
$$
increasing $r$ to meet the arity convention and choosing the least suitable integer. Use an explicit $(k,1/8)$ extractor on $r$ bits with auxiliary length $d\le \log_2 r+O(\log k+1)$ and at least $(1-\tau)k$ output bits. Truncate to $n$ bits. Write $F(x,s)$ for this function. A set of $2^k$ distinct rows, sampled uniformly, has min-entropy $k$. On averaging across these rows and all $2^d$ indices, **any** test on outputs has acceptance probability within $1/8$ of its uniform mean. Truncation preserves this assertion. Constant-sized cases and $n=0$ are directly decidable.

For original enable $E$, build the disclosed predicate
$$
 G(x)=\bigvee_{s\in\{0,1\}^d}E(F(x,s)).
$$
If $2^k$ rows failed, their average success would be zero instead of at least $3/8$. Thus the stronger promise holds. Every passing $x$ can be decoded by enumerating the polynomial list, evaluating $E$, and returning an original word with a full assignment. There is no randomness or extractor oracle in the resulting algorithm. The reverse implication applies $S$ directly.

For colours take the tuple recodings of [LISTS §3](LISTS.md#3-where-the-joint-lists-come-from). Before extractor replacement amplify so that the correct recoded colour on a legal phase has probability at least $3/4$, using an odd constant $B\ge18\ln(4m)$ per comparison. At each $x$ compute the plurality over the $2^d$ outputs, with deterministic ties. Any erroneous row gives the correct colour at most half the votes. A set of $2^k$ such rows would give it mean at most half when the extractor guarantee is at least $5/8$. Hence the same bound on the **number** of errors holds. Apply the hypothesized exclusion algorithm on each recoding. Legal phases give the correct joint-list inclusion, and arbitrary off-promise phases are tolerated by the packing proof. This yields $S$. Conversely deterministic Promise-BPP suffices to recover bits of the predominant colour by the constant gap. [Rows.rare](Rows.lean) checks the row-count inference for both uses, under the aggregate inequality.

**Bit clock.** Take the uniform extractor algorithm of the cited theorem with these fixed constants. It runs in polynomial time in $r$ and can be unrolled by the same [uniform simulation](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) as the sampler. Let $(a_s,t_s)$ be the actual AND and NOT counts of the resulting map at each fixed index. If the source counts are $(A,T)$ and $P=2^d$, the OR version uses
$$
 A'=\sum_s a_s+PA+P-1,\qquad T'=\sum_s t_s+PT+3(P-1).
$$
For the colour version replace the last terms by the counts of a polynomial-size vote circuit. For instance use equality with each constant code on every output, then the threshold recurrence from LISTS §4 for every count threshold, and comparisons of these unary counts by checking all implications with a fixed tie priority. This costs $O_m(P^2)$ gates. Add at most $r$ unused AND gates if necessary to make the arity explicit under $r\le H'$. With $b$ payload bits the encoded length is
$$
 H'=\sum_{u\in(r,A',T',b)}g(u+1)+A'+T'+
 (2A'+T'+1+b)\lceil\log_2(r+2+A'+T')\rceil,\qquad
 g(i)=1+2\lfloor\log_2 i\rfloor .
$$
All terms are polynomial in the original length for each fixed $\gamma,\tau$. The $s$ bits are enumerated **inside** the circuit. They do not inflate the counted $r$-bit tape. Only the final original seed determines the original CNF witness. This is an application of a published extractor theorem, with no new extractor claim.

**A large sound guard exists.** With fewer than $2^a$ holes, fixing some $a$-bit prefix leaves an entire live subcube, where $a=\lfloor r^\gamma\rfloor$. This follows by projecting holes. It supplies an existence statement for a rank-one guard with $2^{r-a}$ successes. The theorem concerns uniformly locating even one of the successful words. A word need not certify that every completion of its first $a$ bits succeeds. The two outputs must be distinguished.

## 1.3 Sharp limits on improving this reduction by row sampling

Consider a construction that, on each $r$-bit row, makes at most $Q$ deterministic queries to a hidden $n$-bit predicate. It must produce a genuine hit on any row called successful, with that final test included in $Q$. Allow adaptive queries, and include any shared preliminary query budget in $Q$. Simulate any $b$ distinct rows against all-negative replies. The union of the touched words has size at most $bQ$. If $bQ\le2^{n-1}$ fill the complement with successes. All transcripts still fail. For a method choosing its row length after preliminary all-negative replies, fix that transcript first and charge it on each simulated row. [Rows.dodge](Rows.lean) proves the union and complement argument.

Consequently **at least**
$$
 \min(2^r,\lfloor 2^{n-1}/Q\rfloor)
$$
rows can fail for some dense oracle. With polynomial row length and query bound in $n$, any guarantee of fewer than $2^{r^{o(1)}}$ misses would be impossible in this model for growing $r$. Theorem 2 achieves fewer than $2^{\lceil n/(1-\tau)\rceil}$, arbitrarily close in the leading coefficient of the log count. In particular the gap between power and subpower exponents is exact for polynomial black-box amplification. The obstruction does **not** supply a lower bound against code that reads the disclosed gates. The adversarial completion need not have a short circuit. The positive result uses ordinary, explicitly composed circuits.

At the opposite end a known polynomial bound $b(H)$ on the number of holes gives deterministic search by checking $b(H)+1$ distinct rows or exhausting a smaller cube. For an always-enabled predominant-colour problem with at most $b(H)$ wrong rows and strict majority, use $2b(H)+1$ distinct rows or exhaust. These thresholds are tight for deterministic unrestricted-table probes, by filling unseen positions after negative answers or a tie when capacity allows. Intermediate bounds such as $2^{(\log r)^2}$ are not classified by the two endpoints.

## 1.4 What changes when blanks are permitted

With blanks, allow the correct colour on at least half the cube and at most $b(H)$ **nonblank wrong** words, for a fixed polynomial $b$, with strict predominance over each other colour. This exclusion task is equivalent to $D_m$.

One direction is immediate by taking zero wrong words. For the other, when the cube has fewer than $2b+1$ points, count directly. Otherwise choose a uniform translate by XOR of the first $2b+1$ distinct words. Return a colour only if it occurs at least $b+1$ times in the window. This is necessarily the correct colour. Let $p$ be the probability of returning it. The expected number of its occurrences is at least $(2b+1)/2$ by uniform marginals, and at most $b+(b+1)p$. Hence $p\ge1/(2b+2)$. Take $2b+2$ independent translates and use the first nonblank. This explicitly constructed polynomial circuit has a single nonblank colour and success at least $1-e^{-1}>1/2$. Invoke the original exclusion program once. All comparisons and counting are on polynomially many actual evaluations. The blank outcome never supplies evidence.

One can also allow the higher count bound of §1.2 **with blanks** when the correct colour has mass at least half and the total wrong mass is at most one quarter. This problem includes the always-enabled case, and deterministic Promise-BPP suffices by ordinary frequency comparisons with the stated gap. Thus its exact strength is again $S$. These are sensitivity results for hypothetical solvers, without a change to the original promise. In particular the permitted polynomial count may be zero. No positive tolerance follows automatically for an arbitrary implementation on an invalid input.

[rows.py](rows.py) checks all 70 half sets and 28 wrong pairs for a finite family of 16 four-entry rows on eight points. It serializes the OR and the wrong-vote event as tagged circuits, checks all row assignments and tests the translated windows on 700 small blank tables. These incidence rows are finite controls, independent of the extractor theorem.

## 1.5 Preserve every old witness with bounded multiplicity

There is a stronger version of the search reduction with an explicit guard for **each attempt**, preserving the entire old support after decoding. Keep the same extractor and $k$, increase the row length $r$ until $r^\gamma\ge k+n$, and add an independent $n$-bit field $u$. On the new tape $(x,u)$ of length $r+n$, try
$$
 u,\qquad u\oplus F(x,s)\quad(s\text{ in increasing order}).
$$
First-success guards test the given attempt and all earlier failures. Each guard is a Boolean circuit. Compute the running OR once, using free negation and one paid product per binary OR, plus at most one product per guard to intersect with the earlier failures. The shifts are free XORs in the shared bank. In the explicit serialization add $nP$ XOR macros, one original evaluation, one additional OR for enable, and any requested guard outputs. A full multi-bit multiplexer to choose the first seed adds $O(n(P+1))$ gates. All clocks still hold. No cheap extraction on a given guard is assumed.

**Theorem 3.** The new enable fails on fewer than $2^{k+n}\le2^{\lfloor(r+n)^\gamma\rfloor}$ tapes. The first-success decoder maps its passing set onto exactly the old passing set. For **any** subset $A$ of the original successes,
$$
  2^r|A|\le |\{(x,u):\text{first success belongs to }A\}|\le (P+1)2^r |A|.
$$
The upper bound works even when a different successful attempt may be selected separately on every tape.

For each fixed $u$ apply the extractor guarantee to the original test translated by $u$. Adding the first attempt can only help. Sum over $u$. For each fixed $x$, every attempt separately permutes the $u$ words. The first attempt sends every success to itself. The union bound supplies the other inequality. In particular the original complete models can all be recovered on designated tapes and the new circuit cannot inflate the relative frequency of any chosen subset of original seeds by more than a polynomial factor before conditioning. The cost is a larger logarithmic exception budget than the one in §1.2.

**Consequence for guard design.** Apply this version to [the all-field family](BAND.md). Even on a nearly full new predicate, the fraction of tapes that can reach any of a specified subexponential list of sound low-rank supports **in the old seed coordinates via the listed attempts** is exponentially small in the old data length. This conclusion holds even if every tape is allowed to choose its best attempt. Yet the new predicate admits large sound cylinders by the projection observation in §1.2. This identifies the role of the decoder. A simple input guard can have a complicated verified image. An algorithm free to abandon the candidate attempts and output a hardcoded valid word escapes this conclusion. Neither the new route descriptions nor the old support measure provide an automatic way to choose a passing tape in polynomial time.

[Lean](Rows.lean) verifies the per-row bounds using injectivity, coverage and finite counting. [The controls](rows.py) check every subset of every half set in the eight-point fixture, including the two extremes.
