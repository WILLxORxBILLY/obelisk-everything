# C · The worst table still needs quadratic memory

## Theorem 5 · Exact bit cost of a family against arbitrary controllers

Return to two occupied letters. A prescription specifies one central return bit for every disjoint pair of actors, on **all** incoming configurations. Count index bits, excluding sign, rounding up when the number of indices is not a power of two. The program and edge settings are unrestricted. For every $n\ge6$ there is an explicit prescription with exact minimum
$$b=\left\lceil \tfrac12\left\lfloor (n-4)^2/4\right\rfloor\right\rceil.$$
The lower bound holds for *all* reversible signed permutations, even arbitrary invertible real matrices with these central square relations. The upper bound uses signed permutations. Consequently the worst signed-permutation cost is $\Theta(n^2)$, between $n^2/8-O(n)$ and $n^2/4+O(n)$. This does not assert the exact worst constant. [Checkpoint 15, Theorem 6](../15/Closure.md) established the larger leading constant within a restricted affine model.

### Why the same target matters

Take two anchor letters $a,b$ and $m=n-2$ remaining letters numbered $1,\ldots,m$. Start at the actual pair $ab$. For an edge $e$ among the remaining letters let $A_e$ be the three-step loop moving $a$ around $a\cup e$ with $b$ fixed. Define $B_f$ moving $b$ around $b\cup f$ with $a$ fixed. For disjoint $e,f$, passing the loops through each other by nine exchanges gives
$$A_e B_f=(-1)^{\sigma(e,f)}B_f A_e.$$
Here $\sigma$ is the sum of the nine requested bits. There is **no** claimed equation when the triangles meet. Every loop acts at the same target, which is essential for multiplying them.

Suppose there are ordered pairs $(e_i,f_i)$, $1\le i\le r$, such that $f_i$ misses every $e_j$ with $j\ge i$, and on these tested positions $\sigma(e_j,f_i)=[i=j]$. Then any realization has $d^2\ge 2^r$. Indeed the $2^r$ products
$$U_x=A_{e_1}^{x_1}\cdots A_{e_r}^{x_r}$$
are linearly independent matrices. For distinct $x,y$, cancel the common prefix in $U_x^{-1}U_y$ and let $i$ be their first difference. Conjugating by $B_{f_i}$ negates the product because it negates exactly the surviving pivot and commutes with every later factor and its inverse. Thus the trace is zero. The diagonal trace is $d$. Pairing a purported linear relation with $U_x^{-1}$ and taking trace proves independence. This is algebra over the reals for counting. No physical trace postulate, orthogonality law or joint measurement was used.

The bound would fail as a general argument if only one initial input had to be handled. The square identity must hold as a map. It is also insufficient to count different products as distinct permutations. The trace argument proves the stronger linear independence that gives an exponential dimension bound.

### A sharp schedule of triangular tests

In increasing order of $j=2,\ldots,m-2$, and inside that by $i=1,\ldots,\min(j-1,m-j-1)$, append
$$e=(j+1,m+1-i),\qquad f=(i,j).$$
Each new test lies strictly to the left of its corresponding edge and all later edges. All $2r$ actor names are distinct. Indeed the endpoint sums on the left are at most $m-1$ and those on the right are greater than $m+2$. The number of entries is
$$r=\sum_j\min(j-1,m-j-1)=\lfloor(m-2)^2/4\rfloor.$$

Even allowing arbitrary letter order this many separated tests is optimal for the triangular method. For any valid such triangular list the $f_i$ must be distinct by the required signs and so must the $e_i$. Order letters by first appearance in the $f$ list, placing unused ones last. When $f_i$ has appeared, every endpoint of $e_i$ is still unseen, since every earlier or equal $f_j$ avoids $e_i$. Thus $\max f_i<\min e_i$ in this order. At any cut $t$, those with $\min e_i\le t$ use different $f$ edges in the first $t-1$ places. The others use different $e$ edges in the last $m-t$ places. Minimize $\binom{t-1}2+\binom{m-t}2$ to get exactly $r$. This optimizes this lower-bound witness, without assuming all controller lower bounds are triangular.

### Matching prescription

In the binary space on $b=\lceil r/2\rceil$ pairs of coordinates, take $r$ distinct coordinate vectors $v_i$ and the corresponding dual vectors $w_i$ under $\beta((x,y),(a,c))=x\cdot c+y\cdot a$. Assign $v_i$ to $e_i$ and $w_i$ to $f_i$. Give every other actor the zero tag, including all actors through $a,b$. Prescribe $\beta$ of the tags on every disjoint pair. Each torus above receives just the contribution of $e_j,f_i$ because its other actors contain an anchor. This is the required triangular table. For realization apply the shift and character from [15](../15/Closure.md) at each tag, reversing by its inverse. Their commutator is precisely $\beta$. The lower bound rounds to the same $b$. The [replay](many.py) tests the schedule and separator count through 44 letters. The proof is for all sizes.

At nine letters the witness uses six loop pairs, 64 linearly independent products and eight indices. The uniform negative request on the same chart uses four indices. At 36 letters the constructed table needs 128 index bits while uniform negative still needs two. These are state bounds, with no bound imposed on the static transition description.

## What this says about Obelisk

The [shared closed-stock example](https://github.com/WILLxORxBILLY/obelisk-everything/blob/562874d68ebe1188b66bd3533fd4e9915302ef62/new/joint-acquisition-frontier/CLOSED-ACTOR-HISTORY-WIDTH-20270101.md#L1-L20) distinguishes target histories behind equal unsigned banks by later rank increments. Its [covariant continuation result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/562874d68ebe1188b66bd3533fd4e9915302ef62/new/joint-acquisition-frontier/COVARIANT-CONTINUATION-MEMORY-20270101.md#L1-L18) transports the comparison subspace with the bank. Here a repeated grade endpoint hides signed actions and the test is a **relation between compositions**. The exact map is the pair of loops, the nine interchanges and the conjugation witness. Replacing those loops with one-step rank increments loses the phase relation. Conversely the large matrix dimension does not make these distinctions into readable ordinary history bits. In particular trace is a proof device. The similar powers of $n$ do not identify the two memory problems.
