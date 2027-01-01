# Tight two-regime guarded-word reduction

Companion to [constructive normal form](GUARDED-WORD-NORMAL-FORM-20270101.md) and [kernel rank](GUARDED-SUBSET-KERNEL-20270101.md), in exactly the latter total-call contract. Let N count all actors plus star, p be initial guard-subset size, and D(N,p) the maximum, over signed terminal actions, of the shortest number of allowed guarded calls representing that action. No fixed quotas, E event, or actual-history preservation. This is not a physical cost model.

**Theorem.** D(N,1)=Θ(N), D(N,N−1)=Θ(N), and D(N,p)=Θ(N²) uniformly for 2≤p≤N−2. Thus ignoring sign changes the worst-case order of executable word length. A canonical equivalent program can be emitted in polynomial time and with length at most
    4 binom(N−1,2) + 7(N−1).
The bounds quantify over actions on every admitted input, not just a single known state.

## Lower bound from four-cycle witnesses

At the endpoints p=1,N−1 the signed kernel vanishes, so permutation sorting gives ≤3(N−1). An N-cycle needs at least N−1 transpositions (each call changes number of permutation cycles by one). Same permutation lower bound applies for every p.

In the interior, take b=2 floor(N/8), four disjoint b-vertex sets A,B,C,D, and parity graph k with exactly the A×B edges. Degrees and edge count even, so k is realized by an identity-permutation loop. In each four-cycle A_i–B_j–C_i–D_j–A_i precisely one k edge is present. The b² cycles are pairwise edge-disjoint (all four sets distinct). By the previous rank theorem every invisible interior parity graph is zero, constant, or of form u_x+u_y+c; each of these has even parity on any four-cycle. So every representing word for this same action has odd swap parity on each of the b² cycles. One call toggles one token pair; at least b² calls are necessary. This proves the uniform quadratic lower bound constructively, no group enumeration.

There is also a sharper counting bound uniform in the interior. Put m=binom(N,2). There are 2^(m−N) possible even parity graphs and the invisible space has dimension at most N−1. Thus there are at least 2^(m−2N+1) distinct identity-grade signed actions. Every action admitting a word of length ≤L has some parity graph of Hamming weight ≤L. The number of all graphs of weight ≤L, even without the cycle constraints, is sum_{j≤L} binom(m,j). For L=floor(m/2−sqrt(m N ln 2))≥0, this sum is at most 2^m exp(−2(m/2−L)^2/m) ≤2^(m−2N). The binomial bound follows by multiplying the generating function by exp(−t j), using cosh(t/2)≤exp(t²/8), and choosing t=4(m/2−L)/m; it is a counting inequality, no physical probability premise. Hence some action needs more than L calls: lower bound m/2−O(N^{3/2}) for every interior p. Unlike the four-cycle construction, this is nonconstructive.

At p=2 (and N−2 by complement symmetry), the parity quotient is injective. A near-complete even graph forces m−O(N) calls: if N is even, delete a perfect matching from the complete graph (remaining degree N−2 and even edge count); if N odd, delete a triangle when necessary to make edge count even. This counts distinct necessary toggles, not time to discover the shortest word.

## Improved construction, no conjugating every four-cycle

Root the triangle decomposition at star. If two triangles have ordinary edges (v,u),(w,u), their sum is the direct eight-call vwvuv wvu (equivalently A B A C A B A C for A=v,B=w,C=u); original-token odd swaps are exactly the four-cycle star-v-u-w-star. No conjugation. Disjoint ordinary edges can be paired via a bridge triangle used twice, costing 16 calls.

Choose spanning trees in each connected component of the ordinary-edge graph of a normalized residual. Assign each nontree edge to one endpoint. Process vertices in tree postorder: pair the assigned or passed edges incident to that vertex. If exactly one remains, pair it with the edge to the parent; if none remains, pass the unused parent edge upward. At each root there is at most one unpaired edge, and one iff that component had odd edge count. Pair those leftovers across components using bridge triangles. If f counts the ordinary edges and o the odd-edge components, the cost is 8 per ordinary adjacent pair and 16 per leftover cross-component pair, i.e. ≤4f+4o. Since f≤binom(N−1,2) and o≤N−1, appending the previous 3(N−1) permutation sorting word yields the advertised bound. This construction is deterministic, spanning-tree and local pairing, not optimum search.

## Exact native benchmark to run next

For N=5,p=2 the signed kernel injects into parity graphs. Exact BFS on (permutation, parity graph) reached 3,840 transformations, diameter **12**. Identity-grade distance histogram: 1 at zero, 12 at eight, 18 at ten, 1 at twelve. The unique most distant identity-grade action toggles all ten pairs; ABCABDCBDACD achieves 12. Since p=2, the latter is a uniform relative sign change, not proof that it can be observed without a reference. The previous canonical compiler had a maximum emitted length 74 in that fixture; the asymptotic theorem is tight but this exact finite optimum leaves substantial constant-factor room.

[Replay](guarded-word-tight-bound.cjs) independently verifies the direct pairing on every even residual through N=7 (16,932 graphs), BFS on the complete 3,840-state original group, and the 12-call control. [Output](guarded-word-tight-bound-replay.json). V8 with strict assert equivalents. No new native or Lean check. Background research supplied the constructive lower bound, improved direct loop compiler and 12-call benchmark; the sharper counting bound and the independent full replay were added here. Verify native equality with shorter wrong controls and distinguish terminal sign from actual retained signed measurement before promoting.
