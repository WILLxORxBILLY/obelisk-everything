# When is a higher moment worth acquiring?

A moment of order j is the XOR, over the actual slots, of a product of j linear readings **on that same slot before pooling**. Repetition recovers lower orders. Write $D_k=2^{k+1}-2(k+2)$ for $k\ge3$. Simple lists have distinct nonzero members. A calibrated list has $WW^t=I$ and $C(c,-,-)=I$ for the all-ones unit c. The second condition says the odd columns alone have transfer I, so the even columns have zero transfer. We do not impose a positive-only comparison bank.

## Theorem E. First ambiguous common cap

Across all ranks, among simple calibrated lists the first common surplus cap at which two different lists can agree through order k is exactly
$$T_k=2^k-(k+2)+(k\bmod 2).$$

| k | First ambiguity, both lists capped | First different simple realization of a frame | Hidden distinct odd additions only |
|---:|---:|---:|---:|
| 3 | 4 | 6 | 16 |
| 4 | 10 | 20 | 32 |
| 5 | 26 | 50 | 64 |
| 6 | 56 | 112 | 128 |
| 7 | 120 | 238 | 256 |

The right two columns are from [07](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db0d13cc71836c320bbcb49ae11a5304748e7156/new/correspondences/07/Moments.md). The first concerns identification of the entire list, including invalid products. Padding by untouched axes extends each witness to larger ranks. Small prescribed banks can be more restrictive.

### Lower bound and parity at equality

Let S be the nonempty symmetric difference, of size N and rank l. Every nonconstant square-free monomial through degree k has even sum on S. Choose an odd-sum monomial of minimum positive degree d with support J. One exists since the support of an inclusion-maximal member isolates that member. Let H be the l-dimensional space of linear evaluations on S. It lies in $H^\perp$ since quadratic moments vanish. For each $I\subseteq J$, $2\le |I|\le d-2$, its monomial row lies in $H^\perp$. Against the rows for $J\setminus K$ the pairing is one iff $K\subseteq I$. This triangular matrix is nonsingular, so these rows are independent modulo H. Consequently
$$D_k\le 2^d-2d-2\le N-2l\le s_A+s_B.$$
The last inequality follows since adding the shared columns to S spans rank r. This is the 07 rank-sensitive argument, distinct from the minimum weight alone.

For odd k equality would be necessary for a common cap of $D_k/2$. It forces all displayed inequalities tight. The monomial rows now span $H^\perp$ together with H. They all have even weight, as does H. Therefore the constant-one row lies in H, so some linear functional is one on **every changed column**. Also $r=l+\#\mathrm{shared}$, so no shared column can be even. Indeed each list's odd columns already span, and omitting even one shared column would give dimension at most r−1. Thus every even column is changed. Its list's even submatrix has zero transfer. Contracting this transfer twice with the functional just found shows that the number of even columns in each list is even. The number of odd columns is congruent to r modulo two by contraction with c. Both surpluses are therefore even. But $D_k/2=2^k-(k+2)$ is odd for odd k. This proves the extra unit in the threshold, even when nonzero even columns are allowed.

### Attainment

Take $r=k+2$, the odd hyperplane O, and a mask v of weight $\lfloor r/2\rfloor$. Set
$$A=\{x\in O:v^tx=0\}\ \triangle\ \{e_i\},\qquad B=O\setminus A.$$
The half has affine dimension k, so every monomial through degree two sums to zero on it. This follows by substituting k independent bits and summing, since each term misses a variable. Toggling all axes gives A transfer I. O has dimension k+1, so B also has transfer I and their moments agree through degree k. Both lists are odd, hence calibrated. The sizes are $2^k+2\lfloor r/2\rfloor-r$ and its complement in $2^{k+1}$. Their maximum surplus is exactly $T_k$. The next moment on k+1 distinct coordinates differs. [Finite checks](tests.txt) verify these identities through k=7.

### Other cuts

* For a genuine frame against any other simple realization the lower bound is $D_k$ and equality follows by toggling all of O on those r axes. Keeping all existing contributors instead requires $2^{k+1}$ distinct odd additions. Project a minimal odd-sum witness onto J. Expansion of a nonzero pattern indicator shows each nonzero pattern occurs oddly. This forces at least $2^d-1$ terms and odd profiles force even total cardinality. The odd affine block with two fixed additional ones attains $2^{k+1}$. Without oddness a punctured $(k+1)$-dimensional even subspace works at $2^{k+1}-1$.
* With duplicates, a pair of equal nonzero terms is invisible at every order. Even if the total count is known, the pairs $(a,a)$ and $(b,b)$ cannot be distinguished. A zero term is already silent if admissible. Ordered roles require occurrence evidence even when their set is identified.
* For exact **numerical** service, all higher moments are unnecessary once the compiler certifies the cubic. For a simple list, exceeding the threshold in moment order can reduce ambiguity about membership. It gives no cheap reconstruction algorithm by itself. Interpolating a complete square-free panel through degree k uses $\sum_{j=1}^k\binom rj$ aggregate bits, already cubic at k=3. This is a panel price, not a general lower bound for sparse lists. In contrast, a compulsory capture obtains rm position-specific bits regardless of moment ambiguity. For unrestricted independent lists with superlinear m, a demand to store all positions takes rm bits in the worst case. Even for calibrated multisets, adding $\lfloor(m-r)/2\rfloor$ independently chosen equal pairs to a fixed frame forces that many r-bit choices if later ordered membership is demanded. The extra arbitrary terms need not affect any numerical command.
