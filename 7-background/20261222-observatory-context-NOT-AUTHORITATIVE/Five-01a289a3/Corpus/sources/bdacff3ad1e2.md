# Order from common questions

Imagine two tests on the same set of preparations. Each divides the preparations into groups according to the answers it gives. **Can you answer the same yes-or-no question using either test alone?** The question must take both values somewhere.

Draw the outcomes of the two tests on opposite sides of a bipartite graph. Join two outcomes whenever some preparation gives them both. This graph is their **pair support**. A common answer must be constant along each edge and hence on each connected component. Conversely any union of components gives a common answer. Two components give one nonconstant binary question up to exchanging yes and no.

Only equality within each test and the alignment of rows across tests are used. One can rename every outcome independently in every column and permute rows together. The [last four results](#the-four-signatures-theorem) even dispense with the generating map.

## The Shared Bit Theorem

Suppose we have all possible reports from $n$ consecutive tests of the following system, with $n\ge2$. A position $y$ is taken modulo one, a test reads $i=\lfloor18y\rfloor$, and the update is $F(y)=9y\bmod1$. Exclude trajectories on a cell boundary at any tested position. Scramble the columns. **Two tests share a nonconstant question exactly when they were consecutive.** Drawing those edges gives a path. Its two traversals are the only possible orders.

**Proof.** Write $18y=i+t$ with $0<t<1$. At a gap of $k\ge1$ steps put $m=9^k$. The new cell is

$$
j=(mi+u)\bmod18,\qquad u=\lfloor mt\rfloor.
$$

All integers from $0$ through $m-1$ occur on open intervals of offsets, and one can avoid every intervening boundary. For $k=1$ the condition is precisely

$$
p(i)=h(j),\qquad p(i)=i\bmod2,\quad h(j)=\lfloor j/9\rfloor .
$$

This gives two disjoint complete bipartite graphs $K_{9,9}$, one per bit. There are 162 allowed pairs. At every larger gap $m\ge81$ and every residue occurs, giving all 324 pairs and one component. Any admissible sequence extends to an actual trajectory. Choose an interior offset at the end and recursively set the preceding offset to $((j\bmod9)+t_{\rm next})/9$. One can extend either end by choosing any compatible neighboring cell. This also shows why the support calculation applies inside any finite window.

Equivalently in this model, join tests if some outcome block of one misses some block of the other. A sparse sample can omit pairs and even split a connected support into several components. The [Lean proof](Formal/README.md#the-shared-bit-theorem) checks the open dynamics, full support, equality query and order characterization.

## The Mirror Theorem

The complete anonymous table admits a reversal, including all higher-order comparisons. Reverse each row and apply the same permutation to each of its entries,

$$
\sigma=(1\ 10)(3\ 12)(5\ 14)(7\ 16).
$$

It exchanges the two questions $p$ and $h$. Thus $p(i)=h(j)$ holds exactly when $p(\sigma j)=h(\sigma i)$. This operation takes allowed histories bijectively to allowed histories, preserves all within-column equalities at the reflected positions, and squares to the identity. Even exact uniform history probabilities below respect this reversal. No rule based solely on these data can select a unique forward endpoint while respecting renaming. [Lean verification](Formal/README.md#the-mirror-theorem)

## The Gap Theorem

Now take an initially uniform position on the circle and suppose exact probabilities are available. The total variation distance between the joint law of any two distinct tests and the product of their marginals determines their integer separation $k$, even when intervening tests are missing.

$$
\delta_k=\frac{1}{2\,9^{k-1}},\qquad
k=1+\log_9 \frac{1}{2\delta_k}.
$$

**Proof.** Within a cell the offset is uniform. Each $u$ above has probability $1/m$, and the updated offset $mt-u$ is again uniform conditional on $u$. Since $m\bmod18=9$, each target receives $(m-9)/18$ whole repetitions of the residues, plus one extra hit precisely for $p(i)=h(j)$. Therefore

$$
T_k(i,j)=\Pr(j\mid i)=\frac{1+(-1)^{p(i)+h(j)}9^{1-k}}{18}.
$$

Every marginal stays uniform. Each row of $T_k$ differs from uniform by $9^{1-k}/18$ in absolute value at every entry. Summing, halving and averaging over initial cells gives the formula. The result uses only joint frequencies between tests and is unchanged by separate outcome permutations.

For consecutive samples, **each allowed history has probability $1/(18\cdot9^{n-1})$**. With successive positive gaps $k_1,\ldots,k_{n-1}$ the probability of a particular history is

$$
\frac1{18}\prod_{s=1}^{n-1} T_{k_s}(i_s,i_{s+1}).
$$

The uniform offset argument applies after conditioning on every earlier sample. The mirror exchanges endpoints and reverses the gaps without changing this weight. The pairwise distances recover an irregular finite schedule up to translation and reversal. Choose a farthest pair and use distances from either member as coordinates. The scale is the stipulated update step. At gaps 1, 2 and 3 the signals are $1/2$, $1/18$ and $1/162$. Exact identifiability says little about statistical precision at long gaps. [Integer checks through gap 33](verify.py)

## The Balanced Probes Theorem

For 33 tests there are two explicit designs with 54 distinct rational starts each. One recovers a path and one recovers a cycle, using only component counts between anonymous tests. Both work with three fixed blocks of 18 preparations, each block showing every outcome once at every test. For this **common block requirement** and this **component criterion**, three blocks are optimal.

| Design | Pairs with two components | Pairs with one component | Recovered structure |
|---|---:|---:|---|
| [Open window](path.json) | 32 | 496 | Path up to reversal |
| [Periodic starts](cycle.json) | 33 | 495 | Cycle up to rotation and reversal |

**Construction.** The [generator](design.py) starts each block with a permutation of 18 cells. Each subsequent permutation matches the old parity to the new half. The cyclic design also matches the final parity to the initial half. Candidate columns must give exactly two components with intended neighbors and one with every other earlier test. The released tables scramble the columns, the rows and each column's report names.

The [independent decoder](verify.py) connects rows that agree in either of two tests and counts components. This computes the same components as the bipartite support graph, since rows correspond to edges and all outcomes occur. The decoder reconstructs the graph before checking the stored order. It then constructs actual rational starts from the witness cells. For the path, start the backward recursion at final offset $1/2$. For a periodic row $i_0,\ldots,i_{32}$, the initial offset has repeating base-nine digits $i_1\bmod9,\ldots,i_{32}\bmod9,i_0\bmod9$. The verifier checks all 33 open positions and the four-wire equality partitions exactly. For the cycle it checks least period 33 as well. [Replay output](verify.log)

**Lower bound.** One block makes each partition discrete. With two common blocks, each test $s$ gives a bijection $A_s$ from the first block to the second matching equal outcomes. On the 36 rows, the two matchings for tests $s,t$ are connected exactly when $A_t^{-1}A_s$ is a single 18-cycle. Such a permutation is odd. Fix orderings of the two blocks. Connectedness requires $A_s$ and $A_t$ to have opposite signs. Choose three pairwise nonadjacent tests in either target graph. Their three matchings would need pairwise opposite signs, which is impossible. This argument makes no claim of optimality for arbitrary panels or other decoders.

## The Four Signatures Theorem

We now start with **an unordered finite table alone**. The rows are distinct records across $n\ge2$ tests. Every test has 18 occupied outcomes. Put a contact between two tests exactly when their support consists of two disjoint copies of $K_{9,9}$. Each contact asks a common binary question dividing the 18 outcomes at each end into two groups of nine. A local signature is the vector of answers an outcome gives to all the incident questions. Complementing an answer does not change the number of signatures.

Suppose the contact graph is connected, no nonconstant binary question is readable from each of three different tests, and every test has at most four local signatures. **The contact graph is a path or a cycle.**

**Proof.** At any test, different incident contacts must give distinct cuts up to complementation. Otherwise the common answer could be read from the center and both neighbors. Two distinct balanced cuts divide the 18 outcomes into four nonempty groups of sizes

$$
\begin{pmatrix}
a&9-a\\
9-a&a
\end{pmatrix},\qquad 1\le a\le8.
$$

A third cut would have to group these four atoms without splitting any. Each atom has size below nine, so a balanced side must use exactly two. The two diagonals have even sums and cannot give nine. Only the original rows and columns remain. Thus each test has degree at most two, and connectedness gives the conclusion. No ordering was supplied.

## The Saturated Path Theorem

Under the preceding hypotheses there are at most $18\cdot9^{n-1}$ records. At equality, the graph is a path and every assignment obeying its contacts occurs. The table then coincides, up to row and outcome renamings along the recovered path, with the complete open $F$ history table **exactly when** each interior test has intersection sizes 4 and 5 for its two incident cuts. The intersection condition is vacuous for two tests.

**Proof.** Choose a spanning tree. There are 18 choices at a root and precisely nine options for each child once its parent's value is fixed. Distinct records inject into these assignments. Equality forces every tree assignment to appear.

If the graph were a cycle, remove an edge to make a spanning path. Any two specified endpoint outcomes can be joined along this path. Match their incident bits and pick the other edge bits arbitrarily. Each interior test realizes all four combinations by the previous argument. Hence the endpoints have full support, contradicting the removed contact. This forces a path.

Orient the path temporarily. Choose either labeling of the first edge's common bit. At each interior test independently choose the outgoing bit's polarity so the intersections of incoming and outgoing answers have sizes $\left(\begin{smallmatrix}5&4\\4&5\end{smallmatrix}\right)$. This is possible exactly for the stated sizes and fixes the next incoming bit. Match the outcomes within these groups bijectively to the cells by half and parity. At the endpoints match only the one required bit. The contact rule now reads $p(i)=h(j)$ throughout, and equality in the count gives the entire history table by the Shared Bit Theorem. Conversely those sizes are precisely the half-by-parity counts of the 18 cells. Neither direction of the path is preferred.

## The Fifth Signature Theorem

Allowing five signatures at one test permits branching even at the full tree count. Use one central test with outcomes carrying the following three answers.

| Answers | Number of central outcomes |
|---|---:|
| 111 | 5 |
| 000 | 1 |
| 100 | 4 |
| 010 | 4 |
| 001 | 4 |

For each central outcome let each of three leaves choose independently any of nine outcomes in the half specified by its bit. Include all choices. Each bit has nine central outcomes of either value, so each center–leaf support consists of two $K_{9,9}$ components. Every two bits exhibit all four combinations, giving full support between any two leaves. Thus no three tests share a nonconstant question. The graph is a three-leaf star with $18\cdot9^3=13{,}122$ distinct records. Each pair of central cuts even has the same 4 and 5 intersection sizes as in the open model. The fifth signature is the decisive change. [Exact enumeration](verify.py)

The static results are written proofs. They characterize a finite comparison structure under explicit hypotheses. They neither prescribe a physical mechanism nor select an arrow of time.

## The Arbitrary Graph Theorem

Drop the contact restrictions and allow arbitrary finite alphabets. Every finite simple graph occurs as the graph that links two tests precisely when both can answer a common nonconstant yes-or-no question.

**Proof.** Give every edge a free bit, and each vertex one private free bit. Take every bit assignment as a row. The test at a vertex returns its incident bits and its private bit. Adjacent vertices read their common edge. Nonadjacent vertices read disjoint variables, so every pair of their outcomes occurs. Their support is connected and they have no such common question. The private bits keep isolated tests nontrivial.

Thus equality alone allows lines, cycles, forks and much more. A particular pattern of equality can force an order. The mere presence of differences cannot.
