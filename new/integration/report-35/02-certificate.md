# 35.2 · A short contradiction from the full joint register

## What is forced

For $(Q,r)=(19,14)$ and $(18,18)$ the [quadratic equations (1)](01-bound.md) imply an impossible positive sum (3). This section specifies every coordinate, the positivity argument and the integer proof. The code is a finite computation of the formal coefficients. It does not enumerate or sample encoders.

## What is supplied

Take three labelled copies of $x$ and three conjugates. At each of $A,B$ pair the six indices in all 15 ways by Kronecker deltas. At $E,Q$ use the six matchings of the three copies to their conjugates. These are real orthogonal and complex unitary contraction rules respectively. Write $z(a,b,e,u)$ for the contraction specified by the four matchings. Use slots $0,1,2$ on one side and $3,4,5$ on the other, with $I$ the pairing $i\sim i+3$. The contraction is the trace of a diagram operator against $\rho^{\otimes3}$ up to taking the complex conjugate. Take the real part and average under exchange of the identical input slots $A,B$. Both transformations preserve all constraints.

The two versions of the sender in that average need not agree. Averaging is only a way of proving a linear equality or inequality valid at every possible solution. No physical flag is made available. Repeated factors permit independent permutations of the two lists of three copies. Set $u=I$ by relabelling. Reduce the others lexicographically under simultaneous permutations, adjoint and input exchange. Of 8,100 diagrams exactly 112 signatures remain. [diagrams.py](diagrams.py) uses recursive first-unpaired-end ordering for the 15 matchings and lexicographic permutations for the six. Index each signature by first occurrence, starting at zero.

## Minimum repair and proof

### Force the equations after composition

For $i=0,1,2$ take the $Q$ link joining $i,j=i+3$. Let $a'$ be $a$ with that pair connected and its two former neighbors joined, and $l_a=1$ if the pair was already connected, zero otherwise. Define $b',l_b$ similarly and put $c=16^{2-l_a-l_b}$. Write $f_i$ for interchanging $i,j$ in one matching. Suppress $u=I$ throughout.

* When $e$ also connects $i,j$, the first part of (1) yields $c z(a,b,e)=z(a',b',e)$.
* Otherwise the second part yields
$$
 c\sum_{g,h\in\{1,f_i\}}z(ga,hb,e)=4z(a',b',e).
$$
Here repeated terms count. When $e$ connects the pair the second equation follows by applying the first to all four orientations.

Indeed the $Q$ link traces the message. Swapping either input end transposes that input index pair. Closing an already connected pair gives a loop worth 16, explaining both powers. Reduce all signatures, drop zero rows, deduplicate and sort the rows as integer tuples. This gives $R$, with rank 91 over the rationals. Thus 21 homogeneous coordinates remain. [derive.py](derive.py) independently reconstructs both identities by retaining 91 pivot rows and solving a square 112-row system.

### Positive comparisons

There are two types of row. Type **s** uses the positive operator $\rho^{\otimes3}$. Type **w** uses $\bar\rho\otimes\rho\otimes\rho$, also positive. To express a contraction of the latter on the original moment table, interchange ends 0 and 3 on **all four** matchings. This is the transpose of one entire copy, distinct from transposing one subsystem in (1).

Here are the local matrix families used by the rows. Let $n$ be the current leg dimension. Write $P_g$ for the tensor permutation whose output index $i$ pairs with input index $g(i)$. Use $S_3$ except on a complex leg of type w, where only the permutations fixing 0 are used. Let $\mathcal T$ consist of the three unordered pairs of positions on a real leg, no pairs on a complex s leg, and the two pairs containing 0 on a complex w leg. For a pair $a$, $T_a$ inserts an unnormalized maximally entangled vector on that pair and places the argument on the unused position. Let $k=|\mathcal T|$.

* Family **c** has entries $T_aT_b^*$. They multiply with positive metric $G=(n-1)I+\mathbf1\mathbf1^t$, since $T_a^*T_b=G_{ab} I$. Omit this family if $k=0$.
* Let $P$ project off the sum of these ranges. If $k>0$, put $b_0=(n-1)(n-1+k)$, otherwise put $b_0=1$. Set $H_g=b_0P_gP$. The projection commutes with the permitted permutations. In coordinates subtract the trace projector using $G^{-1}$, so every coefficient of $H_g$ is integral.
* Families **p** and **m** are the scalar sums of $H_g$ with signs all positive and with permutation signs, respectively.
* For the full permutation group also use family **s** with two rows and columns, $\sum_g(h^t P^{(3)}_g h)_{ij} H_g$. Here $P^{(3)}_g$ permutes three coordinates and the columns of $h$ are $(1,-1,0)^t,(1,1,-2)^t$.

For any family $F$, $F_{ij}^*=F_{ji}$ and
$$
                   F_{ij}F_{lm}=G^F_{jl} F_{im}.
$$
The metrics for p,m are $b_0|G_{\mathrm{perm}}|$ and that for s is $b_0\,{\mathrm{diag}}(6,18)$. Products between different families vanish. This follows by permutation orthogonality on the trace complement. The [independent multiplication check](audit.py) composes each diagram by gluing ends, explicitly charges all loops, checks adjoints and all products, and verifies full span by reduction modulo 1009. It covers both input orientations and all used dimensions.

Tensor one family per leg. Index the resulting family in lexicographic product order, last index fastest. For every real list $v$ of matching size the operator $\sum v_i v_j F_{ij}$ is positive. For any fixed $l$ it equals $(\sum v_i F_{il})(\sum v_i F_{il})^*/G^F_{ll}$, using the tensor metric. This proves positivity on the entire space, including after the proof averages. A row is labelled by the type and its four families, in order $A,B,E,Q$. Each row is a squared norm of a vector of cubics up to positive scaling and averaging. It need not be a single scalar square.

### Exact signed certificates

For 19 by 14 read [21 vectors](certificates/cuts.json) and [positive weights and equation multipliers](certificates/dual.json). For 18 by 18 read [21 vectors](certificates/cuts18.json) and [weights](certificates/dual18.json). In either file the first array entry of a vector record is the five-letter label and the second is the integer vector. For each, expand the positive comparison in the matching basis and collect the 112 signatures. These are the rows $C_i$. The key **repair** in the weight file lists zero-based signed row multipliers of $R$. The integer replay computes
$$
         (\text{weights})^t C+(\text{repair})^t R .
$$
Exactly one coordinate remains, at 81. Its value is minus **den**. Every weight and the denominator are positive. Thus the normalized signature cannot exist. The replay uses arbitrary integers for all global contractions, with no optimization package needed. A reversed coefficient changes the identity. Positivity was established before using any equation on a feasible input.

## Next irreducible reduction

An exact identity can be conclusive even if a floating-point optimization reports an inaccurate solution. Conversely a positive table can pass every comparison above and still violate an independent theorem. The next section proves the precise limit of this entire class of polynomial comparisons.
