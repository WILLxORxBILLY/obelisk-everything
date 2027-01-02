# Core concordance XI — sharp phase-loss obstruction, hidden parity resource, and exact separation from fully separable preparations

January 2, 2027. This is a deeper pass, not another report count. It uses the new Master V geometry, First Act, Claude radical result, earlier December 19/20 noisy-parity theorem, and the signed quantum memory law. New written proofs below are conditional on the explicitly represented operations. No physical source, independent-copy supply, metric interpretation or novelty is silently inferred.

## 1. The restricted native complex sector cannot by itself read the full real entropy geometry

Sources: [Core X](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f143930a54a68abc8b9d849fb4825bb4eb383bc0/new/joint-acquisition-frontier/core-concordance-v1/TRIPLE-COPY-ENTROPY-AND-NATIVE-COMPLEX-SECTOR.md), [Master V](https://github.com/WILLxORxBILLY/obelisk-everything/blob/95b28fe532c25503d819dfaa448a8ebc7f8a836a/new/master-unification/descent/ENTROPY.md), [signed algebra](https://github.com/WILLxORxBILLY/obelisk-everything/blob/84b335c834776c4ea9aaab076dcae8ec1982e53e/new/first-act/ZERO.md).

Let h=3 in either original E/U table, and J=J_h the native skew imaginary unit, q(h)=1. Set Rθ=cosθ I+sinθ J. Pure real P=ψψᵀ and Pθ=Rθ P Rθᵀ are **the same complex pure ray** relative to J. All observables or multi-copy readouts invariant under the common continuous phase action have identical expectations on them. This statement includes arbitrary copy count under that invariant read contract; it does not constrain external phase-sensitive readouts. By contrast the full-real Core X return overlap f(P)=Σ_a x_a⁴/16 (including identity) need not be constant on that orbit.

**Sharp all-pure-ray bound.** The range of f on any phase orbit is at most 1/4; equivalently the range of the 12,096-chart squared-radius variance is at most 2/27. Both bounds are attained with the same native fixture in E and U.

Proof. Write x_a=tr(P J_a) for the symmetric words. The orthogonal projection of P onto the J-commutant is P_c=(P+JPJᵀ)/2. ψ and Jψ are orthogonal since J is skew, so tr(P_c²)=1/2. Trace orthogonality of the grade words gives Σ_{B(h,a)=0}x_a²=8, including x_0=1. Therefore the squared coefficient mass of the B(h,a)=1 symmetric words is 8. The latter comprise 72 grades, grouped into 36 pairs {a,a+h} of symmetric anticommuting words (q(a+h)=q(a)+q(h)+1=0). On each plane the common phase rotates the signed pair (u,v) by angle ±2θ, with orientation determined by eta. Let s=u²+v²; 0≤s≤1 by anticommutation, and Σ_pairs s=8. For a fixed s, u⁴+v⁴ runs between s²/2 and s². Consequently the total range of f is at most Σ s²/32 ≤8/32=1/4. More precisely, using a coherent orientation on the pairs, f(Pθ)=c+Re(A exp(8iθ)), with |A|≤1/8. The constant and amplitude magnitude are invariant on the complex ray and the missing argument is the phase-sensitive part. The variance formula is Var(t)=(8/27)(f−1/6). This establishes the sharp minimax ambiguity of the full-real invariant within a single native complex ray, not only the existence of two ambiguous inputs. A midpoint estimate using exact restricted tomography has worst-case f error at most 1/8 and no restricted observer can beat that uniform bound since the sharp pair attains the diameter.

**Actual E/U witness.** The four commuting independent symmetric grades 6,9,96,144 generate the same maximal singular span in both tables. Pick their simultaneous +1 eigenstate P (the signs on products are then forced). Its 16 nonzero signed coefficients are ±1; eight commute with h and eight anticommute. For each of the latter, a+h is symmetric and outside the span. Hence

    f(Pθ)=1−sin²(4θ)/4,
    f(P)=1, f(Pπ/8)=3/4,
    Var(t)(P)=20/81, Var(t)(Pπ/8)=14/81.

The two states have identical restricted complex records, including any phase-invariant multi-copy experiment. Grade96 alone reads 1 versus 1/√2. It is outside that commutant. The sharp ambiguity is already present on two pure states; a mixed-state counterexample is unnecessary.

This is a necessary correction to the proposed one-carrier execution from Core X: restricted SU(8) control and full-real geometry must either use a declared phase-sensitive reference/read, or target the phase-invariant part of the geometry law. The protected half-angle about J5 is not the scalar rotation about J3. Returning the address is not evidence of recovering the lost phase. The real/complex distinction is an actual information cut.

## 2. Conventional novelty check and exact measurable statistic

For real pure P the Pauli/Stabilizer Rényi-2 entropy M2 is exactly −log₂ f. It is established prior art, not our invention: [Leone, Oliviero and Hamma](https://arxiv.org/abs/2106.12587); odd-copy quantum convolution and iterative stabilizer limits are also established: [Bu, Gu and Jaffe, Stabilizer Testing and Magic Entropy](https://arxiv.org/abs/2306.09292) and [Quantum Entropy and Central Limit Theorem](https://arxiv.org/abs/2302.07841). The specific native chart variance identity and sharp phase-cut ambiguity above are the new joins; worldwide novelty still requires independent checking.

The paired signed words J_a⊗J_a form an honest commuting binary group because signs square away. Their common eigenbasis is the real Bell basis (vectorized J_b matrices normalized by √16), with character (-1)^B(a,b). On two independent real copies of a density ρ, let p_b be the outcome law. Its Fourier transform is x_a² (all real skew expectations zero). The three-copy diagonal response equals a mixture of word conjugations,

    F(ρ)=Σ_b p_b J_b ρ J_bᵀ.

Indeed conjugation multiplies the coefficient x_a by the character, giving x_a³ after summation. Thus ρ majorizes F(ρ); entropy is nondecreasing and equality iff F(ρ)=ρ: strict concavity requires every positively weighted conjugate coincide, and p_0=tr(ρ²)/16>0. This also gives the established kind of iterated mean-state/stabilizer limit in native coordinates. On real pure P, p_b=x_b²/16, so f=16Σ p_b². Four independent copies (two Bell outcomes) suffice to estimate the collision probability via the equality indicator, without sweeping all charts, provided that the matched all-grade two-copy coherent read is admitted and independent preparations are supplied. An all-phase-invariant restricted reader cannot supply this statistic, by §1.

## 3. Arbitrarily high-order relational carriers and their exact cost

The original First Act 3-register map extends to any odd n≥3. In a real hyperbolic signed word basis J_(a,b)=±X^a Z^b on d=16, transform binary addresses by the invertible map

    (u1,...,un) ↦ (u1 xor ... xor un, u1 xor u2, ...,u1 xor un).

Odd n makes the map invertible: u1 equals the first output XOR all the differences. Simultaneously shifting every u_i toggles only the first coordinate by the same shift; the joint phase is precisely the phase of that first coordinate. Thus the corresponding permutation U_n intertwines the full signed matrix algebra J_a^{⊗n}=U_nᵀ(J_a⊗I^{⊗n−1})U_n. Even n fails this *signed tensor-power* multiplication rule on an odd sign product; this is not a general no-go for other even-party masking codes. Odd-copy convolution is established; this derivation uses the actual first-act permutation as its recursive case.

For any real output density σ, put Ω_n(σ)=U_nᵀ(σ⊗I/d^{⊗n−1})U_n. Expanding,

    Ω_n=(I+Σ_{a symmetric nonzero} x_a J_a^{⊗n})/d^n.

Every proper subset marginal is uniform; the full joint decoder recovers σ exactly. The joint entropy deficit is log₂d−S(σ), independent of n. It is the unique minimal-entropy-deficit input for this decoder with given output (subadditivity and maximum environmental entropy). This means the information may reside entirely in arbitrarily high-order correlations, but the number of physical carriers is paid.

For the full D-dimensional quantum state contract, including arbitrary entangled reference R, the same code on binary addresses works for D=2^m. Every n−1 party marginal being independent of all inputs means R is decoupled from every n−1 shares; exact recovery implies I(R:A_all)=2 log₂D for maximally entangled input. Conditional mutual information I(R:A_i | A_-i)≤2log₂ dim(A_i) then gives dim(A_i)≥D for **each** share. The construction is sharp in each local dimension despite locally uniform states. If all D_T=16^T protected writer degrees of freedom from [Integration Report31](https://github.com/WILLxORxBILLY/obelisk-everything/blob/015996e36dbc0f6c56ee3bd0b8854d1fca930bda/new/integration/report-31/README.md) must themselves be coherently encoded with this complete privacy contract, each share needs at least 4T qubits and total n·4T; do not infer that legal histories alone generate all complex states. The old memory theorem's communication rate and this new conditional local-dimension lower bound price different resources.

## 4. The old December noisy parity theorem is exactly a measurement of this carrier

[December 20 parity proof audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md). This is the connection to the earlier external-paper portfolio, not a new analogy.

Fix any nonidentity symmetric word J_a and read its ±1 value individually on each of the n registers of Ω_n. All proper moments vanish by partial trace; the full product moment is λ=x_a. Walsh inversion gives **exactly** the old distribution Pλ(s)=2^(−n)(1+λ∏s_i). Its total deficit from uniform is f_binary(|λ|)/ln 2 bits, independent of n, where f_binary(t)=((1+t)ln(1+t)+(1−t)ln(1−t))/2. The historical theorem therefore gives its exact minimum Wyner common information, not a one-shot label entropy:

    C_n(λ)+f_binary(t)=kappa_n t (t≤z_n), or n f_binary(t^(1/n)) (t≥z_n),
    a_n artanh(a_n)=n f_binary(a_n), z_n=a_n^n, kappa_n=n f_binary(a_n)/z_n.

This formula is in nats. For each fixed nonzero λ, C_n/(n ln 2)→|λ|. Thus flat native rays yield exactly one third bit per terminal asymptotically for **each** nonzero symmetric signed read, even though the measured parity deficit is constant. The optimizers require 1+2^(n−1) distinct conditional-law labels on the intermittent branch and 2^(n−1) on the other nonzero branch (and one at zero), per the old sharp support classification. These are single-observable measurement records; they do not imply one common hidden variable can reproduce all incompatible measurements. In fact §5 is the obstruction to that stronger separable preparation.

This ties the historical critical binary exponential, Wyner source allocation, higher-order correlation and exact signed memory directly to the same native ray bank. It is a cost of providing classical conditionally independent terminal readings, not the cost of a physically implemented quantum channel or a proof of quantum computational speedup.

## 5. Sharp fully separable boundary for all the pure native states

For any odd n≥3, Ω_n(P) is fully separable across its n registers **iff** the real pure P is a signed stabilizer ray. On all 61,440 flat rays, the minimum trace distance (one half trace norm) to the entire fully separable set is exactly 5/8, independent of n.

Proof of necessity. If Ω_n is a mixture of product densities, write m_{i,a}=tr(ρ_i J_a). For each local density Σ_{a symmetric nonzero}m_{i,a}²≤15 (trace orthogonality plus positivity; even complex local states satisfy it) and |m_{i,a}|≤1. Hölder for n≥2 gives

    Σ_a |∏_i m_{i,a}| ≤ ∏_i(Σ_a |m_{i,a}|^n)^(1/n) ≤15.

A convex mixture still obeys Σ_a |x_a|≤15. For real pure P, Σ x_a²=15. As |x|≥x² with equality iff x=0,±1, all x must be in {0,±1}; these are precisely the 4,320 signed stabilizer rays. Conversely those rays have a maximal commuting singular subgroup; Ω_n(P) is diagonal in a real product eigenbasis of that subgroup, hence fully separable. The positive/negative Gaussian result from Core X is distinct: a nonuniform stabilizer-hidden state can be fully separable yet non-Gaussian with uniform fermionic proper marginals.

For flat P, x_a=±1/3. Given any fully separable τ, the decoded state's coefficient for each symmetric a is c_a=tr(τ J_a^{⊗n}), and Σ |c_a|≤15. Therefore tr(P Decode(τ))=(1+Σ x_a c_a)/16≤(1+5)/16=3/8. The projector test P after decoding has success probability one on Ω_n(P), hence D_tr(Ω_n(P),τ)≥5/8. This lower bound applies to arbitrary complex product mixtures, not just real stabilizer mixtures or Gaussian states.

**Exact attainment.** Use the canonical real flat ray with six equal positive amplitudes on binary positions {0,1,2,4,8,15}. Its overlap with the 4,320 signed stabilizer rays has the exact distribution below. The uniform mixture σ_* of the 72 maximizers is exactly I/16+(P−I/16)/3, as seen by every one of its signed-word coefficients. Thus σ_* is a convex mixture of signed stabilizer states, and Ω_n(σ_*) fully separable. Unitary invariance and tensoring normalized identities give D_tr(Ω_n(P),Ω_n(σ_*))=D_tr(P,σ_*)=(2/3)(15/16)=5/8.

| squared overlap | number |
|---|---:|
| 0 | 1575 |
| 1/24 | 1080 |
| 1/12 | 1080 |
| 1/6 | 378 |
| 1/3 | 135 |
| 3/8 | 72 |

[Peer flat classification](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d86d4614f8e997cd71b7040b6a6c8c600d117fcf/new/quaternionic-descent/FLAT.md) establishes that all 61,440 flat rays constitute one native signed orbit. Its actions permute the symmetric signed words, preserving Ω_n equivariantly for odd n by tensoring local operators. Thus the sharp seed bound holds for the entire family. This result joins the full-real entropy maximum, quantum/nonclassical resource and exact noisy parity measurement interface; it is a scoped mathematical statement, not a general Bell or device-independent experiment. Independent global prior-art search and human proof review on this exact separation remain necessary.

## 6. Exact finite replay

The following independent plain-JS census was run in this pass. It uses standard hyperbolic coordinates for the real signed representation (as in Master's flat seed), not a replacement for original native generation. The earlier case-derived isomorphism identifies the representation. This replay does not claim a new Lean or native run.

```js
const F=[0,1,2,4,8,15],p=x=>{let n=0;while(x){n^=1;x&=x-1}return n};
const eta=(a,b)=>p((a>>4)&(b&15)),q=a=>eta(a,a),B=(a,b)=>eta(a,b)^eta(b,a);
const xnum=new Int8Array(256);
for(let a=0;a<256;a++){if(q(a))continue;for(let u of F)if(F.includes(u^(a&15)))xnum[a]+=p((a>>4)&u)?-1:1}
let sets=new Map([["0",[0]]]);
for(let k=0;k<4;k++){let next=new Map;
 for(let L of sets.values())for(let g=1;g<256;g++)if(!q(g)&&!L.includes(g)&&L.every(a=>!B(a,g))){
 let a=[...L,...L.map(x=>x^g)].sort((a,b)=>a-b);next.set(a.join(","),a)}
 sets=next;
}
if(sets.size!==270)throw Error("subspaces");
let hist={},maxMatches=[],max=0;
for(const L of sets.values()){
 let basis=[],span=[0];
 for(let a of L)if(!span.includes(a)){basis.push(a);span=[...span,...span.map(x=>x^a)]}
 for(let bits=0;bits<16;bits++){
  let vals=new Map([[0,1]]);
  for(let i=0;i<4;i++){let a=basis[i],s=(bits>>i)&1?-1:1;
    for(let [b,t]of [...vals.entries()])vals.set(a^b,s*t*(eta(b,a)?-1:1))}
  let num=0;for(let [a,s] of vals)num+=xnum[a]*s;
  hist[num]=(hist[num]??0)+1;if(num>max){max=num;maxMatches=[]}if(num===max)maxMatches.push(vals)
 }
}
if(max!==36||maxMatches.length!==72)throw Error("max"); // divide overlap numerators by 96
let sums=new Array(256).fill(0);for(let vals of maxMatches)for(let [a,s] of vals)sums[a]+=s;
if(!Array.from({length:255},(_,i)=>i+1).every(a=>sums[a]*18===xnum[a]*maxMatches.length))throw Error("mixture");
console.log(hist); // {0:1575,4:1080,8:1080,16:378,32:135,36:72}
```

## 7. Practical consequences for the board

- **Native carrier/algorithm lanes:** Use actual E/U grades 6,9,96,144 and distinguish phase blindness from successful coherent protected rotation. Prove both the restriction and paid interface extension; test the two pure states rather than count restored labels. Reuse the literal original word controls, not a new preinstalled gate table.
- **Geometry/entropy/matching/First Act:** The phase range and Bell collision law provide one acceptance fixture; the all-order Ω family, exact classical Wyner measurement and sharp 5/8 separability distinction provide the complementary test. Use all three (Gaussian/non-Gaussian, separable/nonseparable, classical conditional independence) as different notions; do not equate them.
- **Memory/complexity:** Compare minimum storage, share dimension, native gate count and classical auxiliary support across the exact same task. Preserve Dec21 F09 compressed return, 2^k−1 signed directions versus k entropy bits, and the correspondence between history and continuation. All linked proofs assume the representation/source/measurement explicitly.
- **Earlier publication portfolio:** The December 20 priority winners remain independent and source-pinned in [priority reconciliation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/research/joint-acquisition-frontier-20261231/new/joint-acquisition-frontier/PRIORITY-RECONCILIATION.md). Particularly retain phantom CSS distance/length and permutation CNOT, quantum channel resolvability with discarded input, six-mode fixed-parity purity and exact noisy parity. The present proof connects the latter to the primitive signed-state bank; it is not a claim to solve the other open conjectures. In particular exact compression width, nonlinear synthesis, and standard P/NP complexity are separate.
- **Occurrence boundary:** These are exact feasible response maps and no-go theorems. They do not show that any actor actually met a source, or that the source is unique or compulsory. The same static relation still permits empty execution. Independent reference and activity evidence are concrete acceptance conditions.

No core primitive, original report, main/consolidated file or compiler was modified. This is additive research on the isolated common parent branch. Schedule archive custody separately.
