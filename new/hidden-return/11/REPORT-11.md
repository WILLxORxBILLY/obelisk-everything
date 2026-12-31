# Obelisk 11 · Five steps and an unbounded clock

**Hidden return · Eleventh report**\
[Interactive atlas](atlas/index.html) · [Counting proof](COUNTING.md) · [Bounded ranges](CUTOFF.md) · [Evidence](LEDGER.md)

**Five one-step comparisons can force arbitrarily large finite clocks.** For each integer $m\ge3$ a rational three-probe law has minimum wait order exactly $2m-1$. All four cells of each requested pair are positive. Four steps always admit order dividing twelve whenever feasible, by [Report 10](../10/CUTOFF.md). Thus five is the sharp threshold for losing a uniform order bound.

![One clock of order eleven. An initial choice of row and phase fixes all future answers, up to one common sign.](atlas/01.png)

There is a **computable cutoff on a family with unbounded minima**. The algorithm uses one integer division and mixes at most two adjacent odd lengths with a two-date law. Eleven of the nineteen remaining menus inherit this family. On all nineteen, every input of magnitude at most $1/4$ is decidable with period twelve.

I have no decision or undecidability proof for arbitrary inputs on these menus. The negative result rules out fixed periods and, on eleven menus, every fixed finite real algebraic description. It leaves room for algorithms whose work depends on the input.

<!-- page -->

## 1 · The contract stays fixed

At any date the script may read a fair sign, perform the obligatory silent undo, wait an admitted number of ticks and read a second fair sign. The response to a read is determined at its source. The undo returns to that very point. There are three reusable names $A,C,B$, one permutation $W$ for the wait, and one preparation shared by all scripts. No third release is available. All initial dates are legal. A pair law with correlation $x$ has probabilities $(1+ijx)/4$ at signs $i,j$. Matching these whole laws also matches legal branching after the first answer.

Use [Report 10 §1](../10/REPORT-10.md)'s single cross tail. In at least one orientation the $AC$ product has mean $k$ at every gap from two on. In a finite realization wait whole orders to lift any two dates to that tail. Thus
$$E[A_s C_t]=k\qquad\text{for every }s,t.$$
This holds for the original preparation. A cyclic shift average is useful in proofs and preserves every specified expectation. It need not preserve the number of seeds.

The ten positions, numbered from zero, are
$$ (AC, AB, CB, BB', AA', CC', AB', CB', BA', BC'). $$
A prime advances one date. Keep both free local products and specify a subset of the last seven positions. Missing rows are promises. A menu such as **35678** asks for $BB', CC', AB', CB', BA'$ in addition to the three local entries. There is no extra tail on either arm.

A finite seed supplies three periodic sign words. Conversely, weighted words give an executable model by sampling a row, phase and common fair sign once and then using identity reads with actual identity undos. This construction charges all copies to the carrier. Word length, permutation order, number of initial atoms and number of commands have different costs.

<!-- page -->

## 2 · A necessary count on every clock

For 35678 let $r_C,r_B$ denote the repetition probabilities of $C,B$. Write products inside expectations or use the corresponding symbol for their mean. Set
$$
 q=(r_C+k)/2,\qquad H=(1-CB)/2,
 \qquad \alpha=-\frac{CB+CB'}2-r_B+\frac{AB'-BA'}4 .
$$
When $C$ repeats at a given edge, the probability of that event **and** a match to $A$ at any chosen date is $q$. Only two answers are released. This three-sign probability is forced by the pair laws on the common preparation.

**Theorem 11.1.** For a realization whose longest supported orbit has length $P$,
$$
 \alpha\le \lceil P/2\rceil q,\qquad
 H\ge L_n(\alpha,q)=(2n+1)\alpha-n(n+1)q\quad(n\ge0).
$$
If $q>0$, the number of positive starting points is at least $L_n(\alpha,q)/q$ for every $n$. For $q=0$ a positive $\alpha$ is impossible. [A1–3](COUNTING.md) prove these claims.

Cut a cycle wherever $C$ or $B$ repeats. Between cuts the two signs alternate together. Certain disagreement intervals force an $A$ match at one of their last two dates. Group lengths $1,2$ together, then $3,4$, and so on. Each group can contain starts of total frequency at most $q$. At least $\alpha$ starts must be served. Filling the shortest lengths first gives the inequality.

This obstruction uses arbitrarily distant comparisons, though the number of probe names and local step positions never changes. A model with separate preparations for different comparisons could evade the count. Nothing in the proof gives the observer a third answer or permission to reverse $W$.

<!-- page -->

## 3 · Sharp order, separate memory costs

**Theorem 11.2.** Let $m\ge3$, $p=2m-1$, $r=1/p$, $q=r/m$ and $k=2q-r$. In the ten positions of §1 use
$$
 (k,-k,-r,2r-1,1-4r,2r-1,2r+k,-r,-2r+k,r-2k).
$$
Already its projection to 35678 requires order at least $p$. The full vector is realized at order $p$. The number of positive starting points lies between $m^2$ and $2mp$ in the sense of a universal lower bound and a construction. The same bounds apply to minimum carrier size.

![The order is linear in m. The proof forces quadratically many prepared points even if one allows a larger order.](atlas/02.png)

Here $\alpha=r=mq$ and $H=m/p=L_m(r,q)$. The count therefore forces a long orbit and many initial atoms. [A4](COUNTING.md) gives a construction with one interval of each odd length. In particular $m=10$ already defeats eighteen. The resource bounds are exponential in the bit length of the parameter on a fixed interface. They arise before any external recorder is charged for retaining histories.

<!-- page -->

## 4 · An exact decision with no uniform period

**Theorem 11.3.** In the vector of §3 allow $0<r\le1/3$ and $-r\le k\le0$ to vary freely. Set $q=(r+k)/2$. If $q=0$, reject. Otherwise compute $m=\lfloor r/q\rfloor$. The exact test is
$$
 (2m+1)r-m(m+1)q\ \le\ (1+r)/2.
$$
It works for 35678, the full menu and all intermediate projections. On success a common period is $2(2m-1)(2m+1)$. The [solver](clocks.py) also handles independent variations in two further entries on the five-step menu under [A5](COUNTING.md)'s sector hypotheses.

![The edge consists of infinitely many straight segments. The right plot enlarges the region near the origin.](atlas/03.png)

The lower edge has a new slope between every pair of adjacent odd clocks. [A6](COUNTING.md) proves that no finite Boolean combination of real polynomial inequalities, even after quantifying auxiliary real variables, can decide all rational inputs on this slice. Integer division is precisely the additional operation used here. It requires no extra probe or selection law in the experiment.

<!-- page -->

## 5 · Common answers can hide rare coincidences

**Theorem 11.4.** For every $m\ge3$ a second family requires a supported orbit of at least $2m-1$ dates and at least $m^2$ initial atoms. An order of $2(2m-1)$ works. Every requested pair cell is **at least $1/6$**, including in the full menu. These are bounds on the minimum. Exact equality with the lower bound is claimed only for §3.

![The mixture keeps all ten magnitudes at or below a third. The ratio of required starts to allowance still equals m.](atlas/04.png)

Give the §3 experiment weight $1/10$. One constant component and one alternating component suffice to complete the law. They contribute zero to both $\alpha$ and $q$. The ratio survives. The calculation and an odd-order exclusion for the full menu are in [A7](COUNTING.md).

Positive individual cells cannot replace [Report 10 §5](../10/REPORT-10.md)'s joint margin. Even inside the closed $1/3$ box the feasible set cannot be polyhedral. Small rational perturbations give open sets of feasible targets with every cell strictly above $1/6$ and still arbitrarily large required orders.

<!-- page -->

## 6 · The nineteen menus

**Theorem 11.5.** With both local entries specified, restrict the absolute magnitude of every requested mean, including $k$, to the radius in the table. A finite realization exists exactly when the input is in the corresponding certified polytope. Period twelve suffices throughout each feasible region.

![Every remaining menu has a decision range. Eleven also inherit the growing-order obstruction via symmetry and projection.](atlas/05.png)

The [certificate proof](CUTOFF.md) uses exact signed word plans and inequalities valid on every finite orbit. The full box of radius $1/4$ includes impossible targets. This is a decision theorem, stronger than supplying a small cube on which all targets pass.

[Theorem 11.6](CUTOFF.md) also restores a sharp twelve-date test when either endpoint repeat rate equals the absolute tail mean. The remaining question has two parts. Eight menus still lack even a verdict on the existence of a uniform order bound. On the other eleven any general cutoff must depend on more than the finite menu, alphabet, bounded descriptive rank and individual noise floor. The proof makes no transfer of [Report 08](../08/REDUCTION.md)'s undecidability from its larger fixed family. See the [ledger](LEDGER.md) for the checked components and the limits of the native experiments.
