# A fixed omission on almost unanimous circuits suffices for search

[Exact controls](phases.py) · [Data](phases.json) · [Replay](phases.log) · [Report 05 joint enumeration](../exclusion/PROMISES.md) · [Report 08 oracle boundary](../propose/ORACLES.md)

## 1. The quantitative distinction

Let $S$ mean a deterministic polynomial-time algorithm returning an actual passing word of each disclosed Boolean circuit $E$ accepting at least half the uniform seeds. Write $\mathrm{prP}$ for problems on promises with deterministic polynomial-time solutions. Clocks are polynomial everywhere and replies outside the promise are unrestricted. We use [the explicit circuit format](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) and seed length at most the encoding length. A promise solver here is one uniform program on all instance lengths.

**Theorem.** For each fixed $m\ge1$ set $k=\lceil\log_2(m+1)\rceil$. Fix any rational $0<\alpha<1$. The following are equivalent.

1. $S$.
2. $\mathrm{prBPP}=\mathrm{prP}$.
3. On **just $k$** simultaneous circuits with each acceptance probability at most $1/3$ or at least $2/3$, list at most $m$ binary answer vectors including the true one.
4. On **always-enabled** circuits with $m+1$ colours and a colour of mass at least $1-2^{-H^\alpha}$, output any colour different from that one. Here $H$ is the circuit's **actual encoded bit length**, including its gates and references.
5. $D_m$ **and** $\mathrm{prBPP}=\mathrm{prZPP}$.

Use valid output codes or map excess codes to zero in item 4. The heavy colour is unique since the header alone has length greater than one. In item 3, $k-1$ bits for the same list budget carry no restriction since $2^{k-1}\le m$. Taking $m=2^k-1$, item 3 asks only to *omit one wrong joint answer*, for any fixed positive width. In item 4, with bound $2^{-H}$ instead and arity strictly less than $H$, every allowed circuit is literally unanimous. That always-enabled case admits a single evaluation. The theorem leaves finer scales between the two error bounds unclassified.

In $D_m$ the promise allows blanks but **every** nonblank answer must be the common colour. Item 4 allows a tiny positive mass of false answers and requires no blanks. These are different contracts. Adding two-sided error changes which comparisons can be encoded. No conversion from $D_m$ alone is assumed.

**Proof plan.** Item 2 gives 3 by individual decisions. It gives 4 by reading the heavy colour bit by bit for sufficiently large $H$, using the fixed gap to half, and exhaustive evaluation at the finitely many smaller lengths. It gives 5 by the usual promise inclusions and reading each indexed common bit after two independent attempts, returning a default only in the bounded-error simulation. Below, each of 3, 4 and 5 yields the same bounded joint lists. We prove that these suffice for 1 by pruning *vectors* of estimates, with all failed threshold promises accounted for. Section 5 gives 1 to 2.

## 2. Keep at most $m$ prefixes without learning which is good

At each of $n\ge1$ levels extend every retained prefix by both bits. Start with the empty prefix. There are $b\le2m$ children. Let $p_i$ denote the fraction of suffixes accepted at child $i$. These are real probabilities under independent uniform completion, not assumed available by exact computation. At least one child has density at least the largest parent density, by averaging the two children.

Put
$$
 D=32n,\qquad \epsilon=1/D,\qquad t=2m,\qquad K=(m+1)t+1,\qquad G=DK.
$$
A direct list of at most $m$ density vectors with one within $\epsilon$ of $p$ in maximum norm would suffice. Keep an argmax child for each list vector. The best retained density loses at most $2\epsilon$. The issue is how to get a bounded list from threshold questions which may fail their promises.

For each phase $h=0,\ldots,K-1$ request **one joint list** of at most $m$ possible bit vectors for all its comparisons. At every coordinate $i$ use the thresholds
$$
 s=(jK+h)/G,\quad j\ge0,\quad 0\le s\le1 .
$$
The predicate is yes for $p_i\ge s+1/(3G)$, no for $p_i\le s-1/(3G)$. In between, its promise is absent. These comparisons have polynomial inverse gap. One explicit bounded-error implementation takes $R=16G^2$ independent suffixes and compares the count with $\lceil R s\rceil$. Chebyshev bounds error by $9G^2/(4R)=9/64<1/3$. Zero suffix length is allowed. Use a uniform predicate with $G$ supplied in unary.

The union of the phase grids has spacing $1/G$. **Each coordinate spoils at most one phase.** Hence at least $K-t$ whole phase lists are guaranteed legal. Decode each returned bit vector coordinatewise by the maximum yes threshold or zero by default. On each legal phase one decoded vector is within $\epsilon$ of $p$, including the endpoints by the grid spacing. Off promise allow arbitrary lists, including empty, after truncation, parsing and the common clock. There is no need to identify legal phases.

**Packing lemma.** Suppose $K$ lists of at most $m$ vectors each have this accuracy guarantee on at least $K-t$ phases and $K>(m+1)t$.

* For each returned vector count the **distinct phases** that return any vector within $2\epsilon$. Keep it as a candidate if the count is at least $K-t$.
* In a fixed order greedily keep a maximal subcollection of candidates at pairwise distance strictly greater than $4\epsilon$.

Every accurate vector from a legal phase passes the first test. By maximality some retained vector is within $5\epsilon$ of $p$. If $m+1$ were retained, each would lack support on at most $t$ phases. Some phase would support them all, requiring $m+1$ distinct vectors by triangle inequality. This contradicts its budget. Thus at most $m$ vectors survive.

The constant $K>(m+1)t$ is sharp for this abstract guarantee. At equality take $m+1$ mutually separated unit coordinate vectors, with $\epsilon<1/10$, and $m+1$ groups of $t$ phases apiece. Each group omits its own vector and returns the other $m$. Any of the $m+1$ vectors could be the truth on the stated information. Even a list of $m$ near-maximizing positions cannot work for them all. This sharpness concerns the vector information alone. No realization by simultaneous density promises or computational lower bound is asserted.

Retain an argmax child per surviving vector, merging duplicate children. An estimate at maximum distance $5\epsilon$ loses at most $10\epsilon$ in choosing the true maximum. After $n$ levels the best actual density is at least $1/2-10n\epsilon=3/16>0$. A full seed has density zero or one. Evaluate every final candidate and return a passing one. For $n=0$ evaluate directly. The final check can fill the original gate trace and tagged CNF model. No unsuccessful comparison or restriction supplies a negative answer.

## 3. Where the joint lists come from

A phase has $d\le2m(D+1)$ comparisons. Across all phases there are exactly $b(G+1)$ individual thresholds per level. The controller constructs at most $nK$ phase lists over $n$ adaptive levels. In one phase all queries below can be prepared before reading their answers.

**Reduction from item 3.** For each ordered $m$-tuple of comparison indices with repetitions, construct $k$ ordinary constant-gap circuits for recodings of the tuple. Specifically use all maps $\{0,1\}^m\to\{0,\ldots,m\}$ and encode their outputs in $k$ bits. Generate the compared bits by independent suffix samples as above. Majority amplify each comparison with an odd constant $B\ge18\ln(3m)$ independent copies (round upward), so by the additive Hoeffding bound the chance that even one bit is wrong is at most $me^{-B/18}\le1/3$. The recoded bit circuits therefore meet the prescribed gap on a legal phase. Each circuit may evaluate the whole tuple on its own fresh random bits. Item 3 lists the true recoding jointly.

Retain prefixes of potential answer words passing all recodings involving only positions already written. At most $m$ survive at every positive length. Indeed $m+1$ distinct prefixes can be distinguished by at most $m$ positions by repeatedly splitting any nonsingleton class. Pad with repetitions. A map sending these projections to $m+1$ distinct colours forces at least one to be absent. Grow the prefixes by trying both next bits. This argument bounds lists even on completely arbitrary normalized replies. On a legal phase the true word passes throughout. This is the tuple method of [Report 05 §3.1](../exclusion/PROMISES.md), applied here to **bounded-error** recodings. The number of calls per phase is at most
$$
 d^m(m+1)^{2^m}.
$$
Alternatively, lists of size at most $m$ on just $m$ simultaneous raw inverse-gap comparisons suffice by the same distinguishing-position argument without recoding.

**Reduction from item 4.** Use the same tuples and maps. Build one always-enabled circuit computing the recoded colour from amplified bits. Increase the repetition count as detailed in §4. Its dominant colour is the recoding of the true tuple, with the required mass. The excluded reply removes at least one of any $m+1$ distinct candidate prefixes. The same query bound and growth algorithm apply.

**Reduction from item 5.** The comparison problem is in prBPP by the direct sampling procedure. Under the stated class equality it has a prZPP algorithm. [Report 05 §3.1](../exclusion/PROMISES.md) with $D_m$ now gives exactly the joint list guarantee on legal phases. Concretely amplify each zero-error algorithm by $\lceil\log_2(2d)\rceil$ first-nonblank attempts, blank if any field fails, recode the common word on success and use the same tuple count of exclusion calls. A legal phase gives a common word with mass at least half. The bit lengths use the [clocked unrolling in §3.2](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) with the clock of the hypothesized zero-error algorithm. Its existence is the extra premise. An empirical estimate without a zero-error guarantee cannot be inserted here.

In all three reductions, a failed phase may spoil its entire joint vector. The support test of §2 is needed precisely because the controller cannot name safe shifts a priori. The algorithm uses clocked deterministic implementations, correct on legal inputs and arbitrary elsewhere. An interface that forbids even presenting an out-of-promise input would require a further guarantee.

## 4. Paying for almost unanimous outputs

Here is an explicit amplification budget for item 4. Let $s_0$ bound the sum of seeds, gates and one per unamplified comparison circuit among the phase questions. This is polynomial in the true description length. One may copy $E$ with the prefix hardwired $R$ times and compute the count comparison by an ordinary polynomial-size adder and comparator. For example the recurrence for “at least $j$” in the first $u$ trials ORs the previous value at $j$ with trial $u$ AND the previous value at $j-1$. Use fixed boundary bits and $R^2$ cells with two ANDs and three NOTs each. The source clock and reference lengths include all these gates.

For $T=2^a\ge2$ trials per comparison, take majority with ties going to one. Sum trial bits by a balanced tree of $F=2T-a-2$ full adders per comparison (at level $j$ use $j$ per pair). Each takes three XORs and two ANDs by the identities for sum and carry. With the earlier XOR macro this costs eleven ANDs and twelve NOTs. The two top sum bits ORed together test count at least $T/2$. If comparison $i$ has counts $(\ell_i,A_i,N_i)$ for seeds, AND and NOT, respectively, the one-colour-code output circuit for this tuple can use
$$
 \ell=T\sum_i\ell_i,\qquad
 A=T\sum_i A_i + m(11F+1)+(m-1)2^m+k(2^m-1),
$$
$$
 N=T\sum_i N_i + m(12F+3)+m+3k(2^m-1).
$$
Use a constant enable and the full recoding table even for omitted terms. With $g(j)=2\lfloor\log_2 j\rfloor+1$ its length is
$$
 H=\sum_{u\in(\ell,A,N,k)}g(u+1)+A+N+
 (2A+N+1+k)\lceil\log_2(\ell+2+A+N)\rceil.
$$
This counts AND/NOT serialization. For instance a full adder has only two paid products in the affine bank with free XOR. Physical cost of a complete seed decoder is not made free by this macro.

The total wrong-colour probability is at most $me^{-T/18}$. Double $T$ until $T\ge18(\lceil\log_2 m\rceil+\lceil H^\alpha\rceil)$. Rational powers can be compared by integer powers. This suffices since $e^{-1}<1/2$. Doubling terminates in polynomial time. Indeed $H=O_m(Ts_0\log(2Ts_0))$ and any fixed exponent $c>\alpha/(1-\alpha)$ gives $T$ of order $s_0^c$ with a sufficiently large fixed multiplier. This handles even very small allowed positive error at the full syntax scale. No trial count here removes all wrong outcomes by an argument from probability.

## 5. Returning from search to decision

[Fortnow, *Comparing Notions of Full Derandomization*, Theorem 2.7](https://lance.fortnow.com/papers/files/hsg.pdf#page=3) explicitly equates item 1 with item 2, easy Promise-RP and efficient circuit approximation. The following version of the [Buhrman–Fortnow shifted-cover argument](https://lance.fortnow.com/papers/files/rpvsbpp.pdf) gives the direction needed here and shows why an arbitrary search result on a sparse restriction does no harm.

On a promised BPP input amplify by an odd polynomial number of independent repetitions so that the resulting circuit $C$ on $N$ random bits has acceptance probability at least $2/3$ or at most $1/(2(N+1))$. If the original circuit has $u\ge1$ random bits, choose an odd $B$ with $e^{-B/18}\le1/(2(Bu+1))$, so $N=Bu$. Taking the least odd $B\ge 360(u+1)$ suffices. A deterministic circuit needs no amplification. For $N+1$ shifts $a_j$, run the searcher on the disclosed predicate of $x$ that all $C(x\oplus a_j)$ reject. Verify its proposed miss. Define the outer circuit on the shifts to accept just when the searcher returns **no verified miss**, implementing its deterministic polynomial clock inside this circuit.

In the low case, for every choice of shifts at least half the $x$ are misses by a union bound. Thus the outer circuit is identically false. In the high case independent uniform shifts leave any miss with probability at most $2^N(1/3)^{N+1}<1/2$. Every true cover forces outer acceptance because there is no miss to verify. Consequently searching the outer circuit and verifying the tuple decides correctly. A sparse miss set may fool the inner procedure on a noncover without changing the answer. This proves item 1 implies 2 and completes the equivalence.

## 6. Consequences and finite controls

Under $D_m$, the remaining condition for search is exactly $\mathrm{prBPP}=\mathrm{prZPP}$. In particular, [Li, Pyne and Tell, Theorem I.15 and Definition I.14](https://ieee-focs.org/FOCS-2024-Papers/pdfs/FOCS2024-1oojWxXs5YAKfs3z3lBRMF/167400b500/167400b500.pdf#page=6) provide an equivalent condition using **their** dense coNP certified derandomization hypothesis. That hypothesis is separate from density of the original seeds. This sharpens the joint list consequence in [Report 05 §3.3](../exclusion/PROMISES.md#33-consequences-and-literature-boundaries). If the [original finite cap](../sensitivity/COLOURS.md) is at most $m$, this extra condition is equivalent to $\mathrm P=\mathrm{NP}$ under that cap. Indeed the cap gives $D_m$ and $\mathrm{NP}=\mathrm{RP}$. Search gives $\mathrm P=\mathrm{RP}$ by checking the output. Conversely $\mathrm P=\mathrm{NP}$ supplies search by the ordinary exact satisfiability predicate. Neither the cap nor the extra condition is assumed as fact.

[phases.py](phases.py) uses an exact 11-bit circuit. The first two bits select a strict upper bound from $96,99,396,433$ on the last nine bits in binary order. Exactly 1,024 of 2,048 seeds pass. The source and tagged CNF have 1,652 and 7,347 bits with 326 clauses. All seeds are evaluated, and both final candidates are tested as tagged models. At level two the four children spoil four different shifts, attaining $t=4$. The control tries every combination of empty, singleton or two-element decoy lists from the four coordinate maxima on those phases, giving $11^4=14{,}641$ attacks. The general proof permits arbitrary bad lists. Separate abstract packing examples reach equality for $m=1,\ldots,8$. These checks use exact counts to **simulate** legal replies. They implement no general threshold solver. Run here with Python 3.12 and pipefail.

~~~sh
python3 -IB phases.py | diff -u phases.log -
~~~

The equivalence with standard search and the shifted-cover method are attributed above. The joint-vector pruning and near-unanimity comparisons are arguments in this report, without a priority claim.
