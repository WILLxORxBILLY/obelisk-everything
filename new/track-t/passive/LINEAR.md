# A linear passive horizon for every size

**Theorem.** With the actual grid, no control, and cumulative derivatives starting at zero, full recovery takes at most **4n** orders for every n≥2. More precisely write n=2^a b, b odd, K=n−1, N=n(n+1), s=(b−1)/2. For n≥3 the following orders suffice.

| size | sufficient order |
|---|---|
| odd | 2n+2+e(n) |
| even | 2K + s ceil((a+3)/3) + ceil((a+3)/2) + 3n/2−1 |

Here e(n)=floor((n+1)/8) except e(7)=0. One can always take the smaller of these bounds and the previous [order n+1 bound](PERIOD.md) wherever applicable. In particular the prime bound n+2+e(n) is stronger. The growth rate of the required horizon is now Θ(n) uniformly in the size. The lower bound n+2 follows by conservation. The exact leading constant and the last two rungs remain unresolved.

## 1. A short binary test away from the overlapping sector

Use the fast decomposition in [SHARP](SHARP.md). In residue suppose y through order 2K is zero on the complementary fast sector (roots with d not dividing n). Since yT=D_depth(y+m), the row sums m_i agree for the first **2K** times, indices 0,…,2K−1. The separate path sequences obey the monic recurrences H_i from [BINARY](BINARY.md) of degrees at most K. The row-zero sequence satisfies H₀=Q_K.

With 2K common times, extend by row zero. For each i, applying H_i gives zero for K consecutive times and this residual obeys Q_K, so it vanishes forever. The gcd of all H_i is one. In fact a common root would have to occur in at least one of the two path classes at **every** row, impossible by the missed-row argument of [UNIT](UNIT.md) (for d=3 two classes cannot cover three, and for larger d the same conclusion holds). Hence the common sequence vanishes. Since the first K entries suffice to extend every row, each vanishes forever. On the complementary sector the two paths in any row have disjoint nodes and nonzero path sums, so the entire state is zero.

## 2. Separating the fast summand at finite precision

Let F=2n−2 for odd n and F=2K+s ceil((a+3)/3) for even n. On the **whole fast summand** the observation through F has largest Smith valuation at most a+2. The odd case is proved in SHARP. For even n apply q(C)^{ceil((a+3)/3)} to the state, using the polynomial q from SHARP. It kills the overlapping part modulo 2^{a+3} and acts invertibly on the complement. The first 2K+1 blocks of this transformed state are available from the original observations through F. The binary injectivity in §1 gives a unit minor on the complementary summand, so zero transformed readings modulo 2^{a+3} imply that the entire complementary state vanishes at that precision. The overlapping-sector test in SHARP then kills every remaining primitive possibility. When b=1 take the polynomial to be 1. This proves the Smith bound. All operations here are linear combinations of passive observations.

## 3. Putting the slow summand back

Use the integral direct sum of the fast and slow spaces. The restriction to the fast space is invertible, so starting the F+1 blocks at any order h preserves the fast Smith bound. There is a left inverse to the fast columns of these blocks with entries of valuation at least −(a+2), by Smith reduction. On the slow graph the generator G is divisible by four for both parities. Indeed in the mass coordinates of RECOVERY the doubled row currents carry a factor 4k and all mass denominators are odd.

Consequently any state invisible through order F+h has fast coordinates given by an integral-linear function of its slow coordinates times 2^{2h−a−2}, provided this exponent is nonnegative. This is an exact substitution over the 2-adic field obtained by applying the left inverse to the high blocks. It bounds the dimension of the rational kernel because extending scalars preserves rank.

* For even n take h=ceil((a+3)/2). The substituted initial reading equals the slow reading modulo two. Its rank is at least n/2+1 by STAIRS §1. Of the 2n parameters at most 3n/2−1 remain.
* For odd n take h=4. The substituted orders zero and one equal S and SG modulo 64. Their stacked rank is at least 2n−1−e(n). Indeed divide the second block by eight, leaving both blocks unchanged modulo eight relative to the normalized matrix in PERIOD. Its elementary divisors of valuation below three supply this rank. At most 1+e(n) parameters remain.

Every further block removes at least one dimension until saturation by [JOINT](JOINT.md). This gives exactly the two stated bounds. For even n, writing c=ceil((a+3)/3), one needs sc+ceil((a+3)/2)≤n/2+3. This follows since c≤2^a and 2^{a−1}+3≥ceil((a+3)/2) for a≥1. At n=2 use the original two-ring theorem. The linear bound counts derivative orders alone, without any claim on acquisition accuracy or the cost of the left inverse.
