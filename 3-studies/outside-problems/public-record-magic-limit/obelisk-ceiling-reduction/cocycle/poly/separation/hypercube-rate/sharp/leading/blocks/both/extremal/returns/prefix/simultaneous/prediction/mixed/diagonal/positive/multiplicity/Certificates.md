# Full-space verification for five directions

Use [isolate.py](isolate.py) with the [integer data](vectors.json) and [result](isolate.txt). All bounds used for decisions are rational. Floating eigensolvers propose trial vectors and approximate the location of a crossing. The code verifies both sides of the crossing independently.

## Isolating eigenvalues without assuming the top symmetry

Use the raw flat integer $K$ in [the real gauge](Proof.md). Coordinate permutations and translations on the incidence cube commute with $K$ as permutations of basis states. The [replayed construction](certify.py) groups 65,536 strings into 151 orbits, computes the row sums into each target orbit and records orbit sizes $d_i$. Thus the quotient $A$ acts on orbit-constant vectors with squared norm $\sum d_i v_i^2$. Detailed balance $d_i A_{ij}=d_j A_{ji}$ is also checked.

Each of 67 integer vectors $v$ has an integer center $l$ and satisfies
$$
 \|(10^{12} A-lI)v\|_d^2<4\|v\|_d^2.
$$
Hence each interval $[(l-2)10^{-12},(l+2)10^{-12}]$ contains an eigenvalue, by expansion in an orthonormal eigenbasis. All intervals are positive and disjoint. Global Z gives the negative partners. Select one eigenvalue in each interval together with its negative. No claim of completeness of this list is needed. Let $[a,b]$ denote the highest interval.

### Bounding everything omitted

The [fixed-point propagation](five_prefix.py) starts from each orbit representative and applies $K/27$ eighty times with rounding to nearest multiple of $2^{-54}$. It checks signed integer overflow bounds and accumulates squared norms by split integer products. Repeating by symmetry gives the approximation $Y$ to $X=(K/27)^{80}$ on all columns. Write $N=\|Y\|_F^2$ as obtained from [columns.json](columns.json), $B_0=\|K\|\ge a>27$, and $\eta=80\cdot32768/2^{54}$. At each step there are at most $65536^2$ entries with error at most $2^{-55}$. The triangle inequality yields
$$
 \|X-Y\|_F\le \eta(B_0/27)^{80}\le\eta\|X\|_F.
$$
This relative bound requires only a lower bound on the unknown norm. Therefore
$$
 \operatorname{Tr}(K/a)^{160}\le U=N(27/a)^{160}/(1-\eta)^2.
$$
Subtract the selected lower weights $2\sum_i(a_i/a)^{160}$, with $a_i$ the lower endpoints. The remainder is below $0.00024<2(0.946)^{160}$. Every nonzero omitted eigenvalue has its omitted negative partner. Consequently every omitted magnitude is below $0.946a$. The first four selected pairs are simple and are the true leading pairs of the full matrix. In particular $a\le B_0\le b$. The kernel checks the scalar error estimate and pair exclusion in `relative` and `outside`.

Now $N(27/b)^{160}/(1+\eta)^2\le Z_{80}\le U$. The top two positive levels differ by between $0.000094503466$ and $0.000094503474$. The four-pair remainder at scale $a$ is below $0.002$. For the crossing at large $k$ the first pair contributes exactly two, the second is bounded using its endpoints and $[a,b]$, and the rest contribute at most $3(b_3/a)^{2k}$ by the checked inequality at 80 and spectral ordering. Integer fixed-point exponentiation rounds each square and optional multiply together outwards. This gives $Z_{99221}>3.00000320$ and $Z_{99222}<2.99999629$. Each summand is nonincreasing, proving the first crossing (`threshold`). The plotted intermediate bounds through 400 use seven pairs and an explicit remainder. All display values in the explorer are rounded.

## One Bell reference at every subsequent power

Let the reference be the computational zero string. With the [previous Bell labels](../Proof.md) $W_{a,b}=Y^a Q^b$, the reward on the first register is diagonal, since $W_{a,b}|0\rangle$ is just $|a\rangle$ times a phase. Summing the center mask $b$ gives
$$
 D_0(x)=\prod_j\frac{1+\exp(-|x\cap B_j|/5)}2.
$$
It lies between zero and one and commutes with global Z, so each signed pair has a common score $s_i$. For each of the first four trial centers the distance to every other eigenvalue exceeds $1/11000$. Thus the norm outside the target eigenspace of the normalized trial is at most $2\cdot11000/10^{12}$. This also bounds the expectation error for an effect, by diagonalizing the difference of the two pure projections on their span. Alternating Taylor bounds of orders 19 and 20 for exponents in $[-1,0]$ enclose the rewards. The resulting intervals imply
$$
 0.16509948<s_1<0.16509953,\quad s_2>0.1917,\quad
 s_3>0.1069,\quad s_4>0.1836.
$$
At $k=80$ the weight of the third pair is below 0.26 times that of the second. The entire tail after the fourth is below 0.002 times the second. Both ratios can only decrease (`propagate`). The excess of the second over the first covers the deficit of the third and even zero reward on the whole tail, since
$$
 0.1917-0.1651>0.26(0.1651-0.1069)+0.002\cdot0.1651.
$$
Consequently $\lambda_k\ge\operatorname{Tr}(D_0\rho_k)\ge s_1$ for every $k\ge80$ (`fourPairs`). Simplicity and spectral ordering show that this fixed reference converges to $s_1$, so its infimum on that range is exactly $s_1$. Optimal references can score higher.

## Three directions

[moments.py](moments.py) computes the exact characteristic polynomials for all 32 gauge classes from [cube.json](cube.json). The [prior spanning tree enumeration](certify.py) fixes seven signing bits, accounting for all 4096 choices. Real root isolation by rational intervals and the exact trace of $K^{24}$ produce six disjoint ranges for $Z_{12}$. Every $K/8$ is a contraction by the same root bounds. On input $I/16$ the effects $(K/8)^{2j}$ have probabilities $\operatorname{Tr}K^{2j}/(16\cdot8^{2j})$. The local engine evaluates full effects. The rational core evaluates their diagonals after pinching, which preserves each probability for this input and avoids its 127-bit arithmetic limit. These are signing-dependent experimental settings. They do not represent a universal measurement performed on a hidden signing.

## The actual diagonal fails the unit bound

For each real symmetric prefix the diagonal probabilities are the normalized squared column norms of $X=K^k$ up to a common rescaling. Replacing $X$ by its fixed-point version $Y$ as above changes the Frobenius-normalized matrix by at most $2\eta$ in Frobenius norm, by the triangle inequality and the reverse triangle inequality. Taking column norms contracts this distance. Consequently $\sqrt p$ changes by at most $2\eta$ in Euclidean norm. At $r=3$ use the exact integer power instead, with zero error.

The geometric mean is below the logarithmic mean by Jensen. Replacing the logarithmic mean in $A_i$ by this smaller mean gives the quadratic form on $\sqrt p$ of the weighted bit flip with weights $W_i^2\le r$. Its norm is at most $r$, so normalization error costs at most $4\eta r$. [Integer square roots](obstruction.py) round each geometric contribution down before subtracting this allowance. The [result](geometric.txt) proves $\bar A>1.44$ for the maximizing three-direction flat representative and $\bar A>1.36$ for five flat directions. A change of row signs changes no squared field and a change of column signs permutes the strings by the corresponding Pauli conjugation. Hence the first obstruction holds throughout the maximizing three-direction class.

The separate [floating diagnostics](testdiag.txt) evaluate logarithmic means and entropy without interval arithmetic. Product site law with flip probability $1/r$ and the uniform law are controls. The reported RHS uses the same benchmark energy for each diagonal, and is a bound on actual log multiplicity only when that diagonal is the actual prefix input.
