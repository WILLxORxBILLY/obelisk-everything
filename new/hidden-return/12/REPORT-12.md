# Obelisk 12 · The arithmetic of three probes

**Hidden return · Twelfth report**\
[Interactive atlas](atlas/index.html) · [Period 24](SECTOR.md) · [Window proof](RECIPROCAL.md) · [Evidence](LEDGER.md)

**General three-probe decidability remains open.** Two parts of the problem now have terminating algorithms. They behave quite differently.

* On menu **35678**, a full-dimensional range admits exactly 82 tests with a sharp common period of **24**. It includes every admissible input with sufficiently small tail relative to the C repeat rate, regardless of the sizes of the other correlations.
* On menu **34678**, one curved boundary forces a reciprocal rate $t=1/p$. The complete test there gives an exact interval of repeat rates and a parity condition on the local $AB$ law. The minimum order is **$p$ for odd $p$ and $2p$ for even $p$**. At $2/11$ no order works, even in a certified neighborhood.

![The central gap follows from a sign inequality on windows of any length. The dots on the right give exact orders for realizable inputs.](atlas/02.png)

Together with [Report 11](../11/REPORT-11.md), this rules out a uniform order on fifteen of the nineteen residual menus. An algorithm whose bound depends on its rational input is still possible.

<!-- page -->

## 1 · The experiment and its quantifiers

Fix three named probes $A,C,B$, one silent wait permutation $W$, one probability law on a finite set of prepared points and a recurrent entrance at every nonnegative date. Each probe has a deterministic fair binary answer at its source. After the first answer the script actually undoes the read, returning to that point. Then it may wait and request a second answer. There is no third release. Every legal comparison uses the same preparation.

Write the answers as signs. For correlation $x$, the probability at $(i,j)$ is $(1+ijx)/4$. This specifies the entire pair law and suffices for scripts that choose the second legal test based on the first answer. A missing comparison is a promise. Keep the single cross tail of [Report 10](../10/REPORT-10.md). In at least one direction, $AC$ has mean $k$ at every gap from two on. Adding whole orders to the later date gives
$$E[A_s C_t]=k\quad\text{for every pair of dates }s,t.$$
Reject conflicting supplied rows. Negative offsets in proofs use this identity or cyclic indexing. They grant no new action.

Number the positions from zero. A prime advances one wait.
$$
\begin{array}{c|rrrrrrrrrr}
 &0&1&2&3&4&5&6&7&8&9\\
 &AC&AB&CB&BB'&AA'&CC'&AB'&CB'&BA'&BC'\\
 E&k&b&c&d&a&e&f&g&j&i
\end{array}
$$
A mask lists the step digits. Include both free local rows unless stated otherwise.

Each initial point gives a periodic triple. Averaging over shifts preserves every expectation. Conversely sample one triple, uniform phase and one common fair sign. Use the cyclic shift and identity read operations with actual identity undos. All these choices live in the finite carrier. Their costs differ from the permutation order, the least common multiple of its orbit lengths. The analyst may condition on a row. The machine has no fresh supplier.

<!-- page -->

## 2 · A sharp finite test on 35678

Here the specified vector is $(k,b,c,d,e,f,g,j)$. Put
$$
 R=(1+e)/2,\quad r=(1+d)/2,\quad q=(R-|k|)/2,
 \qquad \alpha=|c+g|/2-r+|f-j|/4.
$$

**Theorem 12.1.** When $5q\ge 2\alpha$, feasibility is equivalent to passing the [82 affine tests](data/expanded.json). A passing law has a rational realization of order dividing 24. No smaller common period works for all feasible instances here, even when restricted to strictly noisy targets with $q>0$ and strict inequality.

![The projection omits the other correlations. Shading specifies where the test decides. The bars count representative plans, before symmetry.](atlas/04.png)

In particular $|k|\le R/5$ suffices for this decision after elementary consistency checks. Absolute values of the remaining entries can reach one. Exchange the endpoint names or reverse the mathematical indexing to cover **34679, 34789, 35689** as well.

The [proof](SECTOR.md) combines inequalities valid on every finite device with complete vertex reconstruction on the indicated range. Outside it a negative universal inequality still rejects. A passing list there is inconclusive. The example in A4 gives a strict failure of sufficiency.

<!-- page -->

## 3 · The other five-step family

On **34678**, use $(k,b,c,d,a,f,g,j)$. The following scalars are observable.
$$
 s=1+(a-d+f-j)/2,\quad \delta=s-k,
 \qquad z=\delta/2+(c-g)/4 .
$$

**Theorem 12.2.** If $P$ is the longest supported orbit then $P\delta\ge2z\ge0$. For every real $0<t<1/4$,
$$ H_t=\delta-4tz+2t^2\ge0.$$
Equality forces $z=s=t$. After orienting each word so C has positive majority, the integer edge sum
$$\ell_i=(A_i+A_{i+1}+B_{i+1}-B_i)/2$$
is exactly the indicator of a negative C. Every word has negative C frequency $t$ and mean A equal to $t$. The orientation is only a proof convention.

**Theorem 12.3.** On equality, for every positive integer $n$,
$$
 (nt-1)((n+1)t-1)\ge0,\qquad
 |b|\le(nt-1)^2\quad\text{if }n\text{ is even}.
$$
Consequently $1/t$ must be an integer $p$. Every supported orbit has length divisible by $p$, and by $2p$ when $p$ is even. Even $p$ forces $b=0$. Odd $p$ requires $|b|\le t^2$.

[Appendix B](RECIPROCAL.md) proves both inequalities using adjacent sign windows. The first detects nonintegral reciprocals. The second detects skew in a different supplied comparison even when the reciprocal test passes. Both apply before imposing a minimum repeat rate. Section B8 gives a version away from equality.

<!-- page -->

## 4 · Complete decision on the parabolic boundary

**Theorem 12.4.** Suppose $0<z<1/4$ and $\delta=2z^2$. Put $t=z$, $u=2t(1-t)$ and $v=a-2t+1$. There is a finite realization of 34678 if and only if $p=1/t$ is integral, the parity bound of Theorem 12.3 holds and, with $n=\lfloor(p-1)/2\rfloor$,
$$
\begin{aligned}
 0\le v&\le 1-3t+2t^2-2n(p-n-1)t^2,\\
 k&=t-2t^2,\qquad d=(1-2t)^2-v,\\
 f&=b-u-v,\qquad j=b+u+v,\\
 c&=(p-2)b+u,\qquad g=(p-2)b-u .
\end{aligned}
$$
The order lower bounds are attained. The same decision works with the extra rows $e=1-4t$ and $i=(p-2)b+2t(1-3t)$ prescribed as indicated, individually or together. Necessity on the smaller menu and the supplied construction prove this extension. Other extra values require separate analysis.

![A change in the coupling of neighboring pairs fills the interval. The endpoint cross law stays fixed.](atlas/07.png)

At $v=0$, for example, $t=1/5$ allows $b=1/25$. At $t=1/6$ even a skew of $1/3600$ fails. All moments other than the skew are set by the displayed formulas in these two tests. On this boundary, specifying one more local comparison can be decisive.

<!-- page -->

## 5 · Memory and robustness

**Theorem 12.5.** For every positive case of Theorem 12.4 with $v=0$, at least $p^2$ initial atoms are required, regardless of period. The construction uses at most $4pP$ physical points, where $P$ is the sharp minimum order. For arbitrary $v$ mixing the two constructions gives at most $8pP$ points. No exact seed optimum is asserted. The lower bound uses the original, possibly nonstationary, law.

![The upper count is for the centered construction. The right panel gives the ten sign means before and after dilution.](atlas/03.png)

Strict noise gives no uniform cutoff. Even placing every requested pair cell at or above $9/80$ allows forced growth on this family after dilution. Conversely the negative answers between reciprocal rates persist on explicit open sets.

**Theorem 12.6.** For every integer $n\ge1$ and $0<t<1/4$, the following inequality applies on the whole menu.
$$
 1-(2n+1)s+n(n+1)\delta/2+
 \frac{24n(n+1)}{t^2}H_t\ge0.
$$
At the centered target of §4 with $t=2/11$, take $n=5$. It fails by $1/121$. Every vector within maximum coordinate error $1/11984566$ still fails. These deliberately conservative estimates use rational arithmetic. See [B7–8](RECIPROCAL.md) and [the coefficients](data/gaps.json).

<!-- page -->

## 6 · What remains of the general question

![Both five-step constructions extend to larger menus by retaining the same laws. The two lists overlap on larger menus. Each mask is counted once.](atlas/06.png)

**Corollary 12.7.** The four new five-step masks are 34678, 34689, 35679 and 35789. On each, even a fixed finite Boolean test of polynomial signs, with any fixed number of quantified real auxiliaries, cannot decide all rational inputs.

Indeed substitute the centered polynomial curve of §4 with $b=0$. The feasible rational parameters in $(0,1/4)$ are exactly $1/p$ for $p\ge5$. Real quantifier elimination would give finitely many intervals and points, impossible even after restriction to rationals. The same witness extends to every superset using §4's extra values. Combine with [Report 11 A6](../11/COUNTING.md). Fifteen masks now exclude both a uniform order and such fixed real algebraic tests.

This leaves two distinct questions. Does a uniform bound hold on **36789, 46789, 56789, 456789**? More importantly, can one always compute a sufficient order from the rational input on all nineteen? The general search in [10 §5](../10/REPORT-10.md) finds every finite witness and separates points outside the closure. It may run forever at an unrealizable boundary point. The reciprocal test demonstrates how integer arithmetic can resolve such an issue on a slice. I have no general termination argument or three-probe undecidability reduction.

The next concrete question is whether a computable relative margin or an exact boundary certificate always exists after removing forced affine equations. B9–11 handle a whole boundary by a repeat count. They use a binary defect forced by equality. For positive slack the defect can take five values, and that proof no longer applies.
