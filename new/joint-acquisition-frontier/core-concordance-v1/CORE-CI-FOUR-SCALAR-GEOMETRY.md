# Core CI — Complete scalar-geometry classification and sharp native orientation acquisition

## What changed

The newest Vacuum IX proof derives an F4 scalar action from the original eight port turns, with Q(x)=B(x,Tx), T²+T+I=0. It counts 38 orientations among permutations of those eight fixed ports and attains six adaptive binary reads in that family. Here we remove the fixed-port-permutation restriction while keeping the native charged-turn algebra and exactly the same Q and B. We classify every compatible scalar orientation, show each has the minimum possible charged-turn length, and derive a new sharp acquisition mechanism that exploits a silent plane instead of acquiring all scalar axes independently.

**Rank eight:** 4,480 complete compatible scalar orientations; 2,240 unoriented scalar-line structures; **8 charged turns** to implement any of them with freely chosen charged actors; **3 complete-action queries** necessary and sufficient to identify any orientation; **13 adaptive ordinary binary comparisons** necessary and sufficient even without a full intermediate grade read. Exact costs concern the declared mathematical access to one fixed unknown map T, not physical selection or occurrence.

Sources:
- [Vacuum IX SWEEP](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9dd4c4a9c229af82241341a9381b794d4409de5b/new/vacuum-continuum/duplex/SWEEP.md), original eight port matrices, Q and charged-turn length, Wall correspondence.
- [Vacuum IX FOUR](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9dd4c4a9c229af82241341a9381b794d4409de5b/new/vacuum-continuum/duplex/FOUR.md), F4 form and 38-map restricted acquisition theorem. Its 6 adaptive/7 fixed reads are preserved.
- [Review Codex Sessions, contingent realizations](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aba642c9b7c3693671b750a14925e38eb23d05ef/new/realizations/Proof.md): unique algebra does not entail unique realization.
- [Native quaternionic programme](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cdec5d2701883d9d722251bdfc0ce516ad34aee5/new/quaternionic-descent/CAUSAL-FRONT.md): source-bound complex-reference changes remain independent. F4 is not the real quaternions, complex Hilbert space or a new physical scalar register.
- Standard finite unitary/orthogonal group mathematics: [Cameron, Notes on Classical Groups](https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf). We rederive the requisite counting without assuming group tables. The group orders and field restriction are established; the new project-specific result is the exact native realization/acquisition and silent-plane uniqueness argument. No worldwide priority claim.

## 1. Classify all compatible maps

Let V be a nonsingular binary quadratic space of dimension 2m, alternating polarization B, and charge Q. Suppose a linear T satisfies T²+T+I=0 and B(x,Tx)=Q(x) for every x. By polarization T+T*=I (adjoint with respect to B); T^{-1}=I+T hence T*=T^{-1}. Thus T is symplectic. It preserves Q by Q(Tx)=B(Tx,T²x)=B(x,Tx). It defines multiplication by ω (ω²+ω+1=0) on V. As in the primary source,
\[
h(x,y)=B(x,Ty)+\omega B(x,y)
\]
is nonsingular Hermitian, linear in x and conjugate linear in y, with trace B and diagonal Q. The scalar action is an existing operation on the same binary points.

An orthonormal Hermitian basis exists: if all diagonals were zero, polarization would force h(x,y)∈F₂ for every x,y; multiplying x by ω then contradicts nonsingularity. Pick a norm-one vector, split its nonsingular line, and induct. Consequently Q is an orthogonal sum of m anisotropic binary planes and its Gauss sum is (−2)^m. Conversely every such Q admits T by rotating each anisotropic plane. This is the precise admissible type condition; for the opposite Arf type there are no compatible T.

For any two such maps, matching their orthonormal Hermitian bases and extending F4-linearly as a map between the two scalar actions produces a binary Q-isometry conjugating them. Thus they constitute one orthogonal conjugacy class; the centralizer is exactly the unitary isometry group for the induced h, since commuting with T means F4-linearity and preserving Q also preserves B and hence h.

Let A_i count charged nonzero vectors in the 2i-dimensional residual quadratic space of type (−1)^i:
\[
A_i=(4^i-(-2)^i)/2.
\]
The number of charged b such that B(a,b)=1 for any charged a is, via the Walsh sign expansion and Q(a)=1,
\[
C_i=\tfrac14(4^i-2(-2)^i)=2^{2i-2}-(-1)^i2^{i-1}.
\]
Indeed the pure linear character sum is zero, the quadratic sum is (−2)^i, and its twist by B(a,−) is the negative by translation. The pair spans an anisotropic plane, with complement of sign (−1)^{i−1}. Thus the number of ordered binary anisotropic-pair bases is ∏ A_i C_i. The number of Hermitian orthonormal bases is ∏ A_i. These are respectively the numbers of isometries in the two groups, by the unique basis transport. The conjugacy class has size

\[
\boxed{N_m=\prod_{i=1}^m C_i.}
\]

At m=1,2,3,4 the factors are 2,2,20,56, and N_m=2,4,80,4480. For m≥2 an unoriented scalar-line partition determines T up to inverse: the orientation chosen for each line cannot differ across two independent F4 vectors because the image of their sum must lie on its own line. Dependent lines share the same orientation, so all agree. Hence exactly N_m/2 line geometries. The case m=1 is also one line and two orientations.

## 2. Every compatible scalar action has a sharp native realization

On each anisotropic plane choose a unit a and b=Ta. Then B(a,b)=1; the chronological two turns by b then a implement T on the plane, and fix its perpendicular complement. Applying these pairs across an orthogonal Hermitian basis produces T in exactly 2m charged F18 turns. No smaller product of arbitrary charged turns can do so, since the displacement (T−I)V is all of V, while the displacement of any product is in the binary span of its actors. Thus the 38 original port-permutation maps do not exhaust optimum-length realizations when operands may be selected from the whole charge bank. For J8 all 4,480 are exactly eight-turn maps in this expanded mathematical menu. A fixed physical bank with only eight installed actors is a distinct constraint.

## 3. The all-size sharp complete-query theorem

With one fixed unknown compatible T reproducibly available, a full action query gives Tx for an arbitrarily chosen x. Suppose read vectors generate the T-invariant span W=span_F2{x_i,Tx_i}. Its T action is determined since T²=T+I. Each query expands W by at most 2 binary dimensions.

**Lower bound for m≥2.** If fewer than m−1 queries have occurred, then dim W≤2m−4, so W-perpendicular has dimension≥4 and is T-invariant.

* If W-perpendicular contains a charged a, the charged native turn T_a is a Q-isometry fixing W pointwise, and does not commute with T: its conjugate by T is T_{Ta}≠T_a as Ta≠a. Therefore T'=T_a T T_a^{-1} differs and has the same entire read transcript.
* Otherwise W-perpendicular is totally singular. Choose a,b in it, independent over the existing F4 action. The binary linear map g:z↦z+B(z,a)b+B(z,b)a is a Q-isometry fixing W pointwise: the added vector is singular and its pairing with z is zero. Its displacement image is the two-dimensional binary span of a,b, not T-invariant by their F4 independence. So g does not commute with T, and gTg^{-1} again differs while matching every query.

Both countermodels survive adaptive choices, since they match all past answers. The lower bound is not restricted to charged query vectors.

**Uniqueness at a silent coisotropic cut.** Choose any nonzero singular x (exists for m≥2: sum of two orthogonal unit vectors). Put y=Tx, so R=span{x,y} is totally singular, T-invariant and two-dimensional. Learn T on R-perpendicular by repeatedly querying any vector in R-perpendicular outside the known T-invariant span. Each adds exactly two dimensions, and T preserves R-perpendicular. After m−1 total queries W=R-perpendicular is known.

Suppose a second compatible T' agrees there. D=T'+T vanishes on W and has image in R: for w∈W, B(T'z,w)=B(z,T'^{-1}w)=B(z,T^{-1}w). Since B(z,Dz)=0, the bilinear form B(z,Dz') is alternating on the two-dimensional quotient V/W; it is either zero or the unique nonzero alternating form over F₂. In the nonzero case D commutes with T, because T acts invertibly on the quotient and preserves its unique nonzero alternating form, and D²=0 because R⊆W. But then
\[
(T+D)^2+(T+D)+I=D\ne0,
\]
contradicting compatibility. Hence D=0, proving exact uniqueness. A completion can be found by solving linear comparison/diagonal constraints with the known restriction, leaving at most the two candidate D possibilities, then checking the order-three equation.

Thus m−1 complete action queries are necessary and sufficient for every m≥2. At m=1, one is necessary/sufficient. The crucial saving is not a supplied norm, but the totally singular retained plane and the order-three equation. Pure charge and pairwise B without a T query cannot distinguish any of the N_m possibilities.

## 4. J8 sharp scalar-read theorem: 7+3+3=13

The full family has 4480 members, so even adaptive binary responses require at least ceil(log₂4480)=13 by the decision-tree bound. We attain it with three action-input choices and ordinary scalar F8 comparisons B(Tx,z), with z chosen in the declared comparison geometry. A complete grade response is unnecessary.

1. Query the effect on nonzero silent x. y=Tx lies in x-perpendicular (dimension 7). Seven independent binary comparison coordinates determine y. The known R=span{x,y} is totally singular.
2. Choose charged u in R-perpendicular outside R. The induced Hermitian quotient R-perpendicular/R has dimension two over F4, type plus. Its B,Q are explicitly induced; the known charge and B(u,Tu)=1 restrict the quotient image of Tu to exactly two possible charged vectors, differing by u modulo R (the factor C₂=2 in §1). The possible full images lie in one affine 3-dimensional binary space with direction R+span{u}. Three linear binary comparisons identify the image.
3. Let A=span{u,Tu}, a nonsingular anisotropic plane perpendicular to R. Choose charged w in R-perpendicular∩A-perpendicular outside R. The remaining quotient is one-dimensional Hermitian (type minus), so again the two possible quotient images differ by w, now by C₁=2. The full images lie in an affine 3-space with direction R+span{w}. Three comparisons suffice. The resulting known W is R-perpendicular; use §3 to derive all remaining T values.

Nondegenerate B realizes any linear functional needed to distinguish an affine subspace by comparison with a supplied grade. All choice labels can be computed from known B,Q and previous answers by elimination. No input comes from the unknown T except the specified scalar readings. Full input choices are three, read count 13. If independent sweeps must be repeated for each scalar read, charge 13 actions, each realizable in eight turns when the entire actor menu is supplied; if the output grade is retained for those comparisons, only three actions suffice. Neither accounting charges unknown physical selection as free.

## 5. Independent finite replay, exact scope

The companion Python replay uses **original J8** port row masks (22,41,73,134,97,146,148,104), reconstructs charge from charged ports and polarization, starts from the published eight-turn columns (23,61,91,238,103,250,252,104), and enumerates the whole compatible class by conjugation with 120 charged native turns. The theoretical count means this census exhausts the class without assuming a generating-group theorem. It independently enumerates all 40,320 original port orders, reproduces 7,296 successful spellings and 38 maps, checks charge and order relations on 1,146,880 inputs, and builds the adaptive 7+3+3 decision scheme with all 4,480 distinct leaves (70 first-level values, eight second-level values each, eight third-level branches each). Each last candidate set is checked against its claimed explicit affine span.

This is exact binary arithmetic and general written proof, not a new .obl or Lean run, physical test, or priority claim. The full class distinguishes algebraic scalar structures, not actual port histories. The fixed-eight-port theorem and orientation cost from the source remain independently correct. The broader architecture implication is exact: the same first-principles B,Q can yield many inequivalent scalar-line partitions, and one silent retained plane plus two charged planes closes the native scalar-action reference at J8 with the information-theoretic minimum number of exact binary reads.
