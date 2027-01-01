# Why three cheap sweeps cannot implement the trace

## Complete passes

A pass is a contiguous interval in which every token present at the beginning physically reaches the first slot at least once, counting the initial occupant. Track swaps even for equal values. Three successive complete passes may be absorbed into a partition of a cyclic word into three complete pieces by extending intervals. We prove that such trace words require
$$
 2N^2-O(N^{3/2})
$$
path swaps, even allowing reversible linear operations for free at the head of fixed size. The conclusion uses the rank-one displacement of the entire register and invertibility. Merely reaching every input in each of three stages costs only $3\binom N2$.

## The flag calculation

Let $M=N+c$ where $c=7$ for the [lift](Transport.md). Order rows with the head first. Use the standard Bruhat length $\ell(A)$ for invertible binary matrices, with upper triangular operations on both sides. Here are the ingredients so that no group diameter estimate is required.

Scan rows bottom to top, assigning each the leftmost pivot after clearing earlier pivots. The pivot columns in top-to-bottom order form a permutation. Their inversions give $\ell$. The number in the last $i$ rows and first $j$ columns is the rank of that southwest rectangle, invariant under the allowed triangular operations. Upper row operations and column operations reduce to that permutation by clearing above each pivot and to its right. Swapping two adjacent rows can only interchange their assigned columns or leave the list unchanged, by the nested rank test. Consequently $\ell(AB)\le\ell(A)+\ell(B)$ by implementing a triangular-permutation-triangular factorization of $A$ on the left. Inverting the chosen row and column orders gives the opposite variant.

Write $J$ for full reversal and $C_m=\binom m2$. For the complete word matrix $M_*$ on these registers, $\operatorname{rank}(M_*-I)=1$ implies $\ell(M_*)\le2M$. Indeed at most one pivot crosses each diagonal cut in each direction by the southwest rank. Total absolute displacement is at most $2(M-1)$ and dominates inversion count (the standard Kendall versus footrule inequality). Direct proof of the latter is by charging inversion $i<j$, $p_i>p_j$, to $i$ with index $j$ if $p_i\ge j$, and otherwise to $j$ with index $p_i$. The first type fits the rightward displacement and the second the leftward displacement, with no duplicate index at a charged endpoint. Therefore $\ell(JM_*)\ge C_M-2M$ by subadditivity and invariance of length under inverse.

## Pivots have to travel

Consider any one full pass with linear map $A$. Let $h=c+j$ include the first $j$ path slots in an enlarged head, $1\le j<N$. Outside this prefix every operation is a swap, including the boundary. Track pivots with input columns in natural order and rows scanned **from the top**. Their final inversion count in physical order is $C_M-\ell(JA)$. With the two orders reversed it is $C_M-\ell(AJ)$. In either case an internal head operation permutes just the head pivots, and an adjacent swap can only exchange the two corresponding pivots.

Each initially exterior pivot reaches the enlarged prefix at least once. Before that physical wire first enters, its row is the original unit coordinate and its column is absent from every other row. Its assigned pivot follows the wire exactly, regardless of scan order. This argument restarts separately for each pass.

Call a pair exceptional if its pivots are ever together in the enlarged prefix. There are at most $C_h+h k_j$ such pairs where $k_j$ is the number of boundary swaps in this pass. Initially at most $C_h$ pairs are inside and each new entry can create at most $h-1$ more. Every other pair must reverse order at least once outside the prefix. Indeed the initially farther one visits while the nearer is outside. It pays at least two exchanges if the final order is unchanged, one if reversed. Thus if $P_j$ counts swaps on or beyond the boundary,
$$
 P_j\ge C_M+\max\{\ell(JA),\ell(AJ)\}-2(C_h+h k_j).
$$
The entry term is essential because repeated visits can create many new pairs. Treating the head as a single point and ignoring those visits would give an unjustified linear error.

## Absorbing the head cost

For the chronological maps $A,B,C$ use
$$
 JM_*=(JC)(BJ)(JA).
$$
Sum the bounds with these respective length choices and apply the triangle inequality. Write $T$ for total path swaps, $S_j$ for swaps strictly before boundary $j$, $k_j=S_{j+1}-S_j$ now summed across the passes. Then
$$
 T-S_j\ge4C_M-2M-6C_h-2h k_j.
$$
Set $U=4C_M-2M-T$ and $F_j=U+S_j$. Thus
$$
 F_{j+1}\ge(1+1/(2h))F_j-3h/2 .
$$
Divide by the running product of the positive factors starting at $j=1$. The product through $j-1$ is at least $\sqrt{(c+j)/(c+1)}$ by squaring each factor. Since $S_1=0$ and $U+S_N=4C_M-2M$, summing gives
$$
 U\le 4 C_M\sqrt{(c+1)/M}
 +\tfrac32\sqrt{c+1}\sum_{h=c+1}^{M-1}\sqrt h
 =O(\sqrt{c+1}\,M^{3/2}).
$$
This proves the bound. Missing at most $b$ wires per segment costs at most an extra $bM$ exceptional pairs per segment at every boundary. Subtract $6bM$ from $U$ throughout, yielding the same leading coefficient when $b=o(N)$ and $c=o(N)$. In particular for the three exact reversal scans to work with sublinear extra registers and a full rank-one return is impossible. The general bound gives a continuous tradeoff between the missing wires and the head size.

[Flag replay](flags.py) computes both pivot lengths, checks every boundary on 13 constructed words through $N=129$, verifies the full lift, and tests the pass inequality on 300 independently perturbed sweeps. [Results](flaglog.txt). The argument uses ordinary binary rank and adjacent exchanges, with no probability distribution or physical timing.
