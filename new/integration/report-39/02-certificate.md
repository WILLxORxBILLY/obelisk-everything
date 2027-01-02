# 39.2 · Asymmetric comparisons

## What is forced

**Slice lemma.** There is no complex isometry from $m\times n_0$ into $r\times q$ with constant retained marginal on the real product sphere in any of the following ambient boxes. Here $m$ is an input dimension and $r$ is the dimension on the retained side.

| $m\times n_0$ | $r$ | $q$ | copies | positive terms |
|---:|---:|---:|---:|---:|
|6 × 16|8|12|3|20|
|7 × 16|8|14|3|34|
|8 × 8|8|8|3|34|
|8 × 16|12|16|4|663|
|8 × 16|12|17|4|326|

Padding downwards is harmless. No spectrum, sharp reading, gate list, circuit shape or output symmetry enters this lemma.

## What is supplied

We adapt the diagram method of [35.2](../report-35/02-certificate.md) and [36.2](../report-36/02-register.md) to unequal input dimensions. In particular **exchanging the two input legs would be invalid**. The resulting exact certificates are specific to the asymmetric problem. Proof copies are formal tensor powers of one unknown.

## Minimum repair and proof

Normalize the vectorized isometry to a unit vector $x$ by dividing by $\sqrt{m n_0}$. Set $\rho=xx^*$ and $S_C=(1+\Gamma_C)/2$, with $\Gamma$ matrix transposition on the indicated leg. The two identities are
$$
 \rho_{AB}=I/(m n_0),\qquad S_A S_B\rho_{ABE}=(I/(m n_0))\otimes\rho_E.
$$
Indeed real rank-one projectors span the real symmetric matrices. Polarization on both slots gives the second identity, without mixed-state assumptions on admissible commands.

**Addresses.** For $n$ copies, pair the $2n$ occurrences of each of the two real input legs by any matching. Pair the occurrences of each output leg from unbarred to barred by a permutation. Identify indices at paired ends and sum. The real part is one entry $z_i$. Its absolute value is at most one. Merge two tensors at a time, contracting every edge between them. The Frobenius norm is submultiplicative even for the bilinear contraction. The all-straight entry is one. Relabel the unbarred copies to straighten the message matching. Quotient by simultaneous reindexing and complex conjugation. This gives 187 entries for three copies and 7,191 for four.

**Equations.** Mark any straight message edge. Close the corresponding ends on each input leg, rejoining their former partners. Let $c$ be the product of dimensions of legs changed. For a straight retained edge the isometry identity gives $c z=z_{\mathrm{closed}}$. Otherwise sum over independently swapping the two marked ends on each input leg, with multiplicities. Then $c\sum_{\mathrm{four}}z=4 z_{\mathrm{closed}}$. This is precisely the second identity with the trace factors restored. Each inserted self-link contributes its dimension upon summation. Use every mark and remove duplicates, dividing by common factors in the four-copy case. These rows $R$ leave 34 and 930 free coordinates respectively. The proof only needs necessity.

**Positive tests.** Reverse $w$ whole copies, $0\le w\le\lfloor n/2\rfloor$. Locally the corresponding diagrams are matrices on $n$ legs, with the first $w$ upper and lower ends exchanged. Their expectation on $\bar\rho^{\otimes w}\otimes\rho^{\otimes(n-w)}$ returns the original contraction up to complex conjugation. Stacking two diagrams multiplies by the local dimension per closed loop. The integer tables from [three.py](three.py) and [local.py](local.py) give linear combinations $F^s_{ij}$ for which
$$
 (F^s_{ij})^*=F^s_{ji},\quad
 F^s_{ij}F^t_{kl}=\mathbf1_{s=t}G^s_{jk}F^s_{il},\quad G^s>0 .
$$
[The three-copy audit](audit.py) and [the four-copy audit](algebra.py) check the products and adjoints by actual stacking. Positivity follows by direct positive diagonal or diagonal plus all ones, or exact leading minors. In particular $F^s_{ij}=(F^s_{1i})^*F^s_{1j}/G^s_{11}$. Take an ordered tensor product of four such families and evaluate on the indicated state. Its real part $M(z)$ is positive on all real vectors. Every supplied term $u^t M(z)u$ is therefore nonnegative. There is no need to assume that these tests span all possible obstructions.

**Contradictions.** For the three-copy cases, [thin.py](thin.py) expands the integer vectors from [certificates](certificates) and solves for rational weights. It checks the full identity
$$
 \textstyle\sum_j w_j u_j^t M_j(z)u_j+\lambda Rz=-z_{\mathrm{unit}},\qquad w_j>0 .
$$
The weights and the selected independent rows are in [thin.json](data/thin.json).

For the four-copy cases, [exclude.py](exclude.py) reconstructs the integer row $c_*$ of the sum of the supplied terms. [transport.py](transport.py) checks **every entry** in
$$
 c_*=b e_{\mathrm{unit}}+v+\lambda R,\qquad \Delta=-b-\|v\|_1>0 .
$$
Thus $0\le c_* z\le-\Delta$. The two residual ratios $\|v\|_1/|b|$ are below $10^{-8}$ and $10^{-6}$ respectively. See the full rows at [16](data/proof-16-12.json), [17](data/proof-17-12.json) and the [row identities](data/transport.json). A separate forward contraction checks the transpose computation on a seeded table modulo 1,000,003.

For clarity, the exact integer reconstruction scatters each $uu^t$ into its ordered family indices and then applies the four transposed local transforms. An absolute mass bound is $\sum\|u\|_1^2$ multiplied by each transform's maximum absolute column sum in the applied direction. The product of distinct moduli must exceed twice this bound. Absolute accumulation in each binary64 pass between reductions, including the address sum, is bounded strictly below $2^{53}$ by the row sums and multiplicities. Residue products fit signed 64-bit integers. The final CRT combination and rational elimination use unbounded integers. Discovery by negative eigenspaces, least squares and rounding has no acceptance role.

## Next irreducible reduction

A contradiction about a restricted input only applies if the message can be restricted at the same time. The next step is to prove exactly which questions would force that restriction.
