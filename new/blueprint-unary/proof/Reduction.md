# Exact total counting with unary quotas is #P-complete

**Theorem.** Use the complete cross-hit paid-word grammar. The input is the ordered list of initial bits and unary quotas of named actors. Count the full legal words with precisely these quotas. The function is #P-complete under polynomial-time **nonadaptive** Turing reductions. Hardness already holds if every quota is odd, every initially disabled actor is a singleton, and every actor of quota greater than one starts enabled. All nontrivial oracle calls can have positive support and exactly equal even and odd populations. Each of those two populations is also #P-complete under the same reduction type. The signed difference on the reduction image is identically zero.

There is no selective cut, output wiring, inaccessible weight table or equilibrium hypothesis. This is the scalar problem of [Blueprint 27](../../blueprint-count/REPORT-27.md). The input changes from instance to instance. The result does not make a hardness claim for a fixed list of four actors or one finite native panel.

## 1 · An experiment using only legal extensions

Use zero-based chronological positions. Actor $i$ at its next payment has initial bit $P_i$ XOR the parity of the payments by everyone else. If it has already paid $j$ of the $k$ previous payments, this is
$$
 P_i\oplus ((k-j)\bmod 2).
$$
Consequently its ordered occupied slots must alternate in parity, starting even for $P_i=1$ and odd otherwise. Conversely any placement with this property covering the slots gives a legal word. The positions of each actor's successive payments are fixed by the word, with no factorial for permutations of the same actor's copies.

Call the alternating slot types $a,b$. For a bank of long actors let $C_m$ be the number of disjoint placements of their streams into $(ab)^m$ with arbitrary empty slots. Let $A,B$ be their total demands for types $a,b$. If $m<\max(A,B)$ use zero without a call. Otherwise append $m-A$ labelled one-use positive actors and $m-B$ labelled one-use negative actors. For the exact total $T_m$ of this enlarged ordinary instance,
$$
 T_m=(m-A)!(m-B)!\ C_m.
$$
Every placement has exactly this many completions by assigning each unused slot its own label of the corresponding type. This is the experiment in [Observable §1](../../blueprint-count/proofs/Observable.md). **Divide in the integers before reducing modulo a prime.** No vacancy is a new move in an oracle call.

## 2 · The extraction identity

Let $p>5$ be prime and $1\le r<p$. Give $3r$ initially enabled long actors odd quotas $q_i\ge3$ with
$$
 \sum q_i=r(p+2),\qquad 5q_i\le 2p+3 .
$$
Let $M$ count unordered partitions of the **actor labels** into triples of quota sum $p+2$. Then
$$
 \boxed{\displaystyle
 \sum_{t=0}^r(-1)^{r-t}\binom rt C_{tp}
    \equiv r!\left(\frac34\right)^r M \pmod p.}
$$
Fractions in this identity are in the prime field. The identity is independent of the sizes of the individual valid triples. We prove this by counting which equalities can survive, then computing their coefficient. The proof will sum over many formal objects. The reduction itself never constructs that expansion.

### 2.1 Compress by occupied pairs

Start from independent placements of each actor's stream, allowing contacts between actors. Use inclusion-exclusion over all unordered pairs of **events of different actors and the same slot type** required to be equal. A chosen set $F$ has sign $(-1)^{|F|}$. In a term, unmentioned equalities are allowed. There is no conditioning on their absence. This is important for multiplication over disconnected components.

Form the actor graph of chosen equalities, including isolated actors. Within a connected component let $v$ count actors and $w$ count events. Take the equivalence closure on events. Its debt $d$ is the sum of class sizes minus one per class, including zero for singleton classes. Impossible terms can be discarded. A class with $b$ events can link at most $b-1$ independent pairs of actors, hence $d\ge v-1$. At most $w-d$ distinct pair indices can be occupied. If $j$ pair indices are occupied, deleting all empty pairs leaves a unique compressed configuration using every one of $j$ pairs. Inserting gaps preserves both order and the types of slots. Thus the contribution before its sign is exactly
$$
 F_{\rm comp}(m)=\sum_{j=1}^{w-d} f_j\binom mj ,
$$
where $f_j$ counts those compressed configurations. There is no constant term. Different components multiply even when they occupy the same pair indices.

Substitute $m=tp$. From $(1+z)^{tp}=(1+z^p)^t$ over the prime field, only $j=up$ survives and the corresponding factor becomes $\binom tu$. For a nonzero term $u\ge1$ and $pu+d\le w$. In particular components that are too small have disappeared. The argument uses the binomial basis, so no reduction of rational coefficients with a multiple of $p$ in the denominator occurs.

### 2.2 Only triples can reach order r

For any surviving component,
$$
 5pu+5(v-1)\le 5w\le (2p+3)v .
$$
For $u\ge1$ this forces $v\ge3$ and $p(5u-2v)\le5-2v<0$. Thus $5u<2v$. If $u=1$, $v-1\ge2$, with equality only at $v=3$. If $u\ge2$, $2v>5u\ge4u+2$ gives $v-1>2u$. In all cases
$$
 w\ge(p+2)u,
$$
with equality only for $u=1,v=3,d=2,w=p+2$. [Lean budget proof](../lean/Budget.lean).

Sum over components. The total degree in $t$ is at most $\sum u\le r$, so all surviving binomial polynomials have denominators invertible modulo $p$. Reaching degree $r$ spends every unit of available weight at equality. This forces a partition into valid triples, and the contribution of each such component is $f_p t$. There is no missing ordering factor for the components. A set of equalities has one unordered decomposition.

Two useful relaxations for finite controls follow from the same proof.

1. It suffices on every nonempty subset of $v$ actors of weight $w$ that the upper bound $u=\lfloor(w-v+1)/p\rfloor$, when positive, satisfy $2u\le v-1$ with equality only at $v=3$. Checking the largest $v$ quotas suffices, for each $v$.
2. Alternatively suppose every nonempty subset of weight $w$ with $w\bmod p\le2r$ has $v=3\lfloor w/p\rfloor$, and $2r<p$. In any product with $\sum u\ge r$, every excess $w-pu$ is nonnegative, and their total is at most $2r$. Thus each $v=3u$. Consequently $\sum u=r$. The debts cost at least $\sum(3u-1)$, at most $2r$. There must be $r$ components of unit order, all triples with debt two and weight $p+2$. This is the independent [Rust panel check](../rust/src/main.rs). The exponential subset check on small controls is never used by the reduction.

## 3 · Why the coefficient is exactly 3/4

For a triple let the stream lengths be $a,b,c$ with $a+b+c=p+2$. Here the letters $A,B,C$ name these streams. In the top term there are $p$ event classes in $p$ occupied pair indices. Each class gets its own pair. Its color fixes which slot of the pair it uses. Thus one counts linear orders of event classes, respecting the streams and equality of the colors of merged events. There are two connected possibilities for debt two.

### 3.1 One common contact

Three events of the three actors share one slot. Inclusion-exclusion gives weight $3-1=2$ from the three spanning trees and one triangle on those events. Represent each merged ordering by a word with $a-1,b,c-1$ occurrences of $A,B,C$ and one marked $B$. Restore the other two events at that mark. The test for sharing its type is
$$
 \tfrac14(1+(-1)^{A_0+B_0})(1+(-1)^{C_0+B_0}),
$$
where subscripts count earlier occurrences. All starts are equal. For the constant and each single contrast, at least one unmarked leaf can be freely interleaved. For the double contrast the unmarked $B$ letters can be freely interleaved because $B_0$ cancels. The corresponding factor is one of $\binom p{a-1},\binom p{b-1},\binom p{c-1}$, zero modulo $p$ as each lower index is strictly between zero and $p$. The whole common contact contributes zero.

### 3.2 Two separate pair contacts

Take center $B$ and suppose its contact with $A$ precedes its contact with $C$. There are three choices of center and two orders. Each has inclusion-exclusion sign positive. Again erase the two marked leaf events, leaving $a-1,b,c-1$ letters, now with **two** distinguished $B$ letters. Reinsertion is unique. The two comparisons use the counts before the first mark for $A,B$ and before the second for $C,B$. The constant and the two single contrasts vanish by the free-leaf argument. In the double contrast the first marked $B$ supplies one minus sign. In the three stretches before, between and after the marks, the signed letter sums are
$$
 x=-A+B-C,\quad y=A-B-C,\quad z=A+B+C .
$$
For example a $B$ before both marks contributes two minus signs, and a $B$ between marks contributes one. Let $h_n(x,y,z)=\sum_{i+j+k=n} x^i y^j z^k$. Powers of each sum count all orders in that stretch. The double contrast contribution, including its factor, is
$$
 -\tfrac14 [A^{a-1}B^{b-2}C^{c-1}]\, h_{p-2}(x,y,z).
$$
In the polynomial ring over the prime field,
$$
 (x-y)h_{p-2}(x,y,z)=h_{p-1}(x,z)-h_{p-1}(y,z)
 =(x-z)^{p-1}-(y-z)^{p-1}.
$$
The first step telescopes. The second follows by factoring $x^p-z^p=(x-z)^p$ and likewise for $y$. Factor the difference of powers before substituting, or cancel the nonzero polynomial $x-y$. Hence
$$
 h_{p-2}=(-2)^{p-2}\sum_{j=0}^{p-2}(A+C)^j(B+C)^{p-2-j}.
$$
The requested coefficient in the sum without its scalar is
$$
 \sum_j\binom j{a-1}\binom{p-2-j}{b-2}
 =\binom{p-1}{a+b-2}\equiv(-1)^{a+b-2}=1.
$$
This is the Vandermonde diagonal, obtained by choosing the position of the $a$-th selected object. The exponent of $C$ follows from total degree. Since $(-2)^{p-2}\equiv-1/2$, each of the six orders contributes $+1/8$. The total is **$6/8=3/4$**. No asymptotic limit is used.

For mixed starts $\sigma_i=+1$ for positive, $-1$ for negative, the same order carries an additional leaf factor $\sigma_A\sigma_C$. If quotas are not all odd, the diagonal also includes $(-1)^{a+b-2}$. These corrections explain the negative controls. They require $a,b,c\ge2$ for the free insertion argument.

Combining §§2 and 3, $C_{tp}$ modulo $p$ agrees on integers $t\ge0$ with a polynomial of degree at most $r$ whose top coefficient is $(3/4)^r M$. Its $r$-th forward difference at zero is $r!$ times this coefficient, proving the extraction identity.

## 4 · Uniform source and bit encodings

Use the strong #P-hardness of **Numerical 3-Dimensional Matching**, even with $X$ a set, from Bosboom, E. Demaine, M. Demaine, Hesterberg, Kimball and Kopinsky, [*Path Puzzles*, Problem 2.3 and Theorem 2.4, pp. 5–9 of the authors' PDF](https://martindemaine.org/papers/PathPuzzles_GC/paper.pdf#page=8), [publication record](https://erikdemaine.org/papers/PathPuzzles_GC/). The source has three equally sized lists $X,Y,Z$ of $r$ positive integers and target $B$. Use unary with a zero terminator for each number, in the order $r,B,X,Y,Z$. The lists encode multisets for the cited theorem. Because $X$ is a set, each solution has exactly
$$
 D=\prod_s \mathrm{mult}_Y(s)!\ \prod_s\mathrm{mult}_Z(s)!
$$
labelled lifts, by assigning the repeated labels to their prescribed positions indexed by $X$. Under a fully labelled convention no correction is needed.

Return one for the valid empty instance and zero for a mismatched total or any entry at least $B$. Otherwise replace each value $b$ by $w=15b+\tau$ with tags $1,2,4$ in the three lists. The new target is $H=15B+7$. The tags of any three actors sum to between 3 and 12. The only way to get 7 has one of each. Thus triples of sum $H$ are exactly the required triples, and $\sum w=rH$. Also $H\equiv1\pmod3$.

Choose $2r$ distinct primes larger than $R=100(H+2)+3r$. For each prime choose $h$ in $\{1,2,3\}$ with $2hH\equiv p+2\bmod 3$. Issue long-actor quotas
$$
 q_i=\frac{p+2-2hH}{3}+2h w_i .
$$
The offset is an odd integer. The bound on $p$ makes each $q_i\ge3$ and $q_i\le(p+2)/3+4H\le 2p/5$. Their sum is $r(p+2)$. A triple sums to $p+2$ precisely when its tagged entries sum to $H$. This is the same labelled partition count $M$ for every prime. No distribution theorem in arithmetic progressions is necessary.

For each $p$ request the padded totals of §1 for $m=tp$ with $0\le t\le r$ and enough slots. All queries are fixed before any reply. Recover $M\bmod p$ from §2 using integer factorial division, the forward difference and the inverse of $r!(3/4)^r$. The product of the primes exceeds $(r!)^2$, an upper bound for $M$ since the two other lists are permuted against $X$. Reconstruct the unique nonnegative $M$ in this range by the Chinese remainder theorem, then divide by $D$. The answer is an ordinary binary integer. No division by a nonunit occurs in the residue calculation.

**All actual calls have support.** Place each odd positive stream of length $2j+1$ into its own $j+1$ consecutive pairs, leaving the last $b$ open. They fit for every $m\ge A$. Fill the rest with the singletons. There are $m-B_{\rm slots}\ge A-B_{\rm slots}=3r$ negative singletons, using $B_{\rm slots}$ for the number of long-actor negative slots. Interchanging two such labels pairs all words with the opposite inversion parity. Swapping two distinct positions is an odd transposition, also with repetitions of other labels. Thus either sign-channel count multiplied by two gives the total. On this entire image Boolean support is true, neither sign is forced, and signed difference is zero.

### 4.1 Output machines and bounds

For a target instance write $1^n0$ followed by $n$ initial bits in actor order and then $n$ fields $1^{q_i}0$. Length is $b=3n+1+L$ where $L=\sum q_i$. Indices name distinct actors even for repeated fields. Malformed strings have value zero. Output the shortest big-endian base-two numeral with zero represented by a single zero. An oracle tape may prefix the bit length in unary terminated by zero.

For #P membership use exactly $L\max(1,\lceil\log_2 n\rceil)$ witness bits, width one at $n=0$. Reject all other lengths, unavailable indices, exhausted quotas, disabled payments and unfinished quotas. Test the chosen sign if requested. The empty legal word has one length-zero witness. There is no permutation choice among the successive copies of one actor. Repeated scans over input and witness suffice in $O((b+1)^6)$ tape steps and quadratic work space. This meets the [archived SharpP](../../blueprint-incidence/archive/sources/StandardComplexity.lean) convention including every shorter witness. The total is at most $\max(1,n)^L$. Thus the answer has $O(1+L\log(n+2))$ bits.

Let $N$ be source bit length. The search for primes is uniform. Put $K=16R^2$. Each prime contributes at most $\lfloor\log_p(2K)\rfloor$ factors to $\binom{2K}K$, since a factorial-floor difference in each power is at most one. So
$$
 2^K\le \binom{2K}K\le(2K)^{\pi(2K)} .
$$
The first inequality follows from the product of $(K+i)/i$ for $1\le i\le K$. As $\log_2(32R^2)\le 7R$, more than $2R$ primes are at most $2K$. Discard the primes through $R$ and take the first $2r$ remaining. Trial division up to this quadratic cutoff is polynomial. Neither primes nor a hidden matching are supplied as advice.

There are at most $2r(r+1)$ queries. Each prime is $O(N^2)$, each $m=O(N^3)$ and each oracle instance contains $2m$ payments. All its unary fields together occupy $O(N^3)$ bits. A query-answer pair uses $O((N+1)^3\log(N+2))$ bits including the full exact answer, padding factorials and temporary products up to a constant factor. The accumulated CRT modulus needs $O((N+1)\log(N+2))$ bits. A simple update of an answer $z$ known modulo $Q$ adds $Q$ times the representative of $(M_p-z)Q^{-1}\bmod p$ and updates $Q$ to $Qp$.

For example a fixed multitape implementation can generate the query stream using repeated scans and unary expansion. It can fold the answer stream in the same order using school multiplication and division on $O((N+1)^4)$-bit tapes. There are $O((N+1)^5)$ arithmetic operations including rebuilding both factorials per sample, trial division and even linear search for inverses in each prime. Quadratic time per operation and sequential copying fit $O((N+1)^{14})$ ordinary steps outside the oracle. Work space $O((N+1)^6)$ even allows the entire transcript. These loose bounds include writing and reading all queries. The transducer does no partition enumeration or computation of the grouped recurrence. It uses no per-length advice or assumption of an FP scalar oracle.

This proves the stated #P-completeness. An FP algorithm for the total would imply $\mathrm{FP}=\#\mathrm P$ in the usual sense for nonnegative integer functions. Hardness does not by itself prove this equality false. It also gives no matching exponential lower bound for every possible solver.

