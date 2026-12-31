# PairFold restoration and retention

This is the mathematical supplement to Blueprint 15. Run `./replay.sh` here with Rust and rustfmt available. The [Rust check](decoder.rs) builds both inverse maps from single-cell or signed-square inputs and compares its entire transcript with [checks.log](checks.log). It reads no native outputs. This is an independent exact check of numerical semantics. The physical programs must additionally establish acquisition, identity, order, private response, continuation and restoration of their own registers.

## 1. The data acquired

Use the sealed move in [PairFold.lean](../peers/PairFold.lean), the cuts of [Walk.md](../peers/Walk.md) and the pair labels of [Pairs.lean](../peers/Pairs.lean). Number bins from 0 and put cut $k$ just before bin $k$. Let $x$ be the upper triangular table of $Q$ integer counts. Write $M=4I+\mathrm{sealedL}$. Tick $t$ has numerator $x_t=M^t x$, denominator $Q4^t$. The only measured value at a vertical cut $k$ is the numerator

$$V_k(x_t)=\sum_{i\le j<k}x_t(i,j).$$

At ticks 1 and 3 acquire cuts 1, 2, 3. At ticks 2 and 4 acquire 1, 2. Denote the resulting ten values by $R(x)$. For the lattice checks $Q=24$. Base assigns one count to every cell and three extra to $(5,5)$. I assigns 12 each to $(1,2),(2,3)$ and II assigns 12 each to $(1,3),(2,2)$. Choose a public reference $b$ with the given two margins, Base or II respectively. The verifier computes $R(x)$ directly, and then subtracts $R(b)$.

Write $F_{ab}(x)=\sum_{i<a,j<b,i\le j}x(i,j)$. The ten coordinates $U_{ab}=F_{ab}(x-b)$ for $1\le a<b\le 5$ determine $x-b$. Indeed all prefixes on and below the diagonal vanish by column margins, as do prefixes on the boundary by both margins. Double differencing gives the signed unit squares $D_{ab}=(e_{a-1}-e_a)(e_{b-1}-e_b)^T$ and

$$x=b+\sum_{a<b} U_{ab}D_{ab}.$$

Symmetric unfolding leaves the diagonal counts alone and divides each off-diagonal count equally between its two positions. Its doubled double-prefix for $x-b$ is $F_{ab}(x-b)+F_{ba}(x-b)$. Hence $U=2QH$ above the diagonal at time zero. Later the doubled prefix has scale $2Q4^t$, with its diagonal exactly twice the measured difference. These prefixes evolve by $Z\mapsto AZ+ZA$ for path adjacency $A$ on the five interior cuts. The check compares this recurrence at every entry and tick with direct triangular evolution for each of the ten basis squares.

The columns $R(D_{ab})$ in lexicographic order form a matrix $L$ with determinant $-12$. The check builds its exact denominator-12 inverse and verifies the matrix product. Thus the ten actual readings together with the reference suffice to restore the initial table, even if the final table is discarded. This establishes the decoding direction for the supplied schedule. Sensor and schedule optimality are separate questions.

### Precision

The binary test computes the first nine differences modulo 64 and the last modulo 256. In the inverse, the exact quarter of the last difference is needed modulo 64, and a division by three is multiplication by 43 modulo 64. The output is centered in $[-32,31]$. Each true $U$ lies in $[-12,12]$. To see this, take the row prefix $r$ at $a$ and column prefix $c$ at $b$. Both the true and reference prefix lie in

$$[\max(0,r+c-Q),\min(r,c)].$$

Its length is at most $\lfloor Q/2\rfloor$. There is also a sharp alternative for a **common residue modulus for all readings across these margin classes**. Modulo 13, $L$ is invertible, and each coordinate has a unique lift by the interval above after subtracting the reference. For any smaller modulus $d$, use II and $\mathrm{II}+d D_{23}$. They have the same margins and residues and both are valid for $1\le d\le12$. The check tests moduli 13 and 31 and the binary form on both full classes. Residue coding permits regeneration of honest readings from the recovered state. It cannot certify the provenance of a reading.

Ten raw unsigned sample slots individually bounded by total mass require $3(7)+2(9)+3(11)+2(13)=98$ bits under that uniform bound. The mixed binary residue version uses $9(6)+8=62$ and separate mod-13 digits use 40. A complete tick-four table at 13 bits per cell uses 273 bits. These are numerical storage examples, excluding control, site evidence, scratch and reference storage.

## 2. Which positive-time data lose information?

On the initially invisible space the full tick-four **endpoints** have rank three. The unordered sum of the two endpoint profiles stays zero on differences because the unfolded row sums are zero initially and remain zero. Thus it suffices to compute the five vertical prefixes. Bipartiteness of the cut grid makes every odd $a+b$ invisible at even times. The remaining columns, in order $13,15,24,35$, are

$$\begin{pmatrix}
9&1&4&0\\20&4&16&4\\15&6&24&15\\4&4&16&20\\0&1&4&9
\end{pmatrix}.$$

The third column equals four times the second. Rows 1, 2, 5 and columns 1, 2, 4 have minor 108. Thus even the even bands lose one direction. Rust checks all coefficients, both endpoint profiles and the minor. I minus II equals $12D_{23}$, giving $H_{23}=1/4$. Its first tick separates cuts 2 and 3 by $1/8$ each. Adding $D_{45}$ to Base changes only reading 8 by $3/1536$. In each pair the complete tick-four endpoints agree and the full tick-four tables differ.

### Full tables on $n$ bins

Let $n\ge2$, $N=n(n+1)/2$, $m=\lfloor n/2\rfloor$. **Every positive power of $M$ has rank $N-m$.** Under symmetric unfolding, $M$ acts on symmetric matrices by $W\mapsto BW+WB$, where $B$ has ones on adjacent positions and a loop of weight one at each extreme. Equivalently reflect virtual indices $-1\to 0$ and $n\to n-1$. For $0\le k<n$, the vectors $v_k(i)=\cos((i+1/2)k\pi/n)$ have eigenvalues $2\cos(k\pi/n)$ by the cosine sum identity and reflection. Distinct eigenvalues give a basis. Symmetrized products with $k\le l$ diagonalize the lifted map with eigenvalues given by pairwise sums. Zero occurs exactly when $k+l=n$, giving $m$ modes, unchanged by any positive power. For six bins the full 21-dimensional linear space has rank 18, or affine dimension 17 in the image of the fixed-total simplex.

A useful integral basis for this kernel is indexed by $0\le p<m$. In folded coordinates, for $0\le i\le j<n$ set

$$K_p(i,j)=(2-[i=j])(-1)^{i+p}\big([i+j=2p]-[i+j=2n-2-2p]-[j-i=2p+1]\big).$$

To verify this, unfold to $(-1)^{i+p}(f(i+j)+g(j-i))$, with $f(s)=[s=2p]-[s=2n-2-2p]$ and $g(d)=[d=-2p-1]-[d=2p+1]$. This is symmetric since the sum bands are even and the difference bands odd. The four neighbors cancel in pairs, as shifting $i$ flips sign and shifting $j$ preserves sign. At $i=-1$ the unsigned bracket is $[j=2p+1]-[j=2p]$, opposite to that at $i=0$. At $i=n$ it is $[j=n-1-2p]-[j=n-2-2p]$, opposite to that at $i=n-1$. The sign factor therefore enforces reflection, and symmetry handles the other two sides.

The supports for different $p$ are disjoint by the distinct even sums and odd differences. Each generator has a unit pivot at $(p,p)$ and no other entry in the leading square through that pivot. The dimension count now gives a basis, and the unit pivots make every integral kernel vector an integral combination. Each unfolded support has $2(2p+1)+2(n-2p-1)=2n$ unit cells. Its sum vanishes since the move scales sums by four and kills the generator. Thus the positive and negative parts of each folded generator each have mass $n$. Rust tests disjointness, cancellation, pivots and mass for every $2\le n\le64$.

### Initial cuts resolve the loss

Evaluating the first $m$ initial vertical prefixes on these generators gives a lower triangular matrix with diagonal one. On six bins it is

$$\begin{pmatrix}1&0&0\\-1&1&0\\1&-1&1\end{pmatrix}.$$

Consequently a complete positive-time table plus the first $m$ **initial** vertical prefixes uniquely recovers the input. Known initial margins already supply these, so no further information about the numerical state is needed in that case. For real inputs, $m$ auxiliary linear scalars are necessary in the unrestricted case by rank, even for fixed total and strictly positive inputs, since small kernel perturbations preserve both constraints. This lower bound concerns linear measurements of a continuum.

The six-bin verifier constructs square inverses at times one through four by keeping the terminal table except its first three diagonal cells and appending the three initial prefixes. It verifies every inverse by integer products. At tick four the inverse has denominator 3,456 and maximum absolute numerator 433,296. A signed 37-bit dot accumulator suffices since $21\cdot6144\cdot433296 < 2^{36}$. Rust uses checked 64-bit evaluation and 128-bit construction. Replaying the known deterministic forward map from the recovered input regenerates each intermediate table. This numerical recovery alone gives no physical proof that a tap was activated.

## 3. Sharp integral reversal cost without initial margins

Fix a complete positive-time table, a known time and total $Q$. For any nonnegative integral predecessor $x$ define

$$a_p(x)=\min_{K_p(c)>0}\left\lfloor x(c)/K_p(c)\right\rfloor,\qquad
b_p(x)=\min_{K_p(c)<0}\left\lfloor x(c)/(-K_p(c))\right\rfloor.$$

Here $c$ ranges over folded cells. All predecessors are exactly $x+\sum h_p K_p$ with integer $-a_p\le h_p\le b_p$, independently by disjointness. Under that shift $a_p$ increases by $h_p$ and $b_p$ decreases by the same amount. The widths $w_p=a_p+b_p$ are invariant. The fibre has size $\prod_p(1+w_p)$, and $n\sum w_p\le Q$ by counting the mass committed to the two signs on disjoint supports.

Write $\lfloor Q/n\rfloor=md+b$ with $0\le b<m$. Then the largest possible fibre has size

$$F(n,Q)=(d+1)^{m-b}(d+2)^b.$$

Indeed, increasing widths raises the product and moving one unit from a larger to a smaller width when they differ by at least two strictly raises it. The balanced maximum is attained by taking $\sum w_p K_p^+$ with these widths and placing the remaining fewer than $n$ counts anywhere. Widths cannot decrease by adding counts, and their sum already meets its upper bound. If the first $s<m$ initial cuts are known, triangularity sets the first $s$ shifts to zero. The same worst-case formula holds with $m-s$ in place of $m$, using only the remaining generators in the construction. This is a maximum over feasible side values. At $s=m$ every fibre is a singleton.

A fixed-length side record of $\lceil\log_2 F\rceil$ bits suffices and is necessary. Encode $a_p(x)$ as mixed-radix digits in bases $1+w_p$, first digit least significant. To decode, recover a signed representative $y$ from the full terminal table by setting the first $m$ initial prefixes to zero. This solution is integral on attainable data, since an integral predecessor can be adjusted to those prefixes by the unit triangular system. Compute $a_p(y),b_p(y)$ with mathematical floor even on negative entries. The widths are unchanged, so the ticket yields digits $e_p$ and the output is

$$y+\sum_p(e_p-a_p(y)) K_p.$$

Reject tickets outside the actual product size. With a known prefix subset of length $s$, preserve those values in the solve and apply the ticket only on the remaining coordinates. For unrestricted inputs no sequence of positive-time observations of the deterministic state can lower the bound. All members of a fibre agree already at tick one.

For $n=6,Q=24$ the maximizing widths are $(2,1,1)$, giving twelve predecessors and **four extra bits**. Rust constructs all twelve, tests the common terminal and transcript, and recovers each from its own ticket and the terminal. A smaller exact collision is $P=K_0^++18e_{55}$ and $N=K_0^-+18e_{55}$ with distinct initial margins. To require strictly positive entries, subtract the common one count per cell first. A nontrivial collision needs at least six remaining counts by the integral kernel, so the smallest strictly positive example has $Q=27$. Rust checks the pair $K_0^\pm+\mathbf1$ there.

## 4. Exact costs with declared margins

The verifier recursively fills rows from 5 down to 1 by all nonnegative assignments within the remaining column capacities and the prescribed row sum. Row 0 is forced. Each valid table has exactly one such path. For each it checks the exact ten-read decoder, the two modular alternatives and binary decoder, the full terminal plus initial cuts, and the terminal plus mixed-radix ticket. It groups the full classes by public observations. The worst additional number of fixed bits needed to recover the numerical input is the ceiling of the log of the largest tie, attainable in principle by the index in that tie.

| Available in addition to Base margins | Distinct observations | Largest tie | Extra bits |
|---|---:|---:|---:|
| None | 1 | 25,532 | 15 |
| Through tick 1 | 48 | 1,256 | 11 |
| Through tick 2 | 375 | 164 | 8 |
| Through tick 3 | 8,923 | 9 | 4 |
| Through tick 4 | 25,532 | 1 | 0 |
| Only tick 4, scheduled two taps | 550 | 375 | 9 |
| Only tick 4, complete endpoint profiles | 565 | 375 | 9 |
| Only tick 4, full table | 25,532 | 1 | 0 |

Thus retaining the entire honest ten-value history as a single index with Base margins requires exactly 15 bits, since that history is in bijection with the admissible inputs. For the I/II margins there are 13 possibilities, requiring four bits. In that class tick one suffices, but tick-four endpoints leave all 13 tied. The log also records each single sample omission. On the finite Base class, deleting reading 1 alone or 4 alone still leaves unique decoding. These finite-class facts leave the general rational schedule problem separate. Tie indexing is an information bound with an exhaustive construction here. Physical implementation, event evidence and a fast indexing algorithm each require their own accounting.

