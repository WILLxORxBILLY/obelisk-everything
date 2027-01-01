# One F18 contact can be a Toffoli on a distributed code
2027-01-01 UTC. Independent exact grade arithmetic; not a fresh native interpreter or Lean run.

## Claim and proof
Let B be an alternating bilinear form over F2. A total F18 turn is T_a(x)=x+B(a,x)a, returning x on a miss. Take four nonzero grades d,f,s,c, with B(d,f)=1 and B(d,c)=B(s,c)=B(s,d)=B(s,f)=0. Require s,d,c,c+d,c+f,c+f+d distinct. These hypotheses are about a supplied prepared code, not a derivation of preparation or occurrence.

Encode u in the actor as a(0)=s, a(1)=d. Encode v,w in the target as x(v,w)=c+vf+wd. No decoder, external branch, separate product or move of the actor is used. Then B(a(u),x(v,w))=uv. If u=0 there is no hit; if u=1 there is a hit exactly when v=1, and its displacement is d. Thus
```
(a(u),x(v,w)) -> (a(u),x(v,w+uv)).
```
This is the complete Toffoli truth table, an involution, with **one issued F18 turn**. Zero turns cannot realize it, so the bound is exact for this distributed code. The target is already a two-bit register; the source a one-bit register. This is not a one-turn arbitrary gate-routing theorem. The 34-turn construction in Correspondences 18 puts all data on one resident and restores the helper; this is a distinct representation, not an improvement under its resource contract.

## Fixture
Using the actual rank-eight form rows (22,41,73,134,97,146,148,104) from Origin 57/58, choose d=1,f=2,s=6,c=8 (bitmask coordinates). The six distinct profiles are 1,6,8,9,10,11. They meet every equality above. Replay: one forward/inverse tick on each of eight input rows. No claim that these six profiles are all preinstalled on the original physical bank; preparation, stock/routing, and admissible role assignment are additional obligations.

## Exact distinction between fixed and moving actors
For a fixed actor a, T_a is a linear symplectic map of x. For an actor that actually holds a varying grade, the joint permutation (a,x)->(a,T_a x) is reversible but generally nonlinear. Even on the six-profile code it is logically Toffoli, not affine. Thus classically simulable native arithmetic is not the same as the Clifford action on fixed Pauli labels. The algorithm walkthrough's Clifford-shadow result applies to a fixed actor on a Pauli label, and literal fixed Majorana contacts; it cannot classify the whole jointly moving-resident map as a Clifford permutation on an affine bit code.

There is a second, expressly conditional interpretation. On an orthonormal logical computational basis, the phase-free linear extension of this permutation is Toffoli. It cannot be a logical Clifford: acting on |++0> gives (|000>+|010>+|100>+|111>)/2, whose support is not an affine binary subspace, whereas a stabilizer state's computational-basis support is affine. Equivalently, diagonal Pauli conjugation under the permutation gives the Boolean phase w+uv, not affine. If coherent phase-free turns and arbitrary logical routing plus Hadamard are **supplied**, known Toffoli+Hadamard universality applies (real simulation of complex quantum computation with an extra rebit). See [Aharonov](https://arxiv.org/abs/quant-ph/0301040), [Shi](https://arxiv.org/abs/quant-ph/0205115); not a derivation of the Born rule or Hilbert space from grades.

## The F09 obstruction
The hit bit is exactly uv. If a physical implementation deposits an orthogonal record of whether contact occurred, a superposition of a hit and a miss is dephased when that record is discarded. On equal amplitudes of two such basis inputs, the ideal output is pure and the actual output is the equal mixture; trace distance is 1/2. More generally if the record overlap is gamma, the trace distance between ideal pure output and reduced actual output is |1-gamma|/2 on that pair after fixing phase convention. Therefore a virtual classical reversible truth table is not enough for coherent realization. Need a phase-consistent physical lift with environment independent of logical input at the gate boundary, or a proven alternative encoding. The reversible grade computation does not erase physical history.

## Next exact experiment
Compare one resident with frozen actors, one-way distributed code, and reciprocal distributed code under the same charged preparation/routing interface. Use the published 261-bit compiler as the universal routing baseline. Test whether the one-contact local gate can be embedded into a uniformly reusable code reducing total turn and comparison cost without giving a free coherent selector. Entropy 47's scale loss, Origin 84's restored controls, Integration 28's exact reversible growth and Lincoln's symmetry obstruction all constrain this goal.

## Sources
- [Correspondences 18 directed-cycle theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/Feedback.md)
- [Origin 84 contact law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/367df332e3b7b92196c4ac6a522305efe0ecb3e6/new/relational-origin/CONTACT.md)
- [Algorithm walkthrough M](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6b8257634992669a75e47aee8c1e4f0249b151d/algorithm-20261223/joint-closure/LEDGER.md)
- [F09 and real geometry](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b672bc98c769fbef5eec3056d6d7aa177929dfd8/new/entropy-geometric-frontier-20261228/recurrence47)
- [Integration 28](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6b4a3ff579dbe174ac81497d6fc678331b6e02d6/new/integration/report-28).
- [Lincoln symmetry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/72398702be7b8aaae9358bdf6c1d32aac582ab98/new/who-acts/README.md).

## Charge-preserving refinement (same comparison form)
For the standard quadratic refinement q with q(e_i)=1 and polar form B, all four members of the affine target plane in the first fixture cannot have one fixed charge: the charge difference of w=0 and w=1 at v is q(d)+B(c,d)+v, which changes with v. This is an exact obstruction to that *affine target code* in a single charge sector.

A nonaffine code resolves it without extra turns. Let the two actor grades be s=7 and d=1; the target code (v,w)=(00,01,10,11) is (8,14,34,35). All six have q=1 (and are pairwise distinct as profiles). The actor s compares silently with all four targets. The actor d compares silently with 8 and 14, positively with 34 and 35, and 34+d=35. The same single F18 turn is Toffoli; each role's charge is retained, on all eight inputs, including inverses. The target code is nonaffine (8+14+34+35=7, nonzero). This exactly avoids the affine obstruction, but changing the encoding introduces a further reversible preparation/routing requirement. An abstract coherent lift of a nonaffine logical code is not automatically a physical non-Clifford gate. Distinguish the logical Clifford property from Clifford action on an arbitrary encoded space.

This refinement retains the quadratic charge per role, not just the joint truth table. It still does not imply that a six-profile stock or coherent superposition of the grades is available in the physical geometry.
