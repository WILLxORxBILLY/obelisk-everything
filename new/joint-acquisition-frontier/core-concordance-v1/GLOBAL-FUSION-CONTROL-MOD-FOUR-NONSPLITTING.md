# Core concordance XXVIII — the global fusion control group is a mod-four orthogonal lift, and it cannot split

2027-01-02. This closes the global question raised in [XXVII](PAIRWISE-FUSION-RELATIONS-AND-COMMON-COHERENCE.md) and ties the binary native charge geometry to the exact higher phase-state architecture. We work with the same declared pointed fusion model of XXIV–XXVII. Nothing in this proof promotes that model to a physically realized category or derives it from bare otherness alone.

## 1. The forced center refinement

Write W=F2^b⊕F2^b in the hyperbolic coordinates c=B^T a and b, where B is the actual invertible native comparison form. Thus Q(c,b)=c·b and the chosen normalized omega(x,y,z)=(-1)^(c_x·(b_y⊙b_z)). Use a different font for the right-coordinate vector than for its length when convenient.

A half-braiding on fixed grade x=(c_x,b_x) is a scalar function h_x on W satisfying a twisted character law. Substitution of the above omega into the center hexagon gives the symmetric multiplier

    h_x(y) h_x(z) / h_x(y+z) = (-1)^(c_x·(b_y⊙b_z)).

Indeed the other two cyclic terms cancel because the last two slots of t are symmetric. Every solution is

    h_{x,u,v}(y) = i^(c_x·b_y) (-1)^(u·c_y+v·b_y),

where the exponent of i uses the ordinary integer dot product of binary representatives and u,v in F2^b are arbitrary. Their ratio is an ordinary character, so these exhaust the solutions. All projective simple representations here are one dimensional, since the multiplier is a coboundary. The center is pointed.

When two such objects are tensored, the two symmetric associator terms cancel, leaving the sign (-1)^(c_y·(b_x⊙b_x')). Multiplying the two displayed half-braidings adds the further carry (-1)^((c_x⊙c_x')·b_y). Consequently the center fusion rule is exactly

    (c,b,u,v)+(c',b',u',v')
      = (c+c', b+b', u+u'+b⊙b', v+v'+c⊙c') over F2.

This is a binary carry, not a freely chosen second external coordinate. Identify it with (C,D)=(c+2v,b+2u) in (Z/4)^(2b). The fusion law becomes ordinary mod-four addition. Its twist is the self half-braiding

    q_4(C,D) = i^(C·D).

Thus the center is the hyperbolic metric group ((Z/4)^(2b),q_4). Its even subgroup 2M is precisely the pure character (original zero-grade) Lagrangian. This is a precise categorical meaning of the quarter phase forced in XXVI: the original binary labels are the mod-two quotient and the added phase chart has exactly one extra binary digit per center coordinate. It is **not** a statement that every physical Obelisk realization must have a Z4 register of this size.

## 2. The exact full control extension

Let G be the group of isomorphism classes of ordinary tensor autoequivalences of Vec_W^omega. Such a functor changes grades by a linear g preserving the class, here exactly O^+(2b,2) by the diagonal criterion and XXVI's constructive cochain normalization. Its induced action on center simples preserves fusion and twists: the half braiding transports by the ratio alpha(x,y)/alpha(y,x) (or the inverse under the opposite tensorator convention), which is one at x=y. Thus there is a homomorphism

    G -> O(q_4, Z/4).

Its reduction mod two is g. For g=id, the functor changes half-braid labels by the cocycle commutator; the kernel consists of H²(W,U(1)), identified with alternating matrices via the standard symmetric-coboundary argument. This acts faithfully on the center: zero commutator is exactly the trivial cohomology class. Hence the displayed map is injective.

Conversely, a mod-four isometry in the kernel of mod-two reduction has the form I+2X, with X binary, and preserves the exponent C·D iff JX is alternating, where J is the hyperbolic polarization matrix. This follows from q_4 exponent shift 2 x^T J X x; the diagonal and mixed coefficients must vanish modulo two. There are exactly 2^(d(d−1)/2) such matrices for d=2b, equal to the number of cocycle classes. The faithful categorical kernel therefore fills the mod-four kernel. For every g in O^+(d,2), Theorem XXVI constructs a tensorator (normal-form proof), giving at least one lift. Every mod-four isometry reducing to that g differs from it by the kernel. This proves the full group identification and exact sequence

    G ≅ O(q_4,Z/4),
    1 → Alt_d(F2) → O(q_4,Z/4) → O^+(d,2) → 1.

The reduction is surjective. At d=16 the kernel has dimension120; every fixed grade map has exactly 2^120 distinct tensor autoequivalence classes. This is the exact degeneracy of the grade-only record when every center action is queried, not a lower bound on every fixed device or on the number of different classes necessarily reached by one particular installed library.

## 3. Global non-splitting at d≥8: five scalar equations suffice

The extension has **no group-homomorphic section** for b≥4 (d≥8). It follows that no adjustment of the individual charged tensorators, regardless of cochain gauge, can make the entire orthogonal grade group act as ordinary tensor equivalence classes satisfying all grade relations. In particular the sixteen installed generators on each actual chart (full O^+(16,2) by XXV) cannot obey every grade relation with trivial categorical residue.

Proof. The grade group contains the Levi subgroup GL(b,2), acting as (c,b_vector) -> (A c,(A^-1)^T b_vector). A section of the orthogonal reduction, restricted to this subgroup, would yield a section of GL(b,Z/4)->GL(b,2) by taking the upper-left b×b block. This block is multiplicative because both off-diagonal blocks are even, and their product is zero mod four. Restrict further to a 4×4 corner; the same argument applies to the additional off-diagonal blocks since their reduction is zero. We now give a self-contained five-equation obstruction in GL(4,Z/4), not assume any congruence-group theorem.

Let A0=I+E12, B0=I+E13, C0=I+E34, D0=I+E42, with indices one-based. They are binary elementary transvections. Write any mod-four lifts A=A0+2a, B=B0+2b, C=C0+2c, D=D0+2d, using binary correction matrices. The binary A0 squares to identity and commutes with B0,C0,D0; B0 commutes with D0. A section must preserve these relations.

From A²=I, entry (1,2) gives

    a11+a22=1.                             (S)

For two commuting elementary base matrices I+Eij and I+Ekl with Eij Ekl=Ekl Eij=0, commutation of their lifts gives the componentwise binary equation

    Eij y + x Ekl + Ekl x + y Eij = 0

where x,y are their correction matrices. Apply this to the four pairs and specified entries:

    AB=BA, entry (1,3): b23+a11+a33=0.
    AC=CA, entry (3,4): a33+a44=0.
    AD=DA, entry (4,2): a44+a22+d41=0.
    BD=DB, entry (4,3): b23+d41=0.

XOR of these gives a11+a22=0, contradicting (S). Thus even these five scalar constraints are inconsistent. No matter how the grade transvections are realized as complete categorical controls, at least one group relation has nonzero residual class. This is a global obstruction, not the gauge-specific two-axis common-repair obstruction in XXVII.

Independent computational verifier on the elementary presentation widened to all 12 GL4 generators: 192 binary matrix entries, 72 square/commute/Steinberg relations, 1,152 equations, rank177, contradiction. The resulting elimination certificate contains 18 equations and checks coefficient xor zero, RHS xor one. The five displayed scalar equations use direct commutation rather than the squared commutator word, hence the shorter analytic witness. Small n=2,3 systems were consistent for those tested relations only, not a proof of full group splitting. See core28-gl4-nonsplit.js and receipt.

## 4. Stronger finite control census, then its sharp boundary

Before deriving the global obstruction, we extended XXVII's exact relation compiler to every all-hot triangle (three distinct library axes with all pair comparisons positive). In that case T_i commutes with T_j T_k T_j since C(i,j+k)=0, giving the length-eight identity word i j k j i j k j. These relations go beyond the pairwise Coxeter presentation.

| chart | all-hot triangles | total scalar equations | rank | solution dimension | old XXVII solution failures | new solution failures |
|---|---:|---:|---:|---:|---:|---:|
|E|52|22560|1797|123|1156|0|
|U|66|24240|1799|121|1276|0|

Exact elimination proves chartwise consistency even with all these added relations. This is why restricted passing controls are not proof of global coherence. The center-refinement theorem and the five-equation obstruction prove that additional grade relations must fail, for any choice of the tensorators. This is the exact no-go complement of the constructive finite repair results, not a contradiction of them.

## 5. Foundational consequences and next exact question

The chain is now: binary otherness and charge -> Q-preserving grade turns -> pointed associator choice -> forced quarter phases -> center carry and mod-four geometry -> full categorical transformation group -> intrinsic non-split extension -> necessarily additional relational distinction for global compositional control. The mod-four coordinate is derived from fusion, not an externally asserted Hilbert/probability model. This supplies a precise mechanism and obstruction for the programme's repeatedly stated desire to retain state through reversible turns and noninvertible boundary views.

Do not conflate the 120-bit full kernel distinction with physical quantum memory bounds of Integration 33, entropy H, L2/L3, or the classical critical exponential. They are distinct equivalence relations. If all center questions are admitted, grade-only compression necessarily loses information. But a fixed physical compiler may generate only part of the kernel; the next major task is to determine the actual invariant span of forced residues in the 16-axis native library, and the exact minimum record for the attainable joint action. In particular derive explicit short native words for embedded GL4 elementary transformations, evaluate the five scalar constraints against their cochain lifts, and locate a concrete lost continuation without assuming all 2^120 residual states are reachable.

Prior-art anchors: [Mason and Ng, Group cohomology and gauge equivalence of some twisted quantum doubles](https://arxiv.org/abs/math/0303213), [Angiono and Galindo, Pointed finite tensor categories over abelian groups](https://arxiv.org/abs/1707.05230), and [Goff, Mason and Ng, On the Gauge Equivalence of Twisted Quantum Doubles](https://arxiv.org/abs/math/0603191). These establish the broader mathematical framework; we do not claim that hyperbolic Z4 centers or nonsplitting of congruence groups are new to mathematics. The explicit direct reduction from the native Obelisk comparison, actual menu coherence census, complete control extension, and short self-contained obstruction are the current synthesis. No new native Rust/Lean/hardware execution is claimed. 
