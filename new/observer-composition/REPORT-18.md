# 18 · One actor before and one after

[Lean theorem](realize/spine/Two.lean) · [Native distinction](realize/spine/Two.obl) · [Full audit](realize/spine/two.py) · [Adaptive decoder](realize/spine/adaptive.py) · [Interactive, choose Two sides](realize/index.html) · [Plate](realize/evidence/plate-7.png)

**In the guarded production language, a single yes or no observation suffices to recover the entire action of an unknown word if we can vary one actor before it and one after.** Equality on precisely these tests is equivalent to equality under all compositions and continuations. No rank bound is needed. With rank $r$ the number of tests required in the worst case grows as $2^r$, even though each experiment has only two surrounding letters.

The recent [Relational Origin 08](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0dd690e6/new/relational-origin/REPORT-08.md) recovers unnamed actors from a supplied multiplication table and identifies the one-sided states of feasibility. Here **no multiplication table of the unknown effects is supplied**. We assume the actor names and the ability to ask feasibility in stated contexts. The two results start with different data. [17](REPORT-17.md) explains the additional step from determining an effect to implementing it.

## 1 · Contract and smallest example

Use the separated generated profiles of [16 §2](REPORT-16.md) with reciprocal alternating pairing $B$. Letters are all nonzero profiles. Write $a(x)=B(x,a)$. On a hit, $P_a$ sends $x$ to $x+a$. On a miss the run fails. A word is read left to right, with the empty word the identity on nonzero profiles. Observe only $L(w)$, whether **some** nonzero input survives every letter. The native total convention agrees on survival because zero is absorbing and a hit never outputs zero. This observation is an existence test. A single run on an unknown initial input does not implement it.

In the plane with $A,B,C=A+B$ nonzero, $A$ swaps $B,C$ and fails on $A$. The word $AA$ fixes $B,C$ and fails on $A$. Every possible suffix gives the same feasibility because the ranges coincide. Every possible prefix alone gives the same answer because the domains coincide. Yet

$$L(BAB)=0,\qquad L(BAAB)=1.$$

For the second word start at $A$, then visit $C,B,C,A$. No test with fewer than two surrounding letters can be complete, even if the number of individual tests is unrestricted.

## 2 · An exact theorem

Let $G_w$ be the graph of the partial action and define $S_w(a,b)=L(awb)$.

**Theorem 18.1.** For any two words $w,t$ these conditions are equivalent.

1. $S_w=S_t$ on all pairs of letters.
2. $G_w=G_t$ on all nonzero inputs.
3. $L(pwq)=L(ptq)$ for every pair of words $p,q$.

The two outer letters may coincide. Zero tests can be filled in as false. Finiteness, a probability law and a choice of input are unnecessary. The full set of letters and the specified action are essential to this proof.

**Proof.** Each $P_a$ permutes its own hit set by an involution. Therefore

$$S_w(a,b)=1 \iff \exists(x,y)\in G_w,\quad a(x)=b(y)=1.$$

For a nonempty word, the survivors satisfy a finite conjunction of all-one linear tests. Indeed the first guard is a linear hit. Pulling back a later hit test $b$ through the first success adds the first guard $a$ and changes $b$ to $b+B(a,b)a$. This is the [16 transfer](realize/dictionary/Production.lean). Consequently every omitted nonzero input fails at least one linear test passed by every survivor.

Every surviving input moves by the same displacement $s$, the sum of the actors. Thus $b(y)=b(x)+b(s)$. Moreover the final actor $\ell$ hits every output. On the surviving pairs **the complement of any input reading is an output reading**. Take $b=a$ when $a(s)=1$ and $b=a+\ell$ otherwise. The zero form is harmless.

Call a row of $S_w$ full if it contains a one in every column containing any one. For a nonempty word this holds precisely when the input reading is one on every survivor. The forward implication follows by testing the complementary output reading. If any survivor misses the input reading, this column has a one somewhere since that input is nonzero, but misses the proposed row. The converse follows directly. Thus the full rows recover the domain by their simultaneous equations. The everywhere-failing word gives a zero matrix. The empty word gives an all-one matrix on nonzero names, since two nonzero binary linear forms can simultaneously take value one. No nonempty word gives this matrix. A surviving input $x$ would have to hit the full row $x$, violating self-silence.

For each recovered input $x$ and every $a$ hitting it, $a(y)$ is exactly the diagonal bit $S_w(a,a)$. Indeed that reading after the word is the same on all survivors with $a(x)=1$. To recover a reading $c$ missing $x$, choose any $a$ hitting $x$. Both $a$ and $a+c$ hit $x$ and the sum of their readings gives $c(y)$. Separation determines $y$ uniquely. This proves 1 implies 2. Composition of partial functions gives 3, which includes 1.

[Two.outside and Two.exact_graph](realize/spine/Two.lean) check the equivalence of the sandwich observation and graph equality in Lean over the actual [Origin.Rows](realize/peers/origin/Origin.lean) interface, importing [Guard](realize/peers/origin/Guard.lean). The domain argument there compares two candidate words directly. No induction on dimension or finite enumeration is involved.

## 3 · What the quotient costs

If the interface accepts arbitrary words as reusable **factors** under concatenation, observes feasibility and can place a new factor on either side, its minimal exact semantic carrier is the monoid of these partial actions. Theorem 18.1 proves separation. Evaluation is a homomorphism onto it by construction. Thus the minimum number of codes in the freely tabulated model of [17 §4](REPORT-17.md) is exactly its size, given named installable letters and the empty word. A device receiving only later letters has a different interface.

| Rank | Feasibility alone | Any suffix | Arbitrary prefix alone and suffix alone, recorded separately | One letter each side | Minimum reusable bits |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 8 | 14 | 17 | 5 |
| 4 | 2 | 242 | 842 | 1,367 | 11 |

These are [exhaustive finite counts](realize/evidence/spine.log). Enumerate all maps by adjoining one actor at a time until stable. A suffix can observe only the range, a prefix only the domain. Already the one-sided tests of length at most two reach these upper bounds in both censuses. The mixed test gives every map. Each simultaneous observation of two separate one-sided menus still loses the association of inputs to outputs.

## 4 · Adaptive reconstruction with exponentially fewer queries than the full matrix

**Theorem 18.2.** With known binary coordinates of positive finite rank $r$, free calculation and unit cost per exact bit $S_w(a,b)$, the deterministic worst-case query count for identifying the action lies between $N=2^r-1$ and $3N+r^2+1$. This is a written proof. The price is for learning an unknown action, independent of how the bit itself is computed.

**Lower bound.** Follow the all-yes path for the identity. For each nonzero $c$ the word $cc$ restricts the identity to $c(x)=1$. A test distinguishes this restriction from the identity exactly when $a+b=c$. Three nonzero binary linear forms fail to admit simultaneous ones exactly when their sum is zero, since an inconsistent subsystem needs an odd dependence. Thus each query eliminates at most one of the $N$ alternatives along this path.

**Upper bound.** Identify actors with linear forms via the known pairing. Let $C$ be the nonzero domain and $U$ its linear span. A nonempty successful word has $C$ affine, excluding zero. It is a hyperplane of $U$ with equation $\lambda=1$ on $U$, since the affine directions and any one point span $U$. The identity has $C=V\setminus\{0\}$.

1. Read the diagonal. The set of ones is $D=s^\perp\setminus U^\perp$, where the perpendicular denotes annihilating forms. It is nonempty whenever a pair $(x,y)$ survives, since two nonzero points have a common hit. If empty, return failure everywhere. Otherwise $D$ spans $s^\perp$. Any missing element there is a sum of two elements of $D$, by adding a fixed member of $D$ twice. Its annihilator thus gives the unique possible displacement $s$, including the zero case.
2. Choose $b\in D$. Read its whole column. The missing rows are exactly the annihilator of $W=\operatorname{span}\{x\in C:b(x)=1\}$ because $b(s)=0$. Thus $W$ is known. Either $W=U$ or it has codimension one inside $U$, since the slice is nonempty and cuts an affine flat by one equation. For the identity it spans $V$.
3. Test a basis of $W^\perp$ as rows against a basis of output readings, at most $r^2$ bits. If any pair $(a,c)$ is positive, some input lies outside $W$. Column $c$ recovers the span of its input slice by the same annihilator rule. Adding that span to $W$ gives $U$. On $C$, $a$ vanishes on the $b=1$ slice and is one on the opposite slice. Indeed the first slice spans $W$ and every point of the other slice is outside $W$ by the equation $\lambda=b$ on $W$. Thus $\lambda=a+b$.
4. Otherwise $W=U$ because every nonzero output has a positive basis reading. For a nonempty word $\lambda=b$. The identity remains possible only if $U=V$ and $s=0$. In that case one test $(a,a+b)$ for any $a\ne0,b$ separates the identity from its restriction to $b=1$. Positive alternating rank is at least two. Now return $x+s$ on the recovered domain and failure elsewhere.

[adaptive.py](realize/spine/adaptive.py) receives only an oracle for a chosen pair and checks the reconstructed map against every generated action in both dimensions. Worst cases took 7 and 49 distinct tests in this implementation. No claim of exact optimality for those two numbers is made.

**Boundary.** Unbounded word length and bounded test depth coexist here because of a specific action with translated survivors and complementary readings. Replacing the hit restriction by total turns makes every word feasible. Keeping a single starting profile changes the first equality in §2. With a restricted alphabet some separating actors may be unavailable. Nothing in this proof licenses a horizon cutoff for a general recurrent device.

[Dependency atlas](ATLAS.md) · [Verification scope](CHECKS.md) · [Operational consequences](HANDOFF.md)
