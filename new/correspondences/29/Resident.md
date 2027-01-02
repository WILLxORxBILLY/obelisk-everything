# A rank law for repeated coherent comparison

## The precise question from gln

In [TensorSubobjectAxioms](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/TensorSubobjectAxioms.lean) the field Tensor.rk_tens assumes the two subobjects live on complementary sites. In that model the rank is an abstract rank and support is defined by fixed points of site permutations. We do not instantiate that model. We take its hypothesis seriously and ask a separate question in ordinary complex linear algebra. Which part of the [28 product calculation](../28/README.md) survives when we connect the hidden ports?

### Objects, order and cut

Use the stationary two-dimensional apparatus of [27](../27/Theorem.md). Condition each packet on 010, leaving the unused middle block coherent. This fixes a branch of nonzero probability, with no assertion that the controller can demand these reports. Write x,y,z for its binary fine histories. The call sequence in original order is

~~~text
xX yY zZ yY Zz yY xX
~~~

A capital complements both occupations. For each contact, h is the selected bit and the memory update is $U_{h,h\oplus r}$, with r zero for x,z and one for y. Denote the 14-fold product by $H_{xyz}$, last call on the left. For $s=(a,b)$ define
$$W_s(y)=\sum_{x,z}(-1)^{ax+bz} H_{xyz}.$$
Common nonzero normalizations do not affect rank. The two-dimensional identity from 27 gives $W_{11}(y)=0$ for each y. For recall, set $L=BA,R=AB$ for the two matched updates A,B and E the yY product. With $P=EL,Q=ER,C=QP-PQ$, the signed sum is $LCP-RCQ$. Multiplying on the left by E gives $PCP-QCQ=(\det P-\det Q)C=0$ by Cayley–Hamilton. E is invertible.

Let $V=\{00,01,10\}$. For n successive such packets inspect the matrix
$$ F_n[s_1\ldots s_n;\,y_1\ldots y_n,o,i]
       =\big(W_{s_n}(y_n)\cdots W_{s_1}(y_1)\big)_{oi},
       \qquad s_j\in V .$$
Both boundary indices of the private qubit are open. Internal memory indices are contracted. This is a flattened **operator amplitude**, before the final sign decoder. Fixing a particular initial memory vector, discarding a system, or looking only at probabilities changes the question.

## Theorem

For one open dense, full Haar measure set of fixed quadruples in $U(2)^4$, simultaneously for every n, the rank is

| n | 1 | 2 | 3 | 4 | 5 | all n ≥ 4 |
|---|---:|---:|---:|---:|---:|---:|
| One resident | 3 | 9 | **26** | 64 | 128 | $4\,2^n$ |
| Independent input and output ports | 3 | 9 | 27 | 81 | 243 | $3^n$ |

The displayed resident ranks are upper bounds for every device. At three the elementary dimension bound is 27. The missing direction depends on the device. In fact there is no constant nonzero linear relation on the 27 rows valid across all devices. On the same generic set every one of the $3^n$ allowed sign strings has positive conditional probability on every nonzero initial memory state.

### Why 26 is a ceiling

This part is an application of a known quantum max-flow defect. [Motavalli, FanoutRank.tex](https://github.com/alirezmota-zo/quantum-max-flow-deficits/blob/7b9b609e20386e94feaa225a90eca3142a986109/FanoutRank.tex) treats the sector $(1,3,3)$ via a signed-minor syzygy. Treating the center's size-two output as a third arm with input size one gives that format. Here is the reduction so the proof needs no prior-art assumption.

Allow the three local tensors to be arbitrary and different. Read the transpose as a map out of three spaces of dimension three. The two ends each have a private dimension-two bond, three input coordinates and four output coordinates (y and the adjacent open boundary). Each end thus has a pair of $4\times3$ matrices. On a nonempty open set one can change its input and output bases to make the pair the two multiplication maps by $u_0,u_1$ from binary forms of degree 2 to those of degree 3. Indeed these matrices are the upper and lower shift inclusions $J_k e_j=e_{j+k}$ for k=0,1. The differential of the basis-change action at identity takes $(X,Y)$ to $(XJ_k-J_kY)_k$. Its kernel consists of common scalars. Comparing the two descriptions of columns 1 and 2 of X forces the first two columns of Y to shift to the last two with boundary zeros, giving zero off-diagonals and equal diagonals. Then X is the same scalar. The dimension is $16+9-1=24$, the entire tangent space. The submersion theorem supplies an open set. [chain.py](chain.py) independently certifies this differential rank.

Make these choices independently at both ends, with variables u and v. The center is now a $2\times3$ matrix of bilinear forms in u,v. Its input is three forms of bidegree (2,2), its output two forms of bidegree (3,3). This gives dimensions 27 and 32. Its three alternating maximal minors have bidegree (2,2) and multiply to zero against either row by determinant expansion. They give a nonzero kernel vector for generic center, since some minor can be nonzero. Consequently every order-27 minor of the chain map vanishes on an open set. Being polynomials they vanish identically, including for the repeated, constrained, equal-site tensors of Obelisk. This argument neither assumes our particular ends generic in the ambient space nor assumes they can physically perform the basis changes.

### Why the restricted schedule attains the bound and then saturates

[chain.py](chain.py) uses the witness in [28](../28/README.md). Number the four unit quaternion numerators by sector and first occupation, in that order:
$$ (1,2,0,0),\quad(1,0,2,0),\quad(1,2,0,0),\quad(1,0,0,2).$$
Use the matrix $\left(\begin{smallmatrix}a+bi&c+di\\-c+di&a-bi\end{smallmatrix}\right)$ divided by the Euclidean length. The omitted scale is common to all histories since each visit is balanced. For the integer matrices, reducing modulo 101 with $i\mapsto10$ preserves all polynomial equalities over Gaussian integers. A nonzero minor after reduction proves a nonzero complex minor. Computed ranks at 1 through 4 are 3,9,26,64. These meet the upper bounds. No upper bound is inferred from modular vanishing.

Stack $W_s(0),W_s(1)$ vertically for each s and concatenate the three stacks horizontally. The resulting $4\times6$ matrix has full row rank at the same witness. Suppose the row span of $F_n$ already consists of all arrays of two-by-two matrices indexed by the n spectator bits. By appending one packet we may choose three such arrays independently and take $\sum_s W_s(y)X_s$ at each old index. For each input column independently the vertical matrix is onto both new y values and both outputs. Hence the new row span is full as well. Induction from n=4 proves the formula for *all* larger n. The finite set of witness minors is nonzero simultaneously on an open dense full-measure set by real analyticity and connectedness of the product unitary group.

To test a device-independent relation at n=3 concatenate the witness and a second device horizontally. Its four quaternion numerators are $(2,1,3,4),(1,5,2,-1),(2,0,1,2),(1,-1,4,3)$, each independently normalized. Common scale factors within one device are harmless. The concatenation has rank 27 modulo the same prime. Thus no nonzero fixed relation survives both. In particular the rank loss does not furnish another universally forbidden sign.

More strongly, the three matrices $W_s(0)$ for allowed s have nonzero determinants at the first witness, certified by residues 51,70,16. This persists generically. In a chosen sign string the all-zero spectator component is a product of invertible matrices. It cannot vanish on any nonzero memory vector. Spectator components are orthogonal, so probabilities cannot cancel it. This rules out even a single new forbidden sign string at any length on that generic set.

## Exact price of separating the ports

Allow a partition into contiguous segments, each with an independent pair of open hidden boundary indices. This is the only change allowed in this cost question. The rank of the resulting Kronecker product equals the product of the listed ranks. Full rank $3^n$ is possible generically exactly when every segment has length at most two. At three the inequality is strict, at four $64<81$, and each subsequent step multiplies the two sides by two and three respectively. Thus for n positive the least number of segments is $\lceil n/2\rceil$, or $\lceil n/2\rceil-1$ internal separations. Pair consecutive packets and use one singleton for odd n. This is a sharp tensor-interface price. Physically resetting a memory to one fixed state does not expose independent ports. There is no implication that a 42-contact comparison requires a reset. Its decision uses support, not full linear rank.

The resident cut carries asymptotic log-rank one bit per packet compared with $\log_2 3$ for the independent product. These are dimensions of linear spans. Neither is an entropy or accessible information rate. This distinction matters for the earlier compression and acquisition work.
