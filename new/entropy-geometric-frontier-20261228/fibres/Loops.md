# All-size law for elementary returns

## Distinctions supplied by the action

Use the [guarded subset theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/986a078bcdcce356377cf79030f1ba26130b0a1c/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md). Its contract is essential. The $N-1$ actors have independent grade vectors, compare one between distinct actors and zero to themselves, and act on a common target, with a stationary miss. Label actors from zero, with the extra vertex star last. The initial set of positive guards is $P$ of size $p$. If $M$ is the indicator of actors hit oddly, $S=M\triangle P$ with star added on odd cardinality of $M$ is a $p$-subset. The guard of $i$ is $s_i+s_*$ modulo two in membership bits. Its call exchanges $i$ and star. The group on grades is the whole symmetric group in this action. We use all grades here, with both sign installations when specified. The fixed-quota experiment is treated [separately](append/Append.md).

For a signed output supply the inversion convention $b$ and read $\sigma=(-1)^b$. No geometric space is needed. Around an identity-permutation word the change of $b$ is the sum modulo two of its original-token swap graph inside $S$. To see this, account for the ordinary orientation of the subset after adjusting $b$ by the linear form with coefficients counting higher initial positives. A hit then has the orientation increment. A miss swapping two occupied positions supplies exactly the correction edge. Around a loop the orientation and gauge return. Every token has even incidence because it returns to its starting star status. The total edge parity is even by permutation parity. Conversely the word ABACABAC supplies a four-cycle. Conjugation relabels its vertices, and the even sums of triangles through one fixed vertex are spanned by four-cycles. The [peer construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e0bec729ef48cdebdecca142ad4bb9af8d9504c7/new/joint-acquisition-frontier/GUARDED-WORD-NORMAL-FORM-20270101.md) uses at most 32 total guarded calls per such cycle. Neither the counts of successful hits nor the actual intermediate path are invariant under such compilation.

Write $m=\binom Np$ and assume $2\le p\le N-2$. For a four-cycle with opposite pairs $a,b$ and $c,d$ the binary comparison and its signed encoding are
$$
 q_{ab,cd}=\delta_{ab}\delta_{cd},\qquad
 \delta_{ab}=1_{s_a\ne s_b},\qquad \lambda=1-2q .
$$
The four vertices must be distinct. Thus a cross pair is detectable by some cycle, since after removing it both sides remain nonempty. All loop signatures distinguish the unordered cut. Write $h=m$ off the middle layer and $h=m/2$ if $N=2p$. These are the precise numbers of signatures. At $p=1,N-1$ all loop tests are constant and $h=1$.

The binary rank $r$ of the flip patterns counts $2^r$ signed transformations over the identity. That rank comes from the supplied kernel. We have replayed [the peer's elimination](guarded-subset-kernel.cjs) for 65 sizes. The following rank over rational **populations** has a different value and proof.

## The four-degree theorem

Let $A_j$ be the span of same-grade products of at most $j$ elementary comparisons, including stock. Using $q$ or $\lambda$ gives the same filtered spaces. Set $a_j=\dim A_j$, $a_{-1}=0$. Except at the two constant boundary layers,
$$
 a_j=\binom{n}{\min(4j,t)},\qquad
 (n,t)=
 \begin{cases}
 (N,\min(p,N-p))&N\ne2p,\\
 (N-1,p-1)&N=2p .
 \end{cases}
$$
At a boundary $a_j=1$ for all $j\ge0$.

**Proof.** Write $z_i=2s_i-1$. Summing $q_{ab,cd}$ over all unordered disjoint second pairs gives $(p-1)(N-p-1)\delta_{ab}$. Thus all $z_a z_b=1-2\delta_{ab}$ belong to $A_1$. The identity
$$
 4q_{ab,cd}=1-z_a z_b-z_c z_d+z_a z_b z_c z_d
$$
gives every quartic on distinct coordinates, and also the reverse inclusion. Factoring into groups of four and possibly two proves that $A_j$ is **exactly** the restriction of the even monomials through degree $4j$. Powers reduce by $z_i^2=1$.

Off the middle layer $\sum z_i=2p-N\ne0$. Multiplying an odd monomial of degree at most $4j-1$ by this constant expressed as the sum brings it into the same span. On the middle layer choose the representative containing star and delete star. Because $z_*=1$, any odd monomial through degree $4j-1$ is the restriction of an even one with star appended. Every signature class appears exactly once as a $(p-1)$-subset of $N-1$ vertices. This proves an exact identification of the **whole population filtration** with that on the neighbouring slice, even when the binary transformation ranks differ. For an odd middle size $p\ge3$ those binary ranks also agree by the kernel formula. For even $p\ge4$ they differ by $2p-2$.

For completeness, square-free polynomials through degree $d\le\min(k,n-k)$ on $k$-subsets of $n$ have rank $\binom nd$. Lower monomials are sums of their degree-$d$ extensions divided by a positive multiplicity. Suppose degree-$d$ coefficients sum to zero inside every $k$-set. Subtract the equations for two sets differing by $a,b$. On the remaining $n-2$ coordinates this gives a relation of degree $d-1$ on $(k-1)$-sets between the differences of coefficients with $a$ or $b$ appended. Induction from constants kills each difference. Adjacency of $d$-sets forces all coefficients equal, hence zero. At the indicated cutoff the dimension is already the full slice size. This proves the formula without a metric.

**Operational price.** To learn all signature-class masses after degree $j$ requires exactly $h-a_j$ additional independent rational scalar totals. The worst needed order is $J=\lceil t/4\rceil$. If stock is known and each term costs its number of elementary comparisons, the minimum total order for a full basis is
$$
 \sum_{j=1}^J j(a_j-a_{j-1}).
$$
At any threshold $j$ at most $a_j$ basis elements can have cost at most $j$. Extending an independent family in increasing order attains all these bounds. The same holds for the signed discrepancies of classes with $A_j$ replaced by $\sigma A_j$ and the initial signed total supplied. These are costs per independently acquired scalar total in this menu. Coupled readouts, shared compilations or arbitrary composite words charged as one experiment have another bill.

Suppose each primitive return instead exposes only its **final** sign, and include the unaltered sign as an available reading. On both sheets a single column is $\sigma\lambda$ or $\sigma$. A product of $j$ trials lies in $\sigma^j A_j$. Conversely products of all orders of that parity through $j$ can be padded with the initial answer. The other parity reaches $A_{j-1}$ with its corresponding sign. The two spans intersect trivially by reversing the initial sign. Consequently
$$
 \dim V_0=1,\qquad \dim V_j=a_j+a_{j-1}\quad(j\ge1).
$$
For $h>1$ it takes $J+1$ to reach $2h$. In the middle layer the other $2(m-h)$ original population directions survive every such loop product. This is a precise limitation of the available control bank.

### Sharp failures before saturation

On the $(11,5)$ slice the unsigned ranks are $1,330,462$. The same ranks occur on $(12,6)$, now with 924 grades. On $(19,9)$ they are $1,3876,75582,92378$. The [actual contrasting populations](slices.json) are supported in difference on 32, 64 and 512 grades. Select one vertex in each of $4j+1$ disjoint pairs off the middle or $4j+2$ on the middle, fixing the rest. Assign the alternating cube sign to these labels. Any product through order $j$ uses at most $4j$ vertices and misses a pair. Its sum cancels by changing that pair. The next product in [the check](slices.py) has contrast $4,-8,16$ respectively. Use counts $2+w,2-w$ for charge $w\in\{0,1,-1\}$ on each grade. The difference from the balanced panel is then undetectable through the specified order even at full support and fixed grade stock. At the first successful order the charge is visible. The same argument gives a sharp obstruction whenever such a cube fits.

## Full permutation access changes the bill

For any two different signatures, some loop flips exactly one. Translation by it cancels every cross term in the sum over kernel elements. If $c_S$ is positive minus negative stock at grade $S$, the raw returned totals satisfy
$$
 y_k=\sum_S\lambda_k(S)c_S,\qquad
 2^{-r}\sum_k y_k^2=\sum_{\Gamma}\left(\sum_{S\in\Gamma}c_S\right)^2,
$$
where $\Gamma$ runs through signature classes. The finite sum over **controls** is a character identity, with no occurrence law on controls. Inversion needs $h$ independent signed totals and no fewer for arbitrary unknown discrepancies. With the initial sign included, order one on all composite loops has population rank $1+h$. Order two reaches $2h$ by multiplying each return by the starting sign. This is exactly $h-1$ new scalar totals. If one may read both endpoints of a single intact loop the corresponding comparison is available in that trial.

In the middle layer the missing grade discrepancies are exactly the antisymmetric differences within complementary pairs. Inserting a prefix before the whole loop bank changes this. For the canonical sign the ranks at prefix depths zero, one and two are $m/2,m-1,m$, proved in [the signed closure analysis](native/Native.md). Hence the full signed word bank has rank $m+1$ with stock and reaches $2m$ by pairs. The same holds off the middle layer. For a reader $\sigma u(S)$ with $u=\pm1$, the criterion within a complementary pair is whether some prefix makes its two signed coefficients independent of the initial ratio. The loop bank isolates that pair after the prefix. If all ratios agree, it is one of the two equivariant matchings proved in the same analysis. Transitivity makes each alternative global. Thus the all-word ranks are $1+\ell,2\ell$, where $\ell=m/2$ in the paired case and $m$ otherwise. Agreement of ranks does not imply agreement of the retained sign.

## Can a single identity loop enforce cancellation?

There is a signed transformation over the identity flipping **every** grade exactly when
$$
 (N\bmod4,p\bmod4)\in\{(1,2),(1,3),(2,3)\}.
$$
This concerns existence. To infer balance one must also require that the inventory be invariant under this operation, or otherwise certify its two sides. More generally for invariance under any family of identity loops, universal grade balance holds iff their flip supports cover every grade. If a grade is missed, its two stocks can be varied independently.

To prove the single-loop test seek internal parity one on every subset. The exchange argument of the peer rank proof still applies because differences of the constant right side vanish. For even $p$ the edge graph is constant. The all-ones graph meets both parity rules exactly at $N=1\bmod4$, and gives one precisely at $p=2\bmod4$. For odd $p$ the edge form is $u_i+u_j+c$. Internal parity is $\binom p2 c$, requiring $p=3\bmod4$ and $c=1$. At odd $N$ the degree rule leaves only the constant graph as above. At even $N$ we need $\sum u_i=c$ and $(1+N/2)c=0$ modulo two, attained by one nonzero $u_i$ when $N=2\bmod4$. Boundary singleton signatures never flip. This is checked independently by adjoining the unit to the binary four-cycle span.

On the original five vertices the [previous shortest global flip](../centre/hinge/hinge.py) exists. The actual pooled 5,120 contacts have nonzero discrepancies. A possible symmetry is thereby separated from a symmetry of occurrences on the very same operator bank.

## Exact price in guarded calls

The [new compiler bound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0b2b623560c2a2326a65e9d330fbd200e5b3f8f/new/joint-acquisition-frontier/GUARDED-WORD-TIGHT-BOUND-20270101.md) prices the hardest single terminal action. We can solve the **population** problem at every intermediate word length. Permit arbitrary grade-identity words. Read one relative sign per case and one scalar total per word on a common inventory. Equivalently, use terminal signs to recover the signature-class discrepancies, counting the initial sign as the length-zero column. Costs count issued calls per program, including misses. Preparation, sign access and the physical number of repetitions are separate.

For $d\ge1$ define $c(d)=\max(8,2d+2\lceil d/6\rceil)$ and $c(0)=0$. On the interior slices take $n,t$ from the four-degree theorem. At budget $L$ per word let $D$ be the largest $d\le t$ with $c(d)\le L$. Then
$$
 R(L)=\binom nD,\qquad
 \text{minimum total calls}=\sum_{d=1}^t c(d)\left(\binom nd-\binom n{d-1}\right).
$$
The boundary layers have rank one at zero. Products on the same original grade, charged the sum of word lengths, give no discount. Their relative sign is the relative sign of the concatenation. At $(5,2)$ this gives [72 calls](score.log). At $(11,5)$ or $(12,6)$ it gives 4,546 with ranks 1, 165, 330, 462 at 0, 8, 10, 12 calls. The least worst length grows only linearly in the slice depth, even though the hardest interior kernel element costs quadratically in $N$.

**Converse.** Track original tokens. At each ordinary slot, list the token initially there and the token deposited at each call to that slot. In a return this is a closed walk. Its edges are exactly those swaps, counted once each. An active slot requires at least two calls. If exactly two, both edges cancel in parity. Let $k$ be the number of active slots, $b$ the number of calls. The odd graph uses at most $k$ ordinary vertices and at most
$$
 \sum_{\ell_i\ge3}\ell_i\le 3\sum_i(\ell_i-2)=3(b-2k)
$$
vertices in all, summing over active slots of lengths $\ell_i$. The grade representation is faithful on vertex permutations. Thus every grade-identity word really returns the tokens. The graph is complement invariant in its evaluation, by even degrees and even size. Set $x_i=s_i\oplus s_*$ and evaluate at star zero. The resulting Boolean sign function is a real multilinear polynomial of degree at most the number of ordinary vertices used in the graph. Degree $d>0$ requires $k\ge d$ and $b-2k\ge d/3$. The latter difference is even. A nonempty odd graph also needs at least four vertices, hence $k\ge3$ and $b\ge8$. These give the claimed bound.

**Attainment.** The following words on ordinary slots $0,\ldots,d-1$ return every token. Each has nonzero leading coefficient at full degree. The last column is the unnormalized sum of the sign times parity over the ordinary cube with star empty. Direct swaps and the independent inversion update agree at both star values in [the certificate](calls.log).
$$
 \begin{array}{c|c|r}
 d&\text{word}&\text{sum}\\\hline
 3&01020102&-4\\
 4&0120310213&-4\\
 5&012304210324&8\\
 6&01234105321435&16
 \end{array}
$$
For $d>6$ partition $d$ into $\lceil d/6\rceil$ parts between three and six, possible since three times this ceiling is at most $d$. Use disjoint ordinary letters and concatenate. The leading coefficients multiply. Thus every degree-$d$ monomial is available modulo lower degrees by relabelling, at cost $c(d)$.

To start the induction the eight-call tests are $x_a(x_b+x_c-2x_bx_c)$ on all distinct triples. Summing over unordered $b,c$ gives $(p-1)(N-p-1)x_a$, because $r=\sum x_i$ is either $p$ or $N-p$. Differences interchanging $a,b$ supply $x_ax_c-x_bx_c$. All pair products are therefore known up to a common offset. Their sum $r(r-1)/2$ is affine in $r$ on its at most two values, so all are known. The displayed tests give the cubics too.

Finally the $x$ labels form two ordinary slices of sizes $t$ and $N-t$ on $N-1$ positions off the middle. At degree $d<t$ restrict first to the larger-size layer. There the rank is $\binom{N-1}d$. Any polynomial vanishing there is, on the Boolean cube, $(r-(N-t))$ times a polynomial of degree at most $d-1$. Indeed eliminate every lower monomial by that multiple, extending it to higher degree. The remaining homogeneous expression vanishes by the inclusion proof. On the other slice the multiplier is a nonzero constant, adding exactly $\binom{N-1}{d-1}$ dimensions. At $d=t$ interpolate on the smaller-size layer first and correct on the larger with $(r-t)$ times degree $t-1$. On the middle slice the labels are just $p$-sets on $N-1$ positions, giving exactly the stated rank. Greedy basis extension over the resulting nested spaces proves the cost.

[Independent modular minors](calls.py) certify the ranks through eleven vertices. [Native comparison](Diameter.obl) verifies both the earlier ABDACBACDBCD and the new ABCABDCBDACD on all twenty calibrated input states, including the four recovered mask bits. The eight- and ten-letter truncations of the new word fail global reversal. The diameter lower bound uses the peer graph argument or the earlier exhaustive search, beyond what these two short controls establish. A formal sign difference still requires a reference to be observed.
