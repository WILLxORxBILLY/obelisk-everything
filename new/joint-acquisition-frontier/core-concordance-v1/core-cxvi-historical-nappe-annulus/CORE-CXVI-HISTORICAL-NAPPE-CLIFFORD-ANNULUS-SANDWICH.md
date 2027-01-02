# Core CXVI — The already-proved cone spin lift, original annulus and historical C76 detector are the same Clifford construction

## Correction to the recent framing

The Obelisk project did not lack a mathematical SymTFT sandwich or a cone-to-quaternionic bridge. The original V6 proof corpus already contains **ConeSign, NappeChoice, NappeSpinLift, ConeBoundaryGroup, QuaternionDomainWall, QuaternionFieldAnomaly, BoundaryTwoCategory, QuaternionResolution and ComparisonTheorem**, alongside earlier OneFormSandwich, YetterDrinfeldR4, PortTransport, FormBoundary and code/junction work. Recent CIX–CXV results are new constructive maps and same-carrier compositions of this existing programme, not the first connection.

Specifically [ComparisonTheorem.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ComparisonTheorem.lean#L738-L770) removes the cited comparison/Künneth hypothesis: H⁴(Q8×C2;Q/Z) is spanned by three named classes, triviality on the two specified order-eight abelian axes leaves exactly zero or omega, and an attained nonintegral nappe-wall pairing forces omega up to coboundary. Integer wall pairing forces zero. The actual theorem already selects the twist under that explicit premise, rather than leaving two classes undecidable in all senses. The physical availability, source binding and observation of the wall pairing are separate. Its stronger boundary_two_category theorem still explicitly takes cited Faddeev, Witt, pointed Morita and a centre-detects-Morita conjectural assumption where used. No claim of removing those other assumptions.

[BoundaryTwoCategory](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/BoundaryTwoCategory.lean) likewise states the complete pointed fusion-2-category datum, G=Q8×C2 and its associator class, together with nappe and Galois dictionaries. Its type is a pointed datum not a fully formalized Lean fusion 2-category. It names the cited/conjectural steps; unconditional independent DW partition-function separation is stated there too.

The old [NappeSpinLift](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/NappeSpinLift.lean) already gives a concrete injective Q8×C2 lift in Cl(0,4): F̂=e3e4, ĉ=e2e4, nappe Ω=e1e2e3e4 commutes with the two generators, squares +1, conjugates every tangent generator to its negative, distinct from central -1. [ConeSign](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConeSign.lean) proves the sign character of inside versus outside, normal diagonal link L(4,1), central fermion/doubled boson and w2=a²+ab+b²; it also distinguishes D8 harmonic exchange and Q8 spin lifts. [ConeBoundaryGroup](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConeBoundaryGroup.lean) gives the quaternion factor and explicitly warns that identifying D8 matrices with Q8 elements is not a group homomorphism before spin lifting.

The precise synthesis here is to connect those already proved Clifford operators to the actual eight-dimensional GTVW/Enriques spin annulus, its relative X/Z junction, the C76 native compiler, and the historical unlabelled detector, thereby making the missing physical interaction completely explicit.

## 1. Same-carrier Clifford extension

Use Core CXIV's exact minimal real annulus R²⊗R⁴. In its notation H is the common spin generator h=1313, C the common doubled label t=2x, X,Z the restored relative Pauli pair. The previous construction realizes quaternionic G=HX, V=HZ, and independent C. Write K=GV. In the spectator block basis H=I2⊗diag(J2,J2), C=I2⊗diag(I2,-I2). Let W=I2⊗[[0,I2],[I2,0]], the exchange of the two C eigenspaces that preserves their identical quaternionic action. It squares to I, anticommutes with C and commutes with H,G,V,K.

Define the four real orthogonal odd Clifford generators

    e4=K W,
    e3=-G e4,
    e2=-V e4,
    e1=C W.

Each squares to -I, all anticommute pairwise, and direct multiplication gives

    e3 e4=G,   e2 e4=V,
    e2 e3 e4=W,   e1 e2 e3 e4=C.

This is the literal historical NappeSpinLift relation, not just an isomorphic abstract group without the marked generators. For every old tangent axis, conjugation by G flips exactly e3,e4; conjugation by V flips e2,e4; conjugation by C flips all four. The central scalar -I fixes every tangent generator. Thus the cone exchange, conjugation and independent nappe are realized by precisely the same operators as the spin annulus and C76 compiled group. The 16 Clifford blades are trace-orthogonal, giving a faithful Cl(0,4) action; replay verifies every blade product.

No new carrier dimension is required. But W, and therefore the odd tangent generators, must not be claimed to be automatically available as physical operations. The original full compatible label algebra commutes with C, whereas W and each e_i anticommute with C. Hence no polynomial in the original even label algebra alone generates that odd crossing. One genuinely odd tangent generator suffices: by multiplying it with the already available G,V,C one can recover W and all four e_i (e.g. W=C e1). The old NappeSpinLift already describes their algebraic form. The missing execution question is whether these odd tangent controls are actual admitted native port operations, a precise yes/no target.

## 2. Historical unlabelled C76 detector is an odd-Clifford interferometer

Core CXV identified the older free-wire eight-arrow projector on this very carrier as T_b=XP_+ +(-1)^b P_-, where P_±=(I±C)/2 and b is the unknown actual twist entering the historical boundary-return law. Its invariant projector has rank 6 for b=0, 2 for b=1, exactly as in the December [unlabelled proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/sources/worktree/c76-fusion-2cat/obelisk-gauging-reduction/unlabelled/README.md). There is no need to rederive that detector as a new proposal or assume the higher twist known.

Prepare any unit r with C r=r and Xr=r, and write s=Wr (so Cs=-s, Xs=s). The actual odd Clifford quarter U=(I+e1)/sqrt2 maps r to (r−s)/sqrt2 and s to (r+s)/sqrt2. Since e1²=-I, inverse U^-1=(I−e1)/sqrt2 is exact. Then

    U^-1 T_0 U r=r,
    U^-1 T_1 U r=s.

Thus **two odd tangent quarters around one actual historical return, followed by the nappe C read, perfectly distinguish the twist on the same eight-dimensional spin annulus**. Identity and negative outcomes are not postselection on a favorable random draw. In contrast all operations built from the original compatible even labels preserve the C sectors, so cannot implement this preparation or comparison; CXV's exact block-coherence obstruction applies.

This directly connects the original cone tangent spin structure, nappe orientation bit, native quaternionic supported group, existing categorical wall return, and historical coherence requirement. It is not a replacement physical instrument: we have assumed the actual T_b from the guarded return law and both odd quarter gates. Those are the exact remaining availability hypotheses. The historical forward-sampled instrument has its own proven finite deadline error floor, and an odd gate is not recoverable merely by rewriting a symbolic word.

## 3. Relation to the old geometric and arithmetic proofs

- [OneFormSandwich](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/OneFormSandwich.lean) already derives the two bosonic and one spin Lagrangians of the rank-two linking form, duality/triality, and states the dimensional interpretation and external typed fusion laws. CIX generalized the finite pointed F18 distance and defect rule; it did not originate the two-boundary swap.
- [YetterDrinfeldR4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/YetterDrinfeldR4.lean) already gives explicit four-state braid, exact double braiding equals linking sign and common equivariance. This is a separate non-pointed quandle carrier, not superseded by the CIX pointed construction.
- [PortTransport](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/PortTransport.lean) already proves the bracket-preserving shared-vector transport, triangle holonomy squared -I, harmonic flat square, general cross-ratio-dependent holonomy and games cocycle correspondence. The real projective scaling choice is explicitly separate. CXI's marked dyadic phase recovers those brackets, and CXIII preserves/costs the reduction; the actual transport functor must respect these old holonomies, not merely port equality.
- [QuaternionFieldDictionaryJoin](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionFieldDictionaryJoin.lean) fixes the [2]=[-1] square-class dictionary in characteristic11; [QuaternionFieldAnomaly](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionFieldAnomaly.lean) explicitly distinguishes nontrivial finite-group H³(Q8) from zero H³(F11(t),Z/2). Never call the latter a nonzero arithmetic degree-three class.
- The historical [C76 41-stage proof chain](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/sources/worktree/c76-fusion-2cat/obelisk-gauging-reduction/concordance/Chain.md) already gives distinct exact detector menus, their all-depth obstruction, finite deadlines, separate coherent resources and native synthesis-map. Our same-carrier odd gate explicitly targets the additional coherent capability there. It is not justified by the absence of a previously discovered detector.

## 4. Verification boundary

Exact replay on the same signed permutation matrices verifies all 16 Clifford blades and 256 multiplication/orthogonality pairs; all marked historical F/c/nappe tangent sign actions; and the complete two-quarter detector on both twist values with integer amplitude numerators. No probabilistic assumption in these matrix identities. The coherent representation contract, actual T_b return, availability of odd tangent quarters and genuine source-bound reference remain necessary for experimental execution. The old historical theorem already identifies the two possible twist classes and a pure wall pairing which selects one. Today's constructive identity is the exact same-carrier bridge from that observation programme to the old cone spin geometry.
