# 04 · Coherence between copies and a free output trial

The current sequential interval, rounded outwards, is
$$
 1.270450366546 < R < 1.270541306944 .
$$

**Primal.** Split the first summand of [03](03-mixture.md) into two copies, changing the relative sign action on the middle copy by the character $ac$. Initially this character cancels inside each density. It matters when matrix elements between copies are permitted. In the search a test of support rotations between unequally weighted copies (ratio 5.8) led to a lower objective. No guarantee on that search is required. The following is the final independent rational specification.

Use $T'=I_3\otimes T$, $L'=I_3\otimes L$ from [01](01-primal.md) and
$U'_{ac}=\mathrm{diag}(1,ac,1)\otimes U_{ac}$. Since $ac=ca$ the exchange identity persists. The [600 integers](certificates/frame48.txt) divided by $10^{14}$ specify the upper triangles of two symmetric matrices $A,Y$ of order 24. Set
$$
 V=L'+T'L'A,\qquad H=V(Y+I_6\otimes R_0)V^t,\qquad G=T' H (T')^t.
$$
Use the unique solution of $\mathrm{Tr}_E H=\sigma_{0,++}/2$ for $R_0$. Use all twelve environment positions in this partial trace. The two 24-dimensional supports are complementary by $V^tT'V=0$ and positivity of $M=H+G$. The code states are $U'_{ac}(2H)(U'_{ac})^t$ or the corresponding conjugate of $2G$. The same partial trace produces every required terminal state. The cross-copy block is nonzero. There is no observation of a copy index. The proof of transitivity and entropy cost in 01 still applies, giving
$$
 1+S(\bar M)-S(M)=1.27054130694387307\ \pm 3.45\cdot10^{-18}.
$$

[coupled.py](coupled.py) uses the defining linear map directly. For both spectra floor the matrix scaled by $2^{76}$, count roots of the integer characteristic polynomial by exact translation and enlarge each bracket by 48 integer units by the row sum bound. Floating eigenvalues only propose outer brackets. Even multiplicities apply to the original matrices. The counts check the rounded matrices directly even if rounding splits a pair. [Spectra](certificates/coupled.json). [audit48.py](audit48.py) builds the frame by rows, solves via Kronecker products, checks all eight marginals and validates the cost by 96 integer inertia counts after scaling instead by $10^{21}$ and using a separate logarithm series. [Independent receipt](certificates/audit48.log).

**Dual.** The earlier polynomial trials in [02](02-dual.md) held the identity-generator coefficients near the output-only optimizer. Releasing them in the search changes no hypothesis. Use [free1.txt](certificates/free1.txt) in exactly the same format with one sign, degree nine. The same checker and independent binomial integration of all Jacobi products give the [third entry](certificates/dual.json), strictly above 1.270450366546. On the four-sign trial numerical optimization with free coefficients did not match this lower bound. These are feasible dual values. No necessity of these polynomial restrictions is claimed.

**No inference of optimal dimension.** The two most effective changes were to relax individual branch marginals and then to allow coherence across the resulting components. A single stable stationary frame was a poor guide to global optimality. The universal Gibbs inequality in 03 is the remaining certification target. The general dimension obstruction in [Words](../capacity/Words.md) is unchanged. Its fixed example is nonfaithful. The faithful family precludes a bound from sizes alone. Neither claim decides attainment for this particular faithful Bloch row.
