# What, exactly, selects quaternionic squares?

The seven-point experiment determines a binary function $Q$ by counting gap representations. There is a separate question about whether an observable scalar changes sign when an operation is repeated. The two questions can be connected by a precise extra hypothesis.

## A result before introducing signs

Write $S$ for the translated seven points and $D=S\setminus\{0\}$. From [the incidence calculation](README.md), $Q=1_D$ and $B$ is its polarization. Hence $Q$ is recoverable even without the labels of the planes, by counting which gaps occur twice. The restriction to either axis takes value one on the three nonzero points. Distinct nonzero members of the same axis compare positively. The two axes are mutually silent.

Let $f:V\to\mathbb F_2$ be **any** quadratic refinement of this $B$, so $f(x+y)=f(x)+f(y)+B(x,y)$. For the F18 turn $T_g v=v+B(g,v)g$,

$$f(T_gv)+f(v)=B(g,v)(f(g)+1).$$

Nondegeneracy makes this vanish for every $v$ precisely when $g=0$ or $f(g)=1$. As $T_g$ fixes zero, it preserves $S$ setwise precisely when it preserves $Q$. This identifies which turns preserve the original seven cases from the unsigned data alone.

Now impose a **test**, without adopting it as a law. Require that a candidate square reading survive every turn preserving the seven allowed cases. Then $f(g)=1$ on the six selected directions. Values on four of these already fix $f$ everywhere, by the polarization identity. Conversely $Q$ passes this test.

$$\boxed{\bigl[\forall g,\ T_g S=S\ \Longrightarrow\ f\circ T_g=f\bigr]\ \Longleftrightarrow\ f=Q.}$$

[Centres.lean](Centres.lean), `bank_turns`, `turn_criterion` and `selected_by_turns` prove the equivalence for this exact table. It is also enough to require invariant values for four independent selected directions. In general, imposing these tests on a subset $A\subseteq D$ leaves $2^{4-\dim\langle A\rangle}$ refinements. Indeed $f+Q$ is linear and must vanish on their span. This last count is a hand argument.

## What forgetting the centre does

The 15 distinct gaps among the six survivors are the edges of a complete graph. A transvection on gaps exchanges the two corresponding endpoint names. Each transposition can be implemented on the six points by **an affine map** with that linear part. The translation is zero for the six axial directions and $g$ for the other nine. Thus every permutation of the six labels is realized by an affine symmetry. Requiring invariance under all induced gap turns would force $f(g)=1$ for all 15 nonzero $g$. This contradicts the refinement equation on any two independent mutually silent axes. See `Six.no_full_invariance`.

More explicitly, using a candidate origin $o$ gives

$$Q_o(v)=1_D(o+v)+1_D(o)=Q(v)+B(o,v).$$

As $o$ varies, nondegeneracy gives exactly the 16 refinements of $B$. Ten choices outside $D$ have six ones each. The six origins in $D$ give ten ones each. These results are checked in `from_origin` and `sizes`. The first ten are ten possible ways to add back one missing point. The original seven-case table selects one. Keeping the coordinates and their original zero also preserves that choice. Abstracting to an affine six-set discards it.

There is a useful hand check. The XOR of all six points is zero. Every triple sums to the same word as its complementary triple. A triple sum cannot be one of the six, since that would repeat an edge gap or identify two points. Distinct unordered partitions into two triples give distinct sums by the same argument. There are ten partitions. Translating by the corresponding sum makes each triple sum zero, so it becomes the three nonzero members of a plane. This recovers all ten splittings. No partition is fixed by every permutation of six points.

## Supply one central sign

Assume the label operation is XOR with a central binary sign, a normalized associativity cocycle $b$, and commutator $B$:

$$(e,x)(d,y)=(e+d+b(x,y),x+y),\qquad b(x,y)+b(y,x)=B(x,y).$$

The sign bit one is written $-1$. [SixLift.forced_polar](SixLift.lean) derives the quadratic refinement identity for $f(x)=b(x,x)$ from the cocycle equations. It requires no bilinearity of $b$. [Six.signed_test](Centres.lean) then applies the turn criterion to the actual diagonal. Thus compatibility with the seven-point turns forces $Q$ **within this supplied lift problem**.

On either named plane the three nonzero labels then square to $-1$. Independent labels obey $ij=-ji$. With $k=ij$ this gives $i^2=j^2=k^2=ijk=-1$. The two eight-element subgroups commute elementwise across the planes, intersect in the common two scalars and generate the whole group. The kernel of the product map is $\{(1,1),(-1,-1)\}$. The resulting central product has 32 elements.

$$E\cong (Q_8\times Q_8)/\langle(-1,-1)\rangle.$$

The weaker question of equivalence under choice of signs for representatives is also closed. Two normalized cocycles giving the fixed $B$ have identical squares precisely when

$$b'(x,y)=b(x,y)+t(x)+t(y)+t(x+y),\qquad t(0)=0.$$

For necessity, subtract the two cocycles. The difference extension is abelian of exponent two. Choose lifts of a basis and sum them, obtaining an additive section. Its sign coordinate supplies $t$. Two such corrections differ by a linear character. [Gauge.lean](Gauge.lean) formalizes this construction in four dimensions. A sign of a particular representative or word order remains conventional until a specified comparison or observation resolves it.

## Countermodels

* **Only the original readings.** The seven unsigned rows, XOR, $Q$ and $B$ exist with no central scalar in the model at all.
* **Keep the same signed commutator.** Replace $q(a,b)=a+b+ab$ on each plane with $q_0(a,b)=ab$. The polar pairing is unchanged. Each named factor now has two elements of order four instead of six and is dihedral of order eight. This is an actual alternative realization checked in [TwoLifts.obl](native/TwoLifts.obl) and [WordRows.lean](native/WordRows.lean). It disagrees with the selected square test on the fixed labels.
* **Permit changing the named planes.** Let $T$ toggle all four bits when the parity of the input is odd. It is a symplectic linear involution, and $(q_0\oplus q_0)(Tv)=Q(v)$. The two 32-element groups are isomorphic under this change of labels and a sign correction. See `SixLift.toWords_mul`. Both refinements have Arf invariant zero in four dimensions. The central extensions still have no homomorphic section because their commutator is nonzero. The word “split” for the quadratic space should not be transferred to the extension.
* **Ask only for global symmetry.** Even the dihedral presentation has a square-preserving linear automorphism moving every nonzero label, by transporting the simultaneous three-cycle via $T$. Requiring mobility separately in each **named plane** is stronger and selects $Q$. See `global_symmetry_insufficient` and `square_selection`.

The [native sign notes](native/WORDS.md) give the exact coordinate convention, representative changes, products and controls. No inference about physical spin, particles, phase observability or compulsory firing is made.

## Prior work and scope

The conventions build on [RefinementTable](../../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/RefinementTable.lean#L51), the plane-local [NoPreferred criterion](../../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean#L786) and [SpinBoundaryN](../../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/SpinBoundaryN.lean#L12). The latter uses a tensor-word convention. The [framework step 108](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0592e2d30fd8a3d31e997b956ccd80ebe17c1b67/framework-20261223/checks/NoExtraBit-proof.md) adds a compatibility test on how a turn transports a firing. Here the tested object is specifically the square function and the set of allowed cases. Neither hypothesis should be silently read into F18.
