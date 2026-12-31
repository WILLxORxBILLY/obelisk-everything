# 25 · Three blocks, six blocks and exact divisibility

[General Lean proof](junction/Arity.lean) · [Native turns](junction/Arity.obl) · [Independent audit](junction/arity.py) · [Earlier midpoint theorem](REPORT-22.md)

Let $r_n$ denote the current record after $n\ge0$ copies of one admitted update. Equal records remain equal after a common suffix. Require equality to imply equality modulo the original period $q\ge1$. This is exactly preservation of a cycle with $q$ distinct phases. For an F18 effective repeated actor, $q=2$ by [22](REPORT-22.md). A different $q$ describes an abstract periodic control. Fix an arity $k\ge2$.

**The load-bearing distinction is what the promised split returns.** At a positive multiple $kn$, a terminal question asks for $n\bmod q$. A reusable split asks for $r_n$. Neither requires recognition of the promise, and a block is a segment of an instruction stream. The refused standalone line pair in [23](REPORT-23.md) is still refused.

## One common calculation

Call $d>0$ a collision gap if $r_i=r_{i+d}$ somewhere, even in an infinite state space. Set $g=\gcd(d,k)$. Advance to $k(i+1)$, then chain $k/g$ copies of the same gap. This yields

$$r_{k(i+1)}=r_{k(i+1+d/g)}.$$

Consequently a terminal read is possible **iff every collision gap** satisfies

$$\boxed{q\mid d/\gcd(d,k)}.$$

For sufficiency take a collision at $kn,k(n+e)$ with gap $d=ke$. The displayed divisor is exactly $e$. This also proves the criterion for a purely periodic record of period $d$ by applying the test at its least gap, since $d/\gcd(d,k)$ divides $D/\gcd(D,k)$ whenever $d\mid D$, prime by prime.

A reusable split makes $d/g$ itself a collision gap. If $q,k$ share any nontrivial divisor, it divides every gap and $k$, so the descent is strict. Well-ordering forbids a first positive gap. All counts are distinct, **including zero** even though the query was promised only on positive inputs. Conversely injectivity realizes the partial map on attained arguments. If $\gcd(q,k)=1$, the original $q$ phases suffice by multiplying by $k^{-1}\pmod q$ (constant map for $q=1$). They are minimal by the original reading. The Lean proof uses forward congruence only, with no inverse state action, periodicity, history or clock premise.

| Original $q$ | Arity $k$ | Smallest period for one terminal query | Reusable child |
|---|---|---|---|
| 2 | 3 | 2 | two phases |
| 2 | 6 | 4 | all counts distinct |
| 6 | 10 | 12 | all counts distinct |
| 5 | 6 | 5 | five phases |

For $d=4,k=6$, counts $6,18$ agree mod four. Child counts $1,3$ agree mod two and disagree mod four. This is the smallest alternating example showing why the terminal criterion alone does not prove reuse. [Native](junction/Arity.obl) actually applies 24 F18 turns and reads the children and two parent orbits. The two mod-four columns are explicit control data.

## Exact classification and depth

Every noninjective orbit under a deterministic successor has a transient of length $\mu$ followed by a simple cycle of length $d$. Indeed stop at the first repeated value. All earlier values are distinct, and the equality propagates. Original preservation requires $q\mid d$. The terminal test on this orbit is unchanged since all gaps are multiples of $d$. Reuse requires exactly

$$\mu\le1,\qquad \gcd(d,k)=1.$$

The descent rules out a common factor at the least gap. If $\mu\ge2$, child indices $\mu-1$ and $\mu-1+d$ differ in state but both parents are already periodic and equal. Conversely all positive children are on the cycle and multiplication by $k$ cancels modulo $d$. A distinct empty state can survive even with a promise that includes zero, since it has no different equal parent. With a reversible update on the orbit the transient is absent.

For a terminal depth $h$ use $K=k^h$. The exact minimum number of states for all such queries through that depth is

$$d_h=q\prod_{\ell\ \mathrm{prime},\ \ell\mid q}\ell^{h\,v_\ell(k)}.$$

Indeed $q\mid d/\gcd(d,K)$ is equivalent to $d_h\mid d$ by valuations. Every collision has that divisor, so the first $d_h$ states differ. Residues modulo $d_h$ attain it, and after one promised division return a child modulo $d_{h-1}$. For any allowed finite family of nested arities take the least common multiple of these minima with $K$ the product along each path. Thus six grows as $2^{h+1}$ on parity, despite the odd factor. The promise supplies no power counter. The test depth specifies the observation interface.

In the injective case a representation valid for unbounded use has at least $T+1$ states through step $T$, attained by the nonnegative count with successor and promised exact division. This gives $\lceil\log_2(T+1)\rceil$ bits through that horizon. This is a matching mathematical representation of the forced classes. Nothing here installs a counting device. With only a finite-horizon agreement contract the unlimited padding argument would need rechecking. No inference to arbitrary mixed episodes follows without the transport hypotheses of [19](REPORT-19.md) or [20](REPORT-20.md).

## Relation to the junction test

The two results pull back different legal questions across the same kind of loss. The line test uses actual incidence to force the value at a cut. A promised equal split designates a cut by a ratio and asks to return its usable state. The three-block orbit itself is a finite countermodel to deriving no fresh return from generic availability of equal constituents. The six-block demand is strictly stronger on that orbit. Neither is a consequence of line composition.

[Lean dependencies](evidence/arity-lean.txt) · [60,480 terminal and 5,040 reusable finite orbit checks](evidence/arity.txt). The finite tests enumerate a full joint period after each transient and check coverage directly, including $q=1$. They supplement the unbounded proof.
