# B · Acquire once, answer locally

The binary variables are the side bits $s_{ij,k}$. A face reads
$$q_{ij,kl}=s_{ij,k}+s_{ij,l}+s_{kl,i}+s_{kl,j}.$$
The same results apply after subtracting any fixed, known commutator table. Unknown transports outside this promise need their own test. Here a query to the record returns one addressed bit. Addresses, the requested face and program are public. The record is static, with arbitrary encoding and no hidden per-world advice. All cases must be correct. Every count is worst-case unless explicitly summed over requests.

## Theorem 3 · Sharp recovery under failures

For $n\ge6$ any one missing face takes exactly **eight** other direct face reads to recover. There are exactly $n-4$ mutually disjoint repair sets attainable per face. The minimum distance is $n-3$ and the sharp adversarial region for recovering the whole table is
$$2t+e<n-3$$
for $t$ errors and $e$ erasures. At five letters repair takes fourteen reads with one set. At four each erased face is lost.

**Proof.** A linear dependence is a selection of faces with even incidence at every side. For each active actor its partner graph on the other letters has every degree even, hence contains at least three edges. The graph of active actors on the letters has minimum positive degree two because each active edge belongs to such a partner graph. At least five letters occur. On five, each partner graph must be the full remaining triangle. Connectivity of the disjoint-pair graph forces all fifteen faces. On at least six, there are at least six active actors and hence nine faces. Equality forces six active actors on six letters, all degree two, and every partner graph a triangle. Thus precisely two disjoint triangles occur. Conversely that torus works. If an adaptive recovery on the zero transcript reads fewer positions, the target row lies outside their span. An element of their common kernel changing that row gives the same transcript. This excludes nonlinear postprocessing too.

For $ij,kl$ list the $n-4$ unused letters cyclically. For each $p$ take triangles $ijp,klp'$ with $p'$ the cyclic successor. Outside the requested face, every entry uses at least one extra letter on a side identifiable by its intersection with $ij$ or $kl$. That extra and its side determine the chosen torus. The eight-element sets are therefore disjoint. Flipping just $s_{ij,k}$ changes the target and $n-4$ others. Each repair must use one of those others. The same construction attains distance $n-3$. For the reverse bound, every changed face forces at least one further changed face on adjoining *each* outside letter by five-letter parity. Those witnesses are distinct.

Vote using the direct answer and each separate repair. Each bad position spoils at most one vote for this target, and each erasure loses at most one. A strict majority survives as stated. At the boundary erase up to $e$ disagreements of a minimum pair and split the rest between the two possible worlds. No decoder can always succeed. This is redundancy in the complete table. An independent acquisition basis of $R$ bits by itself tolerates no single lost bit.

## Theorem 4 · Simultaneous optimum for perfect storage

The optimal direct calls and retained bits both equal $R=D-(n-1)^2$. At this width the minimum sum of bit probes over one query of each face from a fixed word, starting afresh for each, is $R(n-3)$. Among records attaining that sum on every word, the minimum worst depth is shown below. The depth bound also holds without the sum constraint except possibly at eight.

| Letters | Faces | Required bits | Total probes | Worst | Independent repairs |
|---|---:|---:|---:|---:|---:|
| 4 | 3 | 3 | 3 | 1 | 0 |
| 5 | 15 | 14 | 28 | 2 | 1 |
| 6 | 45 | 35 | 105 | 3 | 2 |
| 7 | 105 | 69 | 276 | 3 | 3 |
| 8 | 210 | 119 | 595 | 4 | 4 |
| 9 | 378 | 188 | 1128 | 4 | 5 |
| $n\ge10$ | $3\binom n4$ | $R$ | $R(n-3)$ | 4 | $n-4$ |

**Explicit compiler.** Acquire all faces through 0, then the tree readings below. For a nonroot face $ij,kl$ XOR away $q_{0k,ij},q_{0l,ij},q_{0i,kl},q_{0j,kl}$. The result is
$$h_{ik}+h_{il}+h_{jk}+h_{jl},\qquad h_{ij}=s_{0i,j}+s_{0j,i}.$$
Vertex cuts and the all-ones vector do not change rectangles. Normalize the edges incident on 1 to zero by vertex cuts, then $h_{23}=0$ by toggling all edges away from 1 if needed. List pairs on $2,\ldots,n-1$ rooted at 23. Parent of $2j$ for $j>3$ is 23, and parent of $ij$ for $i>2$ is $2i$. If child and parent are $kx,ky$, take the extra face $1k,xy$. Its residual is their difference. Hence all normalized values follow. The count is $3\binom{n-1}3+\binom{n-2}2-1=R$.

Write a representative side list by setting $s_{ij,0}=0$, $s_{0i,j}=h_{ij}$ for $i<j$ and zero for $i>j$, then
$$s_{ij,k}=q_{0k,ij}+s_{0k,i}+s_{0k,j}\quad (i,j,k\ne0).$$
It reproduces the root and all residuals. Exactly $R$ slots are free. The panel and compiler need $O(n^3)$ word operations with direct indexing, ignoring diagnostic enumeration. Every face now uses at most four reads and only XOR. Every slot contributes to $n-3$ faces. This attains the total. At four use independent private sides. At five use sides along a Hamiltonian path of the face dual, generating all even words with at most two reads. At six and seven use the explicitly selected column bases in [design](force.py). The [data](data.json) give the retained side indices and decoder rows. Elimination checks that the same acquisition panel determines these representations. The dense verification computation is separate from the general compiler.

**Nonlinear converse.** By Theorem 1 there are $2^R$ words. A minimal record uses each binary string exactly once, even if the original worlds have multiplicity. At any such word each of its $R$ Hamming neighbours changes at least $n-3$ answers. On every changed query the path at the given word must inspect the differing bit. Sum the requirements. This proves the total and forces worst depth at least $\lceil4R/D\rceil$, sufficient except at eight and nine.

For $n\ge6$ every word of weight $n-3$ is a single-side column. Indeed every letter occurs by five-letter parity. Deleting a letter either kills all faces or leaves at least $n-4$ by distance on the smaller chart. Thus every letter has frequency $n-3$ or one. Counting $4(n-3)$ incidences gives exactly three common letters. Write one face as $ab,cp$ with $a,b,c$ common. For any other extension $q$ choose spare $r$. The torus $abr,cpq$ has only one other possible supporting face, $ab,cq$. Thus the actor and spectator really are fixed.

At nine all weights are even by summing the five-letter checks, each face occurring five times. At depth three the slack is $3\cdot378-1128=6$. At least 185 neighbours must be distinct minimum columns. Write $t_a$ for the number on actor $a$. Each pair on one actor uses a single common face. At most three of the four slots there can be needed, so it cannot contain two such pairs. Hence $\sum_a\binom{t_a}2\le378$, but even the balanced split of 185 over 36 gives 385.

At eight with the minimum sum, all neighbours are minimum columns. Depth three would require the 49 omitted sides to hit every face. The [finite exclusion](cover.cpp) uses deletion. From a cover of size $c$ on $n$ letters some deletion leaves a cover of size at most $\lfloor c(n-3)/n\rfloor$, since each side uses three letters. The caps are $49,30,17,8$ down to five, where at least eight are needed. Enumerate those eight-subsets and quotient by letter permutations, sorting degrees and testing every tie permutation. Grow each representative by a new letter $v$. Choose the subset of old actors $T$ with spectator $v$ and a spectator mask $Q_i$ for each new actor $vi$. For every old $jk$ disjoint from $vi$, require $jk\in T$ whenever the old side $(jk,i)$ is absent and $Q_i$ misses both $j,k$. These are all new conditions. Minimum mask sizes for fixed $T$ give a safe budget prune. The [log](cover.log) gives 960, 108, 3 and 0 accepted extensions before quotient and 11, 29, 2 and 0 after. This is a finite computer-assisted step. At eight, without the total constraint, the depth interval remains 3 to 4.

**Composition boundary.** Arbitrarily repeated face requests and their XORs cost no further permanent bits. For arbitrary binary closed walks on the transition graph the exact dimension instead is $D-\binom n2+1$. Vertex potentials vanish on every loop, and a spanning tree kills just these potentials, leaving each chord separately testable. Thus $\binom n2-n+2$ further independent loop bits are necessary and sufficient given the face record. They cannot be obtained by repeating face queries. For example the nine-letter record expands from 188 to 217. This is a strict continuation obstruction on the same sides.
