# Exact obstruction at the next window size

## Every integer between the two extremal splices

Suppose a cyclic stream uses each binary $m$-block once, $m\ge2$. For any mask containing the first and last positions at offsets 0 and $m$, let $k$ code the internal mask on positions 1 through $m-1$. Write $c_+$ and $c_-$ for the numbers of cycles in the two shift permutations appending the oldest bit XOR the internal parity, and its complement respectively. Then the **entire spectrum** of signed sums of that mask over all such streams is
$$
 -2^m+4(c_--1),\quad \text{in steps of eight through}\quad 2^m-4(c_+-1).
$$

Indeed the successor is a permutation, so for each suffix $u$ it must append the oldest bit XOR some $f(u)$. For the ideal positive rule $f_+(u)=k\cdot u$ every term is positive. Toggling a suffix flips two terms and transposes two successor images. The score is $2^m-4\,\mathrm{dist}(f,f_+)$ in Hamming distance. At least $c_+-1$ transpositions are necessary. Contract the ideal cycles and link cycles that have states of the same suffix. This graph is connected, since with both successor options one may shift in any target word. Choose the suffixes of any spanning tree. Each toggle joins two distinct current cycles, giving the upper endpoint. The same argument for the complement gives the lower one.

Two full-cycle rules differ at evenly many suffixes by permutation parity. Starting at one, toggle any discrepancy with the other. This splits its cycle in two. Some remaining discrepancy must have a state on either side, or the target would preserve the split. Toggling that discrepancy rejoins the cycles. This process removes two discrepancies per step and changes the score by zero or eight in magnitude. Between the endpoints no lattice value can be missed. The proof works also for $m=2$. For $m\ge3$ cyclic bit rotation is even, since every bit swap has $2^{m-2}$ transpositions. The one full cycle is odd. Each linear parity function has even weight and the actual $f$ has odd weight. Thus **every** spanning character total is four modulo eight.

## Ten fails everywhere, eleven succeeds everywhere

The four-slide sign spans ten raw steps with internal mask 40, positions four and six. [Cycle decomposition](spectra.json) gives $(68,48)$, hence $-836$ through $756$ in steps of eight. All 200 totals have explicit [single-cycle witnesses](spectra.py). At order ten every shorter block is uniform, so the [five-coordinate identity](Moments.md) gives identical nonzero charge $S/4$ in all eight cells. However, $S$ is divisible by four so the negative count is even. The carried sign **always returns**. There is no failure of reversibility in this obstruction.

For both label systems the single-bit totals vanish, but the product bits have spanning masks with interiors 8 and 130, respectively. Their totals are also four modulo eight. Hence the cell stocks have form $(256+a,256-a,256-a,256+a)$ for odd $a$ specific to the record. The best simultaneous proximity is attainable. In [the sharp rule](spectra.json) the three totals are $(4,-4,-4)$. Both records have stocks $(255,257,257,255)$ and charges $(1,1,1,1)$. This gives the exact best active residual and conditional entropy
$$
 U=1-1/65535,\qquad C=(255g(1/255)+257g(1/257))/512 .
$$
Indeed the charge magnitude in each cell is at least one and either loss increases with it. For fixed unit charge the variance loss involves $1/n$ and the entropy loss involves $n(1-g(1/n))$. Both are strictly convex in stock $n\ge1$, the latter by the perspective of strict convexity, with continuous endpoint. Nearest equal odd stocks minimize both sums. The code also exhausts every mask and all full rules at sizes two through five.

Eleven-bit complete coverage kills all five nonempty masks by pairing each word with a flip in the mask. Such a cycle exists by the spanning tree construction. Thus the shortest closed period with positive equal multiplicity of every ten-bit word **and** both balances is exactly 2,048. This requires at least 2,048 distinct autonomous states for a periodic output with that least period, attained by eleven bits and this permutation. An externally driven reader is a different cost. At order nine the [matched orders](order/Order.md) show that either outcome is possible. Increasing coverage by a single step can therefore exclude the very maximum one is trying to establish. No uniform occurrence hypothesis is inferred from these tests.
