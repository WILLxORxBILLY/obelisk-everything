# How much reference does the quaternionic anomaly require?

[Native derivation](native.py) · [Orbit enumeration](orbits.py) · [Exact counts](data/orbits.csv) · [Independent checks](joint.py) · [Lean](Shared.lean) · [Prior cubic](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a5647ae989323378bb669a388ffa630945ce1498/new/joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md)

## 1. What is forced

Take the original rank-eight quadratic bank V and its signed extension G, with π:G→V, kernel ⟨z⟩ and multiplication (v,s)(w,t)=(v+w,s+t+η(v,w)). Use the [specified ordered bilinear lift](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8617441ddff49afae8bb94cacc7b855b59668194/new/joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md), hence q(v)=η(v,v). The 120 produced actors have q=1. The central element z has order two. A nappe generator over a singular axis has nonzero projection and is distinct from z.

**Reference contract.** A nonempty finite set S carries a left G action. Frame positions are distinguishable and may be coherently superposed. An attachment is a scalar phase μ(g,h;s) for each ordered pair at a position. Use additive phases in ℝ/ℤ. Require

    μ(h,k;s) − μ(gh,k;s) + μ(g,hk;s) − μ(g,h;k·s) = β(g,h,k).       (1)

Here β is the recovered untwisted half-cubic, up to a fixed scalar coboundary. This is the difference between two rebracketings, with the last one evaluated at the advanced position. We allow no free new position per call. A transported register has permutations Pₐ with Pₐ(g·s)=αₐ(g)·Pₐ(s), for the honest conjugations αₐ by Rₐ=(1+Jₐ)/√2. The calibrated phase convention can be transported with the request. Equation (1) is required at every position. Strict invariance of a particular table is treated separately below.

**Theorem.** The least number of positions is **eight** in a fixed apparatus and **256** with all native transports. A transported reference that must also distinguish the spin translation z as a displacement needs **512**. More generally equip S with nonzero, possibly degenerate orthogonal spectral subspaces permuted by these actions. No such reference has total dimension strictly between 256 and 512. If z must have both central characters with translation-covariant readout, 512 suffices and is necessary, assuming a genuine representation of G with z central. These are reference dimensions, exclusive of a data algebra.

### A fixed reference

At a position s, restriction to H=Stab(s) makes the left side of (1) an ordinary coboundary. Let W=πH. If W contains two charged rows with B=1, their lifts in H generate Q8 and H contains z. The restriction of β on these rows has order two. Hence **W has no anisotropic plane**. This is the stabilizer test for a transitive module over a pointed category, compare [Ostrik, Example 2.1](https://arxiv.org/abs/math/0202130). We give the size bound and construction directly.

Classify the possibilities. On an isotropic space for B, q is linear and dim W≤4. Otherwise if the radical contains a charged r, add r independently to the members of a hot pair to make both charged. If the radical is singular, split it off. A symplectic summand of rank at least four contains an anisotropic plane. Indeed, if neither of two perpendicular planes is anisotropic, take singular partners in the first and add the same charged vector of the second to both. Thus only a hyperbolic plane plus a singular radical remains. Its radical has dimension at most three in the six-dimensional orthogonal complement. Hence dim W≤5 and

    |G·s| ≥ 2^(8−dim W) ≥ 8.

**Exact stabilizer criterion.** For the untwisted scalar class, the quaternion-plane obstruction is also sufficient to decide any proposed orbit. If B vanishes on W, H is abelian and the character argument in §2 trivializes the restriction. In the other allowed case q on W is xy with the singular radical ignored. The cubic is equivalent to x²y/2 by §2. The central extension makes xy a binary coboundary on H, so this restriction vanishes as well.

For completeness, on a transitive set choose a base point o and paths t_s taking o to s. The action groupoid retracts to H by sending the arrow g at s to t_(g·s)⁻¹ g t_s. Adjacent arrows compose by cancellation. The inclusion followed by this retraction is identity on H, while the paths t_s give a natural isomorphism from the retracted diagram back to the original groupoid. Thus restriction gives an isomorphism on scalar cohomology. Explicitly the chain homotopy on an n-arrow string inserts the path at each of its n+1 vertices in turn with alternating signs, using retracted arrows before the insertion and original arrows after. In its boundary the two end faces give the original and retracted strings. Interior faces at a path cancel by naturality, and the other faces cancel against the homotopy on the boundary. Thus a trivialization on H extends after a cochain correction. Equation (1) is precisely the scalar coboundary in this composition order. This gives necessity and sufficiency per orbit, allowing independent calibration, without imposing compatibility of counterterms between charts.

For an explicit matching frame use the hyperbolic pairs (6,33),(9,18),(105,106),(151,255). Write X and Y for the four comparisons with second and first entries respectively. The native table gives q=Σ XᵢYᵢ. Use the half of

    T(g,h,k) = Σ Xᵢ(g) Xᵢ(h) Yᵢ(k).

All characters here factor through π. This representative has the original diagonal q. We justify the change below. Let c(g) be the central coordinate adjusted by a quadratic function so that δc(g,h)=Σ Xᵢ(g)Yᵢ(h). The two bilinear multiplication conventions have the same diagonal, so their difference is alternating. Use its strict triangular part evaluated on the diagonal as the quadratic adjustment. This is checked on all 65,536 pairs.

Take three bits sᵢ, i=2,3,4, translated by Yᵢ(k). Set twice the phase, in binary sign notation, to

    X₁(g)c(h) + Σ_{i>1} (Xᵢ(g)+X₁(g)) Xᵢ(h) sᵢ.

The first term contributes X₁(g)δc(h,k) to (1). Each other term contributes its displayed coefficient times Yᵢ(k). Cancellation gives T. This realizes (1) by real signs. A scalar change to the requested representative may additionally require quarter phases. The fixed apparatus works because its selected five-dimensional stabilizer need not follow the changing panel.

### Transport costs

If the position is moved by Pₐ, the projected stabilizer becomes TₐW. Moving the position by G itself preserves W because the quotient is abelian. Thus we must pay for at least one disjoint G orbit for **each distinct image of W** under the transports. Each costs at least 2^(8−dim W) positions. It suffices for the lower bound to use only the eight original actors.

| dim W | All binary spaces | Without quaternion plane | Smallest image orbit | Minimum positions forced by that row |
|---:|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 | 256 |
| 1 | 255 | 255 | 120 | 15,360 |
| 2 | 10,795 | 9,675 | 1,575 | 100,800 |
| 3 | 97,155 | 49,275 | 2,025 | 64,800 |
| 4 | 200,787 | 30,645 | 270 | 4,320 |
| 5 | 97,155 | 2,025 | 2,025 | 16,200 |
| 6–8 | 11,051 | 0 | — | impossible |

[Finite proof](orbits.py). Choose the pivot mask of a reduced binary row basis. For each pivot row assign freely exactly the nonpivot entries to its right. Gray enumeration visits each assignment once. Take all subset sums and discard a space precisely when some charged member has a charged hot neighbour in the space. Close the remaining bitsets under the eight transvections, checking that every new image occurs in the retained list. Involutivity makes the forward components the orbits. This visits 417,199 distinct spaces. No group-order identification, cutoff or probabilistic sampling is needed.

Only W=0 is possible at size ≤512. Then H is either the full centre or trivial. Nonzero position ranks are constant along an orbit. Hence the possible total dimensions up to 512 are 256 and 512. At 256 the centre fixes every position, and on each rank-one space acts by a sign. Commutation and transitivity make it the same sign everywhere. This excludes both characters. It also excludes detecting z by displacement.

At 256 take S=V, g·s=s+πg, Pₐ=Tₐ. At 512 take S=G with left multiplication and Pₐ=αₐ. In either case put

    μ(g,h;s) = T(g,h,πs)/2,

where πs=s on V. Trilinearity gives (1), including for any incoming frame. This formula works just as well with the original triangular cubic. The regular basis carries both central characters, and signed conjugation takes its basis labels to exactly the updated marks. All operators on this finite reference are real signed permutations or diagonal sign tests. They act linearly on superpositions. A journal of copies of the moving frame would change the experiment.

## 2. What is supplied

**Why this is the same class.** The recovered cubic is the cup product polynomial F with Boolean diagonal q. Two homogeneous binary cubics with the same evaluation agree on pure and three-distinct coefficients after commuting cup factors in cohomology. Every residual term is a sum of x²y+xy². Half of this pair is δ(x(g)y(h)/4). Adjacent cup swaps over the binary field follow from δ(xy)(g,h)=x(g)y(h)+y(g)x(h), applied to the pointwise product. This proves the equivalence over untwisted circle phases. It does not prove equality of binary cochains or of orientation-twisted classes. The upper bounds using the four-term representative require only its real signs. If one insists on the exact ordered cocycle and real-only counterterms, the eight-state upper bound is not asserted for that altered contract. The 256- and 512-state formulas work directly for the ordered cubic.

**No strictly invariant trilinear representative.** For an unknown binary tensor D, impose D(i,j,k)=D(Tₐi,Tₐj,Tₐk) on the 512 basis triples and eight original axes a. These 4,096 binary rows have exact rank 512 by [elimination](joint.py). Thus only zero survives. Under a known motion u, one can ask the old test in the transported names by evaluating all its arguments in u⁻¹ coordinates. Equivalently conjugate the response gates by the actual frame permutation. The class agrees as above. The word or the current calibration is paid externally. The result excludes replacing this convention by an invariant trilinear lookup. Higher equivariance of all defect junctions has not been established.

**Some sharp prior boundaries.** The 120 charged labels together with the positive triple equations have homogeneous rank 112 even on unrestricted binary tables. Indeed, once the eight initial values are chosen, positive production determines every new coordinate as a sum of its parents. The eight independent linear characters realize all initial choices. Thus the diagonal requirements extended by zero on singular rows force q+qℓ with ℓ linear, without a degree premise for this table argument. For inflated cubic candidates the remainder lifts to the extension class times ℓ, zero after pullback. This recovers the peer uniqueness result within its actual cohomological domain. For an arbitrary higher cochain the diagonal table does not classify its class. On an abelian subgroup q restricts to a character λ, so the cubic is equivalent to λ³. Either λ=0 or it lifts to a character modulo four by splitting off an order-four factor. Its square is a coboundary of the high bit. The quaternion test below cannot be replaced by any family of abelian restrictions.

## 3. Minimum repair and a source test

[The historical eleven terms](data/machine.json) use the indices iˣjʸ(−1)ˢ encoded by x+2y+4s. The signed bar boundary of each [g|h|k] is [h|k]−[gh|k]+[g|hk]−[g|h]. [Lean](Shared.lean) verifies the entire chain against an arbitrary integer pair table, and the local xxy pairing is −3. Hence the integral boundary vanishes formally. The [checks](logs/joint.log) substitute **all 6,720 ordered positive pairs** into both the ordered and four-term cubics. Every pairing numerator is odd, including signs, hence the phase is −1. On the native (1,2) pair the [computed four-term bits](data/Cycle.obl) are 00011100110. The 512 basis triples in that file determine the trilinear form. The explicit presence mask treats a zero projection as zero, never as a supplied odd actor. Each g,h,k in the cycle projects to 0,1,2 or the actual product 3.

For a physical test, assume a source-bound controlled relative phase port for (1), including inverse access, with a common bypass and the same coefficient convention on every face. On the control's active branch accumulate the signed 11 comparisons. Each comparison can use the four terms of (1), translating by k and returning on the last term. The other branch idles. All shifts reverse even on a dirty frame, and the accumulated phase is scalar on the frame. Recombine the two branches. The two ideal outputs for a trivial attachment and this one are orthogonal. A single coherent two-path control suffices and a one-path scalar followed solely by conjugation detects nothing. An independent arbitrary pair rephasing cancels by the integral cycle. This charges 44 phase queries, 11 shifts and 11 inverses in the direct protocol, without claiming query optimality. It assumes actual phase calibration. Evaluating a formula supplied in advance is not a test of whether nature supplies that phase.

For fixed g,h the reference coefficient is a linear functional of the live frame. [The emitted native switches](data/machine.json) implement the four possible single-bit contributions at 50 turns each, verifying all 16 masks on 256 starts and undoing the flag. Preparing an antisymmetric two-state pointer turns XOR into a relative sign under a supplied coherent lift. Without that preparation the same word is a classical XOR response. A controlled bypass is an additional operation. For the triangle formula with separately readable X(g),X(h),Y(k), exactly four separated trilinear products suffice and are necessary by flattening on the four X(g) axes. This is not a lower bound on arbitrary circuits.

## 4. Next unresolved implication

The three-bit proof kills the class **on a moving action groupoid**. It does not kill β on G, nor can ordinary associative matrices alone realize a nontrivial scalar associator by rephasing a single multiplication law. On a singleton (1) would contradict the cycle. Independent phase comparisons or a categorified physical interface must be justified. The next mathematical test is a common equivariant choice of comparison counterterms for composable changes of chart, including orientation reversal with twisted coefficients and the independent nappe. The [historical obligations](OBLIGATIONS.md) specify what this leaves open.
