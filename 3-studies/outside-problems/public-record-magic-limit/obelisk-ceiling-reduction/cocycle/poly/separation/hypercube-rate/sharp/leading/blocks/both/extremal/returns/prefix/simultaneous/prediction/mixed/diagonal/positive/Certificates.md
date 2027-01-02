# Finite Bell certificates

The operator here uses $q^{d(F)}$ for the **ordinary** count of doubly negative edges. The soft test takes $q=\exp(-1/r)$. Each result fixes the signing before the independent reference is optimized.

## Three directions, all powers and penalties

Use the flat representative of the [unique maximizing sign class](../../../../../../../../README.md#exact-finite-checks), with raw integer Hamiltonian $K$ and $M=4$. Conjugation by a Pauli implements each row or column sign change. The Bell map intertwines those conjugations since any Pauli commutes or anticommutes with each $W_F$. Therefore reference optima and values transport to the entire class.

**Result.** For every integer $k\ge1$ and $0\le q<1$ the top reference is uniquely, up to global phase,
$$
 v=\frac{-3|0000\rangle+\sum_{|x|=2}|x\rangle-3|1111\rangle}{\sqrt{24}}.
$$
For each such $q$ the optimal value increases strictly from $k=0$ to $1$ to $2$, then decreases strictly forever. At $q=1$ every reference gives one.

Here is the exact calculation. [soft3.py](soft3.py) builds real Pauli matrices by their signed permutations, with mask $a$ and sign exponent $(a+A b)\cdot x$ modulo two. [pencil.py](pencil.py) obtains the eigenvalues $0,4,36,48$ of $K^2$ with multiplicities $6,6,2,2$. The three nonzero projectors $P_h$ are obtained by interpolation on all four values. Write
$$
 B_{hj}=\sum_{d(F)=j} W_F^tP_h W_F.
$$
Using the zero-conflict matrix at $k=12$ as a seed gives seven rational eigenspaces of dimensions $2,6,1,3,1,2,1$. The script checks that the 39 coefficient matrices act as scalars on every basis vector of each space and verifies the displayed vector separately. The seven eigenvalue functions are
$$
 \frac{\sum_h h^k\sum_{j=0}^{12}b_{shj} q^j}
 {16(6\cdot4^k+2\cdot36^k+2\cdot48^k)}.
$$
All [coefficients and gap certificates](bernstein.json) are rational. The soft interval at $k=12$ uses alternating Taylor sums through degrees 19 and 20 for $e^{-1/3}$ and nonnegative numerator coefficients.

**Ordering for every $q$.** In a gap polynomial $\sum_j a_j q^j$, insert $(q+(1-q))^{12-j}$. The coefficient on $q^i(1-q)^{12-i}$ is $\sum_{j\le i}\binom{12-j}{i-j}a_j$. For each rival and each $i$, take the resulting winner-minus-rival coefficients times $h$, denoted by $a,b,c$ at $h=4,36,48$. The script checks $c\ge0$, $b+c\ge0$, $a+b+c\ge0$ and strictness of the last sum for $i=0$. Multiplication by $4^{k-1},36^{k-1},48^{k-1}$ respectively retains the sign by summation by parts. The $i=0$ term stays strictly positive for $q<1$. These are the calculations behind Lean's `prefixGap`, `bernsteinGap` and `uniqueRay`.

**Turning point.** For $k\ge1$ cross multiply the successive optimal values. Up to a common positive factor the difference has three terms, with bases $48\cdot36$, $48\cdot4$ and $36\cdot4$ raised to $k$. For a pair $h>l$ the polynomial multiplier is
$(h-l)(m_l b_h(q)-m_h b_l(q))$ with $m$ the multiplicities. After the preceding basis change, [decay.py](decay.py) verifies that all coefficients of the first multiplier are nonpositive and those of the other two are nonnegative. The combined coefficients are nonnegative at $k=1$ and nonpositive at $k=2$, with strict sign at $i=0$ in each. After $k=2$ the negative term grows fastest. Lean checks the scalar comparison in `later`. The $k=0$ step is checked separately with the uniform Bell distribution. In contrast the normalized second moment is a ratio of successive spectral moments and increases by Cauchy–Schwarz, strictly at finite $k$ since distinct nonzero levels occur.

## Five directions, all 65,536 reference dimensions

The flat signing is supplied. Its global optimality is unknown. For $k=80$ we bound the full reference norm rather than restricting the upper estimate to an invariant subspace. The [numerical scan](soft5.py) suggested a small gap between a Rayleigh lower bound and a weighted row-sum upper bound. The [certificate](enclose.py) constructs new integer matrices and checks both bounds, using floating eigenvectors only to propose trial vectors.

Let $N=65536$. The entry at $x,x\oplus d$ is an XOR convolution. Summing first over the center mask $b$ gives
$$
 U_{x,x\oplus d}=\sum_a h_d(a) s_d(x\oplus a),\qquad
 h_d(a)=(-1)^{a\cdot d}\prod_{j=1}^{16}
 \frac{1+(-1)^{(A^t d)_j}\exp(-|B_j\cap a|/5)}{2},
 \qquad s_d(x)=\rho_{x,x\oplus d}.
$$
The supplied [propagator](mixed5.py) is the previous guarded fixed-point power. We symmetrize it before normalizing by its trace. For any unit reference the error in the expected soft score is at most $5/67108864$ by the [inherited trace calculation](../../README.md#numerical-controls). In detail, the unnormalized relative trace norm error is bounded by that radius. For a Hermitian approximation $Y$ to a density $X$ with $\|Y-X\|_1\le\epsilon$, the centered effect $E-\operatorname{Tr}(EX)I$ has norm at most one. Thus the normalized expectation error is at most $\epsilon/(1-\epsilon)$ without assuming $Y$ positive. In the present application there is spare accuracy. The inherited bound used $b=\|K/27\|\ge1$ in place of the sharper relative error $\epsilon/b$, and the [rational Rayleigh lower bound](five.json) gives $b\ge1.001$. This covers the normalization factor. Symmetrizing and taking real parts cannot increase trace norm error.

The next error is independent. Set $L=2^{46}$. Alternating Taylor bounds through orders 27 and 28 certify the integer floors of each of the twelve possible factors at scale $L$. Fifteen rounded products use two 23-bit pieces per integer with exact carries. Each factor and product costs at most $1/L$ because the factors lie in $[0,1]$. Thus the kernel has uniform error at most $31/L$. Each symmetrized column $s_d$ has absolute sum at most two, checked directly with integers. This costs $62/L$ per entry. The forward unnormalized Walsh transforms are exact integers. The frequency product uses arbitrary precision before rounding to scale $L$, which costs at most $1/L$ after the normalized inverse transform. The forward sums are guarded by the input absolute sums and the inverse by the checked absolute frequency sum. The symmetric integer output is scaled by $NL$. The entrywise error gives operator error at most $63 N/L$. Total error is at most $143/1073741824$. Odd displacements vanish by parity.

**All directions of the reference space.** The integer construction commutes with cube automorphisms on the physical sites. The fixed-point propagation starts from the identity and commutes with permutations even under rounding. The rounded multiplication tree may depend on the order of the factors. To make the representative calculation precise, define the approximating matrix on each orbit by averaging the representative's integer column over all automorphisms transporting its displacement. Symmetry within the column is checked directly. The entrywise bound holds for each transported value and hence for their average. The absolute-value majorant uses the same averaging applied to absolute entries and dominates entrywise. No invariance of rounded multiplication order is needed.

For each of the 151 displacement representatives, accumulate the integer entries by row and column orbits, multiplying by the displacement orbit size. This gives the sums $C_{ij}$ of the averaged matrix over orbit rectangles, and $D_{ij}$ for the majorant. Binned sums are made from two signed integer pieces small enough for exact binary64 addition before arbitrary-precision recombination. Let $V_i=NL$ times the size of orbit $i$. For the integer trial coefficients $u$ and positive $v$ in [enclosure.json](enclosure.json), the resulting bounds before the final error allowance are
$$
 \frac{u^tCu}{\sum_i V_i u_i^2}\le\lambda_{\rm approx}
 \le \max_i\frac{(Dv)_i}{V_i v_i}.
$$
The lower test lifts an orbit-constant vector. The majorant has constant weighted row sum within each orbit. Applying $2|x_i x_j|\le x_i^2 v_j/v_i+x_j^2 v_i/v_j$ on the full space proves the upper bound, checked in Lean's `schur`. The diagonal estimate uses the maximum over all strings at displacement zero. Comparing against a computational reference therefore uses two error allowances. The reference norm lies strictly between 0.17245950 and 0.17245978. The advantage over the best Z string exceeds 0.001474 in probability. By flat transpose symmetry the same holds for the best R string.
