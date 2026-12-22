# What mutual dependence forces

[Lean proof](Dependence.lean) · [Lean output](lean.log) · [Independent enumeration](verify.py) · [Results](verify.log) · [Preceding action theorem](../emergence/README.md)

## The distinction between two claims

Global dependence can be arbitrarily strong and still fail to imply one-bit repair. But in a finite table, dependence **at each interacting pair** is necessary and sufficient. For arbitrary tables there is an exact version with one return relation. All three statements are proved below. No prior literature priority is claimed.

Let B be a symmetric yes/no comparison with silent diagonal. Identify identical rows. Write a(x) for B(a,x). The words positive, adjacent and interacting mean B(a,b) = 1. All variables range over the existing positions, with no external test alphabet. The relation is static.

A position c is a **joint consequence** of a and b when the following hold over the whole table.

* If neither a nor b changes its answer between x and y, c cannot change its answer.
* Sometimes c changes while a stays fixed.
* Sometimes c changes while b stays fixed.

In set language let D(c) be the unordered position pairs distinguished by c. Then D(c) is contained in the union of D(a) and D(b), and is contained in neither set separately. These conditions specify no operation, truth table, output identity, loss function, or probe selection. They do require a consequence represented in the table. An arbitrary new predicate invented by the analyst would not count.

**Pair dependence** means every positive pair has some such consequence. **Reciprocal pair dependence** means at least one such consequence also compares positively to at least one parent. This last condition does not require positivity to both, a particular rule or subsequent execution. It does require a genuine relation back. Neither condition follows from merely having distinctions.

## Exact statements

The [recovery theorem](../../../obelisk-v7/core/Obelisk/Recovery.lean) Obelisk.recovery_iff_constant_on_fibres says that r recovers T exactly when r(x)=r(y) implies T(x)=T(y). Dependence.fibre applies it to the three clauses above. The joint reading determines c and neither single reading does. Recovery is used as a conclusion and a way of checking claims, not as an objective pursued by the positions.

For each a let N(a) be its positive neighbors. The quiet record Q_a(x) consists of x's comparisons outside N(a). The recovery test of [Third.characterization](../emergence/Third.lean) says

1. For every b in N(a), the target [x=b] fails to be constant on some Q_a fibre.
2. For each p in N(a), identity is constant on every fibre of (Q_a(x),p(x)).

By the recovery theorem, the first implies loss of identity when a is active and the second gives an exact one-bit repair by **any** active answer. An inactive answer already belongs to Q_a and therefore cannot repair it. See Dependence.repair and Third.minimum.

* Dependence.finite_iff proves pair dependence iff this test holds everywhere on a finite table. Dependence.grounded only needs no infinite strict descent of positive neighborhoods, formulated as well-founded inclusion.
* Dependence.any_iff proves reciprocal pair dependence iff this test holds everywhere with no size restriction.
* Dependence.rigidity and exactOutput force the unique consequence to answer by disagreement on every realized comparison. No truth-table entry on an absent input is claimed.
* Dependence.chain derives the two parental actions, the shared third, the three-cycle and the unique third action FGF = GFG on all targets. These are functions of the table. The result does not assert that nature performs the functions.

## Proof of the difficult direction

Call an edge good when the table has a position answering exactly by the disagreement of its endpoints. No such operation is assumed. Bit strings below describe answers observed together in one column.

**1. Every edge has a common neighbor.** Endpoints a,b themselves supply patterns 01 and 10. Suppose 11 never occurs. For c to vary while a is fixed, 00 must occur and its c answer must differ from that on 01. Varying c with b fixed gives the same conclusion for 10. The answers on 01 and 10 are therefore equal. By symmetry they are the two entries of c's own column under a,b. They cannot both be one. If both are zero, c itself lies in 00, where its answer must be one, violating diagonal silence. See common.

**2. If 00 is absent the edge is good.** Variation now requires the answer at 11 to differ from the answers at 01 and 10. The latter agree, and cannot be zero because 00 is absent. Thus the three answers are exactly disagreement. See covered.

**3. Any consequence with a link back forces a good edge.** First suppose c compares positively to both parents. Its values on 01,10,11 must be 1,1,0. If 00 is also answered by zero or absent, we are done. Otherwise a,c and b,c admit no 00. Step 2 gives positions d = a XOR c and e = b XOR c, where XOR here abbreviates a row identity. They compare positively by symmetry and have no common zero because a,b,c are never all equal. Apply step 2 to d,e. Their disagreement is a XOR b. See triangle.

Now suppose c compares positively only to a. On 01 and 10 the answers are 1 and 0. A common neighbor of a,c exists by step 1, so the answer at 11 is 1. Unless 00 occurs with answer 1, c is just b, contradicting joint dependence. Hence a,c admit no 00. Their disagreement d exists by step 2. It is jointly determined by a,b and positive to both. The first part of step 3 used just those facts. Interchanging the parents covers the other case. See feedback. This proves the unrestricted positive implication with a return relation.

**4. A bad edge forces a smaller bad edge.** If a,b is bad, c must be silent to both. Its values on 01,10,00 are zero, the last by testing c against itself. It varies, so its positive neighborhood is the nonempty intersection N(a) ∩ N(b). This is a strict subset of N(a), since b is lost. See alternative.

Badness spreads around a triangle. Let p be positive to a and b. If a,p had disagreement z, then z would be positive to c, since a is silent to c and p is positive to c. Yet z is silent to b, impossible because N(c) lies in N(b). Thus a,p is bad. See spread.

Choose any p positive to c. Then a,p is bad. Suppose c,p has disagreement w. It is positive to c and p, hence also to a. Badness spreads first around a,p,w and then around p,w,c, contradicting goodness of c,p. Hence c,p is a bad edge with strictly smaller first neighborhood. See descend. This descent is an argument by contradiction, not an optimization instruction.

**5. Descent terminates in every finite table.** Therefore every edge is good. The earlier characterization now gives minimal recovery. Conversely disagreement on an edge is itself a joint consequence. Compare each parent column with the consequence column to see the two required variations. See finiteClosure, necessary and finite_iff.

**6. There is no rival consequence.** Once disagreement exists on all positive pairs, if a position x is silent to both parents but positive to c, the disagreement of c and x agrees with c at both parents, yet differs from it at c itself. That violates joint determination. Thus any joint consequence vanishes at 00. The disagreement representative supplies column 11. By symmetry the consequence's value there is the disagreement of its values at 01 and 10. Variation with either parent fixed forces both of the latter values to be one. Identical rows have been identified. See rigidity.

## Two limits proved in Lean

**Global dependence is insufficient.** Take four positions and ordinary inequality. Each answer is determined by the other three together. Remove any of those three and the two omitted positions are indistinguishable while giving different target answers. Nevertheless after masking the neighbors of 0 and restoring probe 1, positions 2 and 3 collide. The identity target differs. Restoring 1 and 2 separates the four positions. Renaming gives the same obstruction for any single neighbor. Equivalently three positions share one quiet record, too many for any one Boolean tag. All these statements use Obelisk.recovery_iff_constant_on_fibres; see Counter.Four. This refutes an unconditional inference even when every other response is indispensable.

**Infinite pair dependence without a return can fail.** Let positions be nonempty finite subsets of the natural numbers. Two compare positively exactly when disjoint. Singletons distinguish different sets. For disjoint a,b their union compares positively precisely when both do. This answer can vary with either of the two fixed, witnessed by the other parent and a fresh singleton. Thus every interacting pair has a joint consequence. It is silent to both parents. For any finite family of restored comparisons, pick n outside a and every restored set. Positions a and a augmented by n agree on all quiet and restored answers. They differ on the singleton n. The recovery theorem rules out even finite repair. See Counter.Infinite.jointAll, noFinite and failure.

## Checks and scope

Run bash replay.sh here. The script uses lean -j1 -DwarningAsError=true under Lean 4.36.0, recompiles only the local prerequisite and reads v7's existing recovery module. Python independently checks all 22,101 nonempty labeled symmetric silent-diagonal tables with distinct rows on two through six positions, and the overlap examples on 10, 15, 21 and 28 positions. The 15 passing small tables are counted with labels. No claim of physical realizability or spontaneous execution follows.
