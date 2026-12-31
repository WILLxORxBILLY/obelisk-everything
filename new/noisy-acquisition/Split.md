# Two images per pivot

[Overview](README.md) · [Noise](Noise.md) · [Code](split.py) · [Numerics](data/decoder.json)

## Audit of the pinned claim

[Quadratic acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6908bc54a24dec79622bbb145a50c59b1550a039/new/joint-acquisition-frontier/Quadratic-acquisition.md) fixes one unknown unordered frame in a known separated binary coefficient metric congruent to identity. Use public orthonormal coordinates throughout. A scalar question is

$$C(x,y,z)=\sum_{f\in F}(f^tx)(f^ty)(f^tz),\qquad P_xy=\sum_{f\in F}(f^tx)(f^ty)f.$$

The frame promise matters at the first split. A random nonconstant local selector remains uniform in hidden coordinates under any orthogonal chart change. Its projector is symmetric, has known diagonal $x$ and sends the cell unit $c$ to $x$. Completing the omitted last column by zero off-diagonal row parity also completes the last row by symmetry, since every queried off-diagonal occurs twice. Its two images have nonalternating nondegenerate metrics because each has an orthonormal atom basis. Public elimination can therefore peel a norm-one element until an alternating remainder appears and replace a peeled vector $a$ and hyperbolic pair $p,q$ by $a+p,a+q,a+p+q$. These span the same space with identity Gram matrix. In at most three dimensions the only other odd vector is the triple, which cannot be completed. The stopping rule is sound.

The binomial split recurrence, its potential bound and the prefix lower bound check out. For odd rank the characteristic line splits off, leaving a symplectic space. Choosing the first pair in dimension $2m$ gives $(2^{2m}-1)2^{2m-1}$ choices. In even rank any odd vector extends since its complement has nonzero characteristic vector. Recursing on that complement and dividing the group order by $r!$ gives exactly

$$M_r=\frac{2^{\binom r2}}{r!}\prod_{j=1}^{\lfloor(r-1)/2\rfloor}(1-4^{-j}).$$

A common full-measure set of coins works for all finitely many frames for a zero-error procedure. Conditional on those coins, terminating transcripts form a binary prefix code. Thus the worst expected count is at least $\log_2 M_r$. The $21/64$ fixed-pair distance follows successively from radical codimensions at least 3, 2, 1 for a nonzero alternating three-form and its nonzero contractions. A complementary-four move attains it. This supports the stated simultaneous panel bound. Nearest-frame search in that proof has no polynomial guarantee.

The [original checker](source/packet/quadratic-check.mjs) and [expected output](source/packet/quadratic-checks.json) match byte for byte, including the 1,152 trials. Its direct truth comparisons are validation inside the fixture, outside the counted decoder. Its 32-bit masks are appropriate for ranks 4–12. The expectation to 40 is a scalar recurrence. Random products of orthogonal changes need not sample frames uniformly. None of the proofs needs uniform installations.

[OBL A2](source/obl/ACQUIRE.md) already proves optimal leading constant **in the deterministic worst case**. Its orthogonal search direction guarantees an odd total score, so halving keeps a positive score, and a split is forced. We give a different receiver with a smaller second-order term in expectation. We make no improved deterministic worst-case claim.

## Theorem

On every fixed frame the following always-correct receiver has expected scalar cost
$$\boxed{\tfrac12r^2-\tfrac12r\log_2r+O(r)}.$$
Its hard scalar cap is $\binom r3$, with polynomial arithmetic. The exact finite recurrence below is usually more useful than the expansion.

Pick a nonconstant $x$ as above on a cell of size $s$. Write $P=P_x$. Maintain independent lists $A$ in its image and $B$ in its kernel starting with $x,c+x$. They need not separately span nondegenerate spaces. Let $p,q$ be the remaining dimensions on those sides, unknown to the decoder. Put $d=p+q=s-|A|-|B|$. Extend the concatenated lists to any basis. Pick a uniformly nonzero combination $y$ of the added vectors. The following inner products of $Py$ cost no queries.

* On $A$ use the pairings with $y$, by self-adjointness.
* On $B$ they vanish.
* On $y$ the answer is $g(x,y)$ by calibration.

Extend $A,B,y$ to a basis. Exactly $d-1$ scalar questions against the added readers recover $Py$ uniquely by separation. Adjoin $Py$ and $y+Py$ to their respective lists if independent. At least one enters since $y$ was outside. Once $d=0$ orthonormalize the two completed lists and recurse. Each visit costs at most $\binom{s-2}2$. Even the larger peer per-node cost $\binom{s-1}2$ sums to at most $\binom r3$ by induction using the extreme split. In particular no retry or stopping guess occurs in the noiseless algorithm.

For the exact expected cost $J(p,q)$ of finishing one split, $J(p,0)=\binom p2$ and symmetrically. For $p,q>0$ write $a=2^p-1,b=2^q-1$. The quotient by the recorded lists is a direct sum of binary spaces of dimensions $p,q$. Its nonzero vectors are equiprobable. The three possible advances have counts $a,b,ab$, giving

$$J(p,q)=p+q-1+\frac{aJ(p-1,q)+bJ(p,q-1)+abJ(p-1,q-1)}{a+b+ab}.$$

Start $E(s)=0$ through size three. For larger cells use

$$E(s)=\sum_{j=1}^{s-1}\frac{\binom sj}{2^s-2}
[J(j-1,s-j-1)+E(j)+E(s-j)].$$

## The second-order term

Charge the drop of potential $pq$. A double advance costs exactly that drop. Advancing the first side alone pays $p-1$ extra and the second alone pays $q-1$ extra. While both are positive let $m=\min(p,q)$, and let $N_m$ count single advances there. The odds of a single versus a double are at most $2/(2^m-1)$. A double always leaves the level. Conditional on reaching it, $N_m$ is therefore bounded in tail by a geometric failure count with that mean. In particular $\mathbb E\sum mN_m=O(1)$ and $\mathbb E N^2=O(1)$ for $N=\sum N_m$, by summing the square-root second moments, which are $O(2^{-m/2})$. No independence between levels is needed.

Let $\Delta=|p_0-q_0|=|2j-s|$. The early excess is bounded by $\sum mN_m+N(\Delta+N)$. The final single-sided length differs from $\Delta$ by at most $N$. Its entire excess is its binomial pair count. Consequently

$$J(j-1,s-j-1)=j(s-j)-s+1+\tfrac12\Delta^2+O(1+\Delta).$$

For the conditioned binomial split $\mathbb E\Delta^2=(s-s^2 2^{1-s})/(1-2^{1-s})=s+O(1)$. Hence the mean toll is the mean drop of $\binom s2$ minus $s/2+O(\sqrt s)$, with the error allowed either sign. Terminal pair potential is $O(r)$.

The expected sum of internal cell sizes is $r\log_2 r+O(r)$. Indeed the drop of $s\log_2s$ is $sH_2(j/s)$, with mean differing from $s$ by $O(1)$ because $1-H_2(t)\le(2t-1)^2/\ln 2$ by $\ln v\le v-1$. There are fewer than $r$ splits. Also the expected sum of square roots is $O(r)$. A split with both parts at least $s/4$ has probability uniformly bounded below by binomial concentration and direct positivity at the finitely many small sizes. On that event the sum of the two square roots increases by at least $(1/2+\sqrt3/2-1)\sqrt{s}$. It never decreases and ends at most $r$. Telescoping proves the expansion.

| Rank | Information floor | This expectation | Pinned expectation | OBL deterministic cap |
|---:|---:|---:|---:|---:|
| 6 | 5 | 6.083 | 12.806 | 7 |
| 8 | 12.170 | 14.953 | 29.850 | 18 |
| 40 | 620.303 | 674.027 | 1,337.470 | 767 |
| 64 | 1,719.466 | 1,824.753 | 3,632.717 | 2,015 |

These are scalar observations on the promised class. [Certification and excess](Excess.md) treat other classes.
