# The same local tests can hide two different failures

[Original Lean lemmas](Kernel.lean) · [Three-axis example in Lean](Plane.lean) · [Exact checks](checks.py) · [Run](verify.sh) · [Source pins](pins.tsv)

The distinction is where the quantifiers change order. In the channel experiment, **one known experiment** has locally feasible conversions which cannot be implemented by a single channel. In the phase experiment, even after ruling out an intrinsic obstruction, **different indistinguishable installations** can each admit all the operations and still have disjoint sets of usable programs. More storage at the receiving end repairs neither failure.

## 1 · One test for both failures

At a decision cut let $w$ range over complete admissible trials and $r(w)$ over the actual delivered record. A trial includes the installation, hidden prior state and demanded task. Let $S_w$ be the set of acceptable choices from a common implementation menu. For this reduction choose a whole implementation at once, including any later causal policy, all common ports and every required restoration. If the choice is made before any observations, take $r$ constant. If it is made after some observations, it can use only that pre-choice record. The menu and the occupied records must themselves be available.

**Common implementation criterion.** When the receiver can select by the given record, a common valid selection exists iff
\[
 \forall r\text{ attained},\qquad \bigcap_{w:r(w)=r} S_w\ne\varnothing .
\]
One direction evaluates the selector. For the other choose one member per occupied intersection, fixing it for the entire fibre. Restricted selection hardware must realize this assignment, and coupled choices must be encoded together. Filtering by observed success after the choice would change the causal problem. [Lean](Kernel.lean) checks the selector theorem for a total menu, including unreachable inputs, and impossibility of repair by postprocessing.

A minimal empty subfamily is a forbidden monochromatic set for any extra type emitted before this decision. If the emitter sees only a coarse type, project each such set to the types it contains. One vertex is an irreparable obstruction from these types. On finite populations a colouring splitting every forbidden set is necessary and sufficient for intersection feasibility, by applying the displayed test in each colour. Indispensable information and a physical mechanism to provide it remain distinct. For singleton required answers all minimal conflicts are pairs. Arbitrary implementation sets can have conflicts of unbounded size. In a finite-dimensional convex programme with convex constraints on $d$ real parameters, Helly gives a bound of $d+1$ on finite minimal conflicts. This bound requires convexity, which physical words need not have.

## 2 · Opposite sectors give a sharp error for a common channel

[Entropy 31, Recovery §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc487104532bb7f250662d655b92f4502ece9cb9/new/entropy-geometric-frontier-20261228/sync/Recovery.md) proves a necessary and sufficient central-sector weight criterion on equality ensembles. Its four-dimensional example has sector weights $1/2,1/2$ versus $3/4,1/4$. Here is a quantitative extension for opposite Clifford blocks. This result concerns a single completely positive trace-preserving conversion, without requiring a reversible environment reset.

Take odd $k\ge3$ and two irreducible Hermitian systems of anticommuting involutions $A_i,B_i$, each of size $d=2^{(k-1)/2}$, with opposite products. In common charts take $B_i=A_i$ for $i<k$ and $B_k=-A_k$. Each generator is traceless by anticommutation. Put $0<t_i\le1$. The input states for axis $i$ and either sign are
\[
 \rho_{i,\pm}(p)=p(I\pm t_i A_i)/d\ \oplus\ (1-p)(I\pm t_i B_i)/d .
\]
Demand conversion to the corresponding states at weight $q$. The task index is withheld. All individual axes have the same signed means and the same changes of entropy at either weight. In fact for equiprobable signs, the entropy of the common average minus mean entropy is independent of the sector weight since the classical sector entropy cancels.

**Sharp theorem.** In half trace norm the minimum worst-case error over channels $\Phi$ is
\[
 \min_\Phi \ \max_{i,\pm}\frac12\|\Phi(\rho_{i,\pm}(p))-\rho_{i,\pm}(q)\|_1
 =\frac{|p-q|}{\sum_i 1/t_i}.
\]
Every proper subset of the $k$ axis-pair demands has zero error. For the entropy fixture at equal radii $t$ the gap is $t/12$. The threshold for zero error is the correct sector mass or omission of at least one axis, under the choices just specified.

**Construction.** Swap sectors if needed so $\delta=q-p\ge0$. Keep mass $p$ in the first sector and mass $1-q$ in the second. Move $\delta$ from the second to the first by a channel, conditional on the sector, with probability $\delta/(1-p)$ when $p<1$. The degenerate $p=1$ case is identity after orientation. For omitted index $j=k$ use the identity between charts. For $j<k$ use $U_j=A_j A_k$. Conjugation transports $B_i$ to $A_i$ for every $i\ne j$ and to $-A_j$ otherwise. The conditional move is trace preserving in combination with its stay branch. For a proper test menu select one missing index and attain exactness. For the full menu mix these converters with probabilities $r_j=(1/t_j)/\sum_i(1/t_i)$. Only the $i$th mixture term errs on input $i$. The trace distance is $\delta r_i t_i$.

**Lower bound.** Consider the output compressed to the target first sector. Let $e$ be its trace on the common average, and $a\le p$ the part entering from the input first sector. Denote the Kraus blocks into this sector from input sectors one and two by $K,L$, summing over all Kraus operators. Then
\[
 x_i=\frac1d\sum\left(p\,\mathrm{tr}(A_i K A_i K^*)+
                  (1-p)\,\mathrm{tr}(A_i L B_i L^*)\right).
\]
The Hilbert–Schmidt involutions $L\mapsto A_i L B_i$ are self-adjoint, commute in pairs and multiply to $-I$ since the two ordered products are opposite. Their joint sum is at most $(k-2)I$. The corresponding same-sector sum is at most $kI$. Applying these bounds to every block gives
\[
 \sum_i x_i\le k a+(k-2)(e-a)\le(k-2)e+2p.
\]
For each axis, test the compressed discrepancy against $\pm A_i$ and the complementary block against a scalar sign. Together they define a norm-one test on the output. Average over the two input signs. The signed first-block signal is $t_i(q-x_i)$ and the complementary mass discrepancy gives $|e-q|$. Thus if the largest error is $\epsilon$,
\[
 2\epsilon \ge t_i(q-x_i)+|e-q|.
\]
Divide by $t_i$ and sum. The right side is at least $2(q-p)+(k-2)(q-e)+|e-q|\sum_i 1/t_i\ge2(q-p)$, proving sharpness. This argument handles channels with off-block coherences and makes no covariance assumption on the chosen channel.

**Operational meaning.** When $\delta>0$, the $k$ demands form a minimal empty intersection at zero error, even though every proper coordinate set admits a common channel. This yields arbitrarily large minimal conflicts. One externally provided context bit partitioning the axes into two nonempty groups suffices to select a missing-axis channel for each. A constant symbol fails. That bit reveals task information. It cannot be counted as an observation already acquired from the unknown quantum input. A requirement to return all ancillary systems or to act coherently across task superpositions is stronger than this channel test.

## 3 · Associator tests and the price of an actual product

[Papers, Boundary B1, B3 and B6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/67f68000d6088970c96bf4922165ff18a8dcf913/new/correspondences/01/Boundary.md) analyzes a marked elementary binary group $H=\mathbb F_2^m$. With normalized phase associator $\omega$, the diagonal exponent $q$ is a square-free binary polynomial of degree at most three without a constant. Commutators see its alternating third differences and hence precisely its cubic coefficients. A nonvanishing phase-valued product on all supported pairs exists iff $q=0$ on $H$. This last conclusion is for circle-valued product coefficients. We use the peer classification here. The constructions below also give explicit sign-valued products in the promised coboundary family.

**What the class checks settle.** The quadratic $q=x_1 x_2$ vanishes on both coordinate axes and all its commutators vanish, yet the supported product fails at 11. The cubic $q=x_1 x_2 x_3$ vanishes on all three coordinate planes but fails at 111, and a three-axis flux comparison detects it. If the commutator family is available, coordinate-plane and singleton diagonal tests suffice for product existence. If the commutator is nonzero, existence already fails. Otherwise these tests check the remaining quadratic and linear coefficients. On the all-zero transcript $m+\binom m2$ additional scalar diagonal tests are necessary, by the dimension of the residual linear space even under adaptation. This bound is for linear evaluations of the unknown class.

**A stronger obstruction with the whole class known.** Now fix the splitting wires and require one actual array of multiplication coefficients $\mu$. Supply a promise that
\[
 \omega(a,b,c)=(-1)^{D\beta(a,b,c)},\qquad
 D\beta(a,b,c)=\beta(a,b)+\beta(a+b,c)+\beta(b,c)+\beta(a,b+c)
\]
for an unknown normalized binary function $\beta$ on pairs, zero when either input is zero. The displayed signs obey the pentagon by cancellation. All diagonal values are one. All commutators are trivial by six-permutation cancellation. Every installation admits $\mu(a,b)=(-1)^{\beta(a,b)}$. But the shared product equation
\[
 \mu(a,b)\mu(a+b,c)=\omega(a,b,c)\mu(b,c)\mu(a,b+c)
\]
determines $\omega$ on every triple because the coefficients are nonzero. Two different actual associators have disjoint product solution sets, even allowing arbitrary circle-valued $\mu$. Gauge equivalence can hide this failure only if changing the physical splitting bases is itself permitted and supplied.

**Exact additional binary price.** Let $N=2^m$. Even with all class and commutator data, the worst-case number of independent binary triple-overlap readings necessary and sufficient for one product in the fixed wires is
\[
 r_m=(N-1)(N-2)-\binom m2 .
\]
The source promises a binary phase and access to the normalized coefficient of an actual chosen triple. The result counts answers and assumes reliable delivery, not a native instrument.

*Proof.* The space of normalized pair functions has dimension $(N-1)^2$. A member of $\ker D$ is a normalized binary 2-cocycle. It gives a central extension with multiplication $(x,s)(y,t)=(x+y,s+t+\beta(x,y))$. The square of a lift gives $d(x)=\beta(x,x)$, independent of the lift. Its polarization is the commutator, bilinear and alternating since commutators are central. Hence $d$ has degree at most two with no constant. Every such polynomial occurs by taking a bilinear upper triangular representative. If $d=0$ the extension has exponent two and is a binary vector space, so a linear section exists. Its second coordinate $b$ gives $\beta(x,y)=b(x)+b(y)+b(x+y)$. The space of these pair coboundaries has dimension $N-1-m$ since normalized $b$ has $N-1$ values and linear functions form the kernel. Thus $\dim\ker D=(N-1-m)+m+\binom m2$, proving the formula. There are $2^{r_m}$ disjoint solution families. Even adaptive binary receipt trees require depth at least $r_m$. Choose independent rows of $D$ as triple probes, solve the resulting consistent equations for any representative $\beta$, then form its product. The same computation can be made reversible by retaining the probe outcomes and uncomputing temporary values. Gate synthesis and detector grounding require additional structure.

At $m=2$ this costs **five** bits for 32 possibilities. With $e_1=1,e_2=2$ one minimal ordered panel is $(1,1,2),(1,2,1),(1,2,2),(1,2,3),(2,1,2)$. In dimension one the rank is zero. If arbitrary circle coboundaries replace signs, varying just the phase on $(1,2)$ continuously changes the associator at $(1,1,2)$ for $m\ge2$. No fixed finite binary panel then specifies an exact shared product.

## 4 · Exactly what local modules can share

For a list of required subgroup products in the last sign family, stack their triple rows in the same normalized pair coordinates. The rank of this stack is the exact additional cost for choosing the products simultaneously, including agreement on shared pairs. Distinct stacked answer vectors force incompatible products on some demanded triple. A solution of the stacked equations gives a single $\beta$ across modules, proving sufficiency. For two subspaces $H_1,H_2$ of dimensions $a,b$ intersecting in dimension $c$, this cost is
\[
 r_a+r_b-r_c.
\]
Indeed any compatible restrictions of $D\beta$ arise globally. Their chosen pair lifts differ on the intersection by a cocycle. Extend the difference to $H_1$ by pulling it back along a linear retraction to the intersection. Add this cocycle to the first lift to make both lifts agree on the overlap. Paste them and fill other pairs freely. This is a shared installation criterion, with no independent copy of the shared operand.

**All planes still leave a gap.** There are $P=(N-1)(N-2)/6$ planes because each has six ordered independent pairs and every such pair spans exactly one plane. On each plane the three diagonal entries of a normalized pair function can be set to zero without affecting $D$ by subtracting a bilinear representative for those three diagonal bits. The remaining independent pairs are disjoint between planes. Consequently *all* plane restrictions of $D\beta$ together have rank $5P$. The missing rank for the full product is exactly $P-\binom m2$. At $m=3$ this is **four more bits** after 35, giving 16 indistinguishable installations even on the all-trivial plane transcript. Reading independent extra rows attains the bound.

For an explicit conflicting pair set $\beta$ equal to one on the six ordered independent pairs inside the plane spanned by 1 and 2, zero elsewhere. On that plane it is the alternating determinant. On every other plane it vanishes. Thus $D\beta$ is zero on *every* triple of rank at most two, yet $D\beta(1,2,4)=1$. Compare it with the zero function. The very same multiplication table $\mu=1$ passes every plane test in both installations. No common table can pass globally. [Plane.lean](Plane.lean) checks the example over every triple. This is stronger than merely allowing different local implementations on different planes. In dimension two the full set already is a plane, so the counterexample is minimal for this aperture.

## 5 · Verification and scope

[Kernel.lean](Kernel.lean) checks the abstract intersection and terminal postprocessing statements, the missing-index criterion, the three-axis rational dual at unit radius and its arithmetic equality case, coordinate closure and two sign obstructions. [Plane.lean](Plane.lean) checks the all-plane conflict and full commutator cancellation by kernel computation. The general operator inequalities and dimension arguments above are written proofs. [checks.py](checks.py) independently builds exact Pauli matrices for $k=3,5,7$, checks the dual operator spectrum in a full tensor-Pauli eigenbasis and evaluates the attaining mixtures with equal and unequal radii. It computes the phase ranks through $m=5$, checks the two-module formula, every sign gauge at $m=2$ and the seven-plane rank at $m=3$. No physical channel, phase overlap meter or automatic acquisition is claimed from these calculations.

**Native separation.** [Flat](Flat.obl) and [Hidden](Hidden.obl) use the same rank-two arithmetic and vary the supplied normalized pair coefficients in the comparison header. They evaluate the displayed sign coboundary and check the single proposed product $\mu=1$ under two apertures. All 344 triples of rank at most two pass in both. The full 512-triple test detects 96 failures in Hidden. Per model the literal cost is 51 names (49 nontrivial pair positions plus two calibration axes), a symmetric 51 by 51 comparison header, one self-sum, 1,536 further profile sums and 856 scalar projections including the repeated local checks. [The harness](native.py) checks both ordered lists, both source hashes and each reversed judgment individually, four reversals total. This is native verification of the supplied sign algebra. Access to the actual phase or to the hidden pair table at an instrument does not follow from these files.
