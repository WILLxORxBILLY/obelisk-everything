# 29.1b · Deriving the calibration by a minimax test

The new [Entropy 48 charged walk](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dafced4bcbf631ae5f7286fbe8ae8e8814d2394d/new/entropy-geometric-frontier-20261228/floor48/Charge.md) landed during this investigation. It maximizes the worst **oriented margin**. We give a second operational objective using only false returns. It selects the same frame and supplies the silent cover needed for the hidden-predecessor price. This is a design stage before asking for implementation. It does not allow a decoder to alter its reader weights for a particular input.

## Calibration theorem

Admit any probability vector $w$ on the charged comparisons, or its empirical version from a specified period. Write
$$
 K_w(d)=\sum_{a\in A}w_a(-1)^{B(a,d)},\qquad
 c_w=\max_{d\ne 0}K_w(d)^2 .
$$
Use squared contrast as the return reward, requiring $K_w(d)^2\le (1+K_w(d))/2$ for a joint law as in §29.1. The inequalities below apply even before this last restriction. All the stated minimizers give valid joint laws.

**Sharp bound and stability.** If $u$ is uniform on $A$, then
$$
 c_w\ \ge\ \frac1{225}+\frac{256}{255}\|w-u\|_2^2 .
$$
In particular the unique minimizing law is $u$. Indeed character orthogonality gives $1+\sum_{d\ne0}K_w(d)^2=256\sum_a w_a^2$ and $\sum_a w_a^2=1/120+\|w-u\|^2$. The actual table in §29.1 saturates. Thus a worst-case false-return test that never asks for the sign still chooses exactly the law maximizing the signed margin. A *single* squared comparison still cannot determine the sign for a particular nonzero grade. For integer counts $n_a$ of total length $n=120k+j$, the squared norm of the deviations from uniform is at least $j(120-j)/(120 n^2)$ by equalizing the counts. This gives a finite-window obstruction even without motion restrictions.

**Only the eight initial movers.** When $w$ is the prestate frequency of successful transitions in a closed walk on $A$, the best $c_w$ with these movers is exactly $1/196$, strictly worse. Set $h=255$ and $\eta$ equal to the fraction of odd-popcount prestates minus the fraction of even-popcount prestates. Here popcount and quadratic charge are different. Since $B(h,x)$ is popcount parity, the oriented values $(2q(d)-1)K_w(d)$ have class means
$$
  \eta,\quad (1+\eta)/16,\quad (1-\eta)/14
$$
on $\{h\}$, the 128 odd masks and the remaining 126 nonzero even masks. To verify, split a character sum by $(1\pm(-1)^{B(h,d)})/2$. For a fixed odd-charge reader of popcount sign $t$ equal to $+1$ on odd masks and $-1$ otherwise, the resulting sums are $t,8(1+t),9(1-t)$. Average and divide by class sizes. This is the Entropy class-mean calculation. Uniform within each parity makes the values constant in each class, by the same split on the reader variable. Therefore the minimum possible absolute peak at fixed parity among unrestricted real allocations is
$$
             \max\{|\eta|,(1+\eta)/16,(1-\eta)/14\}.
$$
This is also the optimum before squaring for admissible joint laws wherever that allocation is admissible. Each basis success flips parity, so a closed tour has $\eta=0$. The [896-step flow](inputs/flow.json) attains uniformity within the two parities. It gives squared peak $1/196$ and zero contrast at $h$. The peak-minimization theorem here does not require uniqueness of the 896-step design.

**Simultaneous repair.** With the initial axes retained, the exact minimum for a periodic design at $1/225$ is two more named active movers, six binary productions to create an optimal pair, and eight even-mask successes per 120 steps. These are the Entropy 48 resources for optimal signed margin. They remain necessary for squared returns by the uniqueness proof. For clarity, $J^2=I$ over the binary field. Each row mask $J_i$ is a charged leaf under the axes, with one neighbor. A single new mover would have to touch all eight leaves to allow uniform visits. Otherwise the leaf exhausts its neighbor's visits and isolates that pair. Touching all requires 255, which is uncharged. Two effective repairs together must involve every input coordinate, hence a binary construction with $g$ gates has $2g\ge8+g-2$ by the number of connected components of the ancestor diagram. At uniform frequency $\eta=1/15$. On a closed walk the imbalance equals the frequency of odd-to-odd transitions less that of even-to-even transitions. This requires at least eight parity-preserving moves per 120 steps.

The [120-cycle](inputs/tour8.json) uses the axes, 3 and 252. Produce them by the hot pairs $(1,2),(32,128),(16,160),(8,176),(4,184),(64,188)$. [Independent replay](tour.py) reconstructs the directed Euler trail for the old counts, tests both cycles step by step and recomputes every signed score. The repaired mover set already contains the minimum silent menu 1,2,3. More generally every set extending the axes that can sustain uniform visits contains an even mover. The only direction active on **all** axes is 255, and this direction is silent to every even mover. Thus any such repair automatically gives coalescence on the whole grade domain. The converse fails. Adding just 3 provides the silent cover while leaving charged leaves.

This derives a joint design with the optimal periodic calibration resources and the guarded rate of Theorem 3. The periodic design fixes the comparison **law**. It is not a requirement to run a physical cycle in parallel with every write. A command invoking guard 3 can use one turn of the produced actor, or the three-letter word $T_1 T_2 T_1$ because $T_1(2)=3$. The rate is per supplied complete write, without stops inside that word. With only one uncompounded original axis as guard, the silent-cover proof does not apply. The [independent redraw dynamics](https://github.com/WILLxORxBILLY/obelisk-everything/blob/51086c6cac73d73a5b6adb79c615610e80b507c9/new/joint-acquisition-frontier/CHARGED-REDRAW-DYNAMICS-20270102.md) have derivative eigenvalues $3/5,1/2$ from the very same adjacency. Those describe an update of probabilities and cannot supply a particular closed tour or a uniform realized stop.
