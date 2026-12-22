# How much of a braid survives closing it?

**Written deduction, 18 December 2026.** The image groups and the evaluation of Jones at a fourth root have substantial prior art. The problem here is exact recovery with specified continuation menus. No priority claim is made.

## Experiment

Fix $n\ge2$. A hidden word $b$ is any Artin braid on $n$ ordered strands. Append a chosen braid $t$ on those strands, take the ordinary trace closure, and read either $J(bt)$ or $I(bt)=|J(bt)|^2$. Normalize the unknot to 1. Use the writhe-corrected bracket at $A=e^{\pi i/8}$ with $d=-\sqrt 2$. Thus $A^{-4}=-i$. Choosing the conjugate root gives the same real values here. The sign convention for split links matters for signed comparisons. All channels of the bracket trace are included, even for even $n$.

Each query uses a fresh copy of the same input. A query costs one regardless of suffix length. There is no measurement noise unless introduced explicitly. Fixed designs are chosen before observing answers. Adaptive cost is maximum depth. A reusable record must answer **every** allowed suffix, including the empty word. The input permutation is free only where stated. These assumptions give a mathematical oracle. Reading an amplitude with a common phase reference is a separate physical resource.

| Observable | Exact number of future profiles | Profiles at given endpoint permutation | Optimal queries at given permutation |
|---|---:|---:|---|
| Signed Jones | $2^n n!$ | $2^n$ | $n$ for fixed queries or adaptive knot-only queries |
| Intensity | $2^{n-1}n!$ | $2^{n-1}$ | $n-1$, using only two-component links |
| Intensity restricted to knots at given permutation | — | 1 | Cannot recover unrestricted intensity |

A record of the indicated group element attains each unrestricted minimum. It also supports composition on either side. This is a finite quotient of braid words. The many different words in a single class are deliberately indistinguishable.

## 1. The trace and the finite image

Take the real Clifford algebra on $e_j^2=1$, $e_j e_k=-e_k e_j$ for $j\ne k$. In its complexification put $B_j=e_j e_{j+1}$, $E_j=(-1+i B_j)/\sqrt2$. Then $B_j^2=-1$, neighboring $B$'s anticommute and distant ones commute. The projections $P_j=(1-iB_j)/2$ satisfy $P_j P_{j+1}P_j=P_j/2$ by expansion. Thus $E_j=dP_j$ satisfy the Temperley–Lieb relations. Writhe correction sends a positive crossing to
$$
 U_j=(-A^3)^{-1}(A+A^{-1}E_j)=-(1+B_j)/\sqrt2,\qquad
 U_j^{-1}=-(1-B_j)/\sqrt2.
$$
The scalar coefficient $\tau$ in the ordered blade basis is cyclic. For a word $X$ supported on the first $n-1$ generators $e_j$, $\tau(XE_{n-1})=\tau(X)/d$ since the other summand contains $e_n$. With $\tau(1)=1$ these are exactly the normalized bracket closure rules. For completeness, words with no last turn-back lie in the smaller algebra. A pair of last turn-backs sandwiches a smaller word. Inductively that word is a sum of words in the next smaller algebra and products $aE_{n-2}b$ there. Commuting $a,b$ out reduces the pair by $E_{n-1}^2=dE_{n-1}$ or $E_{n-1}E_{n-2}E_{n-1}=E_{n-1}$. Cyclicity then reduces a lone last turn-back. This proves uniqueness. The unlink value therefore gives
$$
 J(b)=d^{n-1}\tau(U_b).
$$
This normalization uses one fewer loop factor than the unnormalized [local Crossing module](../../obelisk-v7/core/ObeliskV6/Fusion/Crossing.lean).

Conjugating $e_j$ by $U_j^{-1}(\cdot)U_j$ sends $e_j$ to $e_{j+1}$ and $e_{j+1}$ to $-e_j$. The image downstairs is all determinant-positive signed permutations $R$. Adjacent swaps generate the permutation and their squares generate the even diagonal sign group. The kernel upstairs is exactly $\{\pm1\}$. An even blade commuting with every vector must be scalar since conjugation by a vector reverses every even blade containing that vector. The products have unit norm under reversion, and $U_1^4=-1$. The pure subgroup upstairs consists of all signed even blades, since $U_j^2=B_j$ and the adjacent pairs form a basis of the even binary vectors. This also proves both counts without counting words.

**Lower bound over every possible encoding.** For two distinct images choose the inverse of the first as suffix. The first response is $d^{n-1}$. A unit Clifford element has coefficient vector of norm one by taking the scalar part of its product with its reverse. A scalar coefficient of +1 forces identity. Magnitude one forces $\pm1$. Hence this suffix separates distinct signed elements, or distinct projective elements for intensity. The stored product gives the attaining decoder. This is the fibre test of [Recovery](../../obelisk-v7/core/Obelisk/Recovery.lean). No finite experimental library is assumed in the lower bound.

## 2. Knot signs form an optimal decoder

If the permutation is given, append a fixed word undoing it. The residual signed element is $s e_D$ with $s=\pm1$ and $D$ even. Write $D=\bigtriangleup_{j:x_j=1}\{j,j+1\}$ uniquely. Now append
$$
 T_\epsilon=\sigma_1^{\epsilon_1}\cdots\sigma_{n-1}^{\epsilon_{n-1}},
 \qquad \epsilon_j=\pm1 .
$$
All closures are knots, since the permutation is an $n$-cycle. Exactly one term of the product expansion cancels $e_D$ to a scalar. The factor $d^{n-1}$ cancels the prefactors. Therefore
$$
 J(s e_D T_\epsilon)=s\,c(D)\prod_j\epsilon_j^{x_j},\qquad
 c(D)=\tau\left(e_D\prod_{j:x_j=1}^{\text{in order}} B_j\right)\in\{\pm1\}.
$$
Take all positive signs once, then flip one exponent at a time. Dividing each changed answer by the reference gives $(-1)^{x_j}$. Reconstruct $D$, compute $c(D)$ and recover $s$. Undo the known correction on the right to answer arbitrary future braids. There are $2^n$ possible residuals. Each knot query has only two answers, so $n$ are required even adaptively.

The signed lower bound also holds for **fixed** designs allowing arbitrary links. Work on the affine space of even vectors D. For each fixed suffix the nonzero support is an affine subspace by the cycle constraints below. If it is proper on the surviving space, retain a hyperplane disjoint from it, or the whole space if support was empty. Charge at most one dimension per such zero answer. Set aside the tests with full support on the surviving space as binary sign tests. After z zero answers at least $2^{n-z}$ signed inputs remain, all remaining tests being binary there. Hence at least n tests were needed. The argument uses the whole list in advance. For adaptive signed queries with arbitrary component counts at general n this proof gives no matching lower bound.

## 3. Cycle parities, link intensities and rank

On the full Clifford algebra, conjugation by $U$ has trace $\det(1+R)$ by the exterior basis. On each blade the diagonal coefficient is a principal minor. Expanding $U$ in even blades on the left and its reverse on the right, unequal blade labels have zero diagonal. A nonempty equal pair acts by conjugation with a nonempty even blade, giving opposite signs on basis subsets differing at an included index, hence zero trace. Only the scalar pair contributes $2^n\tau(U)^2$. Consequently
$$
 I=\tfrac12\det(1+R)=
 \begin{cases}2^{k-1}&\prod_{i\in C}r_i=(-1)^{|C|-1}\text{ for every cycle }C,\\
 0&\text{otherwise.}\end{cases}
$$
Here $R$ sends coordinate $i$ to $r_i$ times coordinate $\pi(i)$ and $k$ counts cycles. Each cycle contributes $1-(-1)^{|C|}\prod r_i$. This proves the two possible intensities for any fixed suffix at fixed permutation. In particular every knot has intensity 1. The undercrossing parity formulation gives the same answer. Self-crossings of a component have parity $|C|-1$, and its undercrossings with the rest count its linking number modulo two. This agrees with [Nikkuni, Lemma 2.1(3)](https://arxiv.org/pdf/1602.02584#page=4).

After cancelling the permutation let the unknown even sign vector be $z$. Choose any nontrivial bipartition $S,S^c$ as the two cycles of the suffix and choose signs making both cycles pass on identity. Such a lift exists by section 1. Then $I=2$ iff $\sum_{i\in S}z_i=0$ modulo two. The complementary constraint is identical. Singletons $1,\ldots,n-1$ suffice and the last sign is forced. This proves optimality against all intensity strategies by binary branching. Even an unlimited intensity record loses the central sign, witnessed by identity versus $\sigma_1^4$. With permutation given and intensity profile already stored, **one signed knot result** is the exact missing bit.

**Linear dimension differs from state count.** Index a matrix by group elements with entries $I(g^{-1}h)$. It is the Gram matrix of all minors of $R$, scaled by $1/2$, by Cauchy–Binet. Complementary minors duplicate one another up to sign since $R\in SO(n)$. These are the only dependencies. For a fixed underlying permutation each minor is a sign character on its input set, up to a constant sign, supported on permutations sending that input set to its output set. Distinct input sets modulo complement have orthogonal characters over even sign flips. Within one input set the output sets have disjoint nonempty supports. Rank is therefore $\tfrac12\sum_k\binom nk^2=\tfrac12\binom{2n}n$. The signed Gram matrix after division by $d^{n-1}$ has rank $2^{n-1}$ because the even blades themselves occur. Thus retaining signs can **double the number of discrete states while lowering linear dimension**. At three strands the dimensions are 10 and 4, respectively.

## 4. What pure suffixes erase

Allow all pure suffixes with unknown input permutation. A profile is specified exactly by the partition of coordinates into cycles and one pass/fail defect per block, with total even parity. Indeed a pure suffix is any even flip. Solutions giving nonzero intensity form a nonempty affine coset. Two coordinates belong to one block iff flipping them together preserves this coset. Any passing flip then reads off the defects. All such partitions and even defects occur. Hence the count is $\sum_k {n\brace k}2^{k-1}$, with Stirling numbers of the second kind. The counts for two, three and four strands are 3, 11 and 47.

Suppose one extra operation buys **all suffixes with a specified transposition permutation**, including all sign choices. Every one of the $\binom n2$ transposition families is necessary and together they suffice. To see necessity, hide just one two-cycle on the omitted pair with all other points fixed. Flip the signs of both members. Every other transposition preserves or merges this block, so the two inputs agree. To attain, split each original cycle by transposing two of its output labels $i,j$. The new cycle containing $i$ follows the original order from $i$ to just before $j$. A singleton there identifies $j$ as the successor of $i$. The singleton sign, divided by the known suffix sign at $j$, recovers the sign leaving $i$. Original singleton signs were already available. This prices whole families, never individual scalar queries.

## 5. Three-strand exact audit

[Exhaustive fixed panels](braid.py) use all 24 suffixes, with the extra central sign redundant for distinguishing signed rows. The four suffixes empty, 1, 2, 12 work for both records. For one through four fixed observations the best counts are 4, 9, 16, 24 for intensity and 7, 21, 46, 48 for signed. [Full adaptive trees](tree.py) recursively try every nonconstant column and require all children to succeed at depth one less. The minima are four and three respectively. [Signed strategy](tree48.json) starts empty, follows a zero with 112, a magnitude 1 or $\sqrt2$ with 12, and stops on magnitude 2. Branch keys encode sign times square. [Intensity strategy](tree24.json) uses ordinary intensity keys. The empty suffix costs a query here.

[Bracket](bracket.py) checks all 576 pairs by exact smoothing modulo $A^8+1$, independently of the Clifford formula. [Spin](signed.py) checks their signs, the signed image sizes through four strands, and the optimal knot construction for every residual through eight strands. [Integer permutation checks](braid.py) compare linking and intensity on every pair through four strands. The ranks in the computation are modulo 1000003. The real rank proof is above.

[Lean](Probe.lean) proves the trace-panel separation on the guarded rotation list, the attained decoder, an explicit square collision, the signed Boolean inverse and necessity, and the continuation criterion for freely added singleton tests. For the last criterion each coordinate may be read in either polarity. It uses `ObeliskSearch.memory_iff` directly. [Axioms](Probe.log) are within the allowed list. The guarded axes are x,y. Relabeling the coordinates by the cyclic shift from the pair of consecutive rotation planes gives those axes, with the multiplication convention adjusted by transpose or word reversal. The exhaustive signed, adaptive and all-size mathematical arguments are outside that Lean file.

