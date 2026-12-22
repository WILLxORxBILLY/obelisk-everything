# What can be derived before specifying an update?

These are written deductions on one meridian. The two maps come from [Primitives](../../../core/Obelisk/Primitives.lean) and [Pairs](../../../core/Obelisk/Pairs.lean). Take depths 0 < a,b ≤ 1 and keep θ fixed. In pair coordinates the point (b,θ,1−a) reads as (a,b). The radial setpoint P sends it to (a,a), the vertical Q to (b,b). The swap S interchanges the entries. Exterior and interior are opposite strict orders. An interior lift is not itself an exterior cell.

## 1. A signed action with no scale

On points P and Q are retractions. Both fix every diagonal point. Thus PP=P, QQ=Q, PQ=Q and QP=P, composing right to left. Exactly the same laws hold on finite signed lists by pushing each occurrence forward. Allowing signed lists is the first extension. Write [a] for a copy of (a,a).

    D = PQ − QP = Q − P
    D[(a,b)] = [b] − [a]       D² = 0       DS = −D
    (2P−I)(2Q−I) = I+2D
    (I+sD)(I+tD) = I+(s+t)D.

The last identity is an action of the additive integers, or of the coefficient ring after extending scalars. Each elementary factor 2P−I or 2Q−I is an involution. Reversing the order gives the inverse. The action fixes every diagonal input, and on a single strict lift its iterates are all distinct over the integers. In particular it does **not** make such a lift recur. In the dual picture the change of a test f is f(b,b)−f(a,a). [Flow.lean](Flow.lean) checks that it vanishes for every test exactly on the diagonal, and computes all natural iterates. Pullback reverses composition.

How much choice is hidden in D? Suppose that each pair has an additive signed change on boundary marks. Only its two marks participate, the net total is zero, and inserting an intermediate mark does not change the sum, including retracing. The change must be c(a,b)([b]−[a]) off the diagonal. Insertion in a trivial pair forces reversal with the same c. Comparing coefficients at each end and the inserted mark on any three distinct marks makes the three c's equal. This connects every pair, with the two-mark case already settled by reversal. So the only freedom is a scalar, including zero. Requiring a primitive nonzero integer change leaves the two signs. This proof needs no uniform spacing or relabeling axiom. With only increasing subdivisions and no retracing the reverse coefficients can instead be chosen separately.

The additive action is exact algebra. On a strict input every nonzero real t gives a negative coefficient somewhere, so it is not a stochastic update of the original sites. No finite positive definite norm makes a nontrivial such shear an isometry, since the orbit grows without bound. There is a reversible permutation on enlarged states (p,m) ↦ (p,m+D[p]) with integer boundary counters m. The counter and the instruction to write are additions. Modulo two the same write toggles the two endpoints. Its transpose on signs gives the mismatch of the two endpoints. A transpose on tests is not yet a second physical update.

## 2. When a second field is necessary even in a static description

Let w(a,b) be a finite nonnegative inventory on the two lifts of available gaps. **Give each boundary mark one total, independent of which setpoint role supplies it.** This compatibility condition is Pw=Qw. There is no clock or requested path in it.

For any subset U of marks, sum Dw over U. Terms internal to U telescope. The answer is total weight entering U minus weight leaving U. Thus every cut balances. If a strict gap is the only available connection across a cut, then

    w(a,b) = w(b,a).

This applies to every gap of a forest and in particular to consecutive marks of a finite meridian. Conversely any such mirror balance gives a common total. For a fixed undirected menu allowing both orientations, role equality forces entrywise mirror balance for every table **if and only if** the menu is a forest. On any cycle put one copy clockwise on each edge. All totals agree, no edge is individually reversed. Positive symmetric background can be added. This also shows why the full menu of all setpoint pairs cannot be replaced silently by the path. In general a finite balanced nonnegative table decomposes into directed cycles. Start on a positive arc, follow positive outflow until a vertex repeats, and subtract the minimum weight on that cycle. Each subtraction removes an arc.

The coarsest possible nonempty balanced support containing one strict point adds exactly its opposite. Here is a related reading without an explicit equality of totals. A finite nonnegative table with only strict outward entries and diagonal entries cannot even have equal **mean** depths in the two roles if it contains an outward entry. The sum of b−a is strictly positive. Mean equality forces some inward weight but cannot identify its partner. With signed data the positivity inference fails.

The common total is an extra identification of *populations*. That both projections take values in the same boundary does not identify their pushforwards. One exterior copy alone is a witness. Equal counts can be prepared simultaneously and stay put forever. Balance forces a counterpart here, not a sequence of events.

## 3. The exact price of failing to come back

Interpret one occurrence as a transfer only for this section. During a window let F and R be counts entering and leaving U. Let the inventory on U start at s and finish at t, with no other supply. Then

    t−s = F−R.     If both inventories lie in [0,K], then |F−R| ≤ K.

This is sharp. A finite buffer can absorb K uncompensated unit transfers. If a bridge carries infinitely many transfers in one direction it must therefore carry infinitely many in the opposite direction. No fixed waiting time follows. The same argument works for any bounded real weights when cumulative one-way transfer is unbounded. A bounded sequence of decreasing transfers can evade a claim phrased only in terms of their count. A cycle can route the compensation through other edges.

One conserved indivisible unit and nonnegative inventory remove even the matching convention. A feasible transfer must start at the occupied mark and leaves only its other mark occupied. Any succession of strict transfers is consequently a path. On one gap every next transfer must reverse the last. On several gaps there may be several legal choices. For one gap and capacity two, AA → AB → BB, interpreted as two tokens, gives two forward transfers in succession. Both indivisibility and the amount matter.

## 4. Where time enters

A fixed point, an integer shear, a static balanced table, a transfer, and the evolution of a question are different objects. Only the first uses just the point maps. Even with the counters and both lifts one can append any number of idle steps between legal events. All static equalities and all conservation laws survive, and elapsed time changes. A model with no transfers at all satisfies the same conditional laws. Reversal of the reading order is available too. Thus the static structure cannot force a first event, a duration or a time orientation. Compare [actuality](../Otherness-Actuality/README.md).

[The next derivation](Generator.md) uses a different question. What if a **single fixed comparison and one reusable change of question** must present an entire static boundary algebra? Its iteration index is algebraic. No transfer inventory, requirement to close a path, or clock is used there.
