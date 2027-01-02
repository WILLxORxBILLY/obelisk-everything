# All ranks divisible by four

[Finite theorem](README.md) · [Discovery and audit](synthesize.py) · [Output](synthesize.log)

**Theorem.** In rank r=4k>0 the sign (−1)^(k+1) costs exactly r+2 instructions in the charged-only dirty-marker grammar. The opposite sign (−1)^k costs either r+2 or r+3. The finite proof excludes r+2 for this second sign at ranks 4 and 8.

The lower bound is [the singleton and odd-length argument](README.md#3-exact-lower-bound). For the first sign choose two independent even-word blocks of lengths 3 and r−1. The overlap pairing is nonsingular on each even subspace by odd block length. Each position dual is the complement in that block of a singleton. Its weight is 2 or r−2, of odd half-weight. Thus these are charged tests. The dirty quarter-turn program uses exactly r+2 tests. Its Gauss sign follows by multiplying Re((1+i)^3) and Re((1+i)^(r−1)). Binary quadratic classification transports the program by an isometry.

## One spare slot for the other sign

Set s=2k and take input coordinates m₁,…,mₛ and n₁,…,nₛ. Write p=m₁, A=Σ_{j≥2} mⱼ and L=Σ nⱼ. Use the following chronological program on the marker (t,e). Each instruction reads just one linear form. The verification below proves that every one has a charged key.

* Apply F on A, then H on L+p.
* For i from 1 to s apply F on mᵢ, then H on nᵢ. When i is odd include the central flip V in **each** of those two conditional permutations.
* On p apply the single conditional permutation H then F.

Here F toggles t, H adds t into e and V toggles e. The accumulated F and H parities both vanish. The value added to e is independent of the incoming marker. Before the first H the t increment is A. Before each later H on nᵢ it is p+Σ_{j>i}mⱼ, and before the last H it is p. Therefore the answer is

    Q(m,n) = A p + p + Σᵢ nᵢ(Σ_{j≤i} mⱼ) + Σ_{i odd}(mᵢ+nᵢ).

The triangular mixed pairing gives nondegeneracy, first testing against all n and then against all m. Summing (−1)^Q over n leaves only those m whose prefix sums alternate 1,0,1,0,…, equivalently m is all ones. Its residual exponent is (s−1)+1+s/2=k mod 2. This proves the required Gauss sign.

Let Mᵢ and Nᵢ be coordinate vectors of m and n. In the polar pairing of Q the keys of A and L+p are N₁+Nₛ and M₁+Nₛ. The key of mᵢ is Nᵢ+Nᵢ₋₁, with N₀=0. The key of nᵢ is

    M₁+M₂+Nₛ       at i=1,
    Mᵢ+Mᵢ₊₁         at 1<i<s,
    Mₛ+N₁           at i=s.

The last key for p is N₁. To check these formulas, an Nᵢ pairs to the i-th prefix of m. An Mᵢ pairs to the i-th suffix of n plus A if i=1 or p otherwise. Adding the displayed vectors cancels all unwanted terms. Each N-pair has exactly one odd index. Each interior M-pair does too. On M₁+M₂+Nₛ the three surviving terms are Ap, p and m₁. On Mₛ+N₁ only n₁ survives. On M₁+Nₛ the survivors are p, nₛm₁ and m₁. All keys therefore have charge one. There are 2s+3 instructions as claimed. These are abstract comparisons, independently of the costs of mounting a high-rank actor or expanding a command to F18 turns.

## How the program was found

Require closure of both marker flags. Two binary equations on the hit list are forced. At length r+3 offer one extra independent parity condition. Eliminate the first two pivots, enumerate all nonzero equations on the remaining coordinates, compute the polar matrix of the ordered area and solve for its coordinate duals. A final linear correction must make all those duals charged. Test the Gauss sign. This derives the marked controls of the [two native programs](README.md#4-deriving-and-implementing-the-missing-read) using additional parity masks 29 and 418. An independent search with alternating starting instructions returned the pair of masks 17 and 257. Their common pattern gives the proof above. The finite checks through rank 128 are regression tests. The direct calculation supplies the all-rank bound.
