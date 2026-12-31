# 04 · Full decisions, two strict gaps, and the 14-input experiment

## The whole signature game at one paid reply

**Theorem 20.3.** Use the notation of §03. For a saving $r>0$, set $\delta=1-\sqrt{1-e}$. The optimal $\delta$ is the first solution of
$$
                  \sum_j t_j B(c_j\delta)=b'\delta,\qquad
                  B(z)=1-\sqrt{2z-z^2}.
$$
In the ordinary case use one term $(t,c)=(r,a/r)$. There are exactly two exceptional rows in the census of 218.

| Positive lengths | Negative | Saving | Terms $(t,c)$ |
|---|---|---:|---|
| 1,1,4 | 8 | 4 | $(1,2),(3,4/3)$ |
| 1,2,8 | 8 | 8 | $(2,3/2),(6,4/3)$ |

Zero saving needs zero error. Take the largest saving affordable in each representative cell, multiply it by the public period, and subtract the sum from 64. Use the actual error $e=\delta(2-\delta)$. These formulas define every jump algebraically. [Rational brackets](data/thresholds.json) and [checker](thresholds.py) use 48 bisections with exact comparisons by isolating the nonnegative radicals before squaring. The displayed decimal values in the atlas are for orientation. No numerical optimization is used.

**Proof.** In the full-game test of §03 let $z$ be the missing positive amplitude $1-u$ of a shared mode. Its missing negative amplitude is at least $B(z)$. The total positive loss is at most $a\delta$, the total negative loss at most $b'\delta$. Jensen on the strictly convex decreasing $B$ gives the ordinary bound. Use it until $a\delta/r=1$, by which point the first root has already occurred.

Equality needs all $z=a\delta/r$ and a projection of rank $r_j$ in each positive frequency whose diagonal mass on each cycle sums to its length times $r/a$. It suffices to send $ar_j$ integer units out of each frequency, at most $a$ per incident edge, and exactly $\ell r$ to each cycle. Divide flows by $a$ and apply Schur–Horn to the projections. The total negative deficit can always be spread uniformly because every negative cycle has full period. The verifier reproduces the integral flows for all 216 ordinary rows including zero. The equivalent cut condition uses the positive term alone on the right of the §03 cut, with $e$ replaced by $r/a$. This also proves necessity for equality.

In both exceptional rows all available modes must be shared. There is just one negative cycle. In the first row three of the four modes can reach only the positive four-cycle. In the second row six of eight can reach only the positive eight-cycle. Thus their respective mean positive deficits cannot exceed $4\delta/3$. This is strictly smaller than the overall allowed mean. Jensen within the two groups and convexity between them minimize total negative loss by saturating this tighter cap and spending all remaining positive capacity on the flexible group. This gives the two displayed pairs of terms. Formally the bound is needed only up to the first root, before either proposed deficit reaches one. In the first row put the zero-frequency deficit equally on the two fixed points. In the second put $\delta$ on the fixed point and $\delta/2$ on the two-cycle at frequency zero, then $3\delta/2$ on the two-cycle at frequency four. These are diagonals of rank-one scaled projections. Fill the remaining long-cycle-only frequencies uniformly. The negative side takes the complement. This proves sharpness and strict failure of the ordinary scalar bound there.

## Full measured illustration

Use [record 10](inputs/descent.json), counting from one, public update $0\mapsto0,\ 1\leftrightarrow2$. Its phase masses are $126,192,194$, with equal four-slide sides in each. The two return problems have sizes 14 and 25, the latter repeated twice. Their saving caps are 4 and 10. For $n=6,h=1$ the following prices are per active name and per payload unit.

| Error cap | Sign live | Full live | Sign closed | Full closed | Classical closed for either |
|---:|---:|---:|---:|---:|---:|
| 0 | 64 | 64 | 8,192 | 8,192 | 8,192 |
| 1/8 | 57 | 59 | 7,303 | 7,557 | 8,192 |
| 1/4 | 49 | 51 | 6,287 | 6,541 | 8,192 |
| 2/5 | 40 | 42 | 5,144 | 5,398 | 8,192 |
| 7/16 | 40 | 40 | 5,144 | 5,144 | 8,192 |
| 1/2 | 40 | 40 | 5,144 | 5,144 | 6,160 |

For example the full-decision thresholds for the last two savings of the 25-cell are between 0.37740 and 0.37741 and between 0.41384 and 0.41385. The sign thresholds are 9/25 and 10/25. Both games use the same invariant sign reply, exact late questions and protected payload. The charged monitor forces every repeated copy of that distinction.

## A complete seven-panel law inside the measured packet

**Theorem 20.4.** Restrict to the fixed label of record 10, an invariant cell with 63 phases on each side. Its positive inputs are fixed points 0 and 51 and the cycle $(4,8,52,11)$. Its negative cycle is $(5,40,61,31,6,24,62,47)$. Keep exactly the same game and contract. Use **all bounded sign payoffs** at the offline interrupt. Each row gives the minimum live width, starting at zero error. Switch at a listed threshold inclusively. The closed price is $b[14+127d]$. Use a row with no more than the available reply budget. Extra panel bits can be ignored.

| Paid bits | Classical below half | Classical at half | Quantum width and transitions |
|---:|---:|---:|---|
| 0 | 14 | 14 | 14 |
| 1 | 14 | 14 | $14-\min(4,\lfloor14e\rfloor)$ |
| 2 | 14 | 14 | $10-\min(2,\lfloor10e\rfloor)$ |
| 3 | 14 | 14 | 7, then 6 at $1/6$ |
| 4 | 14 | 14 | 5, then 4 at $1/4$ |
| 5 | 3 | 2 | 3, then 2 at $1/3$ |
| 6 | 2 | 1 | 2, then 1 at $1/2$ |

In particular at **four paid bits and zero prediction loss** the private reply is equivalent to the rank-four auxiliary. The exact joint price is $649b$ quantum versus $1792b$ classical. Asking for full-input decisions offline at zero error instead costs $1792b$ for both. Even the public label is constant on this subexperiment. It has not been supplied as a statistical side channel.

**Proof.** The [exact panel words](data/audit.json) are evaluated directly on these cycles. On the four- and eight-cycles, respectively, the reply periods for increasing $k$ are $(1,1),(1,1),(1,2),(1,4),(2,4),(4,8),(4,8)$. The two fixed points share a reply through $k=5$. For $k\ge3$ the four-cycle uses a different reply set from those points. Opposite signs have disjoint replies from $k=1$ on.

A point orbit representing an input cycle of length $\ell$ must have length $t$ dividing $\ell$, with $\operatorname{lcm}(t,p)=\ell$ for reply period $p$, by same-reply injectivity. Here $\ell$ is a power of two. Until the full period is read, the point cycle has to keep the original length. The two long cycles thus cannot share points with each other or a fixed orbit for $k\le4$. For $k=5$ park the four-cycle on a positive fixed point and the negative cycle on another state, sharing only if a half-error guess is allowed. For $k=6$ only the sign need be stored below half. These constructions give both classical columns.

For the quantum proof use frequencies $j=0,\ldots,7$ of the exact calibration action. An $\ell$-cycle uses only $j$ divisible by $8/\ell$. For a seed vector, the equal-reply states separated by multiples of $p$ must be orthogonal. Fourier inversion says its spectral masses on the $\ell/p$ distinct characters of the step $D^p$ are each $p/\ell$. Conversely these sums give orthogonality. In particular one can choose a single frequency per required residue with exactly that mass. This uses complex vectors and an actual unitary, with no coin or uncharged label. Average the sign effect over the return to assume it respects frequencies.

* $k=0,1$ follow from §02–03. At one bit the sign bound can also be attained at each saving $r$ by sharing frequency zero then $r-1$ of $2,4,6$. For $r=1$ spread the positive error in proportion to cycle lengths there. For $r\ge2$ place $2e$ on the two fixed points in total and $4e/(r-1)$ on each chosen nonzero frequency at $e=r/14$. Use complementary negative errors.
* $k=2$. The six positive vectors are mutually orthogonal, all at even frequencies. A four-element same-reply negative list has two odd and two even directions under $D^2$ (one per residue modulo four). Thus at least eight dimensions are needed. These two orthogonal lists alone force a sign error of at least $(10-d)/10$ by the trace on their intersection. Use negative modes $0,1,2,3$ with equal masses. Share first 0 and then 2 with the positives. For one shared mode spend $6/10$ positive error at zero with diagonal proportional to the three lengths. For two spend $2/5$ on the two fixed points at zero and $4/5$ on the four-cycle at frequency two. The complementary negative errors are spread uniformly. Unshared modes are private.
* $k=3$. The orthogonal positive four-cycle requires modes $0,2,4,6$ and the two fixed points need two dimensions at zero. Five even dimensions are necessary and sufficient by reusing one zero direction. The negative cycle needs equal mass on even and odd, so six is a lower bound. At six, every even direction has negative-guess probability at most $4e$. Indeed the two zero directions have total wrong probability at most $2e$, and the other three one-dimensional contributions are bounded individually by $4e$ from the four-cycle. The negative error is at least $(1-4e)/2$. Hence $e\ge1/6$. Put negative mass one half each at 1 and 2, guessing negative with probability $4e$ on mode 2 at the threshold. A private even direction gives seven at zero.
* $k=4$. The fixed points again need two zero directions. The four-cycle must put half its mass at 2 or 6 in total and the other half at 0 or 4. Use 0 and 2. With the additional odd requirement for the negative cycle at least four dimensions are compulsory. At four the wrong effect on every even direction is at most $2e$, by the fixed points and the single mode at 2 or 6. Thus $e\ge(1-2e)/2$. Share mode 2 with the negative cycle at the threshold, or pay a fifth direction for a private even mode.
* $k=5$. At two dimensions the fixed points fill the space, bounding the wrong effect by $2e$. Thus $e\ge1-2e$. Put both long cycles at the uniform direction of the fixed-point basis, and on that line guess negative with probability $2/3$. Add one private negative direction for zero loss. At six bits the scalar record carries no sign information in dimension one, and two orthogonal sign states attain zero.

The one-bit constructions with $r=2,3,4$ use positive per-mode errors at most one. Negative complements sum to $8e$ exactly. For minimum dimension at later tolerances keep the threshold measurement. The full table is therefore a constructive worst-case law across source budgets, with no extrapolation from point counts to Hilbert dimension.
