# What survives when both masses are free

[Report 27](../README.md) · [Lean source](Mass.lean) · [Replay](replay.sh) · [Transcript](lean.log) · [Calibrated theorem](../../triangle/lean/Crossing.lean)

## 1. The sign of the baseline

Write $a$ for active mass, $b$ for positive flat mass minus negative flat mass, $T=b^2+a$ and $F=3T^2-64a$. Use $u,v$ for the active first and second moments of the conditional answer means at a given delay. Its squared radius is $t=(b+au)^2+a(1-v)$ and its crossing residual is $R=3t^2-64a(1-v)$. Substitution of the original $a=4/147,b=6/7$ recovers [Report 26](../../triangle/Transport.md) definitionally by `restore`.

Fix any finite normalized positive list of test coefficients giving $[u]=0$. The chronological test list has this property by cyclic balance. The coefficients need not represent a physical clock. By `split` and `average`,

$$
[R]-F=3[(t-T)^2]+6Ta^2[u^2]+a(64-6T)[v].
$$

The restrictions $0<a$ and $a\pm b\le 1$ imply $T\le1$ by `physical`. Thus the excess controls at least $58a[v]$ by `lower`. By `sharp` and `rigidity` it vanishes exactly when $u=v=0$ at every test. In particular for **any $F\ge0$**, `crossing_iff` shows that $[R]=0$ forces both $F=0$ and these moments to vanish. By `cell_zero`, a zero second moment forces every positive-mass conditional mean to vanish. Passing from vanishing means to a uniform conditional phase law uses the separate [rank test](../../triangle/width.py). Conversely $F<0$ leaves a positive allowance for disclosure. This is a necessary budget condition, with exact feasible examples below.

## 2. What the remaining scalar equation identifies

On the zero-moment shell $F=0$, use $y=b/T$. Theorems `on_shell` and `inverse` give in both directions
$$
 T=\frac{64}{64y^2+3},\qquad A(y)=\frac{3T^2}{64},\qquad B(y)=yT,\qquad (a,b)=(A(y),B(y)).
$$
By `ray` every $y\ge1$ has positive active mass and positive flat masses of both signs. The examples $y=9/8$ and $1$ give the counted pair and $(192/4489,64/67)$ respectively by `counted` and `distinct`. Thus even restricting the alternatives to rational laws allows infinitely many solutions.

There is a complementary rigidity statement. On this physical shell a larger active mass strictly increases $b^2$ by `shell_order`. Indeed if $a<c$ and $b^2\ge d^2$, the difference of squared radii $(d^2+c)-(b^2+a)$ is at most $c-a$. Their sum is at most two. The two crossings would imply $64(c-a)\le6(c-a)$. Thus fixing any common signed ratio $b/(1-a)$ gives at most one such pair by `ratio_unique`. In particular the flat ratio $(269-17)/(269+17)=126/143$ forces the counted aggregates on this shell by `ratio_counted`. This conditional result leaves allocations within each sign class and among addresses free.

## 3. Exact controls even for every balanced sign

On phases $i=0,\ldots,511$ put
$$
 p_e(i)=(1-e)/512+e\,\mathbf 1_{i=0}.
$$
For $-1/511<e<1$ these are strictly positive normalized laws and differ from uniform for nonzero $e$ by `positive`, `law` and `changed`. Any balanced sign $f$ has mean $ef(0)$ by `tilt_read`. Give each of two addresses of equal mass opposite parameters $e,-e$ with $|e|<1/511$. By `pair` their conditional means have moments $0,e^2$. This holds for every balanced sign on the phases shared by the two addresses. It includes all delays of the actual four-slide response. The statement does not require that every balanced sign is an admitted command.

* **Same counted coordinates.** Repeat a pair four times at equal address weights. With $e=1/512$, take $a=(4/147)/(1-e^2)$ and $b=6/7$. By `mimic` and `uncalibrated` all such tests give the exact counted depth, unresolved variance, radius and crossing, yet $a>4/147$ and $F<0$. Divide each flat sign total $(1-a\pm b)/2$ positively among the original names.
* **Same weight within the flats and equal address totals.** Take $y_*=9/8+10^{-8}$, $b=B(y_*)$ and $a=1-143b/126$. Give each flat mass $(1-a)/286$. Each of the eight addresses has mass $a/8$, in four opposite pairs with parameters $0,e_1,e_2,e_3$. Use the literal rationals in [Mass.lean](Mass.lean), with common denominator `denominator`. Theorems `keeps_counts` and `equal_groups` check $0<e_1<e_2<e_3<1/511$, $4/147<a<1$, $v=(e_1^2+e_2^2+e_3^2)/4>0$ and $a(1-v)=A(y_*)$. Every such balanced sign crosses. The aggregates differ from the counted ones. Equality of weights within each group and a crossing can therefore coexist with nonuniform phases.

These are finite probability assignments on unchanged words. Requiring invariance under additional permutations, a specific execution or a law on actor selection would impose further conditions. The square identities alone do not impose them.

## 4. What additional comparisons can force

**Merge active addresses only.** At that resolution $v=u^2$. Keep the same flat signs. Ask that both the chosen active sign and its negative cross at this resolution. Their residuals differ by
$$
24abu\,\big(b^2+a^2u^2+a(1-u^2)\big).
$$
At a crossing $a(1-u^2)\ge0$ follows from the nonnegative squared term. Hence for $a>0$ and $b\ne0$ the two crossings are equivalent to $u=0$ and $F=0$ by `coarse`. Two disjoint negative flag sets leaving positive mass outside their union cannot both give zero signed contribution, by `disjoint`. Returning to a finer display with the same mean, `fine` now forces $v=0$ for a crossing on this shell. At fixed active mass two shells must have equal squared flat bias by `two_shells`.

**Cyclic negative flags.** Let $L$ be the total flat mass. Let $s_i$ be sums over 286 cyclic windows of 17 successive flats each. Suppose every $(L-2s_i)^2$ agrees. Then all $s_i$ agree, by `windows`. If the list were mixed, the only two values would be $z<L/2$ and $L-z$. The average $17L/286$ bounds $z$ from above. At a rise the incoming flat has weight at least $L-2z>z$. All 17 windows containing it must be large. But then their total together with the others is at least $17(L-z)+269z>17L$.

Theorem `equal_flats` uses `constant_cycle` to obtain the rise under a one-orbit successor, and then to deduce equality of all flat weights by the one-orbit jump of 17. The explicit hypotheses are positive weights and sums, total $17L$, the difference rule for sliding a window, 17 exposures bounding each weight, and transitivity of the two shifts. For ordinary circular windows these follow by incidence and $\gcd(17,286)=1$. The proof charges the choice of this family of comparisons. It makes no claim that the original experiment demanded these comparisons or that their crossings hold for every law.

## 5. Scope of replay

Run `set -o pipefail` and `bash replay.sh | diff -u lean.log -` here with `MATHLIB` pointing to the prepared Mathlib checkout `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and optional `WORKDIR` a scratch directory. The driver uses Lean 4.36.0 in an isolated temporary directory, both implicit modes off and warnings fatal. It recompiles Action, Bridge, Crossing, Mass and Three. Mass has 33 axiom reports using only standard Lean foundations. There are no added axioms or admitted proofs. The weighted identities, rational certificates and two-address calculation are kernel checked. Combining four pairs, assigning flat signs, interpreting commands, and the independent finite test of the chronological rank are separate arguments.

[Three.lean](Three.lean) adds seven axiom checks for the same-depth implication, exchange, asymmetric flat ratio, scale, triangle, binary variance equation and all-size arithmetic obstruction. The partition construction, derivative argument and Fourier inversion in [the three-output theorem](../Three.md) combine these with written proofs and independent exact checks.
