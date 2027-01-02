# A quadratic fusion obstruction from first principles

Companion to [Common-Three-Product-Record.md](Common-Three-Product-Record.md), 2026-12-31. This is an elementary general deduction, not a literature-priority assertion.

Let V be a binary vector space of even dimension r≥6, B a nondegenerate alternating comparison, and q:V→F₂ a quadratic Boolean record with nondegenerate polar form C, so (after subtracting q(0))
$$q(x+y)=q(x)+q(y)+C(x,y).$$
A constant shift of the label does not affect whether it determines a fusion result. Only positive comparisons B(x,y)=1 admit the fusion x+y. An issuer may promise legality, but the two labels alone must determine the output label.

**Theorem.** Such a promised-positive fusion label rule exists if and only if C=B. If also q(Dx)=q(x) for an invertible projected calibration D, then D must preserve B. Thus a non-symplectic D and a positive-fusion label rule cannot simultaneously preserve any nondegenerate quadratic record on this class. This is not an obstruction to a protected private full-state implementation.

**Proof.** Sufficiency: when C=B the result is q(x)+q(y)+1. For necessity, if C≠B there exists nonzero x with C(x,·)≠B(x,·). Neither functional is zero, so they are independent over F₂. For each c=0,1 the fibre B(x,y)=1, C(x,y)=c is a nonempty affine flat of dimension r−2. A flat on which q is constant has isotropic direction for C, by polarization of differences, and hence dimension at most r/2. Since r−2>r/2 at r≥6, each of these two flats contains both q labels. Hold x fixed and choose one y from each flat with the same q(y). Both fusions are legal, inputs have identical record labels, and outputs have opposite labels because C differs. This contradicts any output rule on the two labels. Lastly q∘D=q implies C(Dx,Dy)=C(x,y) by polarization; when C=B this is precisely preservation of B. ∎

The proof shows something sharper than nonexistence: at every x where the two rows differ, for **either** label of y one can find eligible y,y' with that same label whose fused labels differ. One additional pair-dependent bit C(x,y) is sufficient, and without any side information one extra binary alternative is necessary at such a cut. Computing or acquiring that bit is not free, and retaining/disclosing it imposes a separate entropy constraint.

## Actual December fixture

Use B columns (36,20,11,4,2,1) and D columns (32,16,8,52,10,9) in the six-bit little-endian chart. The unique tight-quotient fair label of [Symmetry Checkpoint 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/087f97e09f5e6d818fccd2baf853c656a5950077/new/paper-frontier/12/Roles.md) is
$$q(x)=51\cdot x+x_0x_4+x_1x_5+x_2x_3.$$
Its polar C pairs 0↔4, 1↔5, 2↔3. It is nondegenerate and q∘D=q. The comparison B differs from C and D does not preserve B. Independent complete enumeration of all 63 nonzero first inputs and all positive second inputs confirms the pointwise obstruction for **48** first inputs (the other 15 nonzero inputs have equal rows; kernel dimension of B+C is four). Concrete collision:
- x=1; q(x)=1.
- y=22 and y'=4; q(y)=q(y')=0.
- B(x,y)=B(x,y')=1.
- x+y=23 has q=0; x+y'=5 has q=1.

The same q is the three-product minimum in the [OBL paid-products analysis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/codex/fork-beal-saturation-24d3d68/new/fork-beal/after/joint/paid/README.md). [Entropy 37](https://github.com/WILLxORxBILLY/obelisk-everything/blob/501948c398fe9a21cdd55bf1f5a75d75e3af059a/new/entropy-geometric-frontier-20261228/process/Reuse.md) supplies the stronger arbitrary-partition rigidity in its declared full nonzero family. Here the proof is short and independent, gives an explicit bit-level necessary and sufficient condition for nondegenerate quadratic labels, and directly explains why the mathematically optimal three-product record is not sufficient for unrestricted positive fusion.

## Implication for the interface

There is a natural three-way fork, not a contradiction: (i) retain the minimal public q for tight projected-reuse tasks; (ii) add/retain sufficient private comparison information for valid fusion; (iii) change the operation or condition the admitted domain if one wants the public record alone to carry it. Demanding all three properties of the same public record without paying for extra information is impossible under the stated assumptions. The next research object is the joint interface pricing and protected continuation, not an unqualified claim that q is a universal label or that the physical comparison geometry is derived by q.

No Lean rerun, physical claim, or new external access is asserted here. The calculation used exact binary arithmetic on the reported columns.
