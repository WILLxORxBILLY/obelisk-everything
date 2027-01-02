# Core concordance XXII — one extra charged resource scales on every connected wiring

2027-01-02. This goes from the three-port example of [Core XX](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d450e54a08be14d03136a34afb99c293b3080a37/new/joint-acquisition-frontier/core-concordance-v1/MINIMUM-SHARED-CHARGED-EXECUTION.md) to an all-size mathematical controller theorem. [Core XXI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af8209164914c4ff9ed9be282bfe9c03a39fd294/new/joint-acquisition-frontier/core-concordance-v1/PHYSICAL-NULLITY-OPTIMAL-PORT-CONTINUATION.md) separately prices the actual fermionic physical resources; the controller library size and that physical tariff are not interchangeable. 
   
## Exact statement

For any connected graph with n≥3 vertices, use the native E/U rank-eight comparison space V. Choose a spanning tree and install the eight original paired phase-dressed quarter-rotation types on each of its n−1 edges, plus **one** additional paired grade3 quarter on one of two adjacent initial tree edges, with the same addresses in E and U. Assume the stated coherent operator menu is actually supplied. Then:

- On the zero-sum space W of dimension D=8(n−1), the generated grade action is transitive on all its **nonradical** grades. At odd n W has no nonzero radical, so all 2^D−1 nonzero grades occur. At even n its radical has dimension 8, so 2^D−256 nonradical grades occur; an invariant central grade cannot be reached by conjugating a noncentral grade.
- **D+1 = 8(n−1)+1** is the exact minimum number of supplied symplectic transvection axes for full nonradical grade reach from a single nonradical seed, even allowing a completely different axis menu inside W. This is not the minimum for one restricted query or a cost lower bound for arbitrary collective non-transvection gates.
- For odd n the generated group is all Sp(D,2) in either chart. The same issue alphabet generates the full direct product of the two groups, hence any pair of grade targets can be independently prescribed with one common word. In the signed quarter representation one can correct both target signs independently, not their unobservable/common phase arbitrarily. For even n the full product conclusion is made only on the symplectic quotients; do not assert unrestricted joint control of the radical fibers without an additional argument.
- No metric, probability, global clock, material substrate or autonomous occurrence is needed in the grade proof. The paired rotations include phase-dressed Q=0 operations: an algebraic turn about a profile is not automatically a permitted physical act, and one cannot derive the entire coherent menu merely by writing the grade `other`.

## 1. Lower bound: every basis leaves a quadratic obstruction
   
Let W carry its alternating form C, and let T_s(x)=x+C(s,x)s. For a supplied list S, every displacement of a seed belongs to span S, so if the full nonradical set is attained, span S must equal W. Indeed the affine span of the nonradical grades is all W: on a nondegenerate complement A of the radical there are two distinct nonzero directions with a third equal to their sum, and translating any nonradical vector by any radical element stays nonradical. Thus #S≥D.
   
If #S=D and it spans, S is a basis. There is always a quadratic form Q' polarizing to C with Q'(s)=1 on every basis vector: take any quadratic refinement and add the unique correcting linear functional. Every T_s preserves Q' by polarization. But both Q' values occur among nonradical grades. For example restrict to a nondegenerate subspace of dimension≥4; neither Q'=0 on all nonzero vectors nor Q'=1 on all nonzero vectors is possible: an orthogonal independent pair gives q(x+y)=q(x)+q(y), and an anticommuting pair gives the other relation. Hence full nonradical transitivity impossible with D axes. **One extra beyond a spanning basis is forced by the original binary algebra itself.** The argument applies equally to a degenerate W with its nondegenerate complement. It does not assert existence of any physical rotation.
   
This sharpens Core XX's necessary-extra result from its special sixteen-gate library to *any* basis-sized supply.

## 2. Constructive extension lemma

Let A be a nondegenerate alternating subspace, dim A≥4, on which every nonzero transvection is generated, acting as identity on its orthogonal complement Z. Assume the new supplied axes include t_i=a_i+z_i, with a_i≠0, for a basis of a subspace Z_1 of Z. Conjugating by Sp(A), transitive on nonzero vectors, produces T_(a+z_i) for **every** nonzero a∈A. Call such a z "mixed-accessible."

The mixed-accessible z's, together with 0, are closed under addition. For distinct nonzero mixed-accessible z,z' and any nonzero a∈A, select u,v≠0 with u+v=a and

    C_A(u,v)=1+C_Z(z,z').

The choice exists: on u, the equation is the nonzero linear functional C_A(u,a); its fibers have size ≥8, leaving choices other than 0 and a. Then C(u+z,v+z')=1. The native transvection identity T_x T_y T_x=T_(x+y) at a positive comparison generates T_(a+z+z'). This is precisely the original signed-grade discovery step, not an external gate-type assumption. If z=z', their sum is 0 already available.

If some pure supplied T_y, y∈Z, pairs positively with a mixed-accessible z, conjugation gives T_(a+z+y) for all a≠0. Thus z+y is mixed-accessible and the closure just proved makes y itself mixed-accessible. Consequently when the mixed grades span Z, every T_(a+z), a≠0, is generated. If Z is nondegenerate, for every nonzero z choose z' with C_Z(z,z')=1. The two axes a+z' and a+z+z' compare positively and their sum is pure z. Thus all nonzero transvections on A⊕Z are generated. If Z is radical, the pure Z transvections act trivially on W; the mixed axes cover all nonradical vectors, which are in one orbit: to reach a+z from a prior pure seed choose y∈A with C_A(a,y)=1, first move to y then turn by a+y+z. No ability to move a radical label to a nonradical one is claimed.

## 3. All connected graphs: inductive construction on a spanning tree

The zero-sum grade space W_C on each connected vertex set C is identified with the edge-coordinate space of a spanning tree. Pair grade a on an edge contributes a at its two endpoints; within an edge the whole pair space is isotropic (two equal pairing signs cancel); distinct edges interact by B(a,b) precisely if they share one vertex. This is the same W and support rule as [XVII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/94ab4cd8c12a938deaa7b23efbec3575128fdc17/new/joint-acquisition-frontier/core-concordance-v1/PORT-WIRING-FUSION-MARKOV-EXPRESSION.md).
   
Start with any connected triple of actual tree vertices. By Core XX's exhaustive 65,535-grade base proof in each native E/U form, the original sixteen plus one extra grade3 paired quarter produce all nonzero transvections on its nondegenerate 16-dimensional zero-sum space. On any larger W the initial subspace's symplectic action extends by identity on its orthogonal complement. Standard transvection generation gives all Sp(A) in this subspace.

Grow the tree by two vertices at a time, keeping the old part connected and odd-sized. The old space A is nondegenerate, embedded by zero outside the old vertices; the new zero-sum space is also nondegenerate and grows by 16 dimensions. Its orthogonal complement Z therefore has dimension16. The two new edge spaces, after orthogonal projection, give a basis of Z because their cosets form a basis of W_new/A. There are only two extension types:
   
1. Both edges attach new leaves to the old tree (perhaps at the same old vertex). For every nonzero new edge grade, its pairing with A is a nonzero functional: choose a grade at the shared old vertex that pairs positively, and compensate it at a different old vertex. Each new basis axis therefore has nonzero projection on A. All 16 corresponding independent Z directions are mixed-accessible by the lemma.
2. One new edge attaches to the old tree and the second to the first new vertex. The first edge again has nonzero projection onto A; the second edge is disjoint from the old vertex set and lies in Z. Its pure basis directions pair nontrivially with the projected first edge basis because the two new edges share one vertex and the second is orthogonal to A. The lemma makes every pure second basis direction mixed-accessible as well.
   
Thus the full new Z becomes mixed-accessible and all transvections on the enlarged nondegenerate space follow. Any finite tree can be grown this way from an initial adjacent pair of edges by repeatedly attaching a frontier vertex; if total size is even, stop at the last one-vertex attachment. In that final case A is nondegenerate and W_new has radical exactly an eight-dimensional constant-tuple space; the complementary eight-dimensional Z is radical. The one new edge basis projects onto Z and each has a nonzero A projection as before. The final clause of the lemma gives all nonradical axes and transitivity. Extra graph edges are unnecessary for this algebraic sufficiency, though may affect actual minimum routing/physical cost.
   
Thus D+1 supplied types attain the lower bound in every connected graph n≥3, for both native forms. On disconnected graphs the construction can be performed per component of size≥3; it is not a claim that independent components spontaneously acquire a common coherent act. An isolated two-port component has isotropic W and no nonradical axes.

## 4. Shared two-field control and signed correction
   
For odd n, projection to each chart is all Sp(D,2), D≥16. Inside the starting triple there are two original pair axes whose comparison is zero in E and one in U (left grade1 and right grade32). Their commutator is identity in E and nontrivial in U. By the standard simplicity of Sp(D,2) for D≥6 in this field (see [Cameron, Notes on Classical Groups, §4.3](https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf)), the U-only subgroup is full; surjectivity to E gives the full product. The same argument applies to the nondegenerate quotient in the even case, with the initial triple still nondegenerate there. This is an existence and group-generation proof; it is **not** a polynomial joint compiling-time result. Core XX and XXI explicitly synthesize the n=3 fixture, and the induction here gives constructive single-chart decomposition using standard symplectic elimination. A useful next compiler task is a shared schedule complexity bound rather than a product-group enumeration.
   
For odd n, unsigned independent pairs can be promoted to independent relative signs. In the actual Hermitian word representation R_s²=iP_s conjugates every grade by its C-pairing sign. Using full joint grade reach, conjugate an original squared pulse to two pairs of grades with the same nonzero E grade and arbitrary distinct nonzero U grades y1,y2. Their product has the scalar action on E words and the U Pauli conjugation grade y1+y2. Any nonzero U grade z is a sum of two distinct nonzero grades (choose y1 neither 0 nor z). Thus for a nonzero U target use z with C_U(z,target)=1 to flip just its relative sign; analogously E. This proves any ordered pair of nonzero signed directions can be reached with a common finite issue word. No assumption about equality of cross-chart global phase, coherent control of chart, or realization on actual hardware. Those require the explicit physical reference and occurrence contracts from XXI.

## 5. Implications for the original critical exponential, entropy and noninvertible boundary
   
In XIX the complete charged-triple continuation bank was supplied. XXII shows one extra paired coherent type suffices beyond each tree-edge original eight to generate every allowable nonradical axis, so the complete bank need no longer be installed. A fixed nonradical seed query and unrestricted generated continuations distinguish:
- full ambient cases: the span of reachable nonradical query directions is all W, giving 2^[8(n−1)] equivalence classes;
- zero-sum prepared cases: rank(C|W), hence 2^[8(n−1)] for n odd, or 2^[8(n−2)] for n even;
- restricted populations: count attained cosets only.
The latter matches the size squared of the gauge simple matrix sectors of XVII (16^{2(n−1)} or 16^{2(n−2)}), without treating the center label as a free physical phase read. For even n, the center's 256 possible characters are mathematically different from the noncommuting within-block state; their actual retention/read and categorical interpretation remain explicit. 

The width and reachable-count exponential are not pulse-count or standard computational complexity lower bounds. The physical resource tariff from XXI, phase reference and actual source/occurrence must still be paid. The noninvertible graph projection of XVIII cannot be inverted by forgetting; the generated current continuation menu determines precisely which distinctions must survive. This is an all-size wiring-to-charge-to-computation-to-memory reduction from the native comparison algebra plus the one-extra coherent resource, rather than an appeal to a larger provisioned bank.

## 6. Independent finite controls

For the rank-2 hyperbolic comparison (two grades) on paths, adding composite left grade3 to the original 2(n−1) pair axes was independently enumerated. Exact reachable count equals total minus radical in each case:

```json
[
  {
    "n": 3,
    "dim": 4,
    "orbit": 15,
    "rad": 1,
    "expected": 15,
    "maxDepth": 8
  },
  {
    "n": 4,
    "dim": 6,
    "orbit": 60,
    "rad": 4,
    "expected": 60,
    "maxDepth": 10
  },
  {
    "n": 5,
    "dim": 8,
    "orbit": 255,
    "rad": 1,
    "expected": 255,
    "maxDepth": 17
  },
  {
    "n": 6,
    "dim": 10,
    "orbit": 1020,
    "rad": 4,
    "expected": 1020,
    "maxDepth": 26
  },
  {
    "n": 7,
    "dim": 12,
    "orbit": 4095,
    "rad": 1,
    "expected": 4095,
    "maxDepth": 37
  },
  {
    "n": 8,
    "dim": 14,
    "orbit": 16380,
    "rad": 4,
    "expected": 16380,
    "maxDepth": 50
  }
]
```

The actual E/U rank-eight n=3 base is independently verified in Core XX, not inferred by extrapolating the toy rank. General tree extension is the written proof above; no new native/Lean run of the induction. The all-size gate menu is conditional, not a completed physical SymTFT, and cannot establish source continuity or first event. 
