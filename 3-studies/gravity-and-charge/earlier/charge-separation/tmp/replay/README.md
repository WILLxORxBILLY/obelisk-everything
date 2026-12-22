# Can one charge carry its distinction away?

Charge and otherness determine a table of comparisons. Independent places to keep information, the ability to transmit it, and the cost of transmission are three different questions. In the finite binary comparison model there are exact tests for each. The model supplies no inevitable physical motion, spatial metric or gravitational field equation.

## The Binding Theorem

Write \(D(a,b)=1\) for a positive comparison. If a reversible change \(g\) preserves every comparison and holds \(b\) fixed, then
\[
 D(ga,b)=D(ga,gb)=D(a,b).
\]
Two directly linked questions cannot become unlinked through this change. In fact any test of separation defined solely from the relation, invariant under its automorphisms, is unchanged when both arguments are moved together. The data that identify a destination or laboratory must play a distinct role.

For a concrete obstruction take the three nonzero charges \(X,Z,XZ\) of the [native four-profile table](../Otherness-Foundations-2036/input/Plane/README.md). The positive relation holds between every different pair. All three can be permuted and their pairings preserved. No nonzero question is independent of both \(X\) and \(Z\). Even full reversible freedom within this model supplies no second register. In the irreducible quantum interpretation the algebra is \(M_2\) and its commutant is scalar. An external device would add a system. More simply, the comparison table alone is compatible with dynamics consisting only of the identity.

Consequently, if "another charge" means a directly incompatible test, keeping that test fixed while making its partner compatible is impossible within these reversible symmetries. If it means a second particle with an opposite **outcome**, these are different notions. Two commuting tests can have perfectly opposite outcomes in a given state. An operation on an independent carrier can relocate one of those records while preserving the other carrier's marginal.

## The Four-Label Theorem

Use a finite symmetric irreflexive binary table \(D\) as in the earlier [otherness study](../otherness/OTHERNESS.md). We choose to close the reports under disagreement (XOR) and identify equal reports. This is an informational construction. Physical availability of a control for every report is a separate question.

Over \(\mathbb F_2\) form \(V=\mathbb F_2^S/\ker D\), which identifies exactly those formal sums giving equal answers to every original probe. The form \(B([u],[v])=u^{\mathsf T}Dv\) is well-defined by symmetry, alternating by the zero diagonal and nondegenerate by the quotient. Original names span \(V\). All distinct profiles in this model are distinguished by an original probe. We call a pair with \(B(a,b)=1\) a register since its span is a four-profile plane. Two such planes are independent when every cross comparison vanishes.

**A second independent register exists if and only if some four original names have an odd number of positive perfect pairings**, meaning
\[
 D_{ab}D_{cd}\ \oplus\ D_{ac}D_{bd}\ \oplus\ D_{ad}D_{bc}=1.
\]

Fix any positive pair \(a,b\). Project each name \(c\) away from it by
\[
 c'=c+B(c,b)a+B(c,a)b .
\]
Both comparisons with \(a,b\) vanish. Expanding \(B(c',d')\) gives exactly the displayed test for this ordering. A positive answer constructs the second plane. Conversely the projected names span the orthogonal complement of the first plane. It is nondegenerate because the first plane is nondegenerate. If the whole rank is at least four the complement has dimension at least two and some pair of projected names must compare positively. Two independent planes require rank at least four, which proves both directions. [Fixed.lean](Fixed.lean) checks the projection and pairing identities. This is the order-four Pfaffian test over the binary field.

Rank four supplies a source and a destination. If a third, independent, unrestricted qubit must stay protected, the rank must be at least six. This counts algebraic room. The experiment must also grant access to a destination. Nothing forces an unused register to exist or to start blank.

In the signed quantum interpretation take sharp Hermitian involutions whose commutation sign is \((-1)^{B(a,b)}\). An anticommuting pair supplies a matrix factor. Diagonalize the first involution. The second swaps its eigenspaces unitarily, so identifying them gives \(Z\otimes I,X\otimes I\). Every operator commuting with both has form \(I\otimes F\) by the block equations. Apply this argument again to the second pair in the commutant. Two qubit factors follow with possible extra multiplicity. No position coordinates were needed. The interpretive step from a positive comparison to an anticommutator is an input. See the [v6 multiplicity analysis](../../obelisk-v6/ObeliskV6/Analysis/Information/SystemOMultiplicity.lean) and [Zanardi, Lidar and Lloyd](https://arxiv.org/abs/quant-ph/0308043).

## The Least Change Theorem

A permutation \(g\) of the completed profiles preserving all comparisons is linear. Indeed compare \(g(x+y)\) and \(gx+gy\) with every \(gz\), then use surjectivity and nondegeneracy. Any nonidentity such permutation fixes a proper subspace. It therefore moves at least half of all profiles, counting zero. Equality holds precisely when \(g-I\) has rank one. Its image is then \(\{0,q\}\) for one nonzero \(q\).

In that case the only possible action is
\[
 T_q(x)=x+B(x,q)q.
\]
To see this, fix a moved \(x\). For a fixed \(y\), comparison preservation gives \(B(q,y)=0\). For a moved \(y\) it gives \(B(x,q)=B(q,y)\). Some \(y\) pairs positively with \(q\), so \(B(x,q)=1\), proving the formula. Conversely the formula is an involution preserving \(B\), and the kernel of the nonzero functional \(B(-,q)\) is a hyperplane. Thus it attains the minimum. [Fixed.lean](Fixed.lean) checks the one-dimensional displacement implication. The [underlying transvection laws](Transvection.lean) were previously established in the Plane study. The count and rank argument here are written proofs.

This derives the form of a minimally disturbing reversible update. It does not force nature to enact one, or make number of altered profiles a physical energy cost.

## The Five-Charge Transfer Theorem

Choose primitive controls with the following positive comparisons and no others among them.
\[
 A\;—\;B\;—\;C\;—\;D\;—\;E .
\]
The two end pairs are independent. Allow the five least-change turns as operations. For three consecutive names \(a,b,c\), apply \(T_c,T_b,T_a\) in that order. The tracked labels evolve as follows.
\[
 a\to a\to a+b\to b,\qquad
 b\to b+c\to c\to c .
\]
Thus each triple moves an entire ordered pair of complementary readings forward by one. The word in execution order
\[
 \boxed{C\,B\,A\quad D\,C\,B\quad E\,D\,C}
\]
transports \((A,B)\) to \((D,E)\). Every test with zero comparison against all five is fixed at **every** step. [Motion.lean](Motion.lean) checks these implications. The same slide moves a frame along any induced path.

With primitive turns restricted to a menu and protected tests required to be fixed at every step, delete every axis positive against a protected test. For non-isolated source and destination names in the remaining menu, a single charge **label** can be sent from one to the other precisely when they are in the same connected component. Each positive edge \(a,b\) admits \(T_b,T_a\) taking \(a\) to \(b\). Conversely the span of one component is preserved by every allowed turn, and a non-isolated label in a different component has a positive probe there that annihilates the first span. This proof concerns label transfer. Carrying a whole qubit requires complementary readings as well.

### Exact signed realization

Take
\[
 A=ZI,\ B=XI,\ C=ZX,\ D=IZ,\ E=IX,\qquad
 U_P=(I+iP)/\sqrt2 .
\]
Juxtaposition denotes a tensor product. Under forward conjugation an anticommuting \(Q\) goes to \(iPQ\), and a commuting \(Q\) stays fixed. The above slide transports both axes with positive signs. Direct multiplication in [verify.py](verify.py) yields
\[
 U_{\rm word}=-\frac{1+i}{\sqrt2}\,\mathrm{SWAP}.
\]
This identity holds on arbitrary inputs, including entanglement with a reference. The simple \(ZX\) choice has the extra relation \(C=A+E\) in the binary label space. The five-label transport result needs no such extra relation. The exact SWAP phase and costs below refer to this realization.

Use the destination as an outlet. A reference system holding the opposite charge is untouched. In each sector of an input \(a=\pm1\) of the source \(Z\), the destination \(Z\) now reads precisely \(a\). This supplies the sharp-record hypothesis in [rotatedRelease](../charge-removal/Directions.lean). Tracing out that destination deletes cross terms between different values of \(a\). The source now contains the former destination state. If a partner is included, it must be independent of the two controlled factors and accessible as a spectator. Keeping a correlated partner is allowed.

The operation does not prove that a carrier leaves a region. The destination must cease contributing to the response measured there. If it remains accessible, running the inverse restores the information. A closed finite group of reversible transformations cannot enforce permanent one-way loss by itself.

## The Charge Reservoir Theorem

The complete SWAP commutes with \(Z_1+Z_2\), though some intermediate gates do not. If these signs are interpreted as additive charges, an explicit five-level auxiliary system suffices to make each control conserve the enlarged charge. This is a sufficient construction, with no minimality claim.

Give the auxiliary system charges \(-4,-2,0,2,4\) and initialize it at zero. Let \(q_j\in\{2,0,0,-2\}\) be the charge of basis state \(j\). For each total \(t=-2,0,2\) use the four-dimensional sector with basis \(|j\rangle|t-q_j\rangle\). Implement the matrix of each gate in this basis, acting as identity on every other sector. Every lifted gate is unitary and commutes with total charge. Their product has the same SWAP matrix in each sector. SWAP preserves \(q_j\), hence the auxiliary level finishes at zero on every input, coherently. The intermediate subsystem alone need not implement the unlifted rotations. The resource here is a controlled interaction with a charge reservoir, not a deduction that such hardware exists.

## The First Influence Theorem

Which notion of distance follows from these comparison operations? For a control menu \(M\), permit only \(T_q\) with \(q\in M\), each counting one step. For distinct \(x,y\) let \(d_M(x,y)\) be the shortest length in edges of a walk of positive comparisons whose **interior** labels are enabled. Use infinity when no walk exists. Then
\[
 \boxed{\min\{k:B(T_{q_k}\cdots T_{q_1}x,y)=1\}=d_M(x,y)-1.}
\]
A final turn can create a positive comparison with \(y\) only if the previous label already reached \(y\), or it reached the turning axis \(q\) with \(B(q,y)=1\). Conversely, when that axis is reached, either \(y\) is already reached or turning adds the missing positive comparison. Induction gives the exact equivalence for every budget in [Cone.lean](Cone.lean). In the signed model this concerns the first possible nonzero commutator. It is not the time to transfer a full quantum state. For related continuous-time work on commutativity graphs see [Wang and Hazzard](https://arxiv.org/abs/1908.03997).

The same completed two-qubit space gives three outcomes. Costs for ordered frames are from exhaustive breadth-first search on unsigned images of the source axes. The explicit positive nine-turn word attains the signed target as well.

| Available axes | First influence from A to E | Transfer of ordered frame |
|---|---:|---:|
| A, B, D, E | Impossible | Impossible |
| A, B, C, D, E | 3 turns | 9 turns |
| All 15 nonzero profiles | 1 turn | 3 turns |

Removing the bridge control \(C\) changes no static profile. The axes \(A,B,D,E\) alone span the entire space. Thus even complete informational generation can coexist with dynamical isolation.

## The Symmetry Collapse Theorem

There is a precise obstruction to extracting long spatial distance from unrestricted comparison symmetry. For nonzero \(x,y\), choose \(u,v\) pairing positively with \(x,y\), respectively. Either one pairs with both or \(u+v\) does. A common positive neighbor therefore always exists. One turn suffices to create influence if all nonzero axes are enabled. Moreover a positive edge \(x,q\) allows \(T_{x+q}\) to send \(x\) to \(q\). Two such turns suffice to send any active label to any other. [Cone.lean](Cone.lean) checks both conclusions.

The group preserving the completed comparison table is therefore transitive on nonzero labels. A nonempty menu of nonzero axes invariant under **all** these symmetries is the full menu. No unbounded propagation distance follows at equal cost per turn. Long distances can occur if original names carry a privilege over composite reports, if costs differ, or if the experimental state or additional relations restrict availability. This conclusion concerns symmetry of the completed profiles. Symmetry of a given raw list of names can be smaller.

## Boundary and replay

The primitive alone admits a one-register model and a model with no dynamics. The binary completion derives a test for independent algebraic factors. Minimal change singles out a form of reversible operation. A connected set of executable operations can transport a distinction, and restricted operations give a precise notion of influence distance. The rank, availability, timing and identification of independent factors with distinct spatial regions are separate physical questions. The argument supplies neither a physical light speed nor the regular metric junctions required in the previous gravity deduction.

[Lean replay](check.log) · [Exact checks](verify.log) · [Source](verify.py)

The five Lean modules include unchanged `BlockDeletion.lean` and `Transvection.lean` from the [Plane study](../Otherness-Foundations-2036/input/Plane/README.md). The formal scope is identified at each result. All labeled simple comparison graphs through six vertices were checked for the four-label test. Matrix calculations and the finite search use exact arithmetic. The program verifies the reservoir sector dimensions and return conditions. The proofs interpreting an apparatus, deriving factor structure and proving general menu consequences are written arguments.

Run `shasum -a 256 -c SHA256SUMS`, `./check.sh /path/to/built/obelisk-v6` and `python3 -B verify.py`. The recorded build uses Lean 4.36.0 at v6 revision `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` with SymPy 1.14.
