# An independent four-cycle sees what every quaternion plane misses

[Third-class roots](ROOTS.md) · [Subspaces](census.py) · [Exact counts](census.log) · [Lean checks](Quarter.lean) · [Peer fifth-degree input](https://github.com/WILLxORxBILLY/obelisk-everything/blob/93fe36cb4052e4a806e7f5981b0280e425f7d1b1/new/quaternionic-descent/ARCHIVE.md#5-a-global-positive-result-one-degree-up)

## Sharp restriction law

Take the actual bank V with signed group G. For a subspace W denote its full inverse image by G(W). Supply an **independent** cyclic factor Cₙ and use untwisted D=ℚ/ℤ coefficients throughout. For 0≤i,j<n, the integer carry eₙ(i,j)=⌊(i+j)/n⌋ is the standard generator of H²(Cₙ,ℤ). The mixed class is

    Θₙ = β ∪ eₙ in H⁵(G × Cₙ,D).

The exterior product uses one integral argument. A binary factor inserted into an arbitrary scalar cocycle would not have the same invariance under changes of representative. Pullback along projection to the first factor proves Θₙ vanishes on every abelian subgroup since β does.

**Theorem.** On G(W) × Cₙ, Θₙ is nonzero exactly under one of the following two conditions.

* **8 divides n** and W contains an anisotropic plane, with lift Q₈.
* **4 divides n** and W contains perpendicular anisotropic and hyperbolic planes, with lifts Q₈ and D₈ sharing their central sign.

In particular Θ₄ is nonzero on the full bank, yet invisible on every three-dimensional projected subspace. The four-dimensional witnesses are exactly the **24,192** possible first cells of [the minimum-root theorem](ROOTS.md). Each has perpendicular complement of the same type. The earliest native mixed witness in the stated search is ⟨1,2,6,33⟩. For each witness the two-cell interpretation is derivable before supplying amplitudes or a probability model.

The peer work proves the plane threshold 8 and explicitly leaves global vanishing for smaller n unsettled. This proof gives both the new threshold and the least projected visibility. The [v6 Tor chain](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/core/ObeliskV6/Bridges/QuaternionFiveClass.lean) tests the level eight case. Its inability to detect level four on that plane is required by the theorem.

## 1. Reduction to divisibility

Use the connecting isomorphism from D-cohomology in positive degrees to integral cohomology one degree higher for finite groups. The resulting class in H⁶ is the tensor of the integral fourth class corresponding to β with eₙ. This tensor summand injects by Künneth. It is the image of β modulo n times H³(G(W),D). The class vanishes exactly when β is divisible by n in that group. Only the two-part of n counts here. By the explicit root, β is always divisible by two. It is zero in the absence of an anisotropic plane by the [stabilizer criterion](../../quaternion/FRAME.md#1-what-is-forced). On a quaternion plane its integral class is 4u for a generator u of H⁴(Q₈,ℤ)=ℤ/8, as follows from the periodic resolution and the odd cycle test. Thus division by eight is impossible whenever such a plane occurs.

The missing step is divisibility by four. We give both directions, including the small-rank cases where central restriction behaves differently from the full bank.

## 2. The mixed cell has exponent four in degree three

Let W be Q⊥D for an anisotropic plane Q and hyperbolic plane D. In this section write P for the homogeneous quadratic of W. The central-extension spectral sequence has positive fibre rows Hᵖ(W,𝔽₂) in odd degrees and zero in even degrees. The three contributions to total degree three are (0,3), (2,1), (3,0). We show the first is killed. The latter two have exponent at most two by their coefficients and split additive Künneth. This proves an exponent bound of four, attained by the square root since the plane restriction of β is nonzero.

Use the standard Pontryagin square ℘ on H² with binary coefficients, natural with values in H⁴ with coefficients ℤ/4, satisfying ℘(a+b)=℘(a)+℘(b)+2ab. The class ℘(P)/4 on W inflates to zero because P itself inflates to a coboundary. On the bottom edge (4,0) the incoming d₂ has image PL/2 with L quadratic by central transgression. An incoming d₃ is impossible since the second fibre row is zero. The only remaining candidate is d₄ from (0,3). Thus it is enough to prove that ℘(P)/4 is independent of the d₂ image. This is a small-rank replacement for the three-dimensional totally singular test of [the peer quartic calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/93fe36cb4052e4a806e7f5981b0280e425f7d1b1/new/quaternionic-descent/ARCHIVE.md#2-rank-and-kernel-on-the-original-eight). The mixed cell has no such singular three-space.

Suppose ℘(P)/4=PL/2. Test on independent base vectors r,s by the integral cross product [s] × [r|r|r]. This test takes place on W, before inflation. Two lifts need not commute. If L has polar form M, a necessary equality is

    B(r,s)(1+q(r)) = B(r,s)L(r) + q(r)M(r,s).                (1)

To verify (1), use coordinates X,Y on the two-space with r,s the basis. The test extracts the X³Y coefficient of the halved quartic by the four shuffles. The right side follows by multiplying P and L. For the left side, pure squares have zero Pontryagin image after mapping to D by the cyclic fourth group. In degree four with D coefficients the only possible terms are X³Y/2 and XY³/2 because pure fourth powers vanish and X²Y² is Sq¹-exact. Symmetry forces ℘(XY)/4 to have equal coefficients. Substituting X+Y for X changes its value by XY³/2 by the quadratic identity, so both coefficients are one. Apply the same identity to P=q(r)X²+B(r,s)XY+q(s)Y² to obtain (1).

Take charged partners x,y in Q and singular partners d,e in D. Equation (1) on d,e forces L(d)=1. On x,d it forces M(x,d)=0. Consequently L(x+d)=L(x)+1. But applying (1) in both orders to a charged hit pair forces equal L values. Both x and x+d hit y and are charged. Contradiction. [Lean](Quarter.lean) checks these final incompatible bits. Hence d₄ is nonzero, killing (0,3). The exponent bound follows. On a mixed cell β cannot be four times anything.

## 3. Why two quaternion planes behave differently

Let W₊ be the perpendicular sum of two anisotropic planes. Its group is Q₈ * Q₈, the central product acting on the real quaternions by x↦a x b⁻¹. This is an oriented four-dimensional representation with Euler class u. On either copy of Q₈ that class generates H⁴(Q₈,ℤ). Indeed the sphere action is free, the sphere bundle has homotopy type of a three-dimensional quotient, and the Gysin sequence gives surjectivity from H⁰ to H⁴ by multiplication by u. In particular 4u is nonzero.

Both β and 4u, identified in degree three with D coefficients, are inflated half-cubics vanishing on singular cyclic tests. For 4u this follows because the first two successive quotients of the filtration have exponent at most two, so multiplication by four lands in inflation. Each singular cyclic target has exponent two. To compare these inflations, a Boolean cubic with those zero tests is supported on the six charged points. Its total parity is even by the degree bound in four variables. The resulting dimension is at most five. The four independent Pℓ, for linear ℓ, inflate to zero. They are independent because the charged points span. As in the [root proof](ROOTS.md#1-constructing-and-classifying-the-roots), equal Boolean tables give equal scalar half classes on the quotient. Thus at most one nonzero inflated class survives these tests. It follows that **β=4u** here. In contrast to a mixed cell, this group cannot detect Θ₄.

Finally suppose W contains an anisotropic plane Q but no mixed cell. Split W=Q⊥T. Then T has no hyperbolic plane. If its polarization is zero, its charge is linear and upon discarding the singular radical there remains at most one charged line. If the polarization is nonzero, a charged radical would turn a positive pair into two singular partners by independent additions, which is forbidden. Discard the singular radical. Every nonzero vector of the remaining nondegenerate summand is charged, since a singular vector can be paired and the partner adjusted to give a hyperbolic plane. This forces dimension two by polarization. In all cases the resulting quotient embeds into W₊. The singular radical lifts to a split central elementary abelian factor because its square and polar data are zero. The cubic class pulls back from the quotient by the Boolean diagonal rule. Divisibility by four thus persists on W, proving the converse.

## 4. Reference and continuation

Here a position register means a finite G-set carrying an arbitrary scalar four-cochain primitive for Θ₄ on the action groupoid, just as [Master IV](../../quaternion/FRAME.md) used a two-cochain for a third class. Initially require the external C₄ to fix every position. The stabilizer criterion holds in every degree by the same retraction. For H≤G whose projected space contains a mixed cell, H contains z by the polar relation, hence contains the full lift of that cell. Otherwise Θ₄ vanishes by restriction from the full preimage of the projection. Thus admissibility is exactly the absence of a mixed cell in the projected stabilizer.

**Fixed chart, external cycle stationary.** Exactly four positions are necessary and sufficient. A projected stabilizer avoiding every quaternion plane has dimension at most five by Master IV. If it contains one, §3 shows it has at most four nondegenerate dimensions plus a singular radical of dimension at most half the remaining dimension in V. Thus dimension at most six. Equality occurs for the perpendicular sum of two quaternion planes together with a maximal totally singular two-space in their hyperbolic four-dimensional complement. The full preimage has index four. Its cosets suffice by the stabilizer argument.

**All native transports, external cycle stationary.** Exactly 256 positions are necessary and sufficient when the calibrated primitive may follow the chart. Each distinct image of a projected stabilizer requires a disjoint G-orbit of size at least 2^(8−dim W). The [census](census.log) lists dimension, total subspaces, threshold absent, threshold eight, threshold four and the least forced number of positions among admissible projections. Every nonzero admissible projection forces more than 256. The zero projection works on the 256 positions of V with normalizing native turns. This proves the bound without a maximal-subgroup assumption. The [replay](census.py) enumerates each reduced binary row basis once, closes under the eight original turns and classifies one representative of each orbit by §3. The full calculation visits 417,199 subspaces. It is exponential in variable binary dimension.

**Allow the external cycle to move a bit.** Exactly two positions suffice, with or without native transport in the previous calibration convention. Let s advance by the parity of j on the C₄ command j. The integral position cochain t(i;s)=⌊(i+s)/2⌋ satisfies

    t(j;s) − t(i+j mod 4;s) + t(i;j+s mod 2) = 2 e₄(i,j).

Use [the integer identity](Quarter.lean) with the root γ. In the last-face convention, −γ∪t is a primitive for (2γ)∪e₄ by the degree-three sign in the Leibniz rule. G fixes the two positions. The chart change may require changing γ. A singleton fails by the mixed witness. The saving from 256 to two arises because an independent cyclic operation now participates in the motion. Treating the parity move, the quarter phases or their discretionary calibration as a consequence of bare comparison would change the contract.

## 5. Limits of the identification

The C₄ carries an independent group coordinate. It cannot be replaced without proof by the central sign, an order-eight data rotation, the marked nappe on a singular axis or one step of a scheduler. The classification is for ordinary scalar cohomology. A twisted coefficient system, an actual five-input interference experiment or a full equivalence of defect junctions still requires a separate argument. The prior-art inputs are the standard central-extension spectral sequence and Künneth filtration, the classical Pontryagin-square quadratic identity and the Euler class of a free quaternionic sphere action. The new conclusions here concern the simultaneous detection levels, their visibility on the original bank and their relation to the minimum-root split. We make no claim of exhaustive priority.
