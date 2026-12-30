# 01 · The exact toggle theorem

## The price and its inputs

Continue [Report 09, Theorem 5](../report-09/05-toggle.md) at b2c4c0b6. Load one of $n\ge1$ possible cases $i$ and a bit $b$ into a finite-dimensional system. The supplied binary table $Q$ has $n$ independent rows over $\mathbb F_2$. In the basic version it is the identity. Every word in its columns is legal, including the empty word. The required final bit is $b\oplus\bigoplus_{a\in w}Q_{ia}$ with multiplicities. Cost is **total Hilbert dimension**. Arbitrary mixed preparations, one fixed unitary per column and one common binary POVM at the end are allowed. There is no intermediate read, reset, released outcome, decoder copy of the calls, accessible case, shared lottery, clock or uncharged direct-sum label. The target bias $\beta=1-2e$ is a worst-case lower bound on the signed expectation for each case, bit and word. The converse only needs $b=0$. This prices post-loading operation. Constructing the loader from earlier events and compiling a prescribed gate library are separate obligations.

### Theorem 1

For $0<\beta\le1/\sqrt2$ the minimum is $2\lceil n/2\rceil$ by Report 09. At $\beta=1$ it is $2n$. For every $1/\sqrt2<\beta<1$ put

$$
 p=\beta^2,\qquad q=1-p,\qquad r=\lceil 1/q\rceil \quad(r\ge3).
$$

Use the following **finite list of ordinary trees**. In a tree $\tau$ with $j$ edges put an integer $s_v$ at each vertex of degree $d_v$. Leaves have zero. All other vertices satisfy
$$
 1\le s_v,\qquad r-1\le (d_v-1)/s_v,\qquad s_v\le qd_v .
$$
Set $h_v=d_v-s_v$. The test number $B(\tau,s)$ is the explicit real algebraic number of [02](02-algebra.md). It depends just on the tree and integers, and can be tabulated before the challenge or bias is supplied. For a single edge it is one. Compute
$$
 C(0)=0,\qquad
 C(m)=\max_{\substack{1\le j\le m,\ \tau,s\ {\rm as\ above}\\ B(\tau,s)\ge\beta}}
 \left(C(m-j)+\sum_v s_v\right).
$$

Then the exact answer for all $n$ is

$$
 \boxed{\displaystyle D_Q(n,\beta)=2n-C(n).}
$$

This is an algebraic recurrence, with no search over dimensions, groups, word lengths or infinite-precision controls. Chapter 02 gives a finite integer polynomial and root-selection rule even for the difficult entries. Its complexity can be very large. Chapter 03 eliminates the algebraic step on whole families of parameters. In particular
$$
 \boxed{D_Q(n,\sqrt{1-1/r})=2n-\lfloor 2n/(2r-1)\rfloor,\quad r\ge3.}
$$
For $n=7$, the three-dimension saving ends exactly at $\beta=\sqrt{9/14}$. This breakpoint lies strictly between adjacent counting thresholds. One cannot simply round a trace bound.

**Structural conclusion.** Above $1/\sqrt2$ there is always an optimum with commuting self-adjoint involutions, pure preparations and a single common contraction as readout. The arbitrary implementation in the lower bound can have noncommuting unitaries of infinite order. The change at the boundary matters. For instance two independent toggles fit one qubit at equality by the Pauli construction, whereas every strictly higher bias needs four dimensions.

## Proof

### 1. Keep just what repetition forces

Let $G$ be the closure in $U(D)$ of the physical positive words with identity. This compact semigroup is a group. Differences of powers approaching the same limit give positive powers tending to the identity, hence the inverse is a limit of nonnegative powers. This argument adds no inverse inputs. Two words in different parity classes cannot have a common limit along sequences, since the same prepared density would have limiting expectation at least $\beta$ and at most $-\beta$. The finitely many closed classes are therefore disjoint and open in $G$. Concatenation and full row rank give a continuous surjection $G\to\mathbb F_2^n$. Its coordinate sign characters $\chi_i$ are independent.

Write $O=M_0-M_1$ for the terminal Hermitian contraction. With normalized Haar measure,
$$
 A_i=\int_G\chi_i(g)U_g^* O U_g\,dg
$$
has norm at least $\beta$, by the expectation on case $i$, bit zero. Conjugation by $g$ sends it to $\chi_i(g)A_i$. This is an orthogonal projection of $O$ in Hilbert–Schmidt space, computed separately in each block below. The averaging is for the converse only.

Decompose the given space into isotypic blocks $V_v\otimes\mathbb C^{h_v}$, with pairwise inequivalent irreducibles $V_v$. Write $l=\dim V_v$ within a twist orbit of the characters. The block $(v,w)$ of $A_i$ vanishes unless $V_v\simeq\chi_i V_w$. In that case it is a fixed unitary intertwiner tensored with a multiplicity matrix, by Schur's lemma. For fixed $i$, twisting permutes irreducible classes with period at most two. Hence $A_i$ has at most one nonzero block in each block row and column. Its norm is the maximum individual block norm, including diagonal blocks.

Assign **one** attaining undirected pair or loop to each $i$. This assignment spends no space in the experiment. It locates a necessary part of the original readout. At a vertex $v$ with $a_v$ assigned nonloop incidences and $b_v$ loops,
$$
 l h_v\ \ge\ \sum_w\|O_{vw}\|_{\rm HS}^2
 \ \ge\ l p(a_v+b_v).
$$
Indeed $OO^*\le I$ and distinct sign projections are orthogonal even inside the same block. An attaining block has squared Hilbert–Schmidt norm at least $l p$. Off-diagonal edges count once at each end. Loops count just once.

### 2. Why a higher-dimensional irreducible cannot lower the answer

In one twist orbit let $m$ and $b'$ count its assigned nonloops and loops. Summing gives $\sum h_v\ge p(2m+b')$. For $l\ge4$, the charged dimension $l\sum h_v$ is at least $2(m+b')$. For odd $l$, a nontrivial sign cannot stabilize an irreducible, by taking determinants. Thus $l=3$ is also covered.

For $l=2$, all stabilizers in this orbit agree since the twist group is abelian. There are at most four stabilizing characters, as distinct ones give linearly independent eigenoperators in the four-dimensional endomorphism space. Independence gives $b'\le2$. If the orbit is used then
$$
 \sum h_v>m+b'/2,\qquad \sum h_v\ge m+b'
$$
by integrality. Such an orbit also costs at least two dimensions per assigned case. Replace its assigned cases by individual two-dimensional exact toggles. This proves the claimed reduction without a restriction on the initial dimension or a classical control flag.

### 3. Why the remaining diagram is a forest

For $l=1$ there are no loops and no parallel edges. The ratio of endpoint characters on an assigned pair is precisely $\chi_i$. A cycle would multiply a nonempty set of the independent signs to the identity. Thus the graph is a forest. On an assigned pair the entire block of $O$ transforms by its indicated sign, so its norm is at least $\beta$.

In each tree separate the two vertex colors, denoted $A,B$. The rectangular compression $K=O_{A,B}$ is a contraction from the $B$ sum to the $A$ sum. Its edge blocks satisfy
$$
 \|K_{vw}\|\ge\beta .
$$
Every nonedge block is **free**. Deleting them can increase the operator norm. Separate trees can be compressed and treated independently.

At every vertex take the span of one chosen unit singular vector for each incident edge on that side. Compression to these spans preserves the witnessing matrix elements. Thus $h_v\le d_v$ can be assumed. If $h_v=d_v$ at an internal vertex, split the tree there into branches with one copy of the vertex per branch, each copy a one-dimensional leaf using just the chosen line. Each branch inherits a contraction by separate compression. Their direct sum costs the same at the split vertex, even if the original lines were nonorthogonal. This is a redesign, not a simultaneous measurement of the lines. Repeat until only leaves have $h_v=d_v$. On all remaining internal vertices $s_v=d_v-h_v\le q d_v$ by the block row inequality. Since $1/q>r-1$, the stated integer degree bound follows. This gives precisely the finite list in the theorem.

### 4. One compiler, including the common read

Conversely take such a tree with contraction $K$ satisfying every edge inequality. Give the root binary label zero in $\mathbb F_2^n$. Along the edge for case $i$ change the label by the $i$th basis vector. This is consistent because there is a unique path. A call $a$ multiplies the whole vertex summand $v$ by $(-1)^{\langle z_v,Q_{\cdot a}\rangle}$. All these actions are commuting unitary involutions. A different tree may start again at zero. No root or tree name is passed to the decoder.

Choose unit vectors $x_i,y_i$ in the two endpoint summands with $\langle x_i,Ky_i\rangle\ge\beta$ real. Load
$$
 (x_i\oplus (-1)^b y_i)/\sqrt2,
 \qquad O=\begin{pmatrix}0&K\\K^*&0\end{pmatrix},
 \qquad M_{0,1}=(I\pm O)/2.
$$
Only the relative sign across that edge affects the read. After every word it is exactly the required sign, with expectation magnitude at least $\beta$. This uses no action after the final read, no shared random seed and no program measurement. Combine the trees by direct sum, charging all dimensions. The cost of a tree is $\sum h_v=2j-\sum s_v$. Maximizing total savings gives the recurrence, both necessity and sufficiency. At zero error the block inequalities leave no savings, as also follows by orthogonality.

### What was stripped

The full-row-rank and all-word hypotheses enter in Step 1. A repeated row can use the same program, and a bounded set of words need not give a compact group quotient. The common read enters in the single contraction in Step 3. An intermediate answer that feeds a later controller changes the model. The temporary ambient space used to prove a Gram inequality in Chapter 03 is never carried by this implementation. The theorem uses no extra physical or language primitive.
