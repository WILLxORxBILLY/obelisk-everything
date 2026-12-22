# Critical differences and entropy of future permissions

[Interactive experiment](index.html) · [Lean](Probe.lean) · [Kernel log](lean.log) · [Native seven-state example](Seven.obl) · [Receipts](receipt.json)

## What the inputs mean

Use the [strict population study](../self-admit-29199/Read.md) and [maximal-family update](../maximal-29199/Read.md). Fix a four-seed preparation and a common recurring step. The five trajectories correspond to no delay and each single delay. A menu offers a nonempty set of trajectories. Its replies are existential, positive, and require a common trajectory for all inputs to a joint test. Trajectories remain distinct while computing the replies. Inclusion is propagated by D and reflected by D on the recurring phases. The order therefore does not depend on which common recurrent phase is used.

Collapse equal populations, then exclude the least (no delay) from the list of coordinates. It is included in every offered population by monotonicity, even if no delay was not offered. Call the remaining finite poset P, with m elements. Given a menu S define J as all elements of P contained in some offered state. This is a down-set, also called an order ideal. Every ideal occurs by offering its maximal members, using the baseline for the empty ideal. Two menus have identical positive replies precisely when their ideals agree. For necessity ask if the whole population x is jointly present. For sufficiency use monotonicity. The maximal elements of J are the previous minimal family, except that an empty J stands for the baseline alone.

The [census](census.py) checked something stronger across all 4,346 preparations. Every individual containment coordinate has a productive encounter with exactly the same five-action support in each phase. Thus the interaction's ordinary existential pair readings suffice. [atlas.json](atlas.json) gives seeds, representative indices, support masks, 31 menu records, an antichain mask, and phase-specific single-type and pair witnesses. Neither a linear field nor a probability measure enters this reduction.

## The critical binary exponential

For ideals A and B, the XOR A △ B is order-convex. If its endpoints x ≤ z belong to opposite sides of the difference, the ideal containing z would contain x, a contradiction. Every intermediate point must therefore lie in the same difference. Conversely if C is convex, both ↓C and (↓C) minus C are ideals, and their difference is C. This is Critical.gap_iff in Lean.

Every nonzero m-bit difference therefore occurs iff there is no strict chain x < y < z. In that regime any affine encoder on the m principal readings needs m bits, since every nonzero kernel vector collapses a pair. If a three-chain exists, the set of its two endpoints is a missing direction. Quotienting by that direction saves at least one bit. This specializes the [earlier critical cover argument](../minimum-recovery/critical-cover/README.md). Every nonzero difference occurs in 4,335 preparations including 1,718 trivial zero-dimensional cases. The other 11 have three nonbaseline elements forming a chain, four records, six nonzero differences and a two-bit linear encoding by quotienting the missing direction. All 2,617 nontrivial saturated cases need their full principal width.

For b incomparable points the intersections of records with those points realize the full b-dimensional cube, since one can activate any chosen subset. The full record itself fills an m-cube exactly when all m points are incomparable. Difference saturation requires height at most two. State saturation requires height at most one. These conditions have different consequences for entropy.

## The entropy identity

Use an independent fair switch for each distinct nonbaseline state, keeping the baseline available. Let X be the switch vector and J = ↓X. Given J every maximal element is on, every outside point is off and every strict interior point is free. All such assignments suffice. Hence the fibre is a Boolean subcube. Its codimension is

    c(J) = m − |J| + |max J|.

Every one-bit flip of a fixed coordinate changes J, and no free flip does. Equivalently a switch at x is sensitive exactly when no strictly greater switch is on. The [Lean lemmas](Probe.lean) establish visibility with no higher activation and erasure under an active higher element. Therefore

    Pr(J) = 2^(−c(J)),      H(J) = E c(J) = Σₓ 2^(−number strictly above x).

Define Z(q) = Σ_J 2^(−q c(J)). It equals Tr ρ^q for the diagonal law of J. Consequently support entropy is log₂ Z(0), Shannon is −(log₂ Z)'(1), collision is −log₂ Z(2), Rényi is log₂ Z(q)/(1−q), linear entropy is 1−Z(2), Tsallis is (1−Z(q))/(q−1) in its unscaled convention, and min-entropy is min c. The second derivative of log₂ Z(q) is ln(2) times the variance of c under the normalized tilted weights. The curvature vanishes exactly when c is constant. The empty ideal has c=m, so this happens exactly for an antichain. The binary determinant bridge in [FormEntropy](../../obelisk-v7/ObeliskV6/Analysis/Information/FormEntropy.lean) uses two eigenvalues. Here a whole multiplicity spectrum replaces a single determinant.

A coherent realization is the normalized sum of |X⟩|J(X)⟩ over the fair inputs. Grouping by fibres supplies an orthonormal first-register vector for each distinct J and Schmidt weights Pr(J). Its reduced von Neumann entropy equals H(J). The joint state is pure. This construction adds coherent preparation. A formal Gibbs convention assigns energy ε c and inverse temperature ln(2)/ε, with ε a supplied energy scale. No physical energy or optical dynamics is inferred.

## Exact correction, orthogonality and force

For any deterministic output Y of independent binary switches of probabilities pᵢ in (0,1), let Iᵢ be the probability that flipping switch i changes Y. With all other switches fixed, Y either reveals that bit or ignores it. Thus H(Xᵢ | X₋ᵢ,Y) = (1−Iᵢ)h₂(pᵢ). Subtract the sum of these terms from H(X|Y) to get conditional dual total correlation. Expanding H(X|Y) gives

    H(Y) = Σᵢ h₂(pᵢ) Iᵢ − DTC(X|Y).

The correction is nonnegative by expanding H(X|Y) in chain order and conditioning each term on all the other inputs. Equality means conditional independence. Indeed any order gives the same sum of nonnegative differences, so placing i first gives conditional independence of each bit from all others given Y. For a full-support independent source this is equivalent to every fibre being a Cartesian product of allowed coordinate sets. For distinct-state switches the correction is zero even with biased inputs. The sensitivity at x is then the product of (1−pᵧ) over y strictly above x.

The original four-delay experiment has separate switches for coincident effects. An OR over duplicate causes can destroy conditional independence. Of 4,346 preparations, 220 have strictly positive correction at fair input. For [4,7,17,56] the effect is the OR of delays 7 and 17. The other two bits are irrelevant. Total influence is 1. H = h₂(1/4) ≈ 0.811278, leaving about 0.188722 bits. Equipping the distinct-state experiment with fresh fair switches changes the source distribution. To preserve the original output law use the group probability 1−2^(−multiplicity).

For one-hot e(Y) and orthogonal projection Rᵢ onto functions of X₋ᵢ, the expected squared residual equals 2pᵢ(1−pᵢ) Iᵢ. This follows by conditional variance since two distinct unit vectors have squared distance two. At fair input the exact formula is H(Y) + DTC(X|Y) = 2 Σᵢ E ||(1−Rᵢ)e(Y)||². Each flip is a [PanelEntropy](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean) fair pair when its endpoints are equiprobable and a changed output supplies an opposite binary question. The earlier worst-pair test is a maximum. This expression averages over contexts and sums across directions.

## The seven-state witness and generalization

In [11,40,80,141], order the four principal readings as L,B,C,R by seed order. Both L and R lie below both B and C. For the first common phase, pairs (2,79), (2,37), (2,17), (2,6) read the four bits. The additional pair (2,49) reads B OR C. See [checks.py](checks.py). If neither upper bit is on, the two lower bits can vary. Otherwise both lower bits are on. The code

    (L XOR B, R XOR C, B OR C)

is reversible on these seven records. With final bit zero read the lower bits directly. With final bit one complement the first two bits to recover the upper bits. Three bits are necessary by cardinality. One change is necessary and sufficient with free XOR and constants from the four principal coordinates. If the extra contact is available, the same implementation needs no additional nonlinear Boolean gate beyond acquiring that observation. The native program receives the finite readings, evaluates the gates and checks coverage. It does not price observation acquisition.

For an abstract complete two-level order with a lower points and b upper points, both positive, the count is 2^a + 2^b − 1 while all 2^(a+b) differences occur including zero. Under fair independent activation H = b + a·2^(−b). The spectrum is

    Z(q) = (2^b − 1) 2^(−bq) + 2^a 2^(−(a+b)q).

For equal levels of size s, the same paired XOR and upper OR code needs s+1 bits, optimal by counting. The critical width is 2s in the principal affine model. Balancing the levels minimizes record count at fixed saturated width m. Indeed the minimal points and all remaining points are two antichains in any height-two order. They already give at least 2^a+2^b−1 distinct antichains, each indexing an ideal. A missing cross comparison adds another antichain. The same two-level family attains the minimum fair Shannon entropy at fixed m and fixed number b of maximal points, because each nonmaximal point has at most b points above. This generalization concerns abstract orders, without asserting that the six-point dynamics realizes them for arbitrary sizes.

## Reproduce

Run python3 census.py, python3 entropy.py, python3 checks.py, node check.cjs and bash ../force-return-29199/lean.sh from this directory. The viewer uses the first four columns of atlas.json embedded in app.tpl in place of DATAHERE. The numerical checks covered both input conventions at five probability settings. The census uses the earlier aligned phases and pair table. General combinatorial lemmas are kernel checked. The information identities and extremal arguments above are hand proofs. No literature priority is claimed.

## Sharp fair entropy minimum at saturated principal width

For m ≥ 1, minimize f(b) = b + (m−b)/2^b over 1 ≤ b ≤ m. The forward difference is 1−(m−b+1)/2^(b+1). Take the first b with 2^(b+1) ≥ m−b+1, allowing a tie with the following integer at equality. In particular choosing b = ceil(log₂ m) for m ≥ 2 gives H ≤ ceil(log₂ m)+1 in the complete two-level example. The optimizing b is log₂ m + O(1) by the crossing condition. Thus the minimum is log₂ m + O(1). [Direct check](extremal.py) confirms attainment at all four nonzero saturated widths represented in this census. This is a result about the stipulated independent activation law, not arbitrary input distributions.
