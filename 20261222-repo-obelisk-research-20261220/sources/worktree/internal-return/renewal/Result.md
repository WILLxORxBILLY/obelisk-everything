# Regenerating an orientation after every triangle has disappeared

[Diagram](Triangle.svg) · [Exact verification](verified.txt) · [Native products](native.log) · [Lean](lean.txt) · [Reproduction](replay.sh) · [Previous two-order result](../order/Result.md)

**Yes, the cyclic relation can be reconstructed without storing a triangle or copying an original parent. The same orientation cannot be reconstructed after erasing every distinction that changes under its reversal.** The construction shows exactly how the sign travels through other products. It does not select an initial orientation.

![A five-term relation becoming a triangle](Triangle.svg)

## The model and the added operation

Use the completed binary rank-six model of the [two-plane calculation](/Users/will/.codex/visualizations/2026/12/18/01a2897c-ba70-71c1-8a4d-4e836a56bfbb/dual/Result.md). Labels have coordinates $x=(u,v)$ of three bits each. Write $q(x)=u\cdot v$, $B(x,y)=q(x+y)+q(x)+q(y)$. The sum is XOR. The label number is $u+8v$ using integer encodings of the blocks. Parents are the 28 labels with $q=1$. Their chosen signed lifts $P_x$ square to $-I$. In canonical coordinates the multiplication sign for $x,y$ is $(-1)^{v_x\cdot u_y}$, modified by the chosen sign for each factor. The lifts commute when $B=0$. These are algebraic signs. Observing them physically would require a relative sign measurement.

A nonzero label of square $+I$ has six decompositions as a pair of commuting parents. It is reliable if all six products have the same sign. A completed calibration has 14 reliable labels forming two complementary planes. In coordinates adapted to those planes the parental signs relative to the canonical lifts are $(-1)^{c+L(x)}$, with $L$ linear. Changing $c$ reverses all parents and all oriented triangles while preserving every two-parent product.

**Additional operation.** Permit three commuting parents to contribute together, allowing a particular signed intermediate product even when its label has no unique sign across all other routes. The inputs can participate in several products. This gives access to information that a display of the 14 reliable outputs alone has lost. It assumes neither a stored cycle nor an order among the three inputs.

## Why exactly these triples?

Take three distinct, mutually commuting parents $a,b,c$. Their sum $d$ is a fourth distinct parent. It commutes with all three. Suppose one pair sum, say $a+b=c+d$, is reliable. Then

$$P_aP_bP_c=P_cP_dP_c=-P_d.$$

That route returns the wrong sign. This forces the exclusion of triples containing any reliable pair sum if the goal is exact return by plain multiplication. The remaining eligibility test uses just the three commutations and whether any of the three pair sums is reliable. It never compares a candidate product with its required answer.

**In every completed calibration the exclusion is sufficient.** Take all four labels in adapted coordinates. The four lower coordinates are nonzero and distinct, because two equal lower coordinates would make a pair sum lie on a reliable axis. The upper coordinates are nonzero and distinct for the same reason. Each set of four spans three binary dimensions. Three dimensions are necessary since a two-space has only three nonzero elements.

Form the four by four binary matrix $D_{ij}=v_i\cdot u_j$. It is symmetric by commutation, has diagonal one, has row sums zero because the four labels sum to zero, and has rank three by the two spanning properties. Its off-diagonal graph has odd degrees. On four vertices the possibilities are a matching, a star and the complete graph. Adding the diagonal gives ranks two, three and one respectively. Only the star remains. Its three edges contribute an odd number of crossing signs. Affine sign changes cancel on these four labels. Therefore

$$P_aP_bP_cP_d=-I,\qquad P_aP_bP_c=P_d.$$

All multiplication orders agree. Each of the 28 parents has exactly four such routes. Of 420 unordered commuting triples, 112 return the target and the other 308 return its negative in the completed case. The [native operator checks](native_checks.py) recompute the 105 complete four-label products and all 420 triples for the canonical pair. [The classifier](verify.py) verifies every completed pair. The formula is invariant under a change of adapted coordinates.

One input would copy the target. Two commuting parents have a sum of square positive, and every even word loses the simultaneous sign change. Thus three is sharp for this signed multiplication task with the target excluded and no extra sign supplied.

## Can the rule recover the fields without knowing them first?

Yes within the stated finite model. For each calibration first compute pair reliability by comparison, with no planes designated. Apply the exclusion test and ask only whether the permitted triple products agree with each other at any one target. The test of agreement does not use the target sign. There is no maximum-agreement score.

| Relative sign assignments | Outcome |
|---:|---|
| 120 | All 28 targets have unanimous triple returns. In each case they reproduce the input signs. The 14 reliable labels form exactly the two planes. |
| 2,097,032 | Every target has both signs among its eligible returns. |

This [exhaustive test](scan.txt) uses the original six reports to determine pair reliability. Some reports can involve the target whose reconstruction is being considered. We therefore repeated it with a stricter test.

**Hide the target before deciding eligibility.** For each target $d$, leave out every report using $d$. A pair sum is rejected if its remaining reports are unanimous. In that test the possibilities are exactly

| Relative assignments | Number of targets with a unique reconstructed sign |
|---:|---|
| 120 | All 28, all correct |
| 3,360 | Exactly one, opposite to its current sign |
| 2,093,672 | None |

In the second row the single reported sign corrects the sole reversed parent of an otherwise completed configuration. The other 27 abstain because their routes disagree. These cases are exactly $120\times28$ distinct single flips. This gives a rule to locate the error and calculate the repair without consulting the sign under repair. Executing a sign change remains a separate capability. [Target-excluded census](leave.txt) · [All flip witnesses](verify.py)

## A return with no triangle in the intermediate record

In a representative completed geometry generate nine fresh signed products with labels

$$9,11,18,22,26,30,36,41,43.$$

Each is made from three old inputs outside this entire list. Discard all original signed inputs. The only signed parent data carried forward are these nine new products. Keep the fixed incidence rules for the completed geometry. No three of the nine labels sum to zero. Thus none of the 56 three-parent cyclic relations is present as a triangle of slots.

Among those nine, the following five labels sum to zero. Their signed product, in the displayed order, exposes the information still present.

$$P_9 P_{18} P_{36} P_{22} P_{41}=\pm I.$$

The first three commute. They regenerate $P_{63}$, and $63+22=41$ in XOR. For product $-I$ the cycle is $63\to22\to41\to63$. For product $+I$ it is reversed. The ordered fivefold product is a diagnostic. The actual reconstruction only multiplies the commuting triple. The two directions have been [checked with native signed products](pentad.txt).

This example exhibits a general necessity for sequential closure by this rule. Consider the first triangle that becomes complete as new labels are adjoined, resolving any simultaneous independent additions in an arbitrary order for the proof. Expand its last label into its three older factors. The other two labels of the triangle and those three factors sum to zero. A repeated label would cancel and leave a pre-existing triangle or a zero parent, both impossible. So just before the first triangle appears there must be five distinct older labels with a zero sum. Their fivefold sign carries the distinction. This proof orders deductions only.

Keeping generated products available, the entire record closes in layers of sizes

$$9\longrightarrow15\longrightarrow24\longrightarrow28.$$

Every output matches its original signed value on both branches, so every triangle returns. [Full dependency trace](trace.json). Each row gives a label, its three inputs and the deduction layer, with layer zero made from the old complement. The chosen nine-slot example demonstrates a possibility. The unrestricted rule can generate all returns in parallel without selecting these nine.

[Exhaustion of starting sets](seed.txt) shows that no set of eight or fewer generates all 28 by these fixed eligible triples, even with reuse. The return equations have binary rank 21 on the 28 signs, giving seven free bits. A smaller set of signed slots could not determine every valid assignment. The search checks all seven- and eight-sets, and closure is monotone. Of the nine-sets, 363,804 generate everything while containing no triangle. Of those, 25,844 can be made entirely from their old complements [with no direct copy](fresh.txt). Nine is a minimum count of signed slots for this particular closure, not a minimum number of bits or an unrestricted memory bound.

## Controls and verification

* If a cut retains only even products of old parents, simultaneous sign reversal leaves the cut fixed. Every deterministic calculation on that cut produces the same result for both branches. No such calculation restores the old orientation in both cases. One sign-sensitive observation separates a fixed pair of reversed candidates. [Native decoder](branch.json) · [Local decoder](branch.local.json).
* If the first multiplication must produce a reliable axis, the three-input rule always returns the negative. There is a five-input alternative. Take the other two members of a four-slot row besides the target and a pivot, then the three remaining slots of the pivot's column. The column triple produces the negative pivot, cancelling the row triple's negative sign. The two initial pair products are on reliable axes. This requires a further signed intermediate beyond the axes. [168 checks](native.log).
* The census reduces the 28 sign variables by the seven-dimensional affine freedom. Agreement of pair products depends on their relative signs. A change by $c+L$ shifts every triple result and its target by the same bit. Pivot columns enumerate each of $2^{21}$ relative assignments once. For [scan.txt](scan.txt) the columns are reliable label count, conflicting eligible quartets, targets with both signs, covered targets, number of assignments and one mask. For [leave.txt](leave.txt) they are reliable label count, ambiguous targets, correct-only targets, opposite-only targets and number of assignments.
* The [native SAT check](native.log) gives 128 signed calibrations for a fixed pair of planes, split 64 each way by one parent bit. The default variable order exceeded the native residual-state limit. Reordering the same clauses by the successful nine-slot deduction layers completed the count. The census over all geometries uses exact C++ enumeration separately.
* [Lean 4.36.0](lean.txt) checks seven conditional algebra, parity and recovery implications. [Probe.lean](Probe.lean) takes the local square law for parent operands and the closure rule as premises. The concrete geometry, searches and counts are written or executable checks outside the guarded registry. The previous order study and v7 were read-only inputs. [Replay log](replay.txt) · [Run locally](replay.sh).

The construction supplies an algebraic mechanism for carrying an existing orientation without keeping its triangle. It grants reusable signed inputs, tests of alternative products and the ability to compose through a route whose label alone does not determine its sign. It does not force these interactions from the two fields alone, choose between the reversed global solutions, or derive a physical clock.
