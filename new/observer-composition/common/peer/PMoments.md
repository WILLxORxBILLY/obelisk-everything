# When the physical list is invisible

## The interface

Let a contribution be an actual use of one nonzero binary profile $w$ on all legs of a tied term. A roster W is a multiset. For each $1\le j\le k$ the numerical interface may return **every** bit

$$P_j^W(x_1,\ldots,x_j)=\sum_{w\in W}\prod_{i=1}^j (w^t x_i)\quad\text{over }\mathbb F_2.$$

For $k=3$ this includes the 06 scalar service, the pooled activation and all vector products by testing basis legs. Repeated arguments recover lower orders. Feedback, saved answers, learned queries, and arbitrary processing of these answers are allowed. Only the released quantities matter. A separate root monitor is a richer experiment. A fresh fourth-order use of each **same** contributor before pooling need not be a function of the pooled cubic. Computing a fourth-order expression from the reconstructed frame checks that frame alone.

If repeats are allowed, append two identical active nonzero contributors. Their entire responses cancel at **all** orders. With odd profiles a single added occurrence is detected on the all-ones unit. With arbitrary nonzero profiles some coordinate detects a singleton. Thus the smallest invisible addition with repeats has size two. Append enough pairs to exceed any claimed cap. This argument counts physical multiplicities, including cancelling pairs, as required by the receiver contract. Zero profiles, if allowed, make even a single extra slot invisible.

## Theorem 1. Exact excess threshold without duplicates

Assume two **simple** lists A,B in rank r, each spanning the space, give the same answers through order $k\ge3$ but differ as sets. Write $s_A=|A|-r$, $s_B=|B|-r$. Then

$$s_A+s_B\ \ge\ D_k=2^{k+1}-2(k+2).$$

In particular a different simple realization of a genuine frame cubic requires **at least six extra slots**. For a true frame the rival automatically spans since the shared second moment has rank r. The threshold is attainable even with odd, positive, mutually generable profiles on a nondegenerate native comparison bank. For order four it increases to 20, and for order five to 50. No claim that every rank or fixed physical bank attains the bound is needed.

### Proof

Take the nonempty symmetric difference S, with size N and rank l. For each set I of coordinates let $p_I$ be the length-N row with entry $\prod_{i\in I}w_i$ at w in S. All nonconstant monomials through degree k have even support. There exists a nonconstant monomial of odd support. For example choose the support of an inclusion-maximal member of S. Only that member contributes. Choose an odd-support monomial of minimum positive degree d, with coordinate set J. Thus $d\ge k+1$.

In the ordinary binary pairing on N entries, the space H of linear evaluations has dimension l and lies in its own orthogonal complement. For $I\subset J$ with $2\le|I|\le d-2$, the row $p_I$ belongs to $H^\perp$ since multiplying by a coordinate still has degree below d. The same holds for $p_{J\setminus I}$. Pair the rows against these complementary tests. The entry in row I, test K equals one precisely if $I\supseteq K$, because the union must exhaust J. In size order this is triangular with diagonal one. Thus the rows are independent even modulo H. We get

$$N-2l=\dim(H^\perp/H)\ge \sum_{i=2}^{d-2}\binom di=2^d-2d-2\ge D_k.$$

If c elements are shared then $r\le l+c$ and $N+2c=2r+s_A+s_B$. Combining gives the claim. This argument only needs distinct nonzero profiles. It does not assume an odd population or a promised factor frame. The quotient step is essential. Minimum support of a moment relation alone would not bound the surplus after deleting old slots.

### Sharp positive construction

Set $n=k+2$ and begin with coordinate axes in dimension $2n$. On the first n replace the n singleton profiles by **all nonsingleton odd subsets** of those axes. Leave the other n axes unchanged. The difference is the entire odd affine hyperplane on n bits. Its $2^{n-1}$ points sum to zero on every monomial of degree $\le n-2$ since an assignment on at most n−2 bits has an even number of completions. A product on n−1 distinct coordinates has one completion. The excess is exactly $2^{n-1}-2n=D_k$.

Use the physical alternating pairing with two silent halves. The first mate of the second half, h, pairs to one with all first-half axes. Every other mate j pairs only with first-half axis j. The cross matrix is invertible by subtracting all other rows from the hub row. For any odd first-half sum, start at h, add its axes successively by F18 hits, and finally add h again. Every comparison is one, including the last. Conversely the nonsingleton odd words include all triples. Differences of triples generate every pair, hence all even words, and a triple completes their span. Express each missing axis as a sum of available odd words. This representation has odd length by parity. The same hub sequence regenerates it. Both banks therefore have identical positive closure. This proves legal positive production in the stated profile model. It does not force any use to occur.

### Corollaries

* Under a separately established simple cap $r+t$ with $2t<D_k$, the entire moment table determines any spanning list uniquely up to order. For an already identified genuine frame, the stronger condition $t<D_k$ suffices. Thus for actual lists of width at most r+5 with a genuine frame cubic, reducing multiplicities modulo two gives **exactly** its frame. No deduction of the cap itself is available this way.
* For every fixed t choose enough disjoint order-three replacement blocks to exceed t, padding by ordinary axes. Hence a true frame and a width above r+t can be indistinguishable for arbitrarily large ranks even without duplicates. If occupancy of existing roles is itself audited, use the next construction.

## Theorem 2. Invisible additions with originals retained

Suppose every original contributor remains and all inserted profiles are distinct, nonzero and different from all original profiles. If they are odd, the least invisible addition through order k is **exactly $2^{k+1}$** in sufficient dimension. Without oddness the sharp minimum is $2^{k+1}-1$.

Indeed the added set alone has zero nonconstant moments. Choose J as above. Project onto these d coordinates. Every nonzero pattern has odd multiplicity by expanding the product of the required one bits and the complements of the required zero bits. Only the full monomial survives. Thus there are at least $2^d-1$ entries. For odd profiles the unit linear functional counts all members modulo two, so total size must be even.

For odd equality use the same hub construction on $k+4$ first-half axes with all axes retained. Add both first bits set to one followed by all odd words on the next $k+2$ axes. Every new word has weight at least three. The same parity calculation gives equality through order k and a discrepancy at k+1. For unrestricted nonzero equality take the punctured even subspace on $k+2$ axes. It has dimension k+1 before puncturing and no singleton. Any product of at most k linear functions has even sum over the subspace by expansion on a basis. Deleting zero does not affect positive degrees. This last version makes no positive-bank claim.

At k=3 even **perfect monitors on the original roles** can keep identical local observations while sixteen distinct additional odd contributors use an unmonitored path. A correct physical certificate must cover the entire contributing boundary, including paths the original monitors cannot see. The argument allows the monitors to read their own roles and the common aggregate only. A serial global clock or a tap on the hidden path adds information.

## Controls and prior art

[Integer checks](census.py) generate the positive production in both directions and verify equality through orders 3, 4 and 5. Exhaustive kernel enumeration on odd points through rank six gives 64 realizations of the coordinate cubic at rank six, including six at excess six. This enumeration uses the full odd chart, with no charge filter. [Native generator](native.py) checks all varying coefficients through order four for both sharp cubic witnesses, including each forward positive contact. [Receipts](native.txt) · [Exchange specimen](Exchange.obl)

The support argument is the elementary polynomial parity argument behind binary Reed–Muller distance. The surplus result uses the additional quotient by linear evaluations. The [OBL four-frame theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0adea8ee8430301615be50b533c85650a8c6545b/new/fork-beal/after/reuse/FOUR.md) treats four orthonormal frames. Our two lists need not both be frames. The orthonormal contraction formula there does not provide one more physical moment from a redundant list.
