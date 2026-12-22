# How demanding is the readout?

The preceding bounds fix only the short answers and selected symmetries. Here is a stronger contract to compare with them. Specify the answer to each nonempty string by a **left fold**. This is a choice of bracketing, with no duration or time variable. For example, \(abc\) must answer \((a*b)*c\). The same answer is required no matter how a compiler divides the string into independently reusable pieces.

## The One Neighbor Theorem

Put \(R_a(x)=x*a\). For a nonempty block \(w=a_1\cdots a_s\), let \(v_w\) be its left-fold answer and \(F_w=R_{a_s}\cdots R_{a_1}\). Its exact minimum summary is
\[
 (v_w,F_w),\qquad (v,F)\cdot(u,G)=(G(v),G\circ F).
\]
The number of distinct reachable pairs is the minimum number of records.

**Proof.** The product is associative and gives the correct summaries under concatenation. Different first components are already visible. Different second components are distinguished by placing one mark \(x\) on the left for which the resulting values disagree. Thus every stored distinction has a direct operational witness. Keeping a stream's running answer and keeping an independently reusable block solve different tasks.

This is a concrete instance of the classical syntactic semigroup argument. The extra simplification here comes from having every possible running value available as a single mark.

## The Fixed Mark Theorem

Suppose \(a*a=a\) and the right translations are permutations of a finite set \(X\). Let \(G\) be the group they generate. The minimum records are exactly
\[
 \boxed{X\times G.}
\]
In fact to obtain \((v,F)\) choose the first mark \(a=F^{-1}v\) and a suffix implementing \(FR_a^{-1}\). The empty suffix is allowed. Every required inverse is a positive power in a finite group. As \(R_a\) fixes \(a\), the resulting answer is \(v\), and the transformation is \(F\).

On the three marks each translation fixes its own mark and swaps the other two. They generate all six permutations. Thus **the same pair table** requires five records for pair answers alone, nine under the renaming condition, and eighteen for the left fold. The last choice reads additional distinctions on longer strings.

## The Obelisk Block Theorem

Return to the separated binary comparison space \(W\) of dimension \(2k\) with nondegenerate alternating comparison \(B\). Take the flip in [the repository's comparison algebra](Origin.lean) as the table
\[
 x*a=x+B(x,a)a.
\]
This is an additional operation. A comparison by itself does not prescribe a bracketing or require any particular experiment. With every direction available, the exact left-fold block count is
\[
 |W|\,|\operatorname{Sp}(W)|=
 2^{2k+k^2}\prod_{i=1}^{k}(2^{2i}-1).
\]

Each flip is an involution, fixes its direction and preserves the pairing by expansion. To see generation, a nonzero vector \(u\) can be moved to \(v\) by the flip in \(u+v\) if they pair to one. Distinct perpendicular vectors can be joined via a vector pairing to one with both by nondegeneracy. Having placed the first member \(e\) of a paired basis, move its mate \(u\) to the required mate \(v\) while fixing \(e\). For a direct flip \(u+v\) is perpendicular to \(e\). In the distinct perpendicular case choose the intermediate vector pairing to one with \(u,v,e\). These three are independent because \(u+v=e\) would imply \(B(u,v)=1\). Recurse in the perpendicular of the completed pair. This reaches every paired basis. In dimension \(2i\) there are \(2^{2i}-1\) choices of the first nonzero member and \(2^{2i-1}\) choices for its mate. Multiplying counts all paired bases and therefore all symplectic transformations. Apply the Fixed Mark Theorem.

| Comparison dimension | Available marks | Records per answer | Records altogether |
|---:|---:|---:|---:|
| 2 | 4 | 6 | 24 |
| 4 | 16 | 720 | 11,520 |
| 6 | 64 | 1,451,520 | 92,897,280 |

In dimension two deleting zero leaves exactly the three interchangeable nonzero marks. On distinct nonzero inputs the flip gives their sum, the remaining mark. This is the precise bridge to the previous proof.

## The Silent Block Theorem

On the full carrier, the minimum records that answer zero already contain a copy of the **entire** symplectic group. The multiplication order is reversed in the displayed convention for composing functions. Start a block with zero and append any word of directions. Its running value remains zero while its second component becomes the specified transformation. Conversely every zero-answer block has this form as a record. Its inverse record is obtained by reversing the directions after zero.

No change of the zero answer can reveal which record was kept. A single well-chosen neighbor on the left always can. For instance \(0\) and \(0a\) both give zero. Prepend \(x\) with \(B(x,a)=1\). The two results are \(x\) and \(x+a\). This uses only ordinary marks.

The previous order-rank investigation in the sibling order-rank directory measured a different effect. Two register maps there could agree on **all encoded inputs** and differ on a vector outside their span. Here the missing distinction is exposed by another legal input. Neither quantity is an estimate of physical memory without an implementation model.

