# 97 · Which questions can a relationship ask locally?

[Sign](REPORT-95.md) · [Moving marker](REPORT-96.md) · [Four layers](holonomy/localrounds.py) · [All partitions](holonomy/alphabet.py) · [Adaptive masks](holonomy/unions.py) · [Countermodels](holonomy/obstruction.json) · [Lean](holonomy/Rounds.lean) · [Native E](holonomy/LocalE.obl) · [Native U](holonomy/LocalU.obl)

In 96 the deciding bit is on an ordinary edge. But *which* edge? A single comparison is enough once the reader and marker have been found. Giving them names would give away part of the decision. Here all nine positions start alike on every working call.

**Result.** On the twenty problematic occurrences, one type of binary test, charge, suffices. Include the call immediately before one of them and a new obstruction appears. For the whole recurring task every fixed binary test of the two scalars below fails, even with unlimited adaptive regrouping. Three answers suffice. Alternatively a depth-four circuit using one binary answer per class per layer suffices by alternating charge and comparison. The complete policy uses no retained state between calls except the changed relationships. Its first call still requires the incidence in 96.

## 1 · The interface and the theorem

At a coherent pre-call cut, fix a root i with grade $v_i$. Its neighbors are all currently positive contacts. Each root initially has the same label except at the very first launch, where both ends of the same actual formation meeting have a common mark. Labels are temporary test results. In a layer, select any subset of previous label classes and consider just the neighbors of i in them. Put $S=\sum_{j\in J}v_j$. Available test inputs are

$$p=B(v_i,S)=|J|\bmod 2,\qquad q=Q(S)=p+\sum_{j<k\in J} B(v_j,v_k).$$

The second equality uses the polar identity and $Q(v_j)=1$ for every live word. These are unsigned scalars. They need no test for an empty response, nor do they require any S to become an occupied operand. One can evaluate both from current comparisons by XOR and pairwise gating. The operational price is access to neighbor membership and, for q, the triangles through the root. A hit-only interface with no way to deliver these replies is weaker.

A fixed reporter $f(p,q)$ returns one symbol for the selected set. No side channel for degree, emptiness, delivery order, multiplicity or labels present is allowed. In the stronger model every union may be queried, including adaptive choices within a layer. A root may retain all previous answers during the evaluation. Finally each ordered hot edge tests a common Boolean function of the two endpoint labels. Exactly the required ordered edge must say yes. No root sees an order on the positions. No local counters are carried through a hit. The target policy is the exact one in 96. Different permitted continuations constitute a different task.

**Exact criterion.** On any finite family, split the disjoint union of rooted cases by initial marks. At each layer refine each label by the vector of f replies for all unions of the current classes, including zero replies. After d layers the policy exists iff no ordered pair of resulting labels on a hot edge occurs with both answers. A stable conflict proves impossibility at every finite depth, even for terminating adaptive evaluation with no uniform bound given in advance.

*Proof.* Initially any permitted information is constant on a class. If this holds at layer k, every set selected by a function of a neighbor's acquired information is a union of k-classes. Two equal signatures give the same transcript under any within-layer branching by induction on queries. Hence no subsequent computation distinguishes such roots sooner than refinement does. Conversely one may ask every union, retain the resulting signature and apply the common table on ordered pairs. Coarsening and renaming labels cannot defeat the all-unions bound. A stable partition is preserved by induction. The resulting pair test is precisely the `covers` criterion applied to the allowed observations. This is an information theorem with an idealized delivery contract. It does not force the grants to fire.

**Exact evaluation without enumerating arbitrary subsets.** Give each class c a selection variable $t_c$. Then

$$p(t)=\sum_c p_c t_c,\quad q(t)=\sum_c q_c t_c+\sum_{c<d}B(S_c,S_d)t_ct_d.$$

For each output other than that at $(0,0)$, let a,b,c denote its indicators on inputs 10,01,11. Its Boolean polynomial is $a p+b q+(a+b+c)pq$. Reduce $t_i^2=t_i$. The degrees are at most three. Equality of coefficient lists is equality on every mask by uniqueness of multilinear form on the Boolean cube. Consequently singleton, pair and triple probes suffice, with at most $\sum_{j=1}^3\binom{h}{j}$ nonempty masks on h classes. Triple terms really can occur when a selected edge and a third isolated selected neighbor form the only positive pair. This test uses a common label alphabet, including absent classes. The [verifier](holonomy/unions.py) also enumerates the actual masks on each obstruction independently.

## 2 · One more legitimate cut changes the answer

All indices in this section count from zero on E **including the nine opening hits**. The first work cut is 9. Consider the ten classes of 95 at their twenty mobile calls on 96. With arbitrary unions, q alone takes exactly five layers, and the full pair takes three. No other nonconstant fixed binary reporter survives all twenty. Now include E41, immediately after the marker write E40, before mobile call 29. No fixed binary reporter works at any depth. This extension by one cut is minimal. [Exact restrictions](holonomy/obstruction.txt).

Here is the short geometric reason. At E41, let $A=\{3,6\}$ and $D=\{4,5\}$. All six comparisons among these four are positive except 3 with 5. Each member of A also sees 2 and 7 outside. Each member of D sees 8 outside. All other classes are singletons.

* At 3, selecting D gives a single charged neighbor 4. At 6 it gives two positive neighbors 4 and 5. Both responses have charge one since $1+1+1=1$.
* The companion in A pairs positively with the chosen D sum at both roots. External neighbors 2 and 7 are silent on D and see both members of A equally.
* Exchange A with D, using external neighbor 8, to obtain the same conclusion for roots 4 and 5. Thus every coefficient of the charge polynomial agrees within each pair.

This is a stable charge partition even with arbitrary unions. The mandated $3\to7$ and the legal $6\to7$ **have identical endpoint readings forever**. The incident parity into D differs. The four positions form a diamond. The table is rigid as a whole, so graph rigidity alone cannot certify local computability. The same obstruction occurs at E84. These are the only individually failing work cuts for q. In the native fixture the two sides of both pairs agree on all 128 masks of the seven classes and the D parities at 3 and 6 are 1 and 0.

More generally a proposed partition is stable for q exactly when each cell has the same within-class neighbor charges and cross-class neighbor comparisons at every root of that cell. This follows by reading the linear and mixed coefficients above. A single charged neighbor and a fused positive pair can exchange places invisibly to q if all those cross terms agree. Adding p detects precisely the missing within-class count parities. This statement applies to any charged bank.

## 3 · Exact alphabet and depth

Encode f by four digits, in order $(p,q)=00,10,01,11$, renaming outputs by order of appearance. Constant tests are useless. Here are independently failing cuts for **all seven** binary partitions. Each test fails even if told which one of these graphs it occupies.

| f | E index | Required | Indistinguishable legal alternative |
|---|---:|---|---|
| 0001 | 22 | 3→7 | 8→7 |
| 0010 | 18 | 1→7 | 8→5 |
| 0011 | 41 | 3→7 | 6→7 |
| 0100 | 18 | 1→7 | 8→3 |
| 0101 | 18 | 1→7 | 8→5 |
| 0110 | 18 | 1→7 | 8→3 |
| 0111 | 42 | 0→7 | 8→7 |

The [Lean kernel](holonomy/Rounds.lean) checks both edges, the ties and every subset of each witness partition from the literal comparison rows. The generic induction is separate. [Enumeration](holonomy/obstruction.py) shows that no three work graphs cover all seven failures by **individual** counterexamples. It checks all 161,700 triples. This minimality concerns such single-graph certificates. It excludes neither cross-instance collisions nor a different implementation of the route.

For the complete 218 pre-call views on E and U including both entrances, the six ternary partitions give these exact first depths. The two experiments differ because a nonlinear symbol for a union need not follow from its symbols on individual classes.

| f | All unions | Only individual classes of the full retained transcript |
|---|---:|---:|
| 0012 | 4 | 4 |
| 0102 | 5 | never |
| 0112 | 4 | 4 |
| 0120 | never | never |
| 0121 | 4 | never |
| 0122 | 4 | 6 |
| 0123, full two scalars | 4 | 4 |

Thus report **only q and, when q is one, p**. That is 0012. It selects the action in four layers using only individual current classes. [Table](holonomy/guard.json). Even the full all-unions test has a conflicting ordered edge class after three layers. The work-only full minimum is also four. This proves sharpness within the specified family.

**Changing the question.** A fixed circuit may use different reporters at different depths without any time input. Among the sixteen words of length four in p and q on individual transcript classes, exactly `qpqp` and `qpqq` work. [Compiled alternating circuit](holonomy/alternate.json). With p, q or both at each level, 39 of 81 work. These counts are for full transcript classes at each level, with no regrouping. They impose no lower bound on the number of questions in an arbitrary Boolean circuit. The fixed binary lower bound above allows unlimited regrouping. An identical edge comparator repeatedly asked about different *physical* operands is a different interface again.

## 4 · What execution costs

The feedback circuit `qpqp` has temporary alphabets of sizes 5, 21, 480, 1051 and 118 granting ordered keys. It uses labels of 3, 5, 9, 11 bits. Both this circuit and the ternary circuit independently replay the opening and two signed laps on each bank under fresh renumberings. Compilation uses the trajectories. Execution needs only the response functions and constants. The external test harness counts calls to check the result. These are combinational layers evaluated afresh at a coherent cut. They do not require an autonomous device to know a tick.

On either 100-call work lap there are 3,186 directed positive incidences. Sending the initial label and each layer's label to every such neighbor uses at most $3186(1+3+5+9+11)=92{,}394$ payload bits for this straightforward implementation. Initial all-zero labels can be implicit during work. There are 3,600 unordered comparisons if the graph is rebuilt every call and 4,669 pairs of neighbors at roots, 1,962 of them closed. An implementation can reuse those triangle replies within a cut. These numbers exclude wiring, delivery, coherent snapshot protection and local logic. Sparse grouping by observed classes is a way of implementing the prescribed answer vectors. Occupancy flags must stay out of the decision. Four layers count nested aggregation, not hops in a physical network.

The native files compute the signed trajectory and all 900 first-layer work responses per bank, the ternary guard and the diamond test. They refute three-layer and accept four-layer `covers` on the residual ordered edge tests for the two-scalar per-class program. Python synthesizes the intermediate labels, checks all 6,964 offers and performs feedback. The native interpreter does not enact a physical controller. The [original 56](REPORT-56.md) and [61](REPORT-61.md) parity circuits start from different available masks and a basis. This dependent nine-position experiment explicitly charges access to local aggregate replies. No basis inverse, port cast or universal triangle read is inferred from the dictionary.
