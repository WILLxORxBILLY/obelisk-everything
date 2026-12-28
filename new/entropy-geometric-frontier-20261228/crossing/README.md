# The packet obstruction and sharp 294-context lift

**New result, conditional on the experiments below.** The original packet counters allow a test of the proposed dictionary that is stronger than a comparison of coefficients. Equal counting of distinct compatible histories in one packet instance *precludes* every positive matched first crossing. Splitting each history into distinguishable extensions changes the answer. At least eight distinct extensions of the same curved history are necessary, and eight suffice for the smallest realization. Of all finite equal-weight context lists with one hidden fair bit, the shortest positive matched first crossing has **294 contexts**. The geometric arc admitting even arbitrary real weights for this test stops strictly before the outer wall.

## Which comparison could be the curvature bit?

The historical question is [G00575](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L395-L463). The [boundary replay](../../../3-studies/apps-and-tools/obelisk-core/replay/curvature-boundary/README.md) points back to the [packet model](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/README.md). The latter README is dated December 11. “December 13” in the recovered discussion labels the linkage, without assigning that date to every file.

Use $3s$ elements, $s>0$, and indexed triples. The [three equations](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Cover.lean#L20-L44) per element and [fourth counter](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/ThreePorts.lean#L20-L41) in block $j$ are

$$z_i+b_i=b_i+z_{i+1}=z_i+\deg_S(i)=b_i+c_j=1.$$

The cyclic equalities propagate a single value of $z$. Either all $z=c=1$, $b=0$, $S=\varnothing$ (one baseline), or $z=c=0$, $b=1$, and $S$ is an exact cover. Conversely these histories work. Any one $c_j$ determines [the early count](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Early.lean#L65-L80) $4s c_j$. Under the [per-history optimal prediction and supplied exterior calibration](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Bridge.lean#L32-L76) this gives $\mathcal J=12(4s c_j/(6s))^2=16c_j/3$. Neither the calibration nor a sampling law is deduced from `force`.

Let $i$ now index actual contexts, each mapping to a compatible history. Read a Boolean answer $Y(i,h)$ with a hidden bit $h$. Set $X=(-1)^Y$, $m_i=E[X\mid i]$ and $p_i=Y(i,0)\oplus Y(i,1)$. Both hidden values must occur for a free-fibre claim. For conditionally fair $h$, $1-m_i^2=p_i$. Thus, with the **same** contexts, weights and bit interpretation,

$$
\mathcal J_i=\tfrac{16}{3}(1-m_i^2)
\quad\Longleftrightarrow\quad p_i=c_i
\quad\Longleftrightarrow\quad
Y(i,h)=B(i)\oplus(c_i\wedge h).
$$

The last identity is the two-row expansion at $h=0,1$. Use `other` and `change`. If the base bit and derivative have to be synthesized from authorized reads $W$, both must be constant on $W$ fibres. These are two `covers` tests and suffice by finite `derive`. In particular a passive all-ones counter record cannot produce the derivative on an ambiguous instance. For a hidden probability $\pi_i\in(0,1)$ the residual becomes $4\pi_i(1-\pi_i)p_i$. Matching requires fairness exactly at pivotal contexts. Zero-probability rows need their own force treatment.

For a coarser visible $R=R(i)$ and the matched fair wire,

$$
U_R=E[c_i]+E\operatorname{Var}(m_i\mid R).
$$

Thus **even the mean** still agrees iff $R$ determines the signed trit $m_i\in\{-1,0,1\}$. This is the least partition for retaining the calibrated residual on coarsening. If all three occur and the passive record is constant it costs two binary reads, versus one to determine $c$ alone. The triple of statuses is also the exact answer profile for probes at both hidden settings if all pivotal wires have the same orientation. If arbitrary orientation is admitted, the two pivotal truth tables must be distinguished for that task. The calibration cannot see their difference.

**Minimal failures.** One context with $c=1$ and constant $Y$ already breaks the proposed implication. For the two histories of [example.json](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/example.json), set $Y=(1-c)h$ and count equally. The two means agree, yet both local equalities fail. Two positive contexts are minimal for this cancellation. Equivalently equality of the weighted sums for *every* reweighting, or against all singleton indicators for one full-support law, forces the local identity. For restricted test banks one gets exactly orthogonality of the difference to their span. No change of probability silently identifies the wires.

## Can a second private comparison erase the switch?

The [algorithm branch, row 63](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ca84c7a305831edce740ad092ec9f3fb04b9c5b4/algorithm-20261223/ALGORITHM.md) derives a common hidden XOR field for informative fusion over a full product. This has a sharp consequence for the proposed calibration. Here is a direct proof for the binary switch, and a test of which product restriction repairs the obstruction.

Let $f(i,h)=Y(i,h)$ have a passive context $p$ and a pivotal one $a$. Let $g(j,h)$ be a second reading responding to the same switch at some $b$. Suppose **every** $(i,j,h)$ occurs. Any Boolean decoder of the two readings alone, independent of $h$ at every $(i,j)$, is constant on attained outputs. Indeed, stability at $(p,b)$ makes the decoder row at $x=f(p,0)$ constant. Every pivotal $i$ reaches that row for one switch value and hence gives its value for both. For any passive $i$ choose $k$ with $f(a,k)=f(i,0)$. At that setting the output agrees with $(a,j,k)$ for every $j$, and stability handles the other setting. Thus a private second comparison cannot cancel the switch informatively in the 294-context experiment under full independent variation. If the second comparison is insensitive everywhere, simply reading it violates the conclusion.

For a restricted graph of admitted pairs, retain both switch settings per edge. XOR cancels exactly when the two switch derivatives agree on every edge, so the derivative must be constant on each connected component with edges. Given the original $f$, a partner can be designed iff no $j$ touches both statuses. In particular, if every original context occurs, the partner must distinguish at least two classes. Two suffice here. Take $j=c_i$ and $g(j,h)=j h$. Then XOR recovers the nonconstant flat-sign designation $B(i)$ exactly. This is an operational need to share the curvature bit, distinct from the trit needed for preserving the mean on a coarsening. With a constant $B$ this particular decoder would be uninformative. [Fusion.lean](Fusion.lean) verifies the full-product obstruction for arbitrary index types and the restricted XOR iff. [Lean log](fusion.log).

## The admissible subarc

Put $t=r^2$, $u=U$. The positive counted shell is

$$
0<t\le1,\qquad u=3t^2/64,\qquad d=\sqrt{t-u}.
$$

Orient the overall sign positively. In any fair one-hidden-bit representation the forced-zero, forced-one and free masses must be

$$
P_0=(1-u+d)/2,\qquad P_1=(1-u-d)/2,\qquad P_* =u .
$$

These values also suffice by using constant answers and a copy of the bit. Consequently $H(X\mid i)=u$ **on the lower boundary**, and the necessary and sufficient real test is

$$
d+u\le1\quad\Longleftrightarrow\quad t+u-u^2\le1.
$$

This left side in $t$ is strictly increasing since $u\le3/64$. The endpoint is $t_*\approx 0.9587675262\ldots$ with $u_*\approx 0.0430891486\ldots$. It is attainable with real weights. The polynomial $3(1-u+u^2)^2-64u=0$ has no rational root in $(0,3/64]$ by the rational root test. So this is a supremum for finite counts. For example the rational slope $(a,b)=(47,6)$ below has $t=2304/2317<1$ but $P_1=-107495/10736978$. It is a valid geometric crossing. No fair pivotal mixture exists. An arbitrary conditional-bias law still exists and at the geometric wall has ceiling $g(\sqrt{61}/8)=0.0928819774\ldots$ bits. The two maxima answer different questions.

The simultaneous optimum requires $u=1-t$, giving $t=8(\sqrt{19}-4)/3$. This is irrational. Even with real weights the mixture here has forced **and** free contexts, violating the constant absolute bias equality test. Coincidence of radii cannot make this a simultaneous entropy optimizer.

## Which rational rim directions actually realize a finite law?

Here $a,b$ are coprime positive integers. Let $D=a^2+3b^2$. For positive rational $d,t$ on the shell reduce $8d/t=a/b$. Substitution gives exactly

$$
t=\frac{64b^2}D,\qquad d=\frac{8ab}D,\qquad u=\frac{192b^4}{D^2},
\qquad a^2\ge61b^2.
$$

Conversely these give every rational point. This is an occurrence construction, too. The [source supplement](../../../5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip), member `sources/SRC-ba071b67a961e252-Fork-pre6AM-load-bearing-supplement.md` lines 189–305, uses symmetric signed coordinates

$$
(d,x,z)=(A+B+C,(2A-B-C)/2,\sqrt3(C-B)/2).
$$

Hence $t-d^2=-3(AB+BC+CA)$. Take rim operands $(1,1,0)$ and $(1,x,\sqrt3 Z)$ with $x=(a^2-3b^2)/D$, $Z=-2ab/D$. The latter's actual signed triple is $((1+2x)/3,(1-x)/3-Z,(1-x)/3+Z)$. Its norm and total depth are one. The ordered product at $k=4/\sqrt3$ gives $(-4Z,-4Z,4(x-1)/\sqrt3)$, as required. Conversely rational signed rim triples give rational $t,d$ after the product. This construction permits normalized rational signed input counts and no output rescaling. It does not furnish such operands from the three unscaled primitive seeds. In that unit a capped integer rim has $\sum A_i=\sum A_i^2=1$, hence just one 1. Distinct such seeds cross beyond the cap and equal ones give zero.

For **finite uniform contexts**, impose also $d+u\le1$. Write $e=4$ when $a,b$ are both odd and $e=1$ otherwise, $E=D/e$, $\tau=\gcd(a,3)$ and $L=E^2/\tau$. The feasible context counts are precisely

$$
M\in 2L\,\mathbb N_{>0},\qquad
(N_0,N_1,F)=M(P_0,P_1,u).
$$

Indeed $E$ is odd since odd squares are $1$ modulo eight. It is coprime to $b$, and divisible by three exactly once if $3\mid a$, otherwise never. Thus the reduced denominator of $u$ is $L$. Both $Lu$ and $Ld$ are even integers, so both $L(1-u\pm d)$ are odd. Exactly one further factor of two suffices and is required. In particular at $M=2L$ the count $F=384b^4/(e^2\tau)$ is divisible by eight. This also proves density on the allowed arc by rational approximation of the slope from within. For fixed primitive direction the construction has no missing multiples.

**Minimum.** For $b\ge2$, $E\ge16b^2\ge64$. For $b=1$, $a\ge8$. Even $a$ gives $E\ge67$, odd $a$ gives $E\ge21$ with equality only at 9. Thus $M\ge 2(21)^2/3=294$. Equality gives $(a,b)=(9,1)$, the second triple $(20,5,-4)/21$, output $(18,2,-2)/21$ in signed counts, and

$$
(N_0,N_1,F)=(269,17,8),\quad
(d,u,t)=(6/7,4/147,16/21),\quad
E[\mathcal J]=(8/21)^2=64/441.
$$

**Different obstruction on a full fair cube.** Even allowing an arbitrary deterministic record there, $d$ is dyadic and $t$ rational. On the shell $(1-3t/32)^2+3(d/4)^2=1$. For $d=m/2^j>0$ in lowest terms, $m$ odd, the rational $2^{j+2}(1-3t/32)$ would have integer square congruent to $5\bmod 8$. A rational with integral square is integral, impossible. Zero depth gives only the zero point under the cap. Filtering cases, or giving them unequal mass, changes the premise.

## Why the packet needs extra occurrences

Fix one counter instance. Assign equal weight to **distinct histories**, and one fair hidden comparison per history. Under the proposed local identification $F=1$ whenever the baseline is included. This contradicts $8\mid F$. Dropping the baseline leaves no positive matched crossing either. A product with an independent uniform label of equal multiplicity on *every* history does not change this law. Uniformity on attainable readings alone gives mass $1/2$ or $1$ to curvature, already outside the cap.

For a specified feasible list, permit distinct context extensions of a history with labels in a common alphabet. Suppose there are $n>0$ exact covers and all histories must appear. With access to the full context for choosing the flat sign, the exact least alphabet size is

$$
\max\left(F,\left\lceil(M-F)/n\right\rceil\right)
\quad\text{provided }M-F\ge n.
$$

Necessity follows by injection over each history and coverage. Give the baseline $F$ different labels, distribute the rest as evenly as possible across the covers, and designate any $N_1$ flat contexts for sign one. If only a restricted read bank is authorized the chosen designation must also pass `covers`. No claim about intrinsic access follows.

**Sharp construction.** Take $s=1$ and 286 indexed copies of the sole triple, expressly permitted by [Cover.lean](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Cover.lean#L1-L16). Each singleton is a different exact cover. Keep three binary tags $v_\ell$ with `change(other(1,c),v)` forced zero for each. This is an explicit case restriction. Flat histories have only tag 000, and the baseline admits all eight. Read $B$ by XOR of the last 17 candidate indicators. The unit counters make them mutually exclusive. With $Y=B\oplus(c\wedge h)$ the desired counts follow by counting **all** admitted assignments. A tag of fewer than three bits cannot distinguish eight extensions. This is a necessity result for context multiplicity, separate from the two bits for visible status and the one hidden answer bit. It adds a declared preparation, no new law of execution.

Even duplicate triples are dispensable. For $n$ choices use global elements $A,B,C$ and local $U_i,V_i,W_i$. Include triples $(A,U_i,V_i)$, $(B,C,W_i)$ and $(U_i,V_i,W_i)$ for each $i$. Exactly one first triple is chosen. It forces the same second index and all other local triples. This realizes $n$ distinct covers and a unique indicator for each choice. Taking $n=M-F$ with the requisite label subsets extends the construction to every feasible rational point.

## Checks and scope

[Crossing.lean](Crossing.lean) imports the actual packet `Bridge`. `local_bridge` proves the calibrated pointwise iff, `curved_unique` uses `GravityThreePorts.classify`, and `packet_extension` proves the label, divisibility and size bounds under its explicit count, partition, cap, wiring and injection hypotheses. The integer theorem uses $A=|N_0-N_1|$, $3(A^2+FM)^2=64FM^3$, and descends on a doubled slope. After divisibility the kernel brackets the only remaining candidate $F=8$ for $171\le M<294$ between successive integer scores. `witness` checks the attaining arithmetic. [Lean replay](lean.log) covers the seven unchanged packet modules and the new file. The rational parametrization, least alphabet sufficiency and real cutoff above are written proofs.

[verify.py](verify.py) independently enumerates the archived two-history example, regenerates the indexed packet histories, checks the [native input columns](../native/Crossing294.obl) row by row, computes the signed product and searches all counts through 4096. [Exact log](verify.log). Run `python crossing/verify.py` and `MATHLIB=/path/to/mathlib4 bash crossing/check.sh` from the study root. The latter uses a prepared Mathlib 4.36.0 checkout. No archival script or CI is used.
