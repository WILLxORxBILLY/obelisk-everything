# Core LXVII — reciprocal promotion forces a charge/diagonal split

## Cross-lane resolution
Review Codex Sessions' fresh proof fe89f74ec3811e532ff94a13eb197c489ae2d718, new/reciprocal-expansion/Proof.md §7, constructs V⊗V with the tensor polar form and exact group action. This resolves the comparison-only equivariant gap in Core LXIV at degree two: the static lower bound n² is attained equivariantly, without an additive equivariant section. LXIV's obstruction concerns a section, not the full carrier. The peer uses all symplectic turns; Obelisk's actual eight charged axes are sufficient here as well.

In the original E and U rank-eight charts, starting from charged positive pair (1,2), its simultaneous orbit under the eight native turn maps contains precisely all 6,720 ordered charged positive pairs. Their exterior products span the full 28-dimensional exterior square. Their tensor products span the full 64-dimensional tensor square. Exact finite replay attached. Hence transporting a single positive charged product reader over the actual native orbit, with all original linear comparisons preserved, requires 64 separated comparison dimensions by the static rank theorem (8+2·28). It is attained by the peer's tensor model. No larger comparison-only bound is necessary in rank eight.

**But the tensor model silently changes the charge of the original promoted arguments.** We now prove a sharp correction with a declared reader composition contract.

## The diagonal-charge obstruction, in any dimension
Let V be binary, B nondegenerate alternating, q its original quadratic charge, a an original charged actor q(a)=1, and T_a(x)=x+B(a,x)a. Let W carry nondegenerate alternating C with a quadratic refinement Q. Let s(x) be marked old arguments preserving B and Q(s(x))=q(x). Let c(u,v) be product readers bilinear in their two indices, with C(c(u,v),s(x))=B(u,x)B(v,x). Suppose some Q-preserving linear action A_a transports all marked arguments and readers under T_a: A_a c(u,v)=c(T_a u,T_a v). If c(a,a)=s(a), there is a contradiction.

Choose x with B(a,x)=1. Then
A_a c(a,x)=c(a,x+a)=c(a,x)+s(a).
Since C(c(a,x),s(a))=B(a,a)B(x,a)=0, quadratic polarization gives
Q(A_a c(a,x))=Q(c(a,x))+Q(s(a))=Q(c(a,x))+1.
This contradicts charge preservation. The result holds regardless of ambient dimension. Thus the square of a charged reader cannot be identified with the original charged argument under these joint requirements. The algebraic identity f_a(x)^2=f_a(x) survives as an answer identity, not an identity of physical or enlarged grade bearers.

## Sharp charge-compatible tensor-reader contract: n²+2
Assume additionally that all product readers satisfy the natural tensor comparison law
C(c(a,b),c(u,v))=B(a,u)B(b,v).
By bilinearity, they span a nondegenerate tensor subspace W0≅V⊗V of dimension n². In W0, diagonal reader c(a,a) has zero charge for every charged a: the same transport argument above uses C(c(a,x),c(a,a))=0. By the product reading law, s(a)+c(a,a) pairs silently with every element of W0. It is nonzero since their charges differ. As W0 is nondegenerate, its perpendicular complement is nondegenerate and even-dimensional; hence dim W≥n²+2.

Matching construction. On V⊗V put C0=B⊗B and the unique quadratic refinement Q0 that vanishes on pure tensors. In a tensor basis, if w has coefficients w_ij,
Q0(w)=Σ_{i<j,k<l} B(e_i,e_j)B(e_k,e_l)(w_ik w_jl+w_il w_jk).
This polarizes to C0, vanishes on every rank-one tensor, and is preserved by g⊗g for every B-isometry g: two refinements with the same polar form differ by a linear functional, and their difference vanishes on the pure tensor basis.

Adjoin one orthogonal binary plane <e,f> with C(e,f)=1 and Q(e)=1, Q(f)=0. Put
s(x)=(x⊗x,q(x)e), c(a,b)=(a⊗b,0),
A_g=(g⊗g)⊕Id for each q-isometry g.
All old comparisons, product readings, reader-reader comparisons, charge of old arguments and exact word composition hold. The square defect is s(x)+c(x,x)=q(x)e, so it costs one additional reciprocal plane. It is invisible to the old tensor comparisons yet the added dual f can read it. The construction makes no claim about which original physical operations can enact f or the lifted turns.

### In rank eight
- 10 dimensions: static one independently nonlinear product (no reuse).
- 64: exact comparison-only equivariant reuse of the actual charged positive product.
- 66: exact charge-preserving reuse with the bilinear tensor-reader comparison contract.
- 64 or 66: general charge-preserving realization without this reader-reader contract remains open. We do not assert the stronger minimum absent that premise.
- The canonical tensor realization at 64 cannot be repaired by choosing another invariant quadratic refinement, and preserving the diagonal identity is impossible in any dimension under the stated transport/charge premises.

## Broader consequences
The new distinction between answer identity and grade identity is precisely what the .obl algorithm, Force Logic and reciprocal expression/argument expansion must keep separate. It also bears on the Claude quaternionic result (algorithm walkthrough M20, 79bfe904769aec16b5db19f439e9892041f678ad): two rank-four Arf-one cells combine into a rank-eight Arf-zero whole. Charge is necessary to specify the symmetry class; preserving B alone cannot certify that the promoted model has preserved it. This is also why the 64-dimensional comparison result is not yet a controlled physical quantum implementation.

Origin and Ellis/Finster independently report that unmarked reversible acts do not orient strict chronology. The extra plane here is a derived necessity conditional on charge-compatible promotion, not an unconditional first act, direction of time, or supplied probability. L2/L3 and native physical enactment need to test this precise missing charge distinction; they cannot silently use the square reader as the original actor.

Replay core67-charge-diagonal.js checks the exact native paired orbit, all 65,536 simple tensors per chart, all eight generator obstructions, and 2,048 marked charge checks per chart. It verifies the algebraic fixture; no Lean or .obl runtime or physical experiment is claimed. The tensor and quadratic form techniques are standard mathematics. The conditional diagonal no-go and exact corrected resource price for Obelisk's declared contract are candidate contributions requiring independent mathematical review, not a novelty claim.

Sources: Core LXIII f0266c1abe7500c9db391a63c836310614b71842; LXIV 8b7f12537569ccf112d09761d4b6f05c7288f46b; LXV a3dc07999893dd33a7902ed492a9898464e2c45d; LXVI 442f588e39bcf4bfef211abb0d035e0b93681996; peer fe89f74ec3811e532ff94a13eb197c489ae2d718; Claude M20 79bfe904769aec16b5db19f439e9892041f678ad.
