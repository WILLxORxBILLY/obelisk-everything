# 1. A separator for partial promises

[Cap](../CAP.md) · [Repeated lists](../LISTS.md) · [Encoding and total-language precedent](../witness/TOTAL.md) · [Native failure cases](native/README.md)

**Theorem.** A finite cap on the actual CNFs implies polynomial-size circuit separators for **every pair of NP predicates on their exclusive domain**. That domain consists of all inputs satisfying exactly one predicate. This includes every disjoint NP pair, as well as pairs with overlap elsewhere. It implies
$$
(\mathrm{NP}/\mathrm{poly})\cap(\mathrm{coNP}/\mathrm{poly})=\mathrm P/\mathrm{poly}.
$$
The conclusion allows advice. The proof never queries a promised answer at a failed fix.

## 1.1 A precise list formulation

For predicates $A,B$, the bit is 1 on $A\setminus B$ and 0 on $B\setminus A$. The following uniformity statements are equivalent.

1. The endpoint $c$ in the cap theorem is finite.
2. There exists an integer $d\ge1$ such that for **every** pair of NP predicates there is a polynomial-time function on ordered $d$-tuples returning at most $d$ candidate words, including the truth vector whenever all entries are exclusive.
3. Such a function exists at some $d$ for the single pair “there is a completion with first bit 1” and “there is a completion with first bit 0”.

One can use $d=c$. For 1 to 2 specialize two verifiers to each input, select them by one prefix bit and constrain the selected output to accept. Exactly on the exclusive domain the CNF has a unique extendible bit. Use disjoint copies of witnesses. A polynomial number of sparse assignment bits suffices for 3, even with binary variable indices. For 3 to 1 record the whole candidate list in a fixed order as a finite panel. The identity tuple at length $d$ leaves at most $d$ words, hence $h(d)\le d<2^d$ by the list reduction. In particular the least possible $d$ is $c$ when finite. The reverse argument uses the **overlapping** pair. Restricting 2 to disjoint NP pairs only gives a necessary condition here.

In fact 1 supplies menus of size at most $c$ for **any fixed tuple length** $t$. For $c>1$ fix a width $K$ with $2^K>c$ and one panel attaining that cap. [Independent](../atlas/Independent.lean) handles different lengths. Read all $t^c$ ordered subtuples, including repetitions, with all $2^{K2^c}$ fixed recodings. At panel width $w$ the record has $w t^c 2^{K2^c}$ bits. At fixed $t$ map each record to its actual support over legal lists by a finite table. The table exists independently of the running input length. No effective extraction of the table from a machine description is claimed. Illegal tuples may produce any result. [Pull.legal](Pull.lean) applies [Trace.total](../witness/Trace.lean) on a subtype of legal inputs. The circuit below evaluates ordinary total code on raw strings. Its proof of correctness only needs the subtype.

## 1.2 The one-sided bound

Use $t=2(c-1)$ for $c>1$. Write $M$ for that menu. A block has $t-1$ positive anchors. Test a point $x$ by putting it first, swapping it into position $i$ for every $i$, and seeing whether the word of all ones except a zero at $i$ is absent in **any** corresponding menu. A legal negative never passes. This includes negative strings outside the length slice. There is no invariance requirement on $M$.

For any nonempty finite positive set $S$, sample a tuple uniformly with replacement from $S^t$. Its menu contains all ones, leaving room for at most $c-1$ single flips. At least $t-(c-1)$ flips are missing. Each swap is a bijection of $S^t$. Summing over positions and over tuples proves that the passing fraction is at least $1-(c-1)/t=1/2$. Averaging over the last $t-1$ coordinates supplies a block covering at least half of $S$. Repeat on the uncovered part. These are existence statements about positive strings. There is no membership oracle in the resulting separator.

For length $n$, at most $n+1$ blocks cover all positives since $2^n<2^{n+1}$. OR their tests. With a live flag for each block, including an empty slice, the advice uses at most
$$
(n+1)(1+(2c-3)n)\ \text{bits}.
$$
There are at most $2(c-1)(n+1)$ menu evaluations. For $c=1$ the unary menu gives the bit directly with zero advice. For a verifier specialized to $n$ bits with $p$ certificate wires, $a$ binary ANDs and $b$ NOTs including selection logic, the [gate accounting](../witness/TOTAL.md#5-size-accounting) gives $V=1+p+a+b$, $C=3a+2b+1$, $L=7a+4b+1$, plus units and wires for any uneliminated constants. Thus the actual encoding uses $O((a+b+1)\log(V+1))$ bits. A tuple uses at most $g(t)+t H_{\max}$ bits before packing. All are polynomial for fixed machines and arities. Advice contains the original strings, avoiding an extra factor from storing the encodings. Ordinary polynomial-time circuit simulation now suffices.

## 1.3 Advice on both sides

Suppose a language and its complement have NP verifiers with respective polynomial advice. Put both advice strings into the input of one fixed pair of predicates with polynomial-time framing. On the slice with correct advice the predicates are exclusive for **every** string of length $n$. A separator at the common framed length works on that slice. Hardwire the two advice strings, giving polynomial-size circuits for the language. Equivalently apply the covering proof just to this slice and share the two advice strings across blocks. This proves the forward inclusion above. The reverse holds by deterministic verification with circuit advice. Wrong advice may yield overlap, and is never used in the proof.

Thus a single disjoint NP pair lacking polynomial-size separators would force the full-cube conclusion for every fixed width. No such pair is exhibited. Having nonuniform separators does not supply the polynomial-time panel in 1.1. In particular the anchors can depend on length. The conditional statement also applies to individual coordinates of polynomial-length, uniquely determined verified transcripts as in [section 4](../witness/TOTAL.md#4-succinct-certified-histories-and-independent-bits). Coordinates of different arbitrary witnesses have no such guarantee.

**Scope and sources.** [CoverSide](CoverSide.lean) proves the counting lemma, safety and averaging. [Separator](Separator.lean) proves halving, iteration and simultaneous separation. The circuit compilation, lengths and class statements are written proofs. The total-language advice precedent is Amir, Beigel and Gasarch, [Lemma 3.7](https://www.cs.umd.edu/~gasarch/papers/nonuniform.pdf#page=10), [published article](https://doi.org/10.1016/S0890-5401(03)00091-9). The direct single-flip argument here works on legal tuples only. This is new work in this study, with no literature priority claim.

## 1.4 How sharp is the half bound?

For $c=2$ let $N$ denote the number of positive points. The test detects a point against itself. For distinct positives $x,y$, at least one of the tests of $x$ against $y$ or $y$ against $x$ succeeds, since the ordered menu on $(x,y)$ cannot contain 11, 01 and 10. Including the diagonal gives at least $N+\binom N2$ hits. Some anchor therefore detects at least $\lceil(N+1)/2\rceil$ points.

For odd $N\ge3$ this is exact, even with ordered CNF syntax. Use the first $N$ tags from [the uniform tag family](../witness/TAGS.md) with $p=\lceil\log_2 N\rceil$, and both forced bits per tag. For a fully uniform sequence take $N=2^p-1$ for $p\ge2$. For unequal indices, $i$ wins against $j$ if $(j-i)\bmod N$ lies between 1 and $(N-1)/2$. The menu consists of both words matching the winning bit in its position. At equal tags reveal just the XOR. All the displayed menu words are attained. This syntax is computable in polynomial time on the restricted family. Every positive anchor detects its own tag and precisely half the other positive tags. Every negative fails. The one-block bound for this proof is sharp. The final unit itself still reveals the label, so this example gives no lower bound against other tests. See the [interactive matrix](bridge.html#anchors) and [exact data](bridge.json).

## 1.5 What follows from the existing enumeration facts

Amir, Beigel and Gasarch, [Facts 2.19 and 2.20(i), pp. 7–8](https://www.cs.umd.edu/~gasarch/papers/nonuniform.pdf#page=7), give a uniform truth-table property for cheatable sets. The relevant feature of their proof is that every query in the reduction is **a member of the supplied list**. For a list of legal instances all the sublists in that proof are legal. Hence its combinatorial bound applies with the original promise intact. For $t=2^{\lceil\log_2 c\rceil}$ at most $t-1$ of the original answers suffice to determine the vector with uniform polynomial postprocessing. For $c=1$ no answers are required. No good behavior on mixed valid and invalid lists is implied.

The same conclusion about bounded enumeration follows from the earlier [local limit](../witness/Trace.lean). Across a list of length $d$, each nonempty prefix has at most $c$ locally compatible words, on **any** raw transcript. Compatibility is hereditary under projection, since all ordered tuples with repetition were used. Thus the entire tree of compatible prefixes has at most $1+dc$ nodes. Membership is polynomial at fixed $c$ by the $d^c$ local tables. This is a uniform bound in the full input length when $d$ and the actual encodings have polynomial total size. It does not require a chart indexed by growing $d$. Only on a legal list is inclusion of the true word guaranteed.

In particular the [prior complete-witness check](../witness/TOTAL.md#4-succinct-certified-histories-and-independent-bits) applies to directly checkable unique words. If a polynomially balanced relation has one unique accepted word on a promised slice, its coordinate predicates “some accepted word has this bit” are exclusive there. Lengths can be fixed by injective padding. Bounded enumeration and the direct check identify that word on this slice. If the relation is empty, no candidate can pass the direct check. The latter assertion uses the verifier alone. It needs no answer on any failed query. With several accepted words the coordinate predicates can overlap, as the [00 and 11 fixture](../witness/native/README.md) illustrates. With only a unique **prefix**, a polynomial check of the prefix alone is missing.

**Class-level consequence of these established implications.** The zero-versus-one witness promise falls under the preceding two cases. On the ordinary explicit Boolean formula domain the witness is a complete assignment to the occurring variables, with only polynomially many bits. Thus the finite-cap hypothesis entails the premise of [Valiant and Vazirani, 1986, pp. 85–93](https://ics.uci.edu/~vazirani/ValVaz.pdf), [DOI](https://doi.org/10.1016/0304-3975(86)90135-0), on distinguishing zero from one. The published randomized implication gives
$$
 c<\infty\ \Longrightarrow\ \mathrm{NP}=\mathrm{RP}.
$$
Equivalently, $\mathrm{NP}\ne\mathrm{RP}$ would suffice for full cubes by the cap theorem. This implication is conditional in both formulations. No finite-cap panel, randomness removal, or collapse of the intermediate endpoint is established. These are written complexity consequences using existing results. The Lean files here verify the underlying finite statements, without formalizing complexity classes or the published theorems.
