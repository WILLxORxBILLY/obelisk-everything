# 03B · The integer threshold obstruction

**Theorem.** For an explicit partial deterministic controller on distinct live labels, deciding whether the simultaneous least integer capacity at a designated label $X$ is at most a binary threshold $K$ is NP-complete. This holds even at radix two with at most three sources per incoming fibre, under the promise of feasibility at two and impossibility at one. Computing the least vector in polynomial bit complexity would imply P = NP. Finding the minimum *feasible radix* is a polynomial-time LP question.

Use [report 02A](../blueprint-realization/LIFT.md). Every block may start, a fixed input letter is known on reversal, and the inverse gets just the current code and one digit. Give every state a distinct display and every legal edge unit weight. No hidden selector is used.

## 1. Upper bound

Positive integer capacities are closed under componentwise minimum. A nonempty feasible set therefore has a least vector, attained by taking minima of finitely many coordinate minimizers. The LP vertex bound $n!R^n$ from report 02A bounds a feasible integer witness, hence the least vector. If the threshold is attainable, this gives a polynomial-bit witness. Checking it uses additions and comparisons. Thus the decision problem is in NP. Binary search per coordinate also gives the function upper bound with an NP oracle.

## 2. Legal rows

Use a fresh letter for each fibre into $W$. With source set $S$ this expresses $\sum_{s\in S}s\le2W$ in capacity notation. Every source has exactly one successor on this letter. Other sources are disabled.

* $W\ge U$ uses $S=\{W,U\}$.
* $W\ge U+V$ uses $S=\{W,U,V\}$.
* $W\ge\lceil U/2\rceil$ uses $S=\{U\}$.

For repeated or coincident operands use distinct fresh lower copies $L\ge U$. A larger copy can only tighten the required inequality. Take exact copies for sufficiency. Doubling and addition realize multiplication lower bounds by positive integers in linearly many rows in their bit length. Halving with ceiling repeatedly divides by powers of two with one final ceiling. Constants use multiples of a source $Z\ge1$, set to one for sufficiency. Omit zero terms.

To impose $mb\ge a$ take a power of two $D\ge m$ and require
$$ b\ge\left\lceil(a+(D-m)b)/D\right\rceil.$$
Build the right side as above and feed the result back into $b$ by a lower-copy constraint. This is exactly the desired inequality. For fixed boundary values, monotonicity proves necessity for every choice of auxiliaries. Conversely evaluate each acyclic right side at those boundary values and take its exact integer auxiliaries. This argument permits feedback between boundary variables.

## 3. Excluding a single residue

For $m\ge3$, $0\le h<m$, $d=m-2+h$ and a power of two $B>d$, require
$$ B a\ge(B-d)X,\qquad mb\ge a,\qquad X\ge mb+h .$$
Use multiplication by $B-d$ and halving for the first, feedback for the second, positive multiplication and addition for the third. A larger $Z$ only strengthens the constant $hZ$.

When $X\ge B$ and $d(X-B)<B$, the least $a$ is $X-d$ since $\lfloor dX/B\rfloor=d$. Hence positive auxiliaries with $Z=1$ exist iff the interval
$$ [X-h-(m-2),\ X-h] $$
contains a multiple of $m$. These $m-1$ consecutive integers miss all multiples precisely when $(X+1)\bmod m=h$. [Lean](lean/Residues.lean) proves both scalar identities and the positive auxiliary equivalence.

## 4. Reduction and promise

Start with the NP-complete three-distinct-variable 3-SAT case. Assign each variable a different odd prime $p_i$ using the first such primes. Their magnitudes are polynomial in the variable count, so a sieve suffices. Put $P=\prod_i p_i$. Use these forbidden residues of $X$.

1. For variable $i$ forbid $2,\ldots,p_i-1$ modulo $p_i$. The remaining values encode its Boolean assignment.
2. For a clause take $m$ the product of its three primes. The unique falsifying local assignment specifies a single residue modulo $m$ by the Chinese remainder theorem. Forbid it. Even scanning this small modulus is polynomial.

For each forbidden residue $r$ set $h=(r+1)\bmod m$. Choose a power of two $B>2P\max m$, impose $X\ge BZ$ and set $K=B+P-1$. In this window $d(X-B)<B$ for every test. The window contains one representative of each residue modulo $P$. Thus a feasible vector with $X\le K$ gives a consistent satisfying assignment. Conversely a satisfying assignment has a representative in the window. Set $Z=1$ and choose the exact auxiliary values there. The graph size is polynomial because the small moduli have polynomial **magnitude** and $B$ has polynomial **bit length**. All edges are explicit.

**Promise check.** Outside the window $X=2B$ always works with $Z=1$. Take $a=2B-2d$, $b=\lceil a/m\rceil$. Then $mb+h\le2B-2d+m-1+h\le2B$ since $m\ge3$. All positive auxiliaries can be filled in. At radix one a single copy row $\{W,U\}\to W$ would force $U\le0$. Include a harmless fresh copy of $Z$ to guarantee this row. The minimum feasible radix is therefore exactly two for every instance.

This proof uses a growing set of legal letters. It gives no hardness claim for bounded alphabet size, injective letters or pure feasibility. It also uses no weighted population result. The reduction and gate compilation are mathematical proofs. [Arithmetic checks](check.py) test the local identities. Lean covers the scalar step. The complete NP-completeness reduction has not been formalized.
