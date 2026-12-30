# 05C · Round only where a row fails

[Compiler](src/lib.rs) · [Certificate checker](audit.py) · [Measurements](evidence/scaling.csv) · [Lean](lean/README.md)

## 1. Selective LP slack

Keep the [04B](../blueprint-binary/ALLOCATION.md) notation. First test feasibility. A tight component consumes both source slots internally and all internal arrivals at a given target enter on the same letter. Any external arrival on that letter is impossible. Each feasible tight sink has a primitive positive integer balance vector $p$. Recover it by dividing the real LP numerators on that component by their gcd. For given external loads, use the smallest integer multiplier $k\ge1$ such that $2kp_i$ covers every external row at $i$. If external loads grow by an integer factor of at most $A$, this multiplier grows by at most $A$. No tight sink sends an edge outside.

Let $T$ contain the other $t$ labels. Find the least real widths $l\ge1$ and take the lower bound $L_T=\lceil l_T\rceil$. Extend by the primitive sink formula. If $L$ passes every inequality, stop with exact copies.

Otherwise start with no marked rows. On $T$ find the least real $v\ge1$ subject to
$$ 2v_i\ge\sum_{j\in S_{ia}} v_j+g_{ia},\qquad g_{ia}\in\{0,1\} $$
where $g$ is the mark mask. Reuse the original real solution for the first empty mask. Try $U_T=\lfloor v_T\rfloor$. Mark all currently violated rows and repeat. If none fail, extend the integer vector over the sinks. A marked row cannot fail again, since
$$2\lfloor v_i\rfloor>2v_i-2\ge\sum_{j\in S_{ia}}\lfloor v_j\rfloor-1$$
and both integer sides force coverage. A row containing its own target never needs a mark since $v_i$ already covers the sum of its other terms and flooring preserves that inequality. Even rounded loads are also safe. For denominator $D$ the sharper numerator allowance $D-1$ is enough and is sharp uniformly over rows, as [Lean](lean/One.lean) proves.

Thus the method takes at most one more LP than the number of transient rows, and no more than $2t+1$ in total. The old unit-slack solution satisfies every new LP. All minima exist by sublevel compactness and closure under coordinatewise minimum. The sum-minimizer is simultaneously least, so the final executable vector is **componentwise no larger than the corresponding default 04 allocation**. This comparison precedes optional precision refinement. It trades more potential LP calls for smaller widths. A unit column encoding the right side exists only in the LP. Its artificial row indices are absent from compiled transitions.

## 2. Instance bound and a one-bit test

If $h$ distinct targets acquired marks, then
$$L\le c^*\le U\le A L,\qquad A=1+\sum_{k=1}^t\min(k,h).$$
For $h=0$ feasibility of $L$ or of the unmarked floor proves equality. In general order transient indices by decreasing $r_i=v_i/l_i\ge1$ and consider the prefix of length $k$ with $r_k>1$. Each prefix coordinate must have an active row since $v_i>1$. Choose such a row with matrix entries $P_{ij}=1/2$ on its sources. Write $W_{ij}=P_{ij}l_j$. Row sums are at most $l_i$ and column sums at most $l_j$. The internal deficit
$$D_k=\sum_{i\le k}l_i-\sum_{i,j\le k} W_{ij}$$
is at least $1/2$. Otherwise every internal column would use both slots inside the prefix, forcing a tight sink there by taking a terminal strongly connected class. The external mass in those rows is at most $D_k$. Summing the active equations gives
$$D_k(r_k-r_{k+1})\le\tfrac12\sum_{i\le k}g_{i,a_i}\le\tfrac12\min(k,h).$$
Indeed missing internal column weights carry ratios at least $r_k$, while external weights carry ratios at most $r_{k+1}$. Use $r_{t+1}=1$ if the last prefix includes everything. Telescoping to one and extending the sink multipliers proves the bound. This improves the former $t(t+1)$ factor, especially when few targets need help.

**A posteriori certificate.** If $\sum U\le 2^{1+\lceil\log_2\sum L\rceil}$, the returned program is within one packed bit. The LP dual and primitive rays prove the lower bound. The actual interval packing proves the upper bound. This works even when $U$ exceeds twice the raw lower sum. The optional [bit PTAS](../blueprint-binary/ALLOCATION.md) uses the improved bounds unchanged.

**Structural sufficient test.** If every ultimately marked row has positive slack at the true integer minimum, $2c^*$ meets the marked LP. More generally any nonnegative discounts $b$ with $2c_i^*-b_i\ge1$ and
$$2b_i+g_{ia}\le \sum_{j\in S_{ia}} b_j+2(2c_i^*-\sum_{j\in S_{ia}}c_j^*)$$
give the same conclusion by testing $2c^*-b$. The minimum LP and sink extension then imply $U\le2c^*$. This is conditional since finding those margins can itself be expensive. The preceding total test is directly available to the compiler.

## 3. A family on which the old overhead diverges

Use [fixture](src/lib.rs) with $b\ge2$, $B=2^b$, $d$ delays per layer and the two-layer construction of 04A. The hub $X$ receives one unit, its own loop, all free returns of a divisor-three gate and the return of a loss chain of length $b$. The hub output goes through $d$ loop delays to a two-way split of value $Y$, one wire per gate. The simultaneous least vector is layer symmetric by min closure. For any symmetric feasible vector
$$2Y\ge X\ge 1+3\lceil Y/3\rceil +J(Y),\quad J(Y)=\sum_{j=1}^b\lceil Y/2^j\rceil.$$
Consequently $Y-J(Y)\ge1+(-Y\bmod3)$. The real minimum has $Y=B$, $X=2B$. Integrally no $Y<B$ works. At $Y=B$ the loss is one but three does not divide $B$. For $B<Y\le3B/2$ the loss equals
$$ Y-J(Y)=1-b+\lfloor(Y-1)/B\rfloor+\operatorname{popcount}((Y-1)\bmod B).$$
This follows by summing floors of $(Y-1)/2^j$. The first point in this range with loss one is $Y=3B/2$, divisible by three. Hence $X=3B$ there. All intermediate least values are attained by equality or the rounded chain. Monotonicity proves coordinatewise minimality.

Report 04's uniform slack increases the hub load by at least $2d$ beyond $X$ at the last delay. The fanout covers that amount, so $Y/B\ge Y-J_{\rm real}(Y)\ge 1+2d$ for its real solution, where $J_{\rm real}(Y)=Y-Y/B$. The actual inequality also gives $X\ge1+2Y-Y/B$. Thus its floored allocation costs $\Omega(d)$ times optimum as $d$ grows at fixed $b$, an unbounded additive bit loss.

For the selective guard only the divisor gate fails on the initial floor. Its real root and leaf are $2B/3,B/3$. With $b$ even the root fails, adding one unit. With $b$ odd the two leaves fail, adding two units. Write $g$ for that total. Summing the gate inequalities gives an extra return of at least $g$, attained by equality. Hence the next real solution has $Y=(1+g)B$ and $X=2Y$. The chain and delays are integral. With even $b$ the gate values are $2(Y+1)/3,(Y+1)/3$ and integral. With odd $b$ the root and leaves are $(2Y+1)/3,(Y+2)/3$, flooring to $2Y/3,Y/3$. All rows pass. The result is within a factor two of optimum coordinatewise for every delay count. Even the unit input stays one. [Tests](tests/guards.rs) and the [reference sweep](examples/scaling.rs) compare the closed form and actual allocations.

For $b=8,d=32$ the lower, optimal, guard and old totals are 35,502, 53,248, 70,998 and 3,157,276. The corresponding live widths are 16, 16, 17 and 22 bits. This is an algorithmic improvement on this family. The [gap theorem](GAP.md) concerns all polynomial-time algorithms on the wider class.
