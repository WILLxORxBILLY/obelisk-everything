# What repeated balanced comparisons still miss

[Report 27](README.md) · [Classification controls](classes.py) · [Exact laws](mass.log) · [Formal witnesses](lean/Lean.md)

## 1. An exact phase diagram

Here the law itself is the unknown, so conditional fairness is deliberately relaxed. Keep positive mass at every word. Use $a,b,F$ from [the free-mass calculation](Free.md).

**For the one scalar mean residual, the precise feasible region is $F\le0$.** At the boundary every conditional phase law is uniform. In the interior none of the solutions has all these laws uniform. Necessity follows from the square identity. For sufficiency use the same strictly positive phase law at each address,
$$
 p_e=(1-e)\,\mathrm{Unif}+e\delta_0,\qquad 0\le e<1 .
$$
Then $u_j=e f(j)$ and $v_j=e^2$. The averaged error is
$$
 F+\left[64a-6T_0a(1-a)+12a^2 b^2\right]e^2
    +3a^2(1-a)^2e^4 .
$$
This increases strictly from $F$ to the positive limit $3((b+a)^4+(b-a)^4)/2$. Hence exactly one such $e$ works. This uses actual cyclic balance, with no stochastic clock. When $b\ne0$ and $e>0$ the two individual errors differ. Mean crossing has strictly less content than requiring every crossing. When $b=0$ both errors agree. Even every balanced sign can then pass with a strongly concentrated common phase law.

A smaller interior region defeats **all** balanced signs at once even at nonzero depth. Use opposite parameters $e,-e$ on each pair of equal addresses for $0<e<1/511$. For every balanced sign shared by the addresses, $u=0$ and $v=e^2$. One can trade an increase of $a$ for this lost variance keeping $a(1-e^2)$ fixed. [Lean](lean/Lean.md) gives two exact rational alternatives. One has the old $d,U,r^2$ with $a=1048576/38535021$ and $v=1/262144$. Another has equality within all 286 flat masses and equality within all eight address totals. For the former the old $W$ changes from zero to $Ue^2$. A fourth-return experiment distinguishes two laws that agree on every one of these geometric coordinates. Such tests need conditional reuse or supplied operator access.

## 2. A single exceptional phase survives even readdressing

Give the 512 phase columns equal total probability on the active part. Conditional on activity, every entry of the $8$ by $512$ array is $1/4096$ except in column zero. There give four addresses $(1+c)/4096$ each and four $(1-c)/4096$ each, $0<c<1$. Permit any common permutation of phases and any permutation of addresses separately at each phase. This grant is even larger than the actual advance and address slides. It moves the exceptional column or its entries and preserves the form of the array.

Let $\eta_A$ denote the new vector of four $c$ and four $-c$, with exceptional phase $i_0$. For every shared balanced sign $g$ the address probabilities and biases are
$$
 w_A=(512+\eta_A)/4096,\quad m_A=\eta_A g(i_0)/(512+\eta_A),
 \qquad u=0,\quad v=\frac{c^2}{512^2-c^2}.
$$
Taking $a=a_* /(1-v)$ and $b=b_*$ therefore reproduces **every original counted coordinate** of every such sign before and after every such word. At $c=1/2$, $a=699050/25690063$ and $v=1/1048575$. The active marginal phase stays uniform. The conditional ones change. This is indistinguishability by the crossing readings, not invariance of the array under those permutations. The [replay](mass.py) verifies all 70 address placements. This example explains why merely adding address motion to a common balanced-sign test can fail. In [the recovery theorem](Recovery.md) a coarse comparison first prevents exchanging conditional predictability for active mass.

## 3. Classification on the actual product algebra

Hold the eight original addresses fixed for the conditioning. Use only phase-restored products of translated four-slide toggles, with no intermediate read. Require every product whose phase sign is balanced to cross individually. This is a strengthened list of tests, and a complete algebraic question about the actual trace. Assume $b\ne0$.

**Result.** The marginal phase is uniform. Among the 256 opposite pairs, at most seven can have an exceptional total profile across addresses, and at most seven can have an internal difference. The two sets may differ but must balance their squared lengths within each residue class modulo four. The precise conditions below are necessary and sufficient. The same theorem for products of the individual original sign slides replaces four by sixteen.

Write $P_j(i)=\binom ij\bmod2$. The binary translates of the four-slide bit span the Pascal prefix through 258 by [Report 26](../triangle/Transport.md). This includes all functions on the low eight bits and the high bit times the span of $1,i_0,i_1$ where $i_0,i_1$ here denote low binary digits. Consequently an attainable product sign chooses the set $T$ of opposite pairs whose signs differ by **any affine predicate on the low two bits**, and chooses the first-half signs arbitrarily. Conditional on $T$, balance requires equally many plus and minus signs on unsplit indices. For the original single-slide bit the prefix ends at 264. Then $T$ is specified by $g(i\bmod8)+c i_3$ with arbitrary binary $g$ and bit $c$. In either case the allowed differences separate exactly the stated residue classes. They are actual XORs using a common address and reversible delays. Their complements are also available since the constant bit is in each span.

Comparing $g,-g$ forces $u_g=0$ because their $v$ agree and equality of the squared radii gives $(b+a u_g)^2=(b-a u_g)^2$. In particular all four-slide delays are present, giving uniform marginal phase by the real rank test. Then the scalar equation forces the same $v_g=v$ for every balanced product, by strict decrease of $3(b^2+U)^2-64U$ in $U$ on the physical interval.

Put $z_i(A)=\sqrt{w_A}(p_A(i)-1/512)$. The real vectors $z_i$ are perpendicular to $\sqrt w$, so they live in at most seven dimensions, and sum to zero. For $0\le i<256$ set
$$
 D_i=z_i+z_{i+256},\qquad E_i=z_i-z_{i+256}.
$$
Use the following tests on a positive table with uniform marginal phase.

* There are pairwise orthogonal vectors $d_i$ with $D_i=d_i-\bar d$, where $\bar d=\sum_i d_i/256$. The vectors $E_i$ are also pairwise orthogonal.
* $E_i\cdot d_j=0$ whenever the two indices are in different residue classes. Within each residue class the totals of $\|E_i\|^2$ and $\|d_i\|^2$ agree.
* With $v=\sum_i\|d_i\|^2$, require $3(b^2+a(1-v))^2=64a(1-v)$.

**Proof.** Every completely split assignment is balanced. The squared norm of $\sum_i \sigma_i E_i$ is constant for all choices of signs $\sigma_i$. Its two-coordinate coefficients force pairwise orthogonality. For completely unsplit assignments the same calculation on the middle slice of signs gives the centered orthogonal representation for $D$ by the lemma below.

For a mixed assignment the squared prediction is
$$
 \left\|\sum_{i\in T}\sigma_i E_i+
             \sum_{j\notin T}\sigma_j d_j\right\|^2 .
$$
The subtracted center cancels by balance. Vary one split sign. Orthogonality forces $E_i$ perpendicular to every balanced sum on the complement. Differences of coordinates there are spanned by balanced signs, and the complement has at least 32 indices, including a zero $d_j$. Thus $E_i\cdot d_j=0$ for each unsplit $j$. Every two different residue classes can be separated in the required orientation. The remaining equality says that the sum of $\|E_i\|^2-\|d_i\|^2$ on every allowed $T$ vanishes. The real indicators of these sets span the class functions. Indeed their sign versions are all the characters of the space of evaluations on the binary difference code, restricted to the distinct class rows. Character orthogonality separates those rows. Hence the required equality holds class by class. Reversing these steps proves sufficiency.

**Middle-slice lemma.** Suppose $m$ is even, $m\ge6$, $\sum D_i=0$, $\operatorname{rank}(D)=r<m-2$, and $\|\sum\sigma_i D_i\|^2$ is constant over balanced sign vectors. Write $K_{ij}=D_i\cdot D_j$. Interchanging unlike signs at $i,j$ shows $K_{ik}-K_{jk}$ is constant for $k\ne i,j$, by exchanging two signs among the remaining indices. Hence off the diagonal $K_{ij}=a_i+a_j$. For instance subtract row zero from each other row and use symmetry to fix the common offset. With $P=I-11^*/m$ and $K1=0$ this gives $K=P\,\mathrm{diag}(t)\,P$. If all $t_i$ are nonzero the rank is at least $m-2$, impossible. Comparing any coordinate to one zero coordinate shows $t_i\ge0$ by positivity. With $t_j=0$, the vectors $d_i=D_i-D_j$ have Gram matrix $\mathrm{diag}(t)$ and recover $D_i$ after centering. This proves the lemma.

The bound seven is sharp in each list. Choose seven orthogonal small directions perpendicular to $\sqrt w$ at seven pair indices and set $E_i=d_i$ on them, zero elsewhere. Center $D$ and invert the pair equations. The resulting laws are positive for sufficiently small scale. To place them on the counted meridian take $b=b_*,a=a_* /(1-v)$. [Exact controls](classes.py) also exchange the location of one direction between distinct pairs in the same class. This can be invisible to the four-slide algebra and visible to the single-slide algebra.

## 4. The largest balanced family and arbitrary address permutations

For a mathematical test with **every** balanced sign on the 512 phases, apply the lemma directly to the columns $z_i$. Exactly the same shell equation holds, now with $z_i=d_i-\sum_j d_j/512$ and at most seven orthogonal exceptions. These tests need not all be actuated by the packet.

One can sharpen even the actual product-algebra classification if arbitrary independent address permutations in each phase column are granted before testing. For $b\ne0$ the only possibilities are the uniform active array and arrays with **one exceptional column**, subject to the scalar shell. The exceptional column may have any positive entries of total $1/512$ conditional on activity.

To prove this, use columns of the joint active table $w_A p_A(i)$. By section 3 at least $2(256-14)=484$ columns equal a common vector. That vector must be constant across addresses. Otherwise permuting half of those identical columns by the same changing permutation leaves no value with multiplicity 484. Now sort each column independently in descending order. Subtract the uniform column from each. For two different exceptional columns their residuals $x,y$ would be nonconstant decreasing vectors with zero sum. The new row masses $w$ are decreasing. Hence
$$
 \sum_A x_A y_A/w_A>0 .
$$
Indeed their covariance with weights proportional to $1/w_A$ is strictly positive by the pairwise difference formula. Their weighted means are both nonpositive by the opposite ordering of $1/w_A$ and the residuals. But the exceptional sums on distinct opposite pairs must be orthogonal in this very metric. The common pair baseline is determined by the many unchanged columns. Thus all exceptions lie in just one opposite pair. Equality of split and unsplit squared lengths then gives orthogonality even within that pair, excluding a second exception. Conversely one exceptional column works by the calculation in section 2 with arbitrary centered offsets $\eta_A$ and $v=\sum_A\eta_A^2/(4096(512+\eta_A))$. The larger permutation grant here is for an obstruction. No assertion of universal individual address control in the original register is needed.
