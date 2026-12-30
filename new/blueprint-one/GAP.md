# 05A · No fixed extra number of bits

**Theorem 1.** For every fixed integer $C\ge0$, it is NP-hard to distinguish
$$ N^*\le2^u\qquad\text{from}\qquad N^*>2^{u+C} $$
for the minimum total capacity of an [04 sharp controller](../blueprint-binary/REPORT-04.md). Every label can start. Undo knows the actual letter and gets one saved bit. Thus $2c_i\ge\sum_{j\in S_{ia}}c_j$ on every incoming single-letter fibre with positive integer capacities. The graphs are feasible at two and impossible at one, with just two letters, fibre size at most three and both state and incidence width at most three [by 05B](WIDTH.md). A polynomial construction even of a succinct allocation with declared packed width within $C$ bits of optimum would imply P = NP. The same holds for any constant copy factor.

## 1. A small integer population has to tell the truth

Take a 3-CNF on $n$ bits. Drop tautologies and repeated clauses. Set $K=2^{C+1}$ and $d=\min(n,3+\lfloor\log_2 K\rfloor)$. Introduce a nonnegative integer count for every assignment to every subset of at most $d$ variables. Denote the empty count by $k$. Require projection
$$ s_{S,x}=s_{S\cup\{j\},x0}+s_{S\cup\{j\},x1} $$
for each possible extension by one fresh variable. Require zero at the forbidden tuple of each clause on its own variables. Every equation has at most three distinct terms with coefficients $\pm1$. A satisfying assignment gives a binary solution of total one by restriction.

**Converse for $1\le k\le K$.** If $d=n$, take any positive full assignment. Otherwise whenever a variable splits into two positive cells, pin the smaller positive cell. Condition future tables by adjoining this pin. Projection persists, available depth decreases by one and the positive total is at most halved. After at most $\lfloor\log_2 K\rfloor$ pins no split can remain. At least three levels are still available. Every singleton has one value carrying the full total. Its wrong value has count zero in any available larger table by nonnegativity and projection. The deterministic tuple in each clause therefore carries positive count. Its forbidden tuple still has count zero after any compatible pins, and conflicting pins already rule it out. This proves satisfaction. [Lean](lean/One.lean) proves the list version. Collapse consistent repeats to their subset and assign conflicting lists zero. The tables are arithmetic witnesses inside the reduction. No controller consults an assignment or selects a history.

## 2. Signed equations with positive wires

Index the $v$ entries from 0 with $s_0=k$, and count $r$ term occurrences before pairing signs. Take powers of two $H$, $M=16KH$ and distinct odd primes $p_i>M$ as in §5. For a common integer $Y>0$ put
$$s_i=(-Y\bmod p_i),\qquad t_i=\lceil Y/p_i\rceil,\qquad p_i t_i=Y+s_i.$$
Every binary table occurs together with $M\mid Y$ in every interval of $P=M\prod_i p_i$ consecutive integers by the Chinese remainder theorem.

Use the [04A wire construction](../blueprint-binary/HARDNESS.md). A self-loop consumes one output and makes the other carry at least the sum of the external inputs. To divide incoming $T$ into $m$ wires, build a full binary halving tree with $D$ outputs, the least power of two covering $m$. Feed $D-m$ of them back to the root. If $z$ is the minimum leaf then $Dz\ge T+(D-m)z$. Every free output carries at least $\lceil T/m\rceil$, attainable simultaneously by doubling this ceiling at each earlier level.

For each term $a_i s_i$ send a separate $Y$ wire to a fresh $p_i$-divider. Route $\ell_i=(a_i p_i\bmod M)$ free outputs to a common $M$-divider and return the rest directly. Here $0<\ell_i<M<p_i$. Optionally add a unit $e\in\{0,1\}$ to the common divider. Return all its free outputs. The exact extra return above one $Y$ per term is
$$ \sum_i s_i+e+\left((-e-\sum_i \ell_i t_i)\bmod M\right). $$
Indeed add the unselected outputs to the rounded common sum. Both totals are monotone, so this gives a lower bound on **total return** even if individual input wires exceed $Y$.

When $M\mid Y$, $\ell_i t_i\equiv a_i s_i\bmod M$. Use two disjoint groups for each equation, one per sign, $e=0$. The two common rounding penalties sum to **zero or exactly $M$** according as the equation holds or fails modulo $M$. The first-divider costs still count on both groups. One more group has the single term $-k$ with $e=1$. It costs $M$ above base at $k=0$ and two at $k=1$.

## 3. Close the feedback

Add the following single dividers with all their free wires returned.

* $M$ independent $M$-dividers on $Y$ charge $M(-Y\bmod M)$, enforcing divisibility whenever the excess budget is below $M$.
* One $p_i$-divider for each entry charges $s_i$, bounding the sum of **all** entries by the excess.
* $L=3H/4$ extra $p_0$-dividers charge $Lk$.

Pad each signed group to four consecutive input wires with direct returns. Give the single dividers separate wires. Use a power of two $F$ covering all inputs and one loss chain. For example align groups to four-leaf subtrees and give each remaining circuit its own such subtree. Return unused wires directly.

A hub $X$ with one loop sends its other wire through delays to a full $F$-way binary splitter. Each leaf is at least $Y=\lceil X/F\rceil$. A loss chain of $b=\lceil\log_2(P+1)\rceil$ binary halvings returns one output each time and leaves its last remaining output unused. For $B=2^b$ its least return $J(Y)=\sum_{j=1}^b\lceil Y/2^j\rceil$ satisfies
$$ Y/B-b\le Y-J(Y)\le Y/B .$$
Let $E(Y)$ sum the above-base costs excluding the loss chain. Return everything to the hub. Necessarily
$$ FY\ge X\ge FY+E(Y)-(Y-J(Y)),\qquad E(Y)\le Y/B .$$
Conversely if $E(Y)\le Y-J(Y)$ take $X=FY$ and attain all auxiliary equalities. The magnitude $B$ never appears as a fanout.

## 4. Separate across a power of two

**Yes.** Use a satisfying assignment and its binary table. Choose the associated $Y$ divisible by $M$ in $[7BH/8,7BH/8+B)$, longer than the residue period. The common equation penalties vanish. The excess is at most $L+2r+v+2$. We arrange $b+2r+v+2\le H/8$. Thus the loss covers the excess and $X<FB(7H/8+1)$.

**No.** Suppose $Y\le 2^C BH$. Then $E(Y)\le 2^C H<M$. The first guard enforces $M\mid Y$. Every equation holds modulo $M$. Each absolute discrepancy is at most $\sum_i s_i\le E(Y)<M$, proving equality over the integers. The special test forces $k>0$, and $Lk\le 2^C H$ gives $k\le K$. Section 1 would give a satisfying assignment. Consequently $Y>2^C BH$ and $X>F(Y-1)\ge 2^C FBH$ in the no case.

**Promise.** For sufficiently large $Y$ the available loss exceeds even the sum of all maximum residue costs. Radix one fails at the hub loop with a positive return.

**Actual letters and total cost.** Use [05B §§2–3](WIDTH.md) with binary adders and target colors. Let $N$ count nonhub labels before inserting the long delay chain. In the yes witness every such label is at most $2X$. All ordinary returns together are at most $X$. Each occurrence divider's free total is covered by those returns, feedback enlarges a divider sum by less than a factor two, and joins sum disjoint wires. Insert $Q-1$ loop delays on the hub output with a power of two $Q\ge32(N+1)$. They each carry at least $X$ with equality possible. Thus
$$ N^*_{\rm yes}\le (Q+2N)FB(7H/8+1)\le QFBH=2^u,\qquad N^*_{\rm no}>2^C QFBH .$$
Every added label obeys the same two-letter contract.

## 5. Size and stronger conditional bound

Set $S=64+K+v+r$ and choose the least power of two $H\ge S^4$. Use the first $v$ primes above $M$. The standard bound on the $j$-th prime by $j^2$ for $j\ge6$ suffices. Each prime is at most $(M+v+1)^2$. Thus $M\le32S^5$, $b\le 2+(v+1)(12+10\log_2 S)$ and §4's numerical condition holds. A sieve of polynomial magnitude suffices. Size and construction time are polynomial in $S$ and the formula size. For fixed $C$ the table size $\sum_{j=0}^d\binom nj2^j$ is polynomial. This proves Theorem 1.

**Theorem 2.** Under deterministic 3-SAT ETH there is no polynomial-time executable allocation with worst-case overhead $o(\log m)$ bits for $m$ explicit labels, even in this restricted class. In particular an $m^{o(1)}$ copy-factor guarantee is excluded. The logarithmic additive order of [04B](../blueprint-binary/ALLOCATION.md) is sharp under this assumption.

Take ETH to assert that the infimum of constants $c$ permitting deterministic $O(2^{cn}\operatorname{poly}(|\varphi|))$ time on $n$ variables is positive. Given a hypothetical fixed-degree polynomial allocator, choose $C=\lfloor\alpha n\rfloor$ with small fixed $0<\alpha<1/4$. Use actual subsets and one extension equation per assignment and outside bit. After duplicate elimination the graph size and construction time are bounded by $2^{O((h_2(\alpha)+\alpha)n+o(n))}$ plus polynomial preprocessing, by the binary entropy bound on binomial sums. All polynomial degrees are independent of $\alpha$. For each fixed $\alpha$, $\log m=O_\alpha(n)$, so the overhead is eventually below $C$, whereas the gap exceeds $C$. Reading the output width distinguishes the cases. Taking $\alpha$ sufficiently small contradicts ETH since $h_2(\alpha)+\alpha\to0$. This gives an order bound without fixing the best positive constant. It is consistent with a relative bit PTAS because the optimum can be much larger than $\log m$.

[Exact controls](gap_check.py) test the identities and small integer populations. The general hardness proof is mathematical.
