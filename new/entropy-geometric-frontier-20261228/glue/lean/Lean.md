# From disclosed bits to reciprocal masses

[Report 28](../README.md) · [Boolean closure](Masks.lean) · [Graph and measure](Gauge.lean) · [Commands](replay.sh) · [Transcript](lean.log)

## 1. What the grouping logic can produce

Write $X$ for the finite set of live possibilities in one comparison and $G$ for the joint input bits actually supplied. The inductive relation `Build` allows zero, the inputs, pointwise XOR and pointwise product. These are operations on disclosed columns. With any available column, XOR with itself makes zero. A fresh reading, a retained history, an actor choice and a uniformly distributed input are all outside this relation.

Theorem `build_iff` gives an exact criterion. An output bit must agree whenever all inputs agree and must vanish wherever all inputs vanish. Both conditions are necessary by induction and sufficient by a finite construction. At an accepted row choose an input $b$ that is true. For each rejected row choose a distinguishing input $a$. Either multiply the current $b$ by $a$, or replace it by $b(b+a)$, keeping the accepted row while excluding the rejected one. Previous exclusions persist. Join the resulting bits using $b\lor c=b+c+bc$ over the binary field. If an all-ones column is supplied, `unital` removes the vanishing condition.

For an **unlabelled partition** the criterion is simpler. By `partition_iff` a bit encoding of its cells can be built up to a single translation of codes exactly when identical inputs give identical cells. If the all-zero input occurs, choose its cell to have code zero. The translation is a choice of output names in the proof. It does not require adding a constant bit to the native bank. For the three-output experiment two bits suffice for the encoding. They do not pay for acquiring its inputs.

These theorems apply to jointly available bits. Separate questions on incompatible preparations cannot simply be multiplied using this argument.

## 2. What a connected comparison graph identifies

With one mixed cell, `variance` and `reciprocal` verify
$$
 U=(p+q)\left(1-\left(\frac{p-q}{p+q}\right)^2\right)
 =\frac{4pq}{p+q},\qquad \frac4U=p^{-1}+q^{-1}.
$$
Here $U$ is area divided by $\pi$. Vertices must denote the same disjoint positive and negative events throughout the graph, with strictly positive masses on a common law.

Theorems `edge_iff`, `component_iff` and `common` use walks on any bipartite relation. Two candidate laws agree on all measured areas exactly when the changes of positive reciprocals and the negatives of the changes of negative reciprocals form one constant per component. With connectivity, `total` proves that equality of the positive total on **any nonempty finite subset** fixes the entire law. The proof uses strict monotonicity. The total of all positive events is one possible anchor.

Theorem `pooled` gives another sufficient measurement without an assumed total. In a connected graph pool two distinct positive events of masses $x,y$ against a single negative event. Let $u,v$ be their masses under another solution with common reciprocal shift $c$. Then $x-u=cxu$, $y-v=cyv$ and $(x+y)-(u+v)=c(x+y)(u+v)$. Subtraction gives $c(xv+yu)=0$, so $c=0$. The availability of this extra union must be checked separately.

## 3. The disconnected exception

Theorem `disconnected` verifies a counterexample for a matching of two edges. On one edge use $(1/6,1/3)$ and on the other $(1/3,1/6)$. Interchanging the two ordered pairs changes the law while preserving the two areas and both sign totals.

Yet connectivity is not necessary at every law. On a finite graph suppose that, for some $r>0$, every component has positive squared mass sum equal to $r$ times its negative squared mass sum. Equivalently the same identity holds after multiplying both sides by any vertex function constant on edges. This is the `Balanced` hypothesis. Equivalence follows by testing component indicators and expanding a function in those indicators.

Theorem `balanced_pin` proves uniqueness with both side totals known under that hypothesis. For alternatives $p'$ preserving the positive total,
$$
 \sum_i ((p'_i)^{-1}-p_i^{-1})p_i^2
 =\sum_i\frac{(p_i-p'_i)^2}{p'_i}\ge0 .
$$
The corresponding sum for $q'$ is nonnegative too. The balance hypothesis applied to the common component changes makes the first sum equal to $-r$ times the second. Both must be zero.

## 4. Exact criterion with both sign totals

Here is the complete **written** argument for a finite bipartite graph with both sides nonempty. Allow all positive mass vectors constrained only by the two side totals and the pair areas. Count isolated vertices as separate components. In component $g$ put $A_g=\sum p_i^2$, $B_g=\sum q_j^2$ at the candidate. The possible component totals as its shift varies are
$$
 P_g(c)=\sum_i\frac1{1/p_i+c},\qquad
 Q_g(c)=\sum_j\frac1{1/q_j-c},
$$
over the open interval where all denominators are positive. The Jacobian for both totals has columns $(-A_g,B_g)$.

* If all columns are proportional, the common ratio is positive and finite since both sides occur. Section 3 gives global uniqueness. If there is more than one component, this inverse is singular. Indeed choose a nonzero vector of shifts in the kernel of the two total derivatives. Small multiples preserve areas exactly while changing totals by only second order. Scaling each side back to its total perturbs areas by only second order while moving masses by first order. There can be no locally Lipschitz inverse there.
* Otherwise the Jacobian has rank two. With $k\ge3$ components the implicit function theorem supplies a local family of dimension $k-2$ with identical data. With two components and an isolated vertex, the other component carries the whole opposite total and is pinned by it. Subtraction then fixes the isolate.
* With two components both containing edges and unequal ratios there are **exactly two** solutions. On each component use $x=P_g(c)$ as coordinate. Its lower endpoint is finite, its upper endpoint infinite. The other total $F_g(x)=Q_g(c)$ tends to infinity at the lower endpoint. Moreover
$$
 F_g''(x)=\frac{Q_g''P_g'-Q_g'P_g''}{(P_g')^3}>0
$$
because $P_g'<0<Q_g'$ and both second derivatives are positive. Fix the positive total $P$. The sum $F_1(x)+F_2(P-x)$ is strictly convex, diverges at both ends of its feasible interval and has nonzero derivative at the candidate since $F_g'=-B_g/A_g$ there. Its attained height occurs at exactly two points.

The rank-two cases with two components have a smooth local inverse on their images. For example, on each component first solve along a spanning tree for reciprocal differences, then use the two totals to solve the two remaining shifts. The second solution in the last case is a global ambiguity. This classification concerns exact population readings of one sign experiment.

## 5. Scope of the kernel check

Set `MATHLIB` to the prepared Mathlib checkout `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Optionally set `WORKDIR` to an existing scratch directory. Run `set -o pipefail` followed by `bash replay.sh | diff -u lean.log -` in this directory. The driver checks the pinned toolchain and runs Lean 4.36.0 with warnings fatal and both implicit modes off. The three files exit zero. Twenty axiom reports use at most `propext`, `Classical.choice` and `Quot.sound`. There are no admitted proofs or added axioms. The passage from actual native histories to the disclosed columns, section 4's analytic argument, the finite packet calculations, physical implementation costs and the choice of measurements are separate obligations.

[Merge.lean](Merge.lean) proves the nested signed-defect identity, its zero test, the balanced delay anchor and the equivalence between the bank test and invariance by address differences. The translate completeness hypothesis is explicit. [The exact packet computation](../panel.py) checks it independently. The chart classification, passage to generated subgroups, conditioning contracts and measurement costs are written proofs.
