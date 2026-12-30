# Disjoint fibres in every raw variable order

[Implementation](shift.py) · [Exact encodings and matrices](shift.json) · [Replay log](shift.log) · [Encoding convention](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization)

## 1. A limit on exact transfer

For a disclosed enable circuit $E$, split its **original seed positions** into prefix positions and suffix positions, with assignments $x$ and $y$. Write $S_y=\{x:E(x,y)=1\}$. A set of representative prefixes preserves suffix support if it meets every nonempty $S_y$. A family of actual prefix rows spanning the matrix $(E(x,y))_{x,y}$ over the binary field has this property, since no nonzero column can vanish on the whole spanning set.

**Theorem.** There is a uniform family of explicit circuits, with exactly half the seeds enabled and constant payload 1, of encoded length $H$, such that **every** raw permutation has a cut with at least
$$
 2^{\Omega(H/\log^2 H)}
$$
pairwise disjoint nonempty prefix fibres. This holds at **every** cut whose prefix size lies between one quarter and one third of the seed length. It still applies when consecutive groups of $O(\log H)$ raw positions are processed together, since some group boundary then lies in the interval for all sufficiently large lengths.

Consequently even preserving just the existence of a prefix for each attainable suffix requires this many explicit representatives at the cut. Choosing one witness from each fibre yields an identity submatrix, so the rank bound also applies to exact linear transfer, including factorizations using arbitrary linear combinations instead of actual rows. An algorithm requiring polynomial cut rank at every gate already fails at the final enable gate.

This concerns particular representations and the stated **raw** cuts. A test of support using a compressed nonlinear formula, a different parametrization, or a construction seeking only one valid assignment need not meet these requirements. The all-zero seed solves this family, so a deterministic constant-in-tape complete assignment is available by evaluation. No lower bound on arbitrary dense search follows.

## 2. Construction and density

Let $k\ge 1$, $v=2^k$, and $N=4v+1$. Use the binary de Bruijn graph on $k$-bit strings. Its directed edges shift left and append one bit. Vertex $i$ has predecessors $\lfloor i/2\rfloor$ and $\lfloor i/2\rfloor+v/2$ in binary integer order. Loops are kept.

Each vertex has four raw bits $(a_i,f_{i0},f_{i1},p_i)$, a value, two flags and a parity bit. A local validity predicate $V$ requires both of the following at every vertex.

* $a_i\oplus f_{i0}\oplus f_{i1}\oplus p_i=0$.
* If $f_{ij}=1$ then $a_i$ equals the value of predecessor $j$.

The last raw bit breaks ties and is ignored by $V$. For a full raw seed $X$ let $b=[|X|>2v]$, using Hamming weight. Output
$$ E(X)=b\oplus V(X\oplus b\mathbf1). $$
Complementing the seed toggles $b$ and leaves the argument of $V$ unchanged. Hence $E$ is exactly half dense. An enabled seed certifies its answer relative to the original promise. Different seeds can certify the same answer.

## 3. Two cuts that exhaust all possibilities

Fix any prefix size in $[N/4,N/3]$ and put $r=\lfloor v/(64k)\rfloor$. We give $2^r$ distinct suffixes of weight at most $4r$, each paired with a live completion. **All** completions of those suffixes lie below the weight threshold since $N/3+4r\le 2v$ for $v\ge2$. Thus no prefix can bypass the local tests via the complementary half of $E$. The tie bit is zero in the chosen witnesses. Call a vertex split if the cut separates some of its four bits.

**Many split vertices.** Suppose at least $v/(32k)$ vertices are split. At each pick a nonparity bit opposite the parity bit across the cut. By pigeonhole, $r$ vertices can be selected where these choices are all value bits or all flags. Start from all zeros. For each selected vertex set the chosen bit and its parity bit equal to one independent label bit. All labels give valid assignments since either all flags vanish or all values vanish. At a differing label position the suffix contribution to the local parity changes. Every satisfying prefix has to compensate on its side. No prefix can satisfy both suffixes, even using different values of all its other bits.

**Few split vertices.** Otherwise let $A$ consist of vertices lying entirely in the prefix. Counting prefix bits, including at most one tie bit and at most three bits per split vertex, gives $1/5\le\alpha=|A|/v\le1/2$. For independent uniform vertices $u,w$ follow the $k$ shifts that append the successive bits of $w$ to $u$. Each step is marginally a uniform directed edge, since the current vertex consists of $k$ independent uniform bits and the next appended bit is fresh. If $u\in A$ and $w\notin A$, some edge crosses from $A$ to its complement. Hence the number $B$ of such directed edges satisfies
$$ kB/(2v)\ge\alpha(1-\alpha)\ge2/15. $$
Discard the fewer than $2v/(32k)$ edges ending at split vertices. All remaining endpoints on the far side lie entirely in the suffix. Greedy matching finds at least $r$ disjoint edges, since each choice removes at most four edges by the two outdegrees and indegrees at its respective ends.

On each chosen edge set both endpoint values to one independent label bit. Activate the suffix flag pointing to the prefix predecessor. Set every other flag and all other values to zero. Fill parity bits as required. Each pair contributes at most four ones. The suffix flag forces the prefix endpoint's value to equal the suffix label in **any** satisfying completion. Distinct labels again require disjoint prefix fibres.

These cases establish the result for every cut, without any assumption about the efficiency of choosing the order.

## 4. Gate and bit costs

Put $K=k+2$ and sum the $2^K=4v$ vertex bits by a balanced binary tree. At level $j=1,\ldots,K$, use $j$ full adders on each of $2^{K-j}$ pairs with carry initialized to zero, retaining all gates. Thus $F=8v-K-2$ full adders are used. Each takes three XORs and two ANDs by forming $p=x\oplus y$, $p\oplus c$ and $(xy)\oplus(pc)$. If the sum bits are $z_0,\ldots,z_K$ and the tie bit is $u$, compute
$$ b=z_K\lor\big(z_{K-1}\land(u\lor z_0\lor\cdots\lor z_{K-2})\big). $$
Use one XOR per normalized vertex bit, five per vertex for the validity tests, and one for the final toggle. There are $K$ OR gates, each implemented as one AND and three NOTs in the explicit circuit. Each vertex uses two flag products and three final complements. Conjoin all $3v$ validity bits with $3v-1$ ANDs. In the affine bank, XOR and NOT are free and OR uses one product. The resulting XOR count and paid-product upper bound are
$$ Q=3F+9v+1,\qquad P=2F+K+5v. $$
This is a construction cost. No optimality claim is needed. The [binary circuit encoder](../replace/examples.py) uses three AND and four NOT gates per XOR. The resulting AND and NOT counts are $A=3Q+P$, $T=4Q+3K+3v$.

With $g(s)=2\lfloor\log_2 s\rfloor+1$ and $w=\lceil\log_2(N+2+A+T)\rceil$ the exact circuit length is
$$ H=g(N+1)+g(A+1)+g(T+1)+g(2)+A+T+(2A+T+2)w . $$
The tagged CNF has $n=N+3+A+T$ variables, clause multiplicities $(m_1,m_2,m_3)=(3,2A+2T+2,A)$, $c=\sum m_j$ clauses and length
$$ L=g(n)+1+g(c+1)+\sum_{j=1}^3m_j\big(g(j+1)+j(1+\lceil\log_2 n\rceil)\big). $$
Each enabled seed gives a unique gate extension with prefix 1. No seed enables prefix 0. Both $H$ and $L$ are $\Theta(vk)$, proving the claimed exponent. The cut statement applies to the seed coordinates, without introducing any cuts through gate variables.

## 5. Finite checks and the approximation boundary

Run `python3 -IB shift.py | diff -u shift.log -` with pipefail enabled. Use `--write` to regenerate [shift.json](shift.json). The script checks all 512 seeds at $k=1$. At $k=3$ it constructs both kinds of cuts on 33 raw bits. Each deliberately exhibits **two** label positions, stronger at that particular cut than the asymptotic floor bound. Four selected suffixes in each test give a $4\times4$ identity with four selected prefix rows. Exhausting **all 512** prefix assignments per suffix gives fibre sizes $(2,2,2,2)$ for the split cut and $(32,8,8,2)$ for the matched cut, with pairwise disjoint supports in each test. The saved input has 32,747 circuit bits and 139,601 CNF bits in 4,708 clauses. Its 64 tagged seed fixtures include both successful and failed combinations and their complements. The larger sizes are calculated symbolically.

For comparison, allow some originally successful pairs to lose their suffix support. For every circuit and cut write $p_y=\Pr_x[E(x,y)=1]$. The expected mass of original successful pairs whose suffix is missed by $j\ge1$ independent uniform prefixes is
$$ \mathbb E_y p_y(1-p_y)^j\le j^j/(j+1)^{j+1}\le 1/(j+1). $$
The scalar maximum occurs at $p_y=1/(j+1)$. Thus polynomially many representatives suffice **existentially at a cut** to lose at most an inverse polynomial fraction of all raw pairs. This neither controls every suffix nor gives an efficient deterministic rule for choosing those representatives across a circuit.
