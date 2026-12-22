# Square products, signs of coefficients and trace length

## The two kinds of sign

Let $r\ge3$ be odd. Put $M=2^{r-1}$ and $N=Mr$. One incidence component is a binary $r$-cube. Its even vertices are sites $i$, its odd vertices are centers $j$, and $B_j$ is the set of neighboring sites. Deleting one coordinate identifies either side with the $(r-1)$-cube, on which a star is a closed radius-one ball. The [real gauge](../README.md) has
$$
 P_{ij}=X_i\prod_{u\in B_j\setminus\{i\}} Z_u,
 \qquad K=\sum_{i\sim j}\sigma_{ij} P_{ij},\qquad \sigma_{ij}\in\{1,-1\}.
$$
Use the normalized trace $\tau=2^{-M}\operatorname{Tr}$. One sign comes from $\sigma$, the other from operator order.

Read a word in order of application. Its row parity is $a$, its column parity is $b$. Its bit displacement is $a$ and its binary phase mask is $A b+a$, where $A$ is the site-by-center star matrix. Over the binary field $A^T A=I$ because distinct centers have zero or two common neighbors and $r$ is odd. Thus a trace return requires and suffices that $a=b=0$. In that case its contribution is
$$
 (-1)^{\sum_{s<t}1_{i_s\in B_{j_t}\setminus\{i_t\}}}
 \prod_e\sigma_e^{n_e}.
$$
The first sign counts which previously flipped sites the next phase sees. The second depends on the set of odd-multiplicity edges, an even subgraph that splits into closed walks. Swapping two consecutive directions on a walk changes its sign by the corresponding square product. Sorting equal directions together then deleting backtracks expresses every walk sign as a product of faces.

[Probe.lean](Probe.lean) proves the stronger gauge statement over any additive abelian group for oriented labels. In $\mathbb Z/2$ reversal has no effect. For two fields with identical square readings subtract them. Once the potential is correct on a set of directions, the residual in a new direction is unchanged along all old directions by the square equation. Add that residual to the potential on the one-side of the new bit. All directions are integrated after one pass. The potential telescopes on any walk, proving equality on all loops. Conversely each square is itself a loop. The recovery theorem requires exactly this separation of attained signatures.

## Sixth moment of the quantum operator

For each face write $q_F=\prod_{e\in F}\sigma_e$. Write $Q=\sum_F q_F$ and $L=\sum_{\{F,G\}:|F\cap G|=1}q_Fq_G$ with faces treated as edge sets. Let $C_j$ denote the mean of $\tau K^j$ over independent fair signs. Then
$$
 \tau K^4=C_4+24Q,\qquad
 \boxed{\tau K^6=C_6+\left(360N-960[(r-1)(r-2)+1]\right)Q+96L.}
$$

The constant is precisely the contribution with all edge multiplicities even. At order four the only other possibility is a square. All its operators commute and their product is identity. For instance the $X$ factors at a given row occur twice, and the columns occur twice. Moving the $X$ factors to the front in cyclic order produces an even sign. At order six the odd support is either a square or a six-cycle.

* For a fixed square insert two occurrences of one edge $e$ into its four distinct letters. Two incidence operators anticommute exactly when one of the two crossed incidences holds. If $e$ belongs to the square there are $6!/3!=120$ orders, all positive. Otherwise it anticommutes with zero or two square letters. To see this, outside the face each endpoint can touch at most one vertex of the face. An inside endpoint touches both opposite vertices. In the four comparisons count the exclusive-or of the two adjacency indicators. There are two negative comparisons precisely when an endpoint outside the square touches the square. There are $4(r-2)$ edges leaving it. At the $4(r-2)$ exterior neighbors there are $r-1$ remaining edges each, with $4(r-2)$ edges counted twice, those parallel to the face inside the translated copies. Thus $4(r-2)(r-1)$ edges have two negative comparisons. In that case the relative order of the two extra letters and the two anticommuting square letters gives four positive interlacings and two negative, for net $360/3=120$. With no negative comparisons the net is $360$. Adding gives the coefficient of $Q$.
* A simple six-cycle uses exactly three directions twice, so lies in a unique three-cube. It omits an even and an odd vertex. If the omissions are neighbors there is one chord, and the edge set is a symmetric difference of two faces sharing that chord. If they are antipodes the cycle is induced. Each shape has only one type up to isometry and side exchange. Side exchange preserves all return signs, since transposing the crossed incidences reverses application order in the $iZ_i X_{B_j}$ representation and scalar returns are real. Alternatively for a simple cycle the same-row exclusions in the displayed phase count contribute exactly half the length, independent of order. The two shapes give $408-312=96$ and $360-360=0$, respectively.

The coefficient of $Q$ is positive at $r=3$ and remains positive for $r\ge4$ (use $2^{r-1}\ge 2(r-1)$ and check $r=4$ separately or double the exponential while the quadratic grows by less than two from $r=4$). Both terms are simultaneously maximal at all-positive flux. Thus **the sixth moment is maximal exactly for flat signings**. This does not establish the same assertion for the spectral norm.

For $r=3$, exact enumeration gives $C_4=312,C_6=9888$. There are 32 allowed face patterns. The signs multiply to one and every even negative subset occurs. A count of two negatives loses one bit, namely whether they are opposite. Four negatives give the complementary problem. The resulting six observed moment pairs are in [witness.txt](witness.txt). These six classes completely determine the spectrum up to the symmetries used here. Cube isometries permute the three pairs of opposite faces and swap members independently. Even-parity translations and permutations preserve the two parts. Exchanging parts is also allowed for spectral comparison. In the original $iZ_i X_{B_j}$ form the two Pauli lists are interchanged by a binary change of basis and Hadamards since $A$ is invertible. Explicitly with the symmetric deleted-coordinate identification, the unitary $|x\rangle\mapsto 2^{-M/2}\sum_y(-1)^{x^TAy}|y\rangle$ interchanges $Z_i$ and $X_{B_i}$ because $A^2=I$. The exchange reverses the sign of the Hamiltonian, and conjugation by the product of all real-gauge $Z$'s also reverses it. Row and column sign changes are Pauli conjugations. [verify.py](verify.py) checks the six orbits against the pair of moments.

## A negative coefficient at macroscopic lengths

Use the ten directions $0102010323$ on the four-cube starting at zero, numbering bits from zero. The ten distinct edges are given in [Packed.lean](Packed.lean). The boundary is the symmetric difference of four faces written as (base vertex, first direction, second direction),
$$
 (0,0,1),\quad(0,1,2),\quad(0,2,3),\quad(4,0,1).
$$
[verify.py](verify.py) exhausts smaller tilings. In $\tau K^{10}$ a monomial with precisely this odd support must use each specified edge once. The signed sum is
$$
 1,810,560-1,818,240=-7,680 .
$$
In particular positivity of every square coefficient at order four does not extend to coefficientwise positivity of all return moments. These are Fourier coefficients on the original independent edge signs. Two tilings with the same boundary give the same character.

For the kernel calculation use a base $2^{24}$ digit at each subset of the listed edges. The two tables count orders with each sign. Initially only the empty subset has a positive count. To append edge $k=(x,y)$, mask off subsets containing it and swap positive and negative counts exactly where the number of prior rows $a\ne x$ with $a\sim y$ is odd. Shift by $24\cdot 2^k$ bits and add over $k$. The mask of absent $k$ is the quotient $(2^{24\cdot 2^n}-1)/(2^{24\cdot 2^k}+1)$, which alternates runs of ones and zeros from the low end. No digit can overflow, as $10!<2^{24}$. [Packed.lean](Packed.lean) checks the two tables' terminal entries by kernel reduction. The digit interpretation is a written induction. [witness.py](witness.py) independently computes ordinary subset sums and compares to [cycles.py](cycles.py) in the imaginary gauge. Core operator receipts check two individual opposite signs.

**Extension.** In a larger cube reserve that ten-cycle and a six-cycle with one chord translated by mask $48$, so no cross incidence joins them. For the other blocks use squares in bits 0 and 1 whose remaining $r-2$ bits have even parity. Different squares have mutual distance at least two. Omit those meeting the closed neighborhood of a reserved vertex. At least $M/4-16(r+1)$ remain. Pick any $j$ of them. With or without the extra six-cycle, the support size is $m=10+4j+6b$ for $b\in\{0,1\}$. At moment order $m$ its coefficient is
$$
 m!\frac{-7680}{10!}\left(\frac{96}{6!}\right)^b
 \left(\frac{24}{4!}\right)^j<0.
$$
Indeed interleaving two blocks creates no additional crossings, hence the multinomial factor. Thus for any fixed $0<\gamma<1$, for all large odd $r$, every even order from 16 through $\gamma M$ has some negative coefficient. [Packing checks](pack.txt). This controls signs, not the size of a normalized advantage.

## Why raw signed traces still require long returns

For **every** signing write $\lambda=\|K\|>0$ and $T_{2k}=(\operatorname{Tr}K^{2k})^{1/(2k)}$ with the **unnormalized** trace. Let $U$ be a radius-$j$ ball in the deleted-coordinate cube. Write $u=|U|/M$ and $v$ for the fraction of centers whose entire star lies in $U$. For $j<r-1$ these are exactly the radius-$(j-1)$ centers. Then
$$
 \boxed{ T_{2k}/\lambda \ge v\,2^{(1-u)M/(2k)}.}
$$

Pick a top eigenvector, using the spectrum's sign symmetry. Restrict its density matrix to a translate of $U$ and tensor with the maximally mixed state outside. A term is retained precisely when its whole star lies inside, since each exterior Pauli has trace zero. Each term survives with probability $v$ over translations, even if its individual contribution is negative. Thus some translate has expected energy at least $v\lambda$. For this translate choose a pure state inside with at least the same expectation against the mixed exterior, by spectral decomposition. Tensor it with each element of an exterior orthonormal basis. These $2^{(1-u)M}$ orthonormal states have average diagonal entry at least $v\lambda$. Apply scalar convexity first to the spectral distribution of each state and then to the list of entries. The full trace dominates the partial sum since the power is positive. Lean checks the last averaging step in `manyStates`.

For fixed $0<c<1$, choose radii so $u,v\to c$, possible because the largest layer is $O(M/\sqrt r)$. If $k/M\to\beta>0$ this proves
$$
 \liminf T_{2k}/\lambda\ge
 \max_{0<c\le1} c\,2^{(1-c)/(2\beta)} .
$$
The maximizing $c$ is $\min(1,2\beta/\log 2)$. The bound exceeds one precisely for $\beta<(\log 2)/2$. For $k=o(M)$ the ratio diverges by any fixed $c$ strictly between zero and one. Hence even with exact Pauli cancellation a raw trace estimate cannot be asymptotically sharp below that scale. The converse threshold for the estimator is unknown. Ratios of moments, weighted traces and other estimators are not ruled out.

## Eighth order can reverse the simple-cycle prediction

Start with all positive signs. Negate two parallel edges in bit 3 whose starting points are $0$ and $t$. Compare $t=7$ and $t=23$, distances three and four after deleting bit 3. This construction works for every odd $r\ge5$.

For any moment the difference is **four times** the difference of sums of coefficients whose odd edge set contains both marked edges. This follows by expanding the two sign changes and cancelling single-edge terms by cube symmetry. No even subgraph of at most six edges contains both. At eight edges there are precisely two possibilities for such a support.

1. A simple cycle needs two connections of length at least the separation. Only distance three works. Both connections must be shortest paths, one in each bit-3 slice. Choose two permutations of the three separating coordinates. Fixing the first by symmetry leaves six relative orders. The net counts are $4480,4480,4480,1024,1024,0$. Their total contribution to the difference is $4\cdot6(3\cdot4480+2\cdot1024)=371712$.
2. Otherwise the even subgraph splits into two squares, one through each edge. The two squares cannot share vertices. There are $(r-1)^2$ choices. At distance four their minimum distance is at least two, so each coefficient is $8!=40320$. At distance three six ordered choices bring the two faces within one step. They use two distinct directions among the three separating directions, in addition to the common bit 3. These are all isometric. The interleavings now carry nontrivial Pauli phases. The coefficient drops to $5376$. All other pairs still have coefficient $40320$. The change is $4\cdot6(5376-40320)=-838656$.

Hence
$$
 (\tau K_7^8-\tau K_{23}^8)=371712-838656=-466944 .
$$
This argument accounts for all multiplicities since the smallest even support containing both already has size eight. The seven representative counts and final arithmetic are checked in [Probe.lean](Probe.lean). The classification by distance and shape is written. [eight.py](eight.py) enumerates both cases. Independently, [direct8.py](direct8.py) propagates every Pauli coefficient to the fourth power at $r=5$. Squaring and summing the integer coefficients gives the even moments by orthogonality. There are at most $80^4$ signed contributions before grouping, so even their squared sum fits in a signed 64-bit integer.

| Offset | $\tau K^2$ | $\tau K^4$ | $\tau K^6$ | $\tau K^8$ |
|---|---:|---:|---:|---:|
| 7 | 80 | 16,736 | 5,002,496 | 1,815,659,264 |
| 23 | 80 | 16,736 | 5,002,496 | 1,816,126,208 |

For this binary menu the extra bit “distance three” is necessary and sufficient for eighth-moment recovery. Both engines check the [collision and repair](eight_native.txt).

## What remains after grouping every two-step contribution

There is a sharp distinction between the role of signs in a long walk and their local contribution in its **last two** steps. For a density matrix $\rho$ and fixed signing put
$$
 F_\sigma(\rho)=2\sum_{\{(i,j),(k,l)\}:\ i\notin B_l,\ k\notin B_j}
 \sigma_{ij}\sigma_{kl}\operatorname{Tr}(\rho P_{ij}P_{kl}).
$$
Sum over unordered edge pairs. Then
$$
 \left|\frac{\operatorname{Tr}(\rho K^2)}{M^2r}-\frac{F_\sigma(\rho)}{M^2r}\right|
 \le\frac{3r-2}{M}.
$$
The equal letters give $MrI$. With exactly one crossed incidence the two orders anticommute and cancel. With neither, the surviving term is in $F$. With both, the two edges lie on a unique face, including when one endpoint agrees, by codegree two. The six unordered pairs per face split into three complementary pairs. In each the operator products coincide since the four face operators commute and multiply to identity. Each pair of coefficients adds to zero for a negative face and has absolute value four including the order multiplicity for a positive one. Thus the absolute expectation of all these terms is at most $12$ per positive face, at most $12Mr(r-1)/4$ in total. This gives the inequality. [strip.py](strip.py) checks the partition. Lean checks the complementary products, the sign-sensitive coefficient bound and the normalization.

Now choose $k=Mr$ and $\rho_k=K^{2k}/\operatorname{Tr}K^{2k}$. This is well-defined since $\tau K^2=Mr$. If the squared eigenvalues divided by $\lambda^2$ are $x_i$, then $0\le x_i\le1$ with maximum one. By the finite power-mean inequality
$$
 1\ge \frac{\operatorname{Tr}(\rho_k K^2)}{\lambda^2}
 =\frac{\sum x_i^{k+1}}{\sum x_i^k}
 \ge \left(2^{-M}\sum x_i^k\right)^{1/k}\ge2^{-1/r}.
$$
The previous uniform bound keeps $\lambda^2/(M^2r)$ bounded. Thus uniformly in the signing, $F_\sigma(\rho_k)/(M^2r)$ differs from $\lambda^2/(M^2r)$ by $o(1)$. This yields the equivalent remaining inequality in the report. It is essential that the long prefix still depends on every square. Discarding signs in that prefix is unjustified.
