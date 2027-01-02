# Marked otherness, learned frames, and the exact reversible transport price

Research addendum, Dec 31 2026. Extends [PRIMITIVES-AUDIT](PRIMITIVES-AUDIT.md). Written proofs and exact computational controls, not a new language rule, a hardware experiment, or a real cone/entropy equivalence.

## 1. One marked F18 turn gives the symmetric metric

Let V be finite even rank r≥2 with nondegenerate alternating binary F8 pairing B. Distinguish a nonzero profile a. F18 T_a x=x+B(a,x)a gives

    g_a(x,y)=B(T_a x,y)=B(x,y)+B(a,x)B(a,y).

It is symmetric and nonsingular, with g_a(x,x)=B(a,x): its diagonal is exactly the primitive hit. Its characteristic vector c, defined by g_a(c,x)=g_a(x,x), is a. This is a derived binary form, not a positive-definite real metric. The marked actor, source access and actual enactment are not derived. On a witnessed effective full change x→y, a=x+y; a silent event supplies no such identification.

More generally, let A be the span of available ordered reference profiles, K=A^{⊥_B}, and G_A the pointwise stabilizer of A in Sp(V,B). A nonsingular symmetric bilinear g invariant under G_A necessarily agrees with B whenever one argument belongs to K. For k≠0 in K the transvection T_k fixes A. Invariance on equal arguments, using an x with B(k,x)=1, forces g(k,k)=0; invariance with B(k,x)=1, B(k,y)=0 forces g(k,y)=0. Thus g(k,·)=λ B(k,·); nonsingularity implies λ=1. Conversely any symmetric perturbation of B descending to V/K is invariant, because all pairings with the supplied reference list are invariant. With U basis columns of A and Lx=(B(a_i,x))_i, these are

    g(x,y)=B(x,y)+(Lx)^T M Ly,

for symmetric M; invertibility is equivalent to I+M L U invertible, by the rectangular determinant identity. Nonalternation is equivalent to a nonzero diagonal of M (L is onto). For one marked a the only nonsingular nonalternating invariant form is g_a. For isotropic A all M work, and the number of nonalternating forms is 2^{k(k+1)/2}−2^{k(k−1)/2}, k=dim A.

Nonsingular nonalternating binary symmetric forms are orthonormalizable: split off norm-one vectors until an alternating remainder, then replace one unit u and a hyperbolic pair e,f by u+e,u+f,u+e+f. These are orthonormal. Repeat. 

## 2. The learned frames are exactly marked maximal positive cliques

For g_a orthonormal basis F, its sum is a (characteristic vector), B(f_i,f_j)=1 for i≠j, and B(a,f_i)=1. Conversely any r+1 mutually positive profiles including a yields F by deleting a. The remaining r×r pairing Gram is I+all-ones, invertible for even r. Their sum hits each remaining vector, as does a; hence their sum equals a. Then they are g_a-orthonormal. Any n mutually positive profiles have pairing Gram rank n if even or n−1 if odd, so n≤r+1. These maximal-size cliques thus give the family of elementary products

    x *_F y = Σ_{v∈F} g_a(v,x)g_a(v,y)v

with unit a. This is a family, not a single chosen product. Actual assembly, controlled placement and observation still need F9 and the lawful service contract. 

Sp(V,B) stabilizing a is exactly the isometry group of g_a: its isometries fix the characteristic a and preserve B=g_a+g_a(a,·)g_a(a,·); converse immediate. That group acts freely transitively on ordered orthonormal bases. Count ordered symplectic bases recursively by choosing a first nonzero vector, a hitting partner, then a basis of their perpendicular complement. For r=2m,

    |Sp(r,2)|=∏_{j=1}^m (2^{2j}−1) 2^{2j−1},
    M_r=|Sp(r,2)|/((2^r−1)r!),
    # maximal positive cliques=|Sp(r,2)|/(r+1)!.

| Rank | frames per marked root | maximal positive cliques |
|---:|---:|---:|
| 2 | 1 | 1 |
| 4 | 2 | 6 |
| 6 | 32 | 288 |
| 8 | 4,608 | 130,560 |
| 12 | 106,099,113,984 | 33,421,220,904,960 |

These are exactly the [Blueprint18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/REPORT-18.md) frame counts (all nonsingular nonalternating forms of this rank are isometric). log2 M_r=r²/2−r/2−log2(r!)+O(1) matches the acquisition lower bound. The actual B,g of Blueprint must independently satisfy the new compatibility identity; §4 shows they do not satisfy the one-mark formula. No probability law is implied by counting. Standard symplectic groups/transvections/order: [Cameron, Notes on Classical Groups](https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf); no priority claim.

## 3. Minimal extra reference structure: different tasks have different thresholds

A G_A-invariant unordered basis exists iff K=0, dim K=1, or dim K=2 with B|K nondegenerate and r≥4. Necessity: each T_k fixes A and would permute frame elements; rank(T_k−I)=1 implies one transposition (rank(permutation−I)=r−number of cycles). Thus every nonzero k∈K is a weight-two word in that frame. Any two independent such words must overlap, with their sum the third side of a triangle. No further independent two-site word meets all three edges. Dimension ≤2. If dimension two, the frame metric is invariant, so g(k,·)=B(k,·) by §1. The overlapping weight-two words have g(k,k')=1, hence K nondegenerate. Rank two cannot support the required triangle. Sufficiency: K=0 trivial. If K a line, fixing A=k⊥ means every stabilizer map differs from identity by a map to K vanishing on A; group {I,T_k}. Choose b with B(k,b)=1, use b,b+k and a basis of the orthogonal complement, so T_k swaps just those two. For nondegenerate K dim2 the stabilizer is Sp(K)=S3 fixing A=K⊥. For any nonzero u∈A, the three u+w (nonzero w∈K) span K plus u and are permuted, complete by other basis elements of A. Thus for r≥4 at least r−2 independent full reference profiles are necessary for an equivariant framed selection on bare comparison, attained when K is a nondegenerate plane. This is a reference rank, not number of scalar calls: within each reference orbit an invariant frame can be transported consistently; no claim the data itself forces every other conceivable frame.

If g is specifically g_a, a∈A fixed, the same criterion holds except K=span(a) at r>2. Here a is the sum of all orthonormal atoms, not two. For a different line k choose b with g_a(k,b)=g_a(b,b)=1, so b,b+k are orthonormal and the complement is nonalternating because its characteristic projection is nonzero (a cannot lie in that plane except if a=k). If K is nondegenerate dim2, choose an orthonormal basis of A, replace one unit u by the three u+w, w nonzero in K. These are orthonormal. At rank2 a single mark already fixes the unique g_a frame.

The weaker task after a genuine complete ordinary aggregate L=F F^T B is known has a different stabilizer. Alternatives are F O with O orthogonal in factor coordinates. A verified whole reference equality demands that O fix the reference word. Let W span all such references and all-ones. Then the unordered frame is forced in the unrestricted aggregate model iff W^⊥ has no word of weight ≥4. Proof: such an even u yields nonpermutation orthogonal I+uu^T fixing W. Conversely all nonzero words of W^⊥ then have weight two and are supported on ≤3 coordinates by the triangle argument. For fixing O, im(O−I)⊆W^⊥; orthogonality makes O identity off those slots. On at most three slots any orthogonal transform permutes basis atoms (norm-one all-ones at rank3 cannot extend). Thus r−3 extra reference words beyond ones are necessary and sufficient at best, attained by individually pinning r−3 coordinates. In a restricted lawful model the condition is sufficient; the witness must remain lawful for necessity. A launch of a public ambient vector is not a verified equal reference across rival worlds. This sharp result from the concurrent primitive audit complements §3's stronger task; see [same-resident cubic action](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action). 

Also, every bilinear V×V→V map equivariant under all symplectic relabelings is zero at rank≥4: independent x,y are fixed by transvections along span(x,y)^⊥, so the product lies in span(x,y). Coefficients depend solely on B(x,y) by orbit transitivity. On a triple x,y,z independent with B(x,y)=B(x,z)=0, bilinearity kills the coefficient on x; fixing y instead kills the other zero-bit coefficient. Add an independent zero-comparison input to a one-comparison input to kill both one-bit coefficients. Finally diagonals follow by expansion. At rank2 the exceptional nonzero product has x*x=x, x*y=x+y for distinct nonzero x,y and fails associativity. Therefore no canonical associative elementary product follows from the bare full symplectic algebra. This independently verified written argument is not a native result.

## 4. Which independently calibrated metrics can be obtained by turns?

Fix actual B and independently given nonsingular symmetric nonalternating g, define unique D by g(x,y)=B(Dx,y). Thus D=B^{-1}g in consistent coordinates. In [Blueprint ACCESS](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/ACCESS.md), g=I, L=B, D=L^{-1} transports three ingress vectors. Can that transport itself be one chain of turns on the same profile carrier?

**Exact theorem.** D can be implemented by a sequence of turns on V iff D²=I. In this case the minimum turns is rank(D−I), attained by commuting actors. Symmetry of g means D is B-self-adjoint. A product of F18 turns preserves B; for a self-adjoint D, symplecticity is exactly D²=I. Conversely N=D−I has N²=0, is self-adjoint, and W=im N is isotropic (B(Nx,Ny)=B(x,N²y)=0). Choose basis columns U of W; U* x is its vector of B-pairings. ker N=W⊥, hence N=U M U* for a nonsingular symmetric M. The assumption g nonalternating says B(Nx,x) is not identically zero, so M is nonalternating and congruent to I. Change basis U accordingly to get N=Σ a_i B(a_i,·) for pairwise silent a_i spanning W; turns commute and their product is I+N. Every turn has rank-one difference from identity; rank(product−I)≤sum of ranks by telescoping. This proves the sharp number of mathematical turns, not time, readout or preparation costs.

### Concrete diagnostic on the published installations

Read unchanged [audit.rs](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/audit.rs) and [emit.py](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-resident/emit.py). Least-significant-bit-first columns: rank6 B=[36,20,11,4,2,1]; rank8 B=[22,41,73,134,97,146,148,104]. Neither equals I+all-ones, so neither installed g is the one-mark g_a relative to its B. But:

- Rank8: D=B, D²=I, rank(D−I)=4. Precisely four commuting turns suffice, with actor set {23,142,178,212} or {43,77,113,232}. All 256 inputs match published D exactly. This can replace a known coordinate-read and select transformation by a short F18-only computation. A physical actor has to be constructed and available; do not claim already verified native/physical cost reduction.
- Rank6: D=[32,16,8,52,10,9], D²=[9,10,52,11,36,20]≠I. No chain of turns on that unchanged carrier realizes D. Its independent nonsymplectic calibration is a genuine resource.

## 5. Minimum reversible enlargement equals the alternating transport defect rank

For any invertible linear D, want a symplectic extension on V⊕E with auxiliary initially zero, first output Dx, and residual auxiliary F(x) retained until inverse. For the direct-sum pairing define

    Δ(x,y)=B(x,y)+B(Dx,Dy).

Any such linear extension requires dim E≥rank Δ, since Δ(x,y)=B_E(Fx,Fy). Conversely factor Δ by its radical, identify the quotient with symplectic E of dimension rank Δ. The graph x↦(Dx,Fx) is an isometric embedding with nondegenerate image. Match symplectic bases of original E and the image's orthogonal complement to extend to a symplectic automorphism on V⊕E. It is a product of transvections: align a hyperbolic basis one vector then partner at a time; any nonzero vectors can be matched with at most two transvections, and to match partners with first already fixed choose the intermediate hit on that first as well. This proves sharp dimension attainment. If E must end zero while output is Dx, Δ must vanish regardless of space; uncomputation must preserve T's required distinctions. For q independent simultaneous copies the direct-sum defect has rank q·rankΔ. This is a comparison-form analogue of the Dec21 loss defect, not an identity with Hilbert projection residual or entropy.

Rank6 exact case: Δ columns [4,4,3,48,8,8], rank 4; F columns [1,1,2,4,8,8] for four auxiliary binary dimensions with symplectic pairs (0,1),(2,3). One dimension-ten extension has columns

    [96,80,136,308,522,521,68,131,304,651].

Verified explicit F18 execution-order turns:

    512,832,192,73,125,948,3,515,26,164,1,236,97.

All 1,024 full extension inputs match. In particular the first 64 initialized inputs have projected output D exactly. Four extra dimensions are sharp; no claim 13 turns is time-optimal. Three independent simultaneous ingress transports require 12 extra dimensions under the direct-sum no-other-record model; actual access scheduling/an existing record may alter that contract. Retain auxiliary then undo, don't assume it clears.

## 6. Exact price to obtain the marked actor from an effective change

Known nonzero target x, active actor a with B(a,x)=1, full output y=x+a. There are exactly 2^{r−1} distinct possible effective actors. Given a certified hit, r−1 scalar linear readouts of y are necessary and sufficient (choose panel whose kernel meets x⊥ only at zero). If hit versus quiet is not separately known, must also distinguish silence; 2^{r−1}+1 required outcomes need r binary bits in worst case, attained by full y. If asked which actor attempted a silent interaction, x,y alone cannot answer. Both readouts, source binding and hit certificate are charged. This is a sharp algebraic relation in a specified lawful experiment, not evidence of actual physical occurrence.

## 7. The concrete next attack

- Origin/Observer: which actual anchor evidence selects g_a or the more general installed metric? Check the aggregate-only and whole-reference counterfactuals. Do not grant a factor identifier just by issuing a launch. Require the actual related source and the same admissible future.
- Blueprint/Dynamics/OBL: substitute the four-turn rank8 transport into actual E/U fixtures, all calibration and contact/refusal controls unchanged, replay all input and reversal cases, price actor synthesis and actual turns. Compare the rank10 lift for rank6 with the current Dwire, retain four extra dimensions per independent transport and uncompute, do not assume cleaner/free workspace. Explicit produce=1 ruling, no new language rule. F1–F3→F18 derivation must be stated separately from selected inputs. 
- Entropy/Hidden/Integration/Ground/Symmetry: carry the exact Δ-rank and auxiliary survival into the *same* experiment. Probe conditional entropy and projection-loss under its actual future requests including refusal. Price protected source and history; the rank and entropy remain distinct. The marked clique is an exact relation in the binary profile space, not a claim that geometric maximum entropy is now derived in the real cone.
- Explain/Papers: investigate whether an explicit real counterpart of defect transport preserves the corresponding metric and geometry, and use Ellis's reversible refinement as an independent stress test, not as proof of a universal spacetime law.

[Replay](marked-geometry-check.mjs) / [exact output](marked-geometry-checks.json). Finite tests cover 547,416 linear-basis metric identities plus diagonal controls through rank8; all subspaces and bases at ranks2/4; exact largest clique census through rank6, formula at rank8; actual rank8 and rank10 transports on every input. Counts at r8 corroborate already-published orthonormal frame enumeration, not fresh enumeration of all r8 cliques. No Lean/actual native/hardware proof claim. No changes to source canon or peer branches.
