# What survives repetition?

[Report 15](REPORT.md) · [Program](order.py) · [Exact traces](order.json) · [Output](order.log) · [Lean](Order.lean) · [Dependencies](Order.log) · [Report 14 S3–S4](../packets/SITE.md#s3-sharp-address-degree-for-sparse-acquisition)

## O1. Three different acquisition contracts

Assume paid access at each issued opportunity to its effective fire bit and, on a fire, its actual payload. Zero payload is allowed and differs from idle. An acquisition guarantee must include the identity of the slot, its protected versions, known initial memory, a complete window and custody of the write. All the algorithms below work on the resulting data. No one of them provides this guarantee.

| Question | Contract | Sharp quantity |
|---|---|---|
| Which addresses occur oddly? | XOR of fixed Boolean polynomials in $d$ address bits, odd support of size at most $t$ | Minimum degree $\min(d,\lceil\log_2(t+1)\rceil)$ |
| Which payload at each used tag? | Same observation on an $a$-bit tag and $d$-bit payload, at most $t$ distinct used tags, each used once | Minimum total degree $1+\lfloor\log_2 t\rfloor$ |
| What happened at all $T$ opportunities? | Stationary reversible memory, external horizon $T$, at most $t$ fires | Minimum states $\sum_{j=0}^t\binom Tj 2^{dj}$ |
| What was the sequence of fires, ignoring waits? | Stationary reversible memory, all lengths through $t$, overflow verdict for $t+1$ through $t+E$ fires | Minimum states $\sum_{j=0}^t2^{dj}+E2^{dt}$ |

Assume positive integer widths and $t\ge1$ within the size of the relevant cube or horizon. A smaller promise alphabet can change the bound. Degree is in the sampled label, with multiplication by the fire bit priced separately. Moment lower bounds allow adaptive queries of a common completed record or of the same replayable history. Seeing a running prefix of each moment gives additional observations.

## O2. The sharp tagged degree

With unique ordered ticks, repeated addresses become different events. In the second row let $A$ be the set of used tags and $f:A\to\{0,1\}^d$ the recorded payloads. Put $s=\lfloor\log_2 t\rfloor$. It suffices to acquire

* pure tag moments through degree $\min(a,s+1)$,
* mixed moments of one payload coordinate times a tag monomial through degree $s$ in the tags.

The first group recovers $A$ by the [previous odd-support theorem](../packets/SITE.md). For a fixed coordinate of two candidate payloads, their disagreement has support in the **same** set $A$. If nonempty and all mixed moments agree, a least-degree odd tag product on this disagreement has degree at least $s+1$. The December 21 [word-cube expansion](../../Cube.lean) forces at least $2^{s+1}>t$ distinct occupied tags, impossible. The [Lean proof](Order.lean) checks this weighted argument and the payload implication. The improvement over applying two unrelated support bounds comes from knowing the common occupied set.

**Necessity.** For pure tag degree, set all payload bits to zero and use the two opposing halves from S3. Every mixed monomial vanishes. For the mixed requirement, occupy an $s$-cube of tags, padding the remaining coordinates by zero. Give all tags payload zero in one history, payload one in a single common bit in the other. The disagreement is a full $(s+1)$-cube. All mixed tests with tag degree below $s$ agree even if arbitrary dependence on the payload is permitted. Pure tag tests of any degree agree. The product of the $s$ varied tags and the distinguished bit separates. When $s=0$ this just requires one payload reading. In all cases lower-degree adaptive questions follow identical transcripts. These histories use the same tag set and repeated payloads, so the result applies even to known consecutive ordinals starting at zero, provided the observations are terminal additive moments. A decoder can output the time order only when tag order is bound to that order.

## O3. A short deterministic panel, even on an exponentially large address space

The preceding degree proof does not make a list of all such monomials affordable. The following binary power-sum construction needs $O(t(a+d))$ retained bits with **the same minimum degree**. For ordinary odd support take $a$ to be the address width and set payload width to zero. This adapts classical binary BCH syndromes (Bose and Ray-Chaudhuri, *On a class of error correcting binary group codes*, 1960), the weighted Hankel method in [Blueprint 14 §6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1274c60b47f27716492fbb9215e398ef33a8589f/new/blueprint-sparse/REPORT-14.md) and deterministic trace splitting. We separate the unknown sparse tag set from the payload and give a decoder polynomial in **bit width**, without testing all installed labels.

Take the least power of two $e\ge a$. Work over the field $K$ of size $2^e$. Map tags to the low $a$ basis coordinates. Split the payload into $b=\lceil d/e\rceil$ chunks $f_i(x)\in K$ with zero padding. Record the following bits in the same order on every run, XOR over fires, and take $0^0=1$.

$$
 c=|A|\bmod 2,\qquad S_j=\sum_{x\in A}x^j\quad (j=1,3,\ldots,2t-1),\qquad
 W_{ij}=\sum_{x\in A}f_i(x)x^j\quad(0\le j<t).
$$

For untagged odd support the same sums over all occurrences reduce to sums over odd addresses, even if there are many more than $t$ fires. No chunk sums are then needed. The retained width is exactly $1+et(1+b)$. Frobenius powers are binary linear. Coordinates of $x^j$ have degree at most the binary weight of $j$ and at most $a$ after multilinearization. The odd exponents have weight at most $s+1$. Exponents below $t$ have weight at most $s$. Each mixed reading multiplies by only one linear payload coordinate combination. Consequently the degree bounds hold even though the selected moments can combine many monomials.

**Build the field without advice.** Start at width one. For width $h$ already built, let $v$ be its top basis vector, initially one. Adjoin $U$ satisfying $U^2+U=v$, representing $p+qU$ by concatenated coordinates. Inductively $v$ has absolute trace one. The equation has no solution in the old field since $z^2+z$ has trace zero. The polynomial is therefore irreducible. Relative trace of $p+qU$ is $q$ since the conjugate of $U$ is $U+1$. The new top vector $vU$ has absolute trace one. This proves the induction and also gives a deterministic multiplication algorithm by schoolbook products and reduction. No field search occurs.

**Decode.** Supply $S_0=c$, and fill $S_{2j}=S_j^2$ for positive $j$ through index $2t-1$. Then $H_{ij}=S_{i+j}$ for $0\le i,j<t$ has rank $k=|A|$. Indeed $H=VV^\top$ with $V_{i,x}=x^i$. Its leading $k$-square block is invertible since the first $k$ rows of $V$ form a square Vandermonde matrix. Smaller leading blocks may be singular. For $k>0$ solve
$$
 \sum_{j<k} H_{ij}p_j=S_{i+k}\quad (i<k).
$$
The monic polynomial $P(X)=X^k+\sum_{j<k}p_j X^j$ is $\prod_{x\in A}(X+x)$ by substitution and uniqueness. To split $P$ compute, for each basis vector $\beta$, the residue of $\sum_{j=0}^{e-1}(\beta X)^{2^j}$ by repeated squaring modulo $P$. Split each current factor by its gcd with the residue and keep both parts of a proper split. Distinct roots $u,v$ must separate in at least one basis test. Multiplying $u+v$ by a suitable field element gives the top vector, of trace one. Linearity implies a basis multiplier also gives trace one. Thus at most $e$ passes suffice, including when a root is zero.

Now $A$ is known. Recover each payload chunk by solving the leading $k$-square Vandermonde system with the $W_{ij}$. Check counts, alphabet, padding and the entire panel by resynthesis, treating the empty set separately. Missing a check can accept a malformed report. Passing all checks proves consistency under the size and ingress assumptions. An out-of-promise history that projects to a valid record can still pass.

**Charge.** Number of stored bits and number of products are different. A circuit implementation forms each even power by a linear map, and each odd power above one by one field product from the preceding power and $x$. Form each chunk product at positive exponent and gate the nonconstant outputs by fire. Using precomputed binary multiplication tensors gives the following upper schedule per opportunity, in binary products with all XOR wiring charged separately in the bit clock,

$$ e^2(t-1)(1+b)+et(1+b). $$

For constant public tags each coefficient is fixed. It suffices to gate the $d$ payload bits once and XOR fixed linear images of them and the fire bit into the records. Every opportunity including an idle position is charged. The retained bit count is exact for the displayed format, with no minimality claim for width. For $a=72,t=2$ the ordinary panel uses 257 bits, compared with [14,336](../packets/site.log) in the earlier projection algorithm. The variable-input product bound here is 16,640, which exceeds that projection schedule of 14,304. The comparison includes no charge for producing the protected tap itself.

The fixed list and tensors can be printed via basis evaluation, polynomial in $e,t,b$. Indexed schoolbook wiring uses $O((1+b)t(e+1)^3)$ elementary gate and reference operations per potential event with logarithmic naming overhead. For $N$ opportunities multiply by $N$, and add rank and linear solves costing $O((1+b)t^3)$ field operations, counting inversions separately. A loose bound allowing repeated trace squaring, all polynomial divisions, and naive splitting is $O((e+1)^2(t+1)^4)$ field operations including inversions for the locator stage. Inversion costs $O(e)$ field products by powering. These are polynomial costs, including for the tower implementation in [order.py](order.py). These budgets are polynomial in numeric $t$, not automatically in its binary description length. Any explicit output of $t$ events also requires an output-size allowance.

## O4. A stationary reversible register with no externally supplied clock digits

Here the updater can act at every delivered opportunity, including silence. Write $B=2^d$. At a known horizon $T$ with at most $t$ fires there are
$$ N=\sum_{j\le t}\binom Tj B^j $$
different sparse histories. Any exact decoder of the whole history needs at least $N$ states. The following stationary permutations achieve this, using no variable shift command or selected measurement list.

Initialize a ring of $T$ blank cells, with at most $t$ occupied. On every opportunity rotate ages by one modulo $T$. On a fire of payload $x$, transpose blank and $x$ at age zero when **the other cells** contain fewer than $t$ occupants. Fix other payloads. Idle applies rotation alone. For each command the local action is involutive because the condition depends only on the other cells. The inverse undoes that transposition before rotating backwards. During the first $T$ opportunities the head after rotation is always blank before use. The promise guarantees room whenever an insertion is required. At the terminal read, age $p$ identifies tick $T-1-p$. The rotation requires an actual protected advance on each clock position. A missing advance can change the history.

One need not allocate $T$ cells. For $j$ occupied ages $p_1<\cdots<p_j$ use colexicographic rank $\sum_{i=1}^j\binom{p_i}i$. Pack this rank and the $j$ payloads in base $B$ after the offset $\sum_{k<j}\binom Tk B^k$. The rank follows by grouping subsets by largest element and applying induction. Greedy inversion finds the largest age by binary search on $\binom pi$, subtracts its contribution and proceeds downwards. This takes $O(t\log(T+1))$ binomial evaluations, each polynomial in $t,\log(T+1)$ by the integer recurrence. The arithmetic uses $O(t(d+\log(T+1)))$ bits for positive $t$. Thus $\lceil\log_2 N\rceil$ **persistent** bits suffice, with polynomial update scratch and time in $t,d,\log(T+1)$ per opportunity. Freeze any unused binary encodings. The terminal read can return only the sparse positions. Writing a dense time string costs $T$ slots. Reversible update means a permutation given the command. A fully reversible circuit may compute into a clean second register, swap, and erase the old contents by computing the inverse, paying for both evaluations and workspace cleanup.

There is a corresponding impossibility. If no time tag or order-sensitive update reaches the record, every additive statistic of payloads is permutation invariant and duplicate equal payloads cancel in characteristic two, at every degree. Invertibility of each update alone does not change this. For example XOR updates are already permutations. The operations must actually separate the histories.

## O5. Exact price of bounded overflow when only fire order matters

Suppose silence is ignored and the same decoder must work after every admissible fired word. Require the word itself for lengths through $t$ and an overflow indication for lengths $t+1$ through $t+E$. Both $E=0$ and repeated letters are allowed. There is no external counter available to the decoder. For a fixed permutation per input letter the exact minimum number of persistent states is

$$ S+E B^t,\qquad S=\sum_{j=0}^t B^j .$$

**Lower bound.** The legal words occupy $S$ distinct states. Fix a single input letter and its permutation $P$. Apply $P^i$ to the $B^t$ terminal length-$t$ states, for $1\le i\le E$. Each layer has size $B^t$ by injectivity and is disjoint from legal words by the required indication. Two different layers cannot intersect. Cancel the shorter power to get an overflow state equal to a legal one. [OrderedRegister.memory](Order.lean) verifies the general cardinal inequality. It follows that a finite stationary reversible register with unrestricted repetition cannot promise an overflow alarm forever.

**Upper bound.** Number live words from zero in order of length, then lexicographically. For any letter $x\in[0,B)$ the affine step
$$
                 y\longmapsto By+1+x\bmod S
$$
is a permutation since $S=1+BL$ for $L=\sum_{j<t}B^j$. Its inverse subtracts $1+x$ and multiplies by $-L$ modulo $S$, checked by [rankInverse](Order.lean). For length below $t$ it appends the letter without wrap. Decode live indices by repeated division of $y-1$ by $B$ to recover letters backwards until reaching zero.

If $E>0$, put $E$ extra layers of size $B^t$ after the live states. Write $y=L+u$ for an index of length $t$. Subdivide its outgoing edge by these layers at position $u$, for each fixed letter permutation. A length-$t$ state moves into layer one regardless of input character. At the last extra layer, use the current character's original affine image of the corresponding length-$t$ state. This is a permutation for each character because the replacements of the outgoing edges are disjoint. Every first excess through $E$ is detected. At the next event this particular register wraps. The arithmetic uses polynomial time and scratch in $\log(S+EB^t)$ and the command length. The exact state count includes all layers. It does not include scratch, control words or the actual opportunities to run them.

[Six-slot controls](order.json) use [Blueprint 14](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1274c60b47f27716492fbb9215e398ef33a8589f/new/blueprint-sparse/REPORT-14.md)'s receipt numbers as **synthetic payloads**. These six opportunities are independent of the six spatial bins in PairFold. Payloads 789,789,837 have XOR 837, as does a single 837. Changing the positions from $(0,2,5)$ to $(0,1,3)$ preserves the fired-list rank 829,184,838 but changes the ring rank from 14,802,513,734 to 20,171,222,854. Swapping the last two payloads changes the fired-list rank. In the $t=3,E=2$ example two further firings signal overflow. A sixth fire decodes spuriously as 47,47 after the guaranteed range. The script checks all command permutations and inverses on three small instances plus all words within their declared horizons.

## O6. What can a PairFold certificate force?

[PairFold calculation](PAIR.md) · [Actual source fixtures](pair.json) · [Decoder and 160 replay controls](order.py)

For each of the four full-rank stationary schedules use the ten slots in chronological order. The observed value is an integer after the declared time scaling. With known total mass $m$ take $w=\operatorname{bitlength}(4^5 m)$, hence enough bits for any one of the ten readings. Give each protected opportunity a four-bit index and encode the **observed physical tap** in three bits above its $w$-bit value. Zero is a reading. An absent measurement is idle. The complete execution requires ten opportunities. The program applies the O3 and O4 decoders independently and checks that both recover the same chronology. It then checks completeness, tap identities and the exact scaled inverse at the supplied margins. These are receipt controls, not a new physical trust primitive or a cheaper acquisition mechanism. For this schedule a direct array of the ten protected values would suffice with known tick and tap identity. None of the rank minima for arbitrary payload streams is asserted for this restricted set of traces.

The [recorded controls](order.log) take every one of the 40 pairs agreeing outside a single slot. Each genuine left trace decodes to the left table. Each right trace is also exactly the trace obtained by replacing just that reading in the left. It decodes to the right table with the same margins. Omitting the slot gives a common incomplete trace, rejected for completeness. Explicitly changing the protected tap identity is rejected. If a false value and its claimed identity enter **before** the trusted interface, the right trace is indistinguishable from genuine right data. Even exact ordered recovery cannot certify the left origin in that case. Holding the right recovered reading on an authentic source changes which table is forced.

In the [December 21 convention](../../PROVENANCE.md), a genuine accepted integer reconstruction supplies a witness of a nonempty fibre. Agreement on the protected observation forces a value only if all consistent histories agree. Equal reported data under substitution can leave the actual law free even when the numerical inverse is unique. An impossible report is infeasible. Additional admissible histories do not supply an efficient way to find a witness or to select the right measurement policy. These conclusions fit the distinction in [Integration 15.6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b3e1202d779fd7d2b8a24bda3241f232e206eb8/new/integration/report-15/05-moments.md) between moment capture, order and issuance and the [Observer 37](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e7a586671e8b169f9df62ab42c286c8183b8a60e/new/observer-composition/REPORT-37.md) requirement that the observed slot be the actual one.

## O7. Two checkwords are necessary and sufficient after actual acquisition

There is a sharp distinction between **failure to measure** and **failure to transport the measured value**. Keep the ten actual $w$-bit scaled readings in fixed slots with known margins and a fixed stationary tap pair. Assume a complete protected acquisition, including both checks below. Now allow one arbitrary word substitution *or* two known word erasures among the transmitted words, including checkwords. The promise applies to this later channel alone.

**Lower bound for systematic transmission on the actual PairFold family.** Keep the ten original words and add any single checkword. Use any one of the opposing feasible pairs in O6. Their data differ only at one slot $i$ and their margins agree. Erase $i$ and the checkword. Alternatively, take the data of the first and the checkword of the second. This can result from one changed checkword on the first source or one changed data word on the second, allowing a no-op change. A deterministic decoder cannot recover both. [TransportPrice.oneCheckFails](Order.lean) proves this latter obstruction for arbitrary check functions. It needs just these two inputs.

**Construction.** Let $w\ge4$. Decompose $w$ into blocks of four and a last block of size 4 through 7. On blocks of sizes 4,5,6,7 let $A$ multiply by the polynomial variable modulo the respective binary polynomials encoded low coefficient first as 0x13, 0x25, 0x43, 0x83. The program checks that the orbit of 1 traverses all $2^h-1$ nonzero words in each block of width $h$. Consequently $A^i$ and $A^i+A^j$ for distinct $0\le i,j<10$ are invertible on the entire word. This follows already from the orbit lengths being at least 15. The argument needs no field lookup in the actual updates.

On each of the ten readings $z$ issue **the same** reversible operations on zero-initialized retained vectors, leaving the data intact,
$$
             U\leftarrow U\oplus z,\qquad V\leftarrow AV\oplus z.
$$
The map is invertible given $z$. Charge $2w$ extra persistent bits, ten applications of a block diagonal linear map and $20w$ binary additions. Each block uses a cyclic routing and one extra XOR for the reduction tap. No shared products are needed for forming the two checkwords from available bits. Time, bus access and serialization remain charged. This is the binary linear form of the two-check Reed–Solomon parity principle (Reed and Solomon, *Polynomial Codes Over Certain Finite Fields*, 1960).

Recompute and XOR with the transmitted checks. An error $v\ne0$ in slot $i$, numbered from zero, gives $(v,A^{9-i}v)$. An error in the first or second check gives $(v,0)$ or $(0,v)$. All cases are disjoint. Testing the ten fixed powers locates the corruption and the corresponding component gives its value. Two erasures are solved as a binary linear system in $2w$ unknown bits. For two data erasures invertibility of the difference of the two powers gives uniqueness, checked in [TransportPrice.twoMissing](Order.lean). With one missing check, the other coefficient is invertible. Recompute if both checks are missing. A direct decoder uses $O(w^3)$ elementary binary operations for a designated erasure pair. This proves optimality of **two whole extra words** in the stated systematic model. No bit-optimality claim is needed for smaller restricted alphabets.

The replay checks every erasure pair on all 40 left traces (2,640 tests), plus two nonzero errors at each of twelve positions per trace (960 tests). In the first example, tap pair $(1,2)$, replacing 25 by 0 at the first position yields syndrome $(25,165)$ when the original checks $(26199,800)$ survive. Replacing the reading **before** check formation gives the alternative valid checks $(26190,901)$, so the resulting codeword decodes to the other table. Passing this later channel test cannot distinguish histories already identified at the acquisition cut.

**Verification boundary.** Run python3 -IB order.py after pair.json is present. [Seven Lean reports](Order.log) cover the weighted uniqueness argument, the reversible lower bound, modular inverse, local involution, one-check obstruction and two-erasure uniqueness. Field construction, polynomial decoding, upper schedules, complexity and scope are written proofs with executable controls. No general capacity or complexity assumption enters this acquisition theorem.
