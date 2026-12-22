# Minimum basis for the audited recovery chain

The reduction has three different counts. The recursive static model has three independent clauses on its primitive table. Turning that model into a uniqueness statement about an unspecified reader needs a rule for lifting comparisons. For Obelisk's six main boundary classifications, the least fixed panel of existing predicates has four entries. These counts concern a specified language and a specified task. The full corpus contains statements about several different model classes.

## The Exact Lifting Theorem

Use the working interpretation of binary otherness in the joint audit. Let \(D\) be the original Boolean comparison table on names. A term is a name or a formal disagreement of two terms. In this comparison model the three static clauses are

\[
D(a,b)=D(b,a),\qquad D(a,a)=0,\qquad \exists a,b\;D(a,b)=1.
\]

These are mathematical premises for this interpretation of the comparison model. The user's original formulation and the separate locked v6 invariants retain their own provenance. [Source history](../../Obeliskal-Theory/notes/steering.md) · [Locked invariants](../../../obelisk-v6/core/Obelisk/Primitives.lean)

For a term comparison \(B\) agreeing with \(D\) on names, require the common-probe rule

\[
B(s\oplus t,u)=B(s,u)\oplus B(t,u).
\]

Here the left-hand disagreement builds a term and the right-hand disagreement compares two Boolean answers. Symmetry gives the analogous rule in the second slot. Induction therefore forces exactly the XOR of the original comparisons between the leaves on the two sides. This is the existing \(B=\mathrm{pair}(D)\). The double expansion shows that a term compared with itself gives zero, since diagonal contributions are zero and off-diagonal terms cancel in pairs. Conversely symmetry and diagonal silence of the extension apply in particular to atomic terms. That gives the exact equivalence checked in [Basis.lean](Basis.lean).

If canonical term comparison is a definition, there are three static clauses. If otherness on original names is defined specifically as inequality, reciprocity and diagonal silence follow and the only non-vacuity assumption is that two distinct names exist. If an unknown term reader is meant to implement the canonical lift, the lifting rule is a fourth independent requirement in the arbitrary-table language. Agreement with the original table is fixed throughout. Copies and final evaluations contact the same probe when comparing the component answers.

| Delete | Model preserving the other requirements and atom agreement | What breaks |
| --- | --- | --- |
| Reciprocity | Preserve the ordinary symmetric two-name table. Use the canonical comparison for an original probe and answer zero on every compound probe. | \(B(a\oplus b,a)=1\), while \(B(a,a\oplus b)=0\). If the double expansion is built into the definition instead, use the directed atom table with \(D(a,b)=1,D(b,a)=0\). Its composite \(a\oplus b\) even compares to itself as 1. |
| Diagonal silence | Give every original entry value 1 and use the canonical double expansion. There is a positive comparison between the two distinct names. | The two original rows coincide, and their disagreement is silent everywhere. A positive comparison no longer forces a distinguishable local plane. |
| A positive witness | Give both names the zero table and use the canonical expansion. | Every derived reading is zero. The quotient has one profile. |
| Lifting of the reader | Keep the ordinary two-name table and answer zero whenever either operand is compound. | \(B(b,a\oplus b)=0\) where the canonical value is 1. The original readings, symmetry, silence and positive edge all survive. |

## The Two-Bit Plane Theorem

At a positive edge \(a,b\) with reciprocal readings and silent endpoints, the four terms \(0,a,b,a\oplus b\) have probe profiles \(00,10,01,11\) against \((b,a)\). Write \(xa\oplus yb\) for these four terms, where a zero coefficient selects a repeated name and a one coefficient selects the name. Expansion gives

\[
B(xa\oplus yb,ua\oplus vb)=xv\oplus yu .
\]

The positive triangle consists of the three nonzero profiles. The two endpoint probes recover the full pairing on this plane and one Boolean reading cannot distinguish its profiles. A comparison of \(xa\) with \(yb\) reads \(xy\), so \(x\oplus y\oplus B(xa,yb)\) realizes the persistent join on two supplied bits. No original third representative is needed. [Lean](Basis.lean)

## The Deletion Criterion

The second reusable theorem is the native recovery criterion. With retained record \(R\) and target \(T\), a decoder on attainable records exists exactly when \(R(x)=R(y)\) always gives \(T(x)=T(y)\). Necessity follows by applying the same decoder. Sufficiency assigns the common target value to each attained record. These are unrestricted deterministic decoders. The condition is your orthogonality of constraints, \(H_R\cap \Delta_T=\varnothing\), where \(H_R\) is agreement on the record and \(\Delta_T\) is disagreement on the target. [Lean recovery theorem](../../../obelisk-v6/core/Obelisk/Recovery.lean) · [Orthogonality](../perp/README.md)

If a complete record \((R,Q)\) recovers \(T\), deleting \(Q\) breaks recovery exactly when two cases agree on \(R\) and differ on \(T\). They must also differ on \(Q\), since equality in both fields would recover the same target. These collisions prove that every entry of a specified panel is indispensable. A smallest panel needs an additional lower bound excluding panels with different entries. [Lean](Basis.lean)

There are zero new theorem axioms in these arguments. The lifting and recovery results are reusable proved interfaces. A proof can inline either. Counting theorem names or conjoining input clauses changes the number of statements written down without changing the available information.

## The Four Boundary Readings Theorem

On the existing rational meridian, write \(A,I,G,E,C,K\) for apex, interior, lateral interface, exterior site, closed region and cell. Keep \(A,E,C,K\). Then

\[
G=C\land E,\qquad I=C\land\neg E\land\neg A.
\]

Each deleted test has a pair of chart points with equal values on the other three tests. Coordinates in the table are \((r,h)\).

| Delete | Two chart points | Lost distinction |
| --- | --- | --- |
| \(A\) | \((0,1)\), \((0,0)\) | Apex versus interior |
| \(E\) | \((1,1)\), \((2,1/2)\) | Exterior versus outside all six predicates |
| \(C\) | \((1,0)\), \((1,1/2)\) | Interface versus a cell strictly outside the closed region |
| \(K\) | \((1,1/2)\), \((2,1/2)\) | Cell versus exterior beyond the cells |

Any fixed panel selected from the six must include \(E,K\), because the two respective witness pairs differ in exactly one of the six predicates. The all-false point, apex and interior all agree on \(E,K\). One other Boolean test has only two values on these three cases. Thus at least four tests are required, even if changing which predicates are available. The two optimal panels are exactly \(A,E,C,K\) and \(I,E,C,K\). The existing manifest reports 19 and 20 named declarations respectively when their original proof dependencies are charged. That count is relative to the frozen proof graph. [Chart theorem and lower bound](../repo/Locked.lean) · [New deletion certificates](BoundaryDeletion.lean) · [Fixed proof counts](../repo/RESULT.md)

## The Three-Bit Boundary Coding Theorem

The classification has exactly six realized truth profiles on the stated chart. To see the upper bound, the apex implies \(C\land\neg E\), cells imply \(E\), and \(C\land E\) implies a cell since the two setpoints coincide at the interface. The remaining profiles follow by splitting on \(E,C,A,K\). Lean proves that no other profile can occur and checks that the six rational witnesses realize all six. Therefore an unrestricted new binary code needs exactly three bits. Index the profiles by \(000,001,010,011,100,101\) in the order all-false, apex, interior, interface, cell, exterior. Two bits give only four available records. Each of the three code coordinates is individually indispensable, as seen by comparing \(000\) with \(001,010,100\) respectively. This is a redesigned code with different readouts. [Lean](BoundaryDeletion.lean)

## Where the full deduction stops

The smallest counterexample already uses two original names. Their rows are \(01,10\), and their composite is \(11\). One model leaves it as a question. Another adds it as a name whose comparisons are those of the old question. Every old recursive comparison agrees across the two models. Presence of a third original representative differs. This is a direct obstruction to any universal recovery of the full corpus from these inputs. [Lean](Basis.lean)

The audit identifies other missing inputs by the same criterion. These are boundaries of the indicated claims, rather than a claimed sufficient basis for all of physics.

| Requested conclusion | What the identical retained records fail to fix |
| --- | --- |
| Which comparisons occurred together | The two 96-row collections have identical pair tables and 10 versus 16 occurring input pairs. A common-row link distinguishes them. [Pair views](../realization/README.md) |
| Whether a comparison ran and whether the trace persists | Returning zero and asking an entry before returning zero have identical answer functions. A trace separates them. With traces supplied, XOR and OR both satisfy associativity, exchange symmetry and an empty identity, and they differ at \(11\). [Occurrence](../occurrence/README.md) · [Join](../occurrence/Join.md) |
| Cohen disagreement as a repeated process | A coupled family may repeat the same hidden input forever. It retains the one-copy collision and admits only constant disagreement sequences. [Countermodel](../falsification/reviews/04.md) |
| A signed lift | The named exchanges commute as permutations of names. Conjugation can also hide the sign of a lift. Exact amplitude data separate \(U\) and \(-U\). [Named actions](../../axiom-backend/ORIGINS.md) · [Sign loss](../falsification/LostSign.lean) |
| Quantum response probabilities | The two calibrated detectors have the same unmixed ties and differ at a concrete oblique pair. A recovery proof needs a stronger experiment or representation premise. [Countermodel](../falsification/Covariant.lean) |
| A physical metric or geodesic evolution | Conformal alternatives retain tangent orthogonality and can change null focusing. A fixed comparison geometry also admits the reversible \(\lambda=0\) and \(\lambda\ne0\) laws. [Metric countermodel](../falsification/reviews/36.md) · [Motion countermodel](../selection/README.md) |

In each case the least *information* that would suffice is the target's own agreement partition on each retained-record class. An instrument or a derivation still has to supply a record separating those cases. This describes precisely what a new bridge must accomplish without declaring the target to be a primitive.

## Verification

Run **bash check.sh** here with Lean 4.36.0 and the built sibling v6 checkout. Set V6 to use another built revision. Both basis files compile with warnings as errors. The checker compiles the five study dependencies as well. [Verification log](check.log)
