# Which closed families suffice?

[Report 28](README.md) · [Compressed panel](Panel.md) · [Native](native/Native.md) · [Controls](panel.py)

## 1. The experiment

Use a common unknown strictly positive ensemble on [the original rows](../signed/atlas/partition1.csv). There are 269 plus flats, 17 minus flats and eight active addresses with 512 phases apiece. After delay $j$ the sign stays fixed on flats and is $f(i+j)$ at phase $i$ of each address. The [four slides](../mass/native/Native.md) multiply chronological signs at offsets $0,4,6,10$. The trace sums to zero and its translates span exactly the real mean-zero space by [the residue test](../triangle/Transport.md) on this installation.

Keep a fixed function $R$ of the 294 names before the answer. Grant the joint receipt $(R,Y_j)$ at each delay separately, $Y_j$ the minus bit. No joins across delays or private phases are needed. In the source-fair model [conditional independent signs](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L30) make all 4,096 active words conditionally equiprobable. History masses remain free. The unknown model drops even this premise.

Close the supplied binary columns and a unit under `other` and `change` with reuse on this same input. The smallest algebra comprises precisely unions of attained joint cells. Products of literals isolate cells. Disjoint sums select unions. Induction proves the converse. Without a unit, each generated bit must vanish at the all-zero input if attained. A Boolean OR supplies a unit on a set excluding zero. See [Lean](lean/Lean.md) and [native controls](native/Native.md).

For mask $M$ the three outputs are mixed, outside minus and outside plus, encoded by $(M,Y_j+Y_j M)$ over binary arithmetic. One-hot names supply a unit. With unrestricted gates, a regrouping code is available exactly when constant on each joint cell, subject to the zero condition if applicable. Use the actual joint cells of a legal run. Two unrelated receipts cannot substitute for one joint receipt.

## 2. Classification

In each class of $R$ let $p,q,h$ count plus flats, minus flats and active names. The following are equivalent with all delays in the unknown case and already at one delay with fairness.

1. All numerical areas identify every positive law in the model.
2. Requiring just those three-output crossings which hold at the counted prior uniquely determines it.
3. Requiring equality of areas within each delay for that same list uniquely determines the counted prior. No numerical area, crossing equation or signed depth enters this requirement.
4. These record conditions hold.

**Unknown law.** In each class $p,q,h\le1$ and $p+q+h\le2$.

**Fair signs supplied.** In each class $p,q\le1$. Some class with $h>0$ lacks at least one flat sign. The eight active names can be together.

Statements 2 and 3 require specified experimental results. Demanding crossing for every mask is inconsistent. Selecting one sign alone makes all cells pure. Even pooling one positive and one negative flat gives $U=2/294$, off the counted crossing. The [reciprocal result](Gauge.md) uses numerical readings.

**Proof of the information criterion.** All tests factor through joint cell masses. Conversely, with at least three signed cells and both signs present, areas recover the masses by taking all opposite pairs and one union of two same-sign atoms against one opposite atom. A two-atom display on this packet already fails the rank test.

For a list of such signed receipts stack their attained cell indicators. On an affine family around a positive prior the criterion is zero kernel on its translation space. Subtract candidates for sufficiency. Any kernel vector permits opposite small positive perturbations for necessity. On the full simplex these rows must span all raw functions since their span includes the unit. For nonlinear restrictions exclude every nonzero difference of allowed laws. No join across incompatible receipts was used.

For $h=0$ the rank is the number of nonempty flat signs. For $h>0$ the rank on $p+q+512h$ columns with $t$ distinct delays is
$$
 1+t\quad(1\le t<512),\qquad 512+1_{p+q>0}\quad(t=512).
$$
Retain the total and the signed sums. Any proper subset of translates is independent since the only relation is their sum. The total is independent on the active block. At 512 the sum of signed rows is supported exactly on the flats if present. Classes have disjoint support. Thus 511 delays suffice only when each active name stands alone, with fewer always insufficient. Repeated types hide transfers. A class with all three types hides a change of active mass spread uniformly over phases, offset half from each flat.

With fairness each address contributes $a/16$ to each sign for active probability $a$. A repeated flat sign still hides a transfer. Otherwise solve for $a$ in a class with active names missing one flat sign, then subtract. If none exists vary $a$ and compensate on both flat entries of each active-containing class by $-h\,da/16$. The changes sum to zero. These obstructions also refute 2 and 3.

## 3. Why equal areas alone reach the rank bound

Use a unit for the target mass $1/294$. A pure flat entry is one signed cell of $(R,Y_j)$ consisting of one flat. It may share a pre-answer label with a different sign. Condition 4 leaves at least 261 pure plus and nine pure minus entries. A mixed cell containing $P$ plus and $Q$ minus target units crosses at the count exactly when
$$
 H(P,Q)=4PQ/(P+Q)=8,\qquad (2P-4)(2Q-4)=16.
$$
The target sizes use one per flat and a half per signed active name from the 256 occurrences of either sign. This indexes which comparisons to test. It gives no weight to an unknown event. Since both factors are positive integers the only unordered templates are
$$
 (4,4),\qquad(6,3),\qquad(10,5/2).
$$

At fixed delay common crossing forces common area since the depth stays fixed across regroupings and $3(d^2+U)^2-64U$ decreases strictly in $U$ on the physical interval. Require just equal area. Single exchanges among pure flats in the first template make all pure plus weights equal and all pure minus weights equal by strict monotonicity of $H$. The second equates these two weights by $H(4x,4y)=H(6x,3y)$. The common variance is $8x$ at every delay.

Each remaining entry has nominal size $s=h/2+e$ with $e$ zero or one according to the presence of a flat of this sign. Pad integer sizes with pure entries on that side to 4 or 6 against 4 or 3 on the other. Monotonicity forces actual mass $sx$. Any two half-integral sizes on the same side sum to an integer at most 6, so their sum is determined similarly. Their number is even. With at least three, pair sums fix them individually.

With exactly two half-integral sizes, the smaller is at most $5/2$ since their sum is at most 6. There are at most five active-containing classes then, as the remaining positive multiplicities are even. Hence at least twelve pure negatives and more than ten pure positives remain. Pad the smaller to $5/2$ opposite 10. Obtain the other by subtraction. Apply separately to each sign.

Normalization gives $294x=1$. The rank test completes the inverse. Conversely the target passes by substitution. The same proof works for any sufficient proper delay subset. With unknown law and a sufficient chart the last template is unnecessary since eight odd classes give all pair sums.

## 4. What is weakest

The inclusion-minimal pre-answer charts are exactly those passing condition 4 where no pair of classes can merge and still pass. This test is exact since any coarsening is obtained by pair merges and sufficiency is monotone under refinement. For unknown laws each minimal chart pairs some actives with negatives and matches every remaining negative and active with a positive. Indeed there are spare plus singles, so any single of another type allows a merge. With $c$ active-negative pairs the label count is $269+c$, $0\le c\le8$.

At least 269 labels are necessary in either model since two positive flats otherwise coincide. They suffice by pairing 17 positives with negatives, eight other positives with addresses, leaving 244 plus singles. Nine binary bits suffice. At 511 delays with unknown law the minimum rises to 277 labels. With fairness one may collapse all eight actives onto a single unpaired positive.

**There is no least chart.** Pair one active with different positive singles in two minimal charts. The common coarsening loses the distinction between these positives. Even after adjoining each sign separately, the intersection of signed algebras identifies both positives through the active plus cell at each delay. It fails the rank test. The sufficient 269-label chart excludes Report 27 masks singling out one flat from its attached active plus results. With reprogrammable binary pre-readings the singleton name indicators could instead be queried separately. The fixed-chart bound charges a different interface.
