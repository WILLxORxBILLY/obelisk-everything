# Regeneration forces agreement on order and leaves two orientations

[Diagram](Relation.svg) · [Native solution counts](force.txt) · [Lean checks](lean.txt) · [Finite census](census.txt) · [Earlier two-plane calculation](/Users/will/.codex/visualizations/2026/12/18/01a2897c-ba70-71c1-8a4d-4e836a56bfbb/dual/Result.md)

**Answer.** Exact simultaneous regeneration of the 14 signed outputs permits precisely two orders for the 28 reconstructed sources. No mixed order works. One internally generated cyclic relation distinguishes the two solutions if the boundary carries that relation through the return. The complete record of products of two original parents cannot do so.

![The connected 28-slot check system and its two oriented triangles](Relation.svg)

## 1. The question as a simultaneous system

Take the completed case of the preceding study. Two complementary binary three-spaces A and B have a perfect pairing. There are 14 nonzero axis labels. The 28 parents are the pairs $n=(u,v)$ with $u\cdot v=1$. Each has a unique decomposition into an A label and a B label. The two corresponding lifts anticommute, so swapping their multiplication order reverses the sign of that parent. Signed equalities are operational comparisons in the model. A measurable relative sign would require a physical readout.

Choose either side to write first in the calculation. Let $e_n=0$ mean that order is used at slot $n$, and $e_n=1$ mean it is reversed. The previous construction gives a consistent all-zero reference. It also follows directly by taking the returned axis lifts to be $-X^u$ and $-Z^v$ in adapted coordinates, with any common character allowed. No selection of the physical order is made by choosing coordinates.

Require each of the six routes producing each axis label to return its specified signed lift. If two distinct parents $a,b$ share a row or a column, their product is just such a route. Changing their individual signs changes that product by $(-1)^{e_a+e_b}$. The 84 route equations are therefore

$$ e_a=e_b \quad\text{whenever the slots share a row or column}. $$

This formulation uses no initial state or time index. It permits all $2^{28}$ independent assignments before imposing consistency. If one asks only for the labels, all the assignments pass.

**Connectivity proof.** Each row contains four slots that must agree. For any two distinct nonzero rows $u,u'$, the equations $u\cdot v=u'\cdot v=1$ have two solutions because the rows are independent over the binary field. A shared column transfers equality from one row to the other. Hence all 28 bits agree. Both constant assignments work. The same argument holds in every binary dimension at least two for this incidence rule.

With the signed requirements of just one side, seven separate row or column choices remain, giving 128 assignments. With both sides, the solution set falls to two. If a test means checking **all six routes of a single output**, seven chosen outputs suffice to force global agreement, six never do. For example, use 1, 2, 3, 4, 8, 16 and 40 in the earlier encoding. Of the 3,432 seven-element subsets, 1,568 suffice. This count fixes the known completed calibration and concerns order alone. The five-output test in the earlier study concerns membership in the reliable set.

## 2. Why further consistency cannot break the tie

Simultaneously replace each signed parent $P_n$ by $-P_n$. Every two-parent product stays identical, including all the discarded, nonunanimous routes. Every even word does too. The orders required for exact signed reconstruction reverse. This is an explicit pair of states with the same record and opposite targets. No function on the record can answer correctly in both. For any sequence of adaptive experiments whose starting record and allowed responses are invariant under this reversal, the two response trees coincide by induction. Computing an odd product from freshly guessed parents only diagnoses the guess.

The ambiguity has a direct algebraic description. Inversion fixes every axis lift since it squares to identity. It negates each parent since its square is the central minus sign. Inversion reverses products. On the commuting routes into the axes this reversal changes nothing. On the cross-plane returns it exchanges the two orders. No clock or elapsed duration enters the obstruction.

Requiring only that some consistent configuration exist is weaker than recovering the original signed configuration. If the physical observable algebra treats global parent reversal as unobservable, both branches specify one observable state. No order bit is then needed for that reduced task.

## 3. A boundary can carry the missing bit as a relation

Take any two positively comparing parents $a,b$. Their sum $d=a+b$ is also a parent. The three square to minus identity and anticommute pairwise. Exactly one of $P_aP_b=P_d$ or $P_bP_a=P_d$ holds. The first equality implies

$$ P_bP_d=P_a,\qquad P_dP_a=P_b. $$

For instance $P_bP_d=P_bP_aP_b=-P_aP_b^2=P_a$. The three equations define a cyclic orientation. No member is first. Global reversal exchanges the orientations. This test compares a product with the signed third parent, which is the additional information missing from an even record.

**A decoder with no preassigned first side.** Each parent slot is addressable by a positive pair of surviving axis labels. Write $b_A$ for the projection of the slot $b$ onto candidate side A, and $B(a,b_A)$ for their binary commutation bit. For each triangle, candidate A predicts

$$ a\longrightarrow b\quad\Longleftrightarrow\quad B(a,b_A)=0. $$

Indeed, in coordinates $P_a=X^{u_a}Z^{v_a}$ the multiplication sign is $v_a\cdot u_b$. Any common linear recalibration cancels since $a+b=d$. Candidate B predicts the opposite because $B(a,b_A)+B(a,b_B)=B(a,b)=1$. Exactly one candidate agrees with the stored cycle. Renaming the sides exchanges predictions along with names and leaves the selected physical side unchanged.

For example, the triangle of slots 9, 19 and 26 has orientations **9 → 26 → 19 → 9** and **9 → 19 → 26 → 9**. The 14 output signs agree. The cycle on the three pair-addresses selects the order for every slot. After the signed return the same cycle is reproduced.

**What has to survive?** A relation on identifiable slots, with no original signed parent stored. Relative to the known output record the relation has two possible values, so its logical information cost is exactly one bit. This does not include the physical cost of implementing or addressing the relation. There are 56 triangles, and the 168 side-preserving linear changes of coordinates act transitively on them. No individual triangle is canonically distinguished by that geometry. One can keep the same rule on all triangles without picking a site. Their joint orientation still has just two possibilities.

The simultaneous equations can include these ternary relations as internal variables. They then sustain either of two consistent orientations. Requiring the relations to agree with the parents they regenerate **does not select which solution occurs**. An actual orientation must be carried or chosen. If the boundary loses every reversal-sensitive distinction, there is no decoder. If signed equality with a third source is available at formation, the cycle is a possible internal carrier that needs no external sign standard. Its retention remains an added capability.

## 4. Checks

* [Obelisk Core](base.txt) reproduced the 210 canonical production signs. The [native operator calculations](order.log) check all 336 ordered products on the 56 triangles using $P_aP_bP_d=-I$ for equality with $P_d$.
* [Native exact SAT](satall.json) counted two solutions of the full 168-clause system. [Controls](tests.json) check both one-sided cases, the six- and seven-test witnesses, incompatible slots, both fixed branches and each triangle parity. The force-graph compiler has an 80-clause limit, and the seven-variable graph and the redundant four-clause contradictory graph exceeded its work limit. The separate [graph controls](force.txt) use the exact projection onto two connected slots, deleting a redundant implication in the conflicting case. Only the SAT count and the connectivity argument are used for the full system.
* The native [finite decoder](resolve.json) and [local compiler](resolve.local.json) agree on the collision and the one-bit repair for the two constant branches. [Enumeration](census.py) checks every output subset, 120 complementary pairs, 6,720 pair-triangle choices, and the action of all 128 affine changes. These checks cover 15,360 signed complete calibrations by covariance.
* [Lean 4.36.0](Probe.lean) checks six statements on propagation, the two constant solutions given connectivity, reversal invariance, failure of recovery, triangle parity and choice between opposite predictions. The incidence proof and finite census are separate from those kernel checks. The live proof registry is unchanged.
* Run `./replay.sh` in this folder on the source machine using the existing local engines and Lean cache. [Replay receipt](replay.txt). Run `python3 -B figure.py` to regenerate the small SVG.
