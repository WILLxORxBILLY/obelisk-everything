# Appendix A · An exact finite classification

## A1 · Contract and theorem

Use the single-vertex, fair, whole-pair interface of [Report 09 §1](../09/REPORT-09.md). The legal scripts and their prefixes are
$$ W^i R_x \bar R_x W^j R_y,\qquad i,j\ge0. $$
One preparation, one silent wait permutation, deterministic pre-action binary answers and a real intervening undo. Every first date has the same menu. No choice sees a private clock, the other answer table or a fresh draw. Only a declared probe has a command label. Its undo carries no release. Missing requests are promises.

Write $A,C$ for endpoints and $B$ for the middle. There is exactly one cross tail $AC$ with constant product mean $k$ from gap two, in at least one orientation. Saturate it on finite carriers, checking for conflicts. We exclude self tails here. They can be treated separately by [09.5](../09/REPORT-09.md). At gap zero request any subset of the remaining local correlations. At gap one the seven available positions are
$$
 3=BB',\quad 4=AA',\quad 5=CC',\quad
 6=AB',\quad 7=CB',\quad 8=BA',\quad 9=BC'.
$$
Primes mean one wait. Positions 0, 1, 2 denote $AC,AB,CB$. We write products for their expectations when giving a menu. Marginal fairness makes the four cells at signs $u,v$ exactly $(1+uvr)/4$ at correlation $r$. In particular a noisy row has $|r|<1$.

**Theorem 10.1.** A common period of 12 suffices for every menu contained in a row of the table on the next page, up to endpoint exchange and mathematical time reversal. This includes **every choice of at most four positions** from 3 through 9, with any local rows and any $k$. It includes all four directional comparisons tested together. The decision procedure gives a realizing mixture or a separating inequality. No assumption on equal weights, independence, number of seeds or the initial phase is required.

<!-- page -->

## A2 · Certified menus and proof objects

| Step positions | Tail | Vertices | Facets | Longest lag used in local proof |
|---|---|---:|---:|---:|
| 34567 | any | 47 | 40 | 1 |
| 34568 | any | 55 | 105 | 3 plus orbit |
| 34569 | any | 47 | 40 | 2 |
| 3568 | any | 42 | 43 | 2 |
| 3678 | any | 36 | 36 | 2 |
| 45678 | any | 52 | 52 | 2 |
| 4678 | any | 30 | 34 | 2 |
| 5678 | any | 48 | 42 | 2 |
| 6789 | any | 60 | 44 | 2 |
| 36789 | zero | 124 | 52 | 2 |
| 456789 | zero | 136 | 116 | 2 |

The first nine templates cover 99 of the 99 step subsets through size four and ten of the 21 of size five. For the count through four, classify by the number of self steps. With all three self steps there is at most one other comparison. With two, the two other comparisons may use one arm twice or both arms once, covered by 34568 or by 34567 and 34569. With one self step there are at most three cross steps. A missing direction can be placed at 9 by symmetry. Use 3678, 4678 or 5678. With no self step use 6789. The same covering works for submenus by adding unconstrained positions. See [all masks](data/summary.json).

The [integer certificate](data/certificates.json) specifies the entire computation in ten coordinates. Each vertex is a denominator followed by ten numerators. Zeros outside the active coordinates are placeholders. Each is accompanied by a list of weights and three literal words in order $A,C,B$. Each cut is a constant followed by ten integer coefficients, then its proof multiplier. For the two zero sections $k$ is fixed outside the active coordinates. We prove exact equality of two descriptions, the intersection of the listed inequalities and the convex hull of the listed experiments. Only small representative sets are stored.

<!-- page -->

## A3 · From an actual device to local inequalities

Each initial point gives a periodic table because undo cancels and the wait has finite order. Lift a second date by sufficiently many whole orders to see that $E[A_t C_s]=k$ for all $s,t$, even if only one direction was offered. Average the whole law over a common cyclic translation and a global sign. The requested rows are invariant under averaging. This is a proof on periodic words, requiring neither inverse access nor an invariant physical preparation.

For each cut $g$ in the certificate, write $g(v)$ for its affine value on the ten products. A multiplier has form
$$ (q,e,u_0,\ldots,u_{h-1},v_0,\ldots,v_{h-1}),\qquad q>0.$$
Store the last $h$ letters of each endpoint, plus the current middle sign. A directed edge appends one letter of each and deletes the oldest. Write the resulting blocks as $a_0,\ldots,a_h$, $c_0,\ldots,c_h$ and $b,b'$. Evaluate $g$ on the last two columns. Charge the edge
$$
 qg+e a_{h-1}c_{h-1}
 +\sum_{j<h} \big[u_j(a_j c_h-a_h c_h)+v_j(a_h c_j-a_h c_h)\big].
$$
The $e$ term is allowed only on a zero section. The extra terms average to zero by saturation. For each graph the checker constructs integer distances $D$ by relaxation from zero, then checks on **every** edge that charge plus $D(\text{source})-D(\text{target})$ is nonnegative. Summing on a cycle proves $E[g]\ge0$. There is no rounding tolerance. The complementary orbit cut is proved in A4.

Negating either endpoint, exchanging them and reversing word order give further valid inequalities and experiments. Only symmetries preserving the active coordinate set are used inside each certificate. Complementing all signs is a free symmetry of the mathematical model realized by an initial shared fair sign, counted in execution size. In particular these tests never ask for three answers on one script.

<!-- page -->

## A4 · The missing orbit inequality

**Theorem 10.2.** Write $u=(A+A')/2$, $v=(B'-B)/2$ at an oriented edge. Then
$$
 |k|\le E[(u-v)^2]
 =1+(AA'-BB'-AB'+BA')/2 .
$$
Replace $B$ by its negative for the opposite orientation. Interchanging endpoints gives the corresponding second inequality. In the certificates the canonical form is $2-2k-BB'+AA'-AB'+BA'\ge0$.

Indeed on one orbit the average of $u-v$ is the average of $A$. Multiply it by the average of $C$, bounded in absolute value by one. For integer $u-v$, the absolute value is bounded by the square. Averaging across the original law gives the inequality because the average of the two time means multiplied together is $k$ by saturation. Expanding the square cancels the two same-date $AB$ terms by translation. [Lean](proof/Orbit.lean) checks the underlying arithmetic and telescoping. An equivalent proof multiplies each local defect by a bounded signed mean of $C$ and sums.

This is the only nonlocal ingredient in the table. It cannot be replaced by looking at any fixed number of dates in a stationary trace. The sharp witness in Appendix B fails this inequality but can agree with the full specification out to any preassigned lag by varying a rational parameter. The support obstruction already uses the four steps 3468.

More generally, if any integer-valued local expression $L$ is $A$ plus a difference of a bounded function along the shift, then $|k|\le E[L^2]$ by the same proof. The inequality is useful on the stated interface only if its square can be evaluated or bounded from actual requests. The present choice uses a half difference and half sum. Their combination is always integral.

<!-- page -->

## A5 · Exact enumeration and realization

For each representative vertex, choose its listed word triple with the stated rational probability, a uniform cyclic phase and a common fair sign. Read the three signed letters. Advance the phase cyclically by the one wait. Use identity probe permutations and actual identity undos. The [checker](verify.py) recomputes every displayed coordinate and every ordered endpoint lag modulo the word length under this law, including the join. It also checks the transformed words. Lengths divide 12. Any convex mixture stays physical by drawing its component only once.

For completeness homogenize a vertex to $(d,n_1,\ldots,n_m)$, where $d$ is the denominator. The dual cone consists of the affine forms nonnegative there. Here is the exact double description used in the checker.

1. Select $m+1$ independent rows by integer elimination. Their dual basis up to positive scale generates the first cone. Track the set of tight rows for each primitive ray.
2. Cut by the next inequality. Keep all nonnegative rays. From positive ray $f$ and negative ray $g$ with values $r,-s$, insert the primitive normalization of $sf+rg$ exactly when they are adjacent. The common tight rows describe the smallest face containing both. It is two-dimensional exactly when these are its only two extreme rays. This is tested by intersecting incidence sets.
3. A new extreme ray on the cutting plane lies in the relative interior of a previous face. If that face is cut transversely, its dimension must have been two. Faces contained in the plane contribute old rays only. This proves the update. All cones are pointed by initial full rank and have interior because the first coordinate is positive. The second enumeration checks the same rank condition on the computed normals.

Every final dual ray occurs among the verified cuts. Every cut is nonnegative on all listed experiments. Dualizing back reconstructs exactly the expanded vertex set. Thus every possible target belongs to their convex hull. Solving on just the requested coordinates proves the same result for missing rows. The emitter's floating point search plays no role in this proof. The JSON and integer checker suffice to reproduce every inclusion.

By linear dependence a feasible mixture needs at most $m+1$ vertices. The certificates use at most twelve word phases per vertex before the fair sign doubling. Even a disjoint implementation needs at most $24(m+1)$ points. Its wait order divides 12. Memory minimization is a separate optimization.
