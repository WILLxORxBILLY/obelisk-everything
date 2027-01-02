# Maximal growth to within a square root on every odd grid

**Theorem.** Let n=2m+1≥3, K=2m and s_i=(gcd(2i+1,n)−1)/2. At order k=n+1−t, 0≤t≤m, the shortfall from the maximal rational rank n+k(n−1) is at most

    d_t = Σ_{i<m} max(0,s_i−t).                                            (1)

In particular the kernel through n+1 has dimension at most **1+D/2** for D from [STAIRS](STAIRS.md). Moreover maximal rank holds through at least

    n+1−ceil(2√n).

The last claim is vacuous if the order is negative. Use the better of this and the other bounds. In fact the polynomial test below often reaches further. At odd primes d₀=0, giving the prime theorem directly from the low-block calculation. Combining this result with [MIRROR](MIRROR.md) confines both the first possible loss and the final saturation to within O(√n) of n for all odd grids. No change to the passive experiment is made.

## 1. What a genuine relation must kill

At positive orders omit the last bin by conservation. Take any integral 2-adic row relation through k. The first two coefficient vectors vanish modulo two, by the normalized slow columns in [PRIMES](PRIMES.md), including its final section. Thus in residue the coefficients starting at order two give a fast relation of degree L=K−t, by fast invertibility. Express it as in [BINARY](BINARY.md) by

    cᵀ y + Σ_{j<L} (f^j)ᵀ m^j,      f_i(X)=Σ_{j<L} f_i^j X^j,     Σ_i f_i=0.

Here m^j is the vector of fast radial sums at time j, with time meaning derivative order. The coefficient c is taken modulo constants. Use the path polynomials there and put

    g_i=Q_{s_i},    H_i=Q_i Q_{K−i}/g_i,     B_i=Q_i/g_i.

By STAIRS §3, c is symmetric and f_i+f_{K−i}=H_i u_i, i<m, with deg u_i<s_i−t. The center polynomial f_m is the sum of these products.

There is a second necessary test when c is constant. Then f_i=H_i b_i for all i, deg b_i<s_i−t, by the separate paths. For every root λ of Q_m choose arbitrary α_i on the active rows Q_i(λ)=0 with sum zero and extend by zero. Put π equal to the odd-cut matching, fixing K. The extra test is

    Σ_i b_i(λ) B_i(λ) (α_i + λ α_{π(i)}) = 0.                            (2)

To prove this, apply the original integral relation to the completed fast lift of [REPAIR §1](REPAIR.md) with this one root. Its readings at every order are divisible by four. Divide them by four and reduce. The first two coefficient vectors disappear. What remains, starting at order two, is the forced trajectory in (2) of REPAIR with observed vector y'=Yx+h and radial vector m'=m+h. It satisfies y'^{j+1}=D_depth(y'^j+m'^j) by the injection formula and the zero sum of h. Thus exactly the same triangular change of row coefficients applies. The constant c contributes zero by conservation on the fast lift. The transfer calculation in REPAIR §2 gives

    H_i(X)m'_i = B_i(λ) h_{i,λ} λ^j

at shift j. This identity uses only the forced recurrence. It does not assume that the readings vanish. The starting shift two multiplies all terms by λ². Substitute h_{i,λ}=λ⁻³(α_i+λα_{π(i)}) and cancel the common nonzero factor. This proves (2). On active rows B_i(λ) is nonzero since Q_i is simple.

## 2. Reflection makes the first bound triangular

The map from reductions of genuine relations to the tuple (u_i) is injective. Suppose all u_i vanish. Then f_m=0, hence c is constant by the center path, and b_i=b_{K−i}, b_m=0. Fix an active i<m and choose α on that row and the center only, with value one on both. The mate of the center has label n±2, prime to n, hence its b is zero. To use (2), choose whichever of i and K−i has its mate **closer to the outside**. For i≥1 that mate lies at index i−1 or its reflection, since K is even. Row zero is inactive. By induction the mate's b vanishes. Thus b_i vanishes at all s_i active nodes, forcing b_i=0 by degree. This eliminates every pair. The triangular change back is invertible modulo constants, so the whole relation vanishes in residue.

The integral relation lattice is saturated, since the codomain is torsion-free. Its reductions have dimension equal to the rational rank shortfall. Counting the coefficients of the u_i proves (1).

## 3. Detecting the center even when both paths overlap

Take c in the cyclic coordinates of BINARY, with polynomial C modulo XQ_m². Write p_i for the order-zero coefficient **of the shifted fast relation**. The center identity from [RECOVERY](RECOVERY.md) and the deleted-path identity of BINARY give

    C ≡ p_m Q_m² + Q_m f_m ≡ p_i Q_m² + Q_i P_i,      deg P_i<L.

Since gcd(Q_i,Q_m)=g_i, write P_i=(Q_m/g_i)R_i. This gives

    f_m+(p_i+p_m)Q_m ≡ B_i R_i    mod XQ_m,      deg R_i<m−t+s_i.           (3)

The coprimality of B_i and Q_m follows from simplicity. For every i with s_i<t the top t−s_i coefficients of the remainder of f_m/B_i modulo Q_m must be zero. These are explicit linear tests on just d_t coefficients. Subtract their rank from (1). [prefix.py](prefix.py) uses binary polynomial arithmetic on these tests.

For i≤t the product B_i R_i has degree <m. Consequently the ordinary polynomial remainder of f_m modulo Q_m is divisible by **every** B_i with i≤t. Their least common multiple has degree

    A(t)=Σ φ(d)/2,        d odd, 3≤d≤2t+1, d not dividing n.                (4)

Indeed the simple nodes correspond to exact odd orders up to inversion. Removing the shared factor deletes precisely the orders dividing n. Thus A(t)≥m implies Q_m divides f_m. The cyclic representation now makes c constant since Q_m² represents the constant vector and X kills that vector.

Suppose in addition each matched pair contains an index with s_i≤t. Its b vanishes. For each i<m with s_i>t compare i and K−i in (2), taking α=1 on those two active rows only. Both mates have zero b. On common roots B_i=B_{K−i}=1: factor Q_i=Q_{s_i} Q_j(z^d+z^{−d}) with d=2s_i+1 and 2i+1=d(2j+1), then use Q_j(0)=1. Thus b_i=b_{K−i} by degree. All u_i are zero and §2 finishes the proof.

## 4. A uniform cutoff

For t=ceil(2√n)≤m, the pair condition holds since the two odd labels differ by two. Their gcds with n are coprime and their product divides n. To check (4), count pairs of distinct odd numbers up to 2t+1 in increasing order. There are t(t+1)/2 pairs, and the coprime pairs count Σ φ(d)/2 over all odd d from 3 to 2t+1 by parity. Each possible common divisor h≥3 accounts for at most (2t+1)²/(8h²) pairs, since there are at most ((2t+1)/h+1)/2 odd multiples. Summing even over all integers h≥3 uses Σ 1/h²≤1/2 by integral comparison. Removing the orders dividing n costs at most m by the totient identity. Hence

    A(t) ≥ t(t+1)/2 − (2t+1)²/16 − m ≥ m.

If t>m, the prefix through order n+1−m is already maximal from (1). This proves the uniform statement.

**Independent checks.** The verifier also checks (4) via binary polynomial gcd and lcm and compares predicted relation bounds with direct shifted rows from the pinned host. To see the comparison, express the fast rows in their eventual lattice basis. The ordinary Smith rank modulo eight counts at least the independent reductions in those coordinates, since the complete lattice has exponents at most two. Conversely a primitive relation in those coordinates must kill every divided lift used in (2), so the same polynomial bounds apply to its residue. The tests do not require that a remaining binary relation lift over the rationals. This is why a positive bound on shortfall leaves the rational timing question open.
