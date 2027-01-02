# Core CXI — Exact geometric port-to-SymTFT sandwich correspondence on all rational ports

## The bridge

Core CIX identified native charged geometry with a genuine finite pointed topological sandwich. Core CX closed the historical V6 spin sandwich's missing complete quotient-to-signed-word map and exposed its noninvertible whole-boundary obstruction. Here we take the **actual V6 rational port definitions**, not a manufactured reduction, and construct a family of genuine finite sandwiches whose boundary defects recover exact port incidence and the signed cross-ratio. A continuous geometry embeds into a real Lagrangian space; the rational part admits exact finite algebraic readback with an explicit precision price.

This is a real mathematical correspondence for the original rational port formalism. It is not a claim that bare otherness already forces the V6 conical chart, a physical topological phase, a universal higher SymTFT, or the 2-adic topology to equal the real one.

Sources:
- [Forms.SharedPort](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Forms/SharedPort.lean) explicitly works over Rat, defines a port as a nonzero fixed direction, and proves shared port iff a nonzero square-zero commutator.
- [Bridges.ExcitationJoin](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ExcitationJoin.lean) is the exact equivalence of bracket with determinant, cross with commutator, sign of resultant with shared/linked/neither.
- [Bridges.FormBoundary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean) identifies the declared chart's actual lateral cone with the rank-one positive remainder. It explicitly notes the chart is partial over Q and not forced by bare inputs.
- [Core CIX](https://github.com/WILLxORxBILLY/obelisk-everything/tree/53ffd3b7f8ff4e15c0e04fe699fd9f4679684430/new/joint-acquisition-frontier/core-concordance-v1/core-cix-symtft) gives binary Force quotient/defect identity. [Core CX](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5864902648f066ac789aeb3f4c5eec7b26de1730/new/joint-acquisition-frontier/core-concordance-v1/core-cx-original-sandwich) is the specific GTVW/Enriques spin quotient, which is not the untwisted pointed family below.
- Standard categorical ingredients: [Kitaev–Kong](https://arxiv.org/abs/1104.5047) boundary module categories; [Davydov–Simmons](https://arxiv.org/abs/1603.04650) Lagrangian algebras in group-theoretical categories. Their general correspondence is established prior art. The precise port determinant, contact classification and resource spectrum obtained from the Obelisk sources are the present composition.

## 1. Continuous conical direction → real Lagrangian

Let W=R² and W* its linear dual. No scalar product on W is needed. The split double W⊕W* carries the canonical alternating form B((u,f),(v,g))=f(v)−g(u), and split quadratic form Q(u,f)=f(u).

For a real port P (one-dimensional linear subspace of W), define

    L_P = P ⊕ Ann(P) ⊂ W⊕W*.

This is a dimension-two maximal totally singular subspace for the split quadratic form and a Lagrangian for the alternating form. It is injective as a map of projective lines, since projecting L_P to W recovers exactly P. It is continuous on the real projective line, equivariant for every invertible real frame change g acting by (g,g^-T). If P≠R then L_P∩L_R=0; if P=R they coincide.

In the declared FormBoundary geometry, nonapex lateral remainder D is rank-one positive semidefinite, and can be written λl⊗l where λ>0 and l is a nonzero real covector. Its kernel is a port P; projective positive rank-one remainder rays correspond bijectively to P. The construction above therefore embeds the project's actual **projectivized lateral cleavage directions** into the real Lagrangian Grassmannian, without choosing Euclidean norms in the embedding. The radial scale/height is not determined by the projective port and must remain separately present. At apex D=0 every line is kernel; there is no single L_P forced there.

For ordered exterior ports (P,Q) and (R,S), the image is an ordered pair of Lagrangians in each case. Shared port means one of four equalities among the actual assigned boundaries; equality of both means a coincident unordered pair. This preserves the exact shared-port predicate of V6, not only a similarity of plots. The sign of the V6 resultant needs the additional oriented pairing described below.

## 2. Each rational port gives an entire compatible family of finite topological sandwiches

A rational projective port P has a primitive integral representative p=(p1,p2), unique up to sign. For every k≥1 put n=2^k and A_k=(Z/n)^2. Reduce p modulo n: it remains unimodular because gcd(p1,p2)=1. Define U_p=<p mod n>, a free cyclic direct summand of size n. Its annihilator in A_k^* has the same size. The hyperbolic finite metric group

    V_k = A_k ⊕ A_k^*,  θ(u,f)=exp(2πi f(u)/n)

with braiding given by evaluation is the actual pointed Drinfeld center Z(Vec_(A_k)). All character values here can be represented by exact integers modulo n. The Lagrangian subgroup

    L_(p,k) = U_p ⊕ Ann(U_p)

is bosonic and defines a gapped boundary via the canonical algebra or the Vec_(A_k) module category on A_k/U_p with trivial subgroup twist. No arbitrary category is assigned separately at each port. The assignment is the same functorial subgroup operation on every primitive line. Reducing marked primitive coordinates from level k+1 to k returns exactly U_p,k and its annihilator; this is a compatible geometric label system. It does not assert reduction is a braided equivalence or a zero-cost functor between the entire modular categories (levels have different total dimensions and phase denominators).

At k=1, this construction lives in a 4-bit hyperbolic native-type comparison bank. Its three rational residue port lines yield three Lagrangian boundaries. A native active chart may embed this rank-four bank by a hyperbolic subspace; arbitrary fixed E/U multi-port generation has to be checked, not assumed. For higher k the ring lifts are explicit arithmetic structure, not an already implemented extension of 32-word .obl.

## 3. Sharp categorical intersection and defect dimension law

For two primitive rational port vectors p,r write their original bracket Δ=det(p,r) (the V6 bracket up to its fixed sign convention). Put g=gcd(n,Δ), positive, so g=n when Δ=0. Complete p to an integral unimodular basis (Bezout). In these coordinates r=α p+Δ w, modulo n. A multiple y r is in U_p iff Δ y=0 mod n. Since r is unimodular, these are exactly g distinct vectors. Thus

    |U_p ∩ U_r|=g,
    |Ann(U_p) ∩ Ann(U_r)|=g,
    |L_(p,k) ∩ L_(r,k)|=g².

The second identity follows by annihilating U_p+U_r, of size n²/g. The full Lagrangian size is n².

This determines **actual boundary-changing fusion defects** in the finite pointed topological model. Use module categories on A_k/U_p and A_k/U_r. The simple equivariant functors are orbits of pairs of cosets, with irreducible stabilizer characters: an orbit is determined by a class in A_k/(U_p+U_r), and its stabilizer is U_p∩U_r. This is seen directly by translating pairs diagonally and transporting a one-dimensional matrix entry along the orbit with the stabilizer character. Both index sets have size g; hence g² inequivalent simple defects. A simple functor F gives a rank-one matrix entry for each compatible pair in its orbit. The return F†F on the first boundary has support translations by (U_p+U_r)/U_p, of size n/g. For each such translation the multiplicity space has the regular representation of U_p/(U_p∩U_r): the intermediary cosets form a torsor of that quotient, and the original stabilizer character cancels with its dual. Decompose into its n/g characters, each once. Thus the return consists of **(n/g)² distinct invertible channels**, each with coefficient one. Equivalently the defect dimension is n/g by the positive dimension equation. The reverse return is analogous.

Write v2(0)=infinity. The exact laws are

    defect dimension D_k(p,r)=2^(k−min(k,v2(Δ))),
    number of return channels = D_k²,
    number of simple cross defects = g².

At a common port Δ=0, D_k=1 at every k; there is no noninvertible distinction between those identical boundaries. Distinct rational ports first separate precisely at k=v2(Δ)+1, with a four-channel return at that first separation. This four rather than two is expected: the geometric map P→P⊕Ann(P) changes both a primal and its dual direction. CIX's single elementary F18 change on a Lagrangian changes one comparison and gives two channels. The full ordered geometric two-direction change is the composed two-channel mechanism, not the same elementary step.

If the primitive vectors have coordinate absolute values ≤H, then |Δ|≤2H². Any modulus n>2H² detects whether Δ=0 exactly, and n>4H² permits exact signed reconstruction below. No false claim of infinite precision from a fixed finite read.

## 4. Signed bracket, full cross-ratio, and actual cleavage trichotomy

The subgroup is not the entire marked reading. Retain the primitive primal generator p and the dual covector a_r=det(r,−), compatible with Ann(U_r). Their mutual bulk double-braiding phase is

    exp(2πi det(r,p)/n).

Its exponent modulo n is the exact original V6 bracket residue, not merely the defect dimension's valuation. With the declared finite height bound and n>4H², choose the unique signed integer in (−n/2,n/2) with that residue. It equals the full signed original bracket. Sign changes of primitive representatives cancel from the cross-ratio (and product resultant).

For an ordered quadruple of distinct rational ports p,q,r,s the four marked cross-pair phases now recover every bracket in the exact V6 resultant and cross-ratio expression. Their product sign gives **shared / linked / neither**, identically to ExcitationJoin:
- zero factor exactly a shared port and, in the exactly-one case, nonzero square-zero commutator;
- negative product exactly interleaved linked ports / interior commutator;
- positive product exactly unlinked ports / exterior commutator.

For the original four distinctions, projective zero, infinity, one and minus one, the replay gives cross-ratio −1. This provides a concrete marked categorical observable recovering the signed geometric trichotomy, not just abstract boundary fusion dimensions. The phase operation must actually be made available; reading it is not free and bare binary .obl does not itself implement higher-root measurements.

## 5. Exact boundary of this bridge and the next proof

- The continuous conical directions are mapped exactly to real Lagrangians. The whole original rational port category has the tower above, with finite signed recovery under height bound. Arbitrary irrational real cross-ratios do not have primitive integral representatives. The inverse limit of the finite projective labels is a 2-adic projective space, NOT the real projective topology. In fact the reduction of rational directions is not continuous in the real topology. A continuous nonconstant map from a connected real projective line into any one finite discrete label set is impossible. The geometric family needs its real topology and a richer limit/coherent bundle; it cannot be identified with only a finite set of boundary objects.
- The original specific spin codes in Core CX differ by full-group torsion; their corrected quotient agrees with native signed logic, but the full original GTVW/Enriques sandwich is not the same untwisted family we constructed at every port. We need an actual functor transporting that spin structure and its Ramond sign during geometric boundary changes.
- The C76 higher twist cannot be erased by this pointed construction. Pairwise phase and defect dimension do not specify triple-junction coherence. Its source gives a concrete nontrivial higher obstruction to test on the same marked port geometry.
- Native .obl currently decides binary comparisons and Force collisions on admitted state. To close execution, define the marked port object with the necessary exact arithmetic, create the actual typed wire and boundary change, show the phase character is derivable/available via a sequence of native operations (or prove a minimum supplementary observation), and test closure and rollback on pure Markovian present state. No assumption of actual occurrence, actuator, clock, source identity, free probability or supplied Hilbert space.
- The original conical chart still has its named prerequisites; the present construction reads that chart's real rank-one port geometry. It does not derive its continuum and absolute radial geometry from finite otherness alone. Full physical SymTFT sandwich equivalence remains an explicit open claim.

Replay reproduces every projective-line pair through modulus32 (3,069 total finite ordered pairs), their intersections and defect dimensions, direct functor incidence/return support, 14,028 distinct rational pairs of bounded height, exact first-separation thresholds and signed bracket recovery. Mathematical proofs are all-size, not finite conjecture. No fresh native Rust/Lean execution claimed.
