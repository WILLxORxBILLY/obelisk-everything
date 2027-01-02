# Core concordance XII — the exact parity law of relational grouping and recoverable quantum memory

2027-01-02. This carries Core XI's odd-copy native carrier through actual grouping, arbitrary partition descent, and standard communication resources. It also corrects a possible misreading of the previous theorem: far from full separability does not mean entangled across every bipartition. The conclusions here are algebraic and operational under the declared finite-dimensional channel contract, not evidence of physical installation.

Source pins: [Core XI proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md), [First Act](https://github.com/WILLxORxBILLY/obelisk-everything/blob/84b335c834776c4ea9aaab076dcae8ec1982e53e/new/first-act/ZERO.md), [Master V signed geometry](https://github.com/WILLxORxBILLY/obelisk-everything/tree/95b28fe532c25503d819dfaa448a8ebc7f8a836a/new/master-unification/descent), [Non-Abelian Fusion and Global Descent](https://github.com/WILLxORxBILLY/obelisk-everything/tree/4e23f6579402c7368e8073eb501372cfebafe8ed/new/nonabelian-fusion), [Integration Report31](https://github.com/WILLxORxBILLY/obelisk-everything/blob/015996e36dbc0f6c56ee3bd0b8854d1fca930bda/new/integration/report-31/README.md), [December noisy parity audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md).

## 1. Grouping law on the actual signed algebra

Let d=16 and V=F₂⁸, with either of the original nondegenerate E/U comparison forms B; let J_a be the real orthogonal signed word representation, J_a J_b=(−1)^eta(a,b)J_(a+b). Core XI's odd n hidden-state channel is

    Ω_n(σ)=U_nᵀ[σ⊗(I/d)^{⊗(n−1)}]U_n
          =(1/d^n) Σ_a x_a J_a^{⊗n},

where x_a=tr(J_aᵀσ), using the entire signed basis, including skew words for a complex input. U_n is the specified parity-and-difference permutation on the n binary addresses. For n=1 use the identity. All n−1 marginals are maximally mixed; complete recovery is possible in the joint system.

Fix an arbitrary partition π of the n registers into nonempty blocks. Let k be the number of odd-sized blocks and e the number of positive even-sized blocks. Since n is odd, k is odd and positive.

On each odd block of size m the local permutation U_m moves J_a^{⊗m} to J_a on one logical d-level register with m−1 environmental registers. On each even block of size m the repeated signed words are instead an *ordinary commuting representation* of V: multiplication signs occur m times and cancel. All its simultaneous character projectors are

    E_b^(m) = d^(−2) Σ_a (−1)^B(a,b) J_a^{⊗m}.

Character orthogonality gives pairwise orthogonal projectors summing to identity. Each has rank d^(m−2) by trace orthogonality. Let e_b=E_b^(m)/d^(m−2) denote the normalized block state. This is an actual character measurement on the block, not an assumed choice of hidden key.

Expand every even repeated word in projectors and apply U_m locally on each odd block. The full transformed state factors as the following exact mixture:

    (1/d^(2e)) Σ_{b_1,...,b_e}
       [⊗_{j=1}^e e_{b_j}] ⊗ Ω_k(J_b σ J_bᵀ) ⊗ I_env/d_env,
    b=b_1⊕...⊕b_e.

All b_j are uniform independent of σ and of any entangled external reference (the formula extends linearly to reference matrix elements). Their joint XOR is exactly the conjugation on the residual k logical odd registers. The environment on the odd blocks is fixed and maximally mixed. There is no need to observe any intermediate phase, probability or source if doing this algebraic expansion; actual measurement and preparation are additional obligations.

## 2. Exact partition-separability theorem and the flat-ray distance

**Theorem.** In the represented model, for a real pure input P and any fixed π:
- If k=1, Ω_n(P) is separable with respect to the entire partition π, regardless of P.
- If k≥3, it is separable with respect to π **iff** P is one of the 4,320 signed stabilizer rays.
- If P is any of the 61,440 flat rays, its exact trace distance to the π-fully-separable set is 0 in the k=1 case and **5/8** in the k≥3 case.

Proof. When k=1 the mixture in §1 is a mixture of products across all blocks, since Ω_1(σ)=σ. If k≥3, the parties can measure their even blocks, communicate the character XOR b and correct the signed conjugation on an odd block, then discard all fixed environments and even blocks. This is a trace-preserving local-operations-and-classical-communication (LOCC) channel between the blocks of π. It maps Ω_n(P) to Ω_k(P). It preserves separability across the blocks; Core XI implies the output is fully separable iff P is stabilizer. Conversely stabilizer P makes the original Ω_n(P) fully separable across every single site, hence across any partition. For a flat P the same processing and contractivity of trace distance imply distance to π-separable states ≥5/8, the exact distance for Ω_k(P) in Core XI. The fully separable attaining state Ω_n(σ_*) from Core XI supplies the reverse inequality, so equality holds.

Every bipartition of odd n has an even side and an odd side, so k=1. **All these hidden states are separable across every bipartition.** The nonstabilizer ones are nevertheless not fully separable across the original n separate parties. In particular they are not genuinely multipartite entangled in the standard sense of failure of biseparability. The 5/8 theorem is about full separability or partitions with ≥3 odd blocks, not bipartite entanglement or a lower bound on a genuine multipartite entanglement monotone.

This is a striking exact separation: no ordinary bipartite cut detects the non-fully-separable resource, yet a joint signed computation sees the full unknown input. It is not legitimate to equate this mixed-state resource with the pure fermionic Gaussian GM2 theorem; indeed Core X proves the nonuniform carrier is outside the Gaussian class under uniform fermionic proper marginals.

## 3. Exact condition for recovering the hidden input at one block by LOCC alone

This statement requires arbitrary quantum input on the d-level register, including entangled reference; not just a fixed known σ. No extra inter-block entangled ancillas or quantum transmission are supplied.

**Theorem.** Under partition π, perfect deterministic decoding of the unknown input using arbitrary inter-block classical communication and local operations at the blocks is possible at a single block exactly when k=1 and the recipient is its sole odd block. If k≥3 no block permits even a heralded exact universal recovery with positive success on the maximally entangled input.

Sufficiency follows from §1: with k=1, even blocks read their characters, send the XOR information and the odd recipient undoes its logical Pauli conjugation. This preserves an arbitrary external reference.

For necessity, apply the encoding to one half of the normalized maximally entangled real state |Φ_d> between logical input and an inaccessible reference R. Since the J_a form a real Hilbert–Schmidt orthogonal matrix basis, its encoded Choi state is

    Ξ_(n+1) = d^(−n−1) Σ_a J_a^{⊗(n+1)}.

For any even-even bipartition of these n+1 systems, the same orthogonal character-projector expansion makes Ξ separable across the cut: a uniform mixture of equal-character states on the two sides. If the proposed recipient is not the sole odd block, there is a different odd block. Group R with that other odd block (so this side contains an even number of registers) and leave the recipient on the other even side. The initial Ξ is separable across that cut. Every permitted inter-block LOCC, including conditional outcome branches, preserves cut separability. Exact recovery at the recipient would produce a maximally entangled state with R across this cut, contradiction. This proof also excludes recovery at an even block when k=1.

Starting from n singleton laboratories, one needs at least (n−1)/2 binary group-merges to bring the number of odd blocks down to one: each merge decreases the odd-block count by at most two. Pairing n−1 laboratories achieves exactly that many mergers while leaving one original recipient alone. This is a combinatorial minimum on groups, not a statement that any physical merge/contact actually occurs.

Note the sharp contrast between the encoded state without R (separable across all bipartitions) and the reference-encoded Choi state. What is being preserved is the ability to recover arbitrary coherent quantum information, not simply the numerical value of a signed current read. This is exactly the earlier Core IX–XI reference/occurrence discipline.

## 4. Exact communication fidelity at an admitted even–odd cut (no extra entanglement)

Let the odd block be one cooperating recipient, and let the complementary even block use joint operations. As in §1, after local decoder we have a uniform classical character b among d² possibilities, and the recipient's unknown d-level state is J_b σ J_bᵀ. Consider any one-way message with M classical outcomes and a Q-dimensional quantum program register from the even to the odd block. No extra shared entanglement or other communication. We maximize the entanglement fidelity of the returned quantum channel on a maximally entangled reference (not a promise about one known input).

**The optimum is**

    F_e^* = min(1, M Q/d²).

Proof. The initial state is a classical-quantum mixture on the character, so any sender instrument gives subnormalized positive program states τ_(b,m) on Q with Σ_m tr τ_(b,m)=1 under each b. The recipient, after discarding its fixed local environment into a decoder, has a channel R_m acting on the logical data and received register. For each fixed m, define the linear functional E_(b,m) on program states to be the entanglement fidelity of the induced recovery channel after Pauli b. This functional is positive. For every fixed normalized program τ the resulting induced data recovery R_m(·⊗τ) has Kraus operators K_i on d. Orthogonality/completeness of the d² real Pauli words on complex matrix space gives

    Σ_b F_e(R_m(·⊗τ) ∘ Ad(J_b))
      = (1/d²) Σ_i Σ_b |tr(K_i J_b)|²
      = (1/d) Σ_i tr(K_i† K_i)=1.

Therefore the operators E_(b,m) are a POVM on the Q-dimensional program space. Positivity and τ_(b,m)≤I imply

    F_e = d^(−2) Σ_m Σ_b tr(E_(b,m) τ_(b,m))
        ≤ d^(−2) Σ_m Σ_b tr E_(b,m)=M Q/d².

Of course F_e≤1. Attainment: use an orthogonal pair of classical and quantum labels for min(MQ,d²) characters, group the remaining characters into those messages and undo only the representative. Distinct signed grades' nonidentity Paulis have zero trace, hence the entanglement fidelity is exactly the fraction corrected. Perfect decoding therefore requires log₂ M+log₂ Q≥2 log₂d. For d=16, 256 total distinguishable classical/quantum labels or eight bits of message capacity; Q with no prior entanglement buys one, not two, classical bits per qubit. The minimum ordinary classical-only label entropy in a perfect protocol is eight bits because the uniform character must be determined by the message.

At d=16^T this is 8T bits of one-way capacity for the completely masked D_T-dimensional input. This is not the same service as Integration31's m+2q≥4 for reversible writes: our cut has no added entanglement, and arbitrary restoration of a wholly hidden input is demanded. It supplies an explicit setting where using a squared-Q communication factor would be incorrect. The former theorem and this one can coexist only if the different permitted side correlations, input and readouts are kept explicit.

With multiple even blocks and one odd recipient, independently communicated uniform character labels each require the same capacity in a perfect independent-star one-way protocol: condition on the other labels, and the remaining character still ranges over all d² possibilities. If inter-block communication can aggregate the characters, the relevant object is XOR of them, rather than the full history; no optimal general network communication statement is claimed.

## 5. Relation to prior results and the original research agenda

The Choi form Ξ is a generalized Smolin-type state. In hyperbolic coordinates (four binary Pauli factors per register for d=16), it factors into four independent generalized even-qubit Smolin forms across the shared register positions (choice of sign convention is a local Pauli equivalence). The established remote-concentration and private-quantum-channel literature is substantive prior art: [Smolin 2000](https://arxiv.org/abs/quant-ph/0001001), [generalised Smolin states](https://arxiv.org/abs/quant-ph/0411142), [Murao–Vedral remote information concentration](https://arxiv.org/abs/quant-ph/0008078), [private quantum channels](https://arxiv.org/abs/quant-ph/0003101). The general odd/even algebra is not claimed novel in isolation. The specific composition with the native flat-ray geometry, constant 5/8 distance under arbitrary grouping with ≥3 odd blocks, and exact no-added-entanglement recovery tariff is the scoped new package requiring independent prior-art checking.

This ties the external manuscript portfolio to the ongoing foundational program in a way the single-session summaries did not:
- The old [noisy parity Wyner theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md) groups terminal sign readings into any k blocks and assigns a classical information cost depending on number of blocks. The present quantum descent depends on parity of block sizes instead. These are separate but exact readings of the same Ω family.
- Non-Abelian descent obtains real all-length braid obstructions and overlap repairs for fixed fusion output. Here the actual common block inclusion and allowed local morphisms determine whether recovery is possible. A graph of cuts alone cannot certify complete implementation. This is a test of the general philosophy, not a proof that the Pauli-block construction realizes a Fibonacci category.
- Original midnight Force, direction and sovereignty identify which interactions are allowed; the newest Claude visual atlas has now explicitly displayed the 202 small worlds and different supplied laws of acts ([current changelog](https://github.com/WILLxORxBILLY/obelisk-everything/blob/claude/obelisk-visual-atlas-20270101/deep-pass-20261222/visual-atlas/CHANGELOG.md), observed version30). A one-odd-block partition makes the recovery *possible*, not compulsory. Nothing about its algebra forces an actual merger or message. This is the exact compositional version of that distinction.
- The phase-sensitive reference from Core XI must be genuinely admitted before full-real chart variance can be inferred. An arbitrary quantum Choi recovery task here includes the reference, unlike merely retrieving a classical parity from a terminal.
- The exponential classical support, quantum memory dimension, classical-message versus quantum-message tariff, and standard resource complexity remain separately priced, while native signed multiplication determines the crossover.

## 6. Finite replay / controls

The following independent arithmetic checked nondegenerate characters, linearity of all 65,536 ordered label pairs and group orthogonality in each E/U chart. It also exhausts set partitions of n=3,5,7,9 to check the purely combinatorial odd-block count and sharp merging minimum. These finite checks do not simulate channel hardware or establish original .obl enactment; the general proof is above.

```js
const E=[22,41,73,134,97,146,148,104],U=[230,217,185,118,110,157,155,103];
const parity=x=>{let s=0;while(x){s^=1;x&=x-1}return s};
const B=(R,a,b)=>R.reduce((s,row,i)=>s^(((a>>i)&1)*parity(row&b)),0),V=Array.from({length:256},(_,i)=>i);
for(let R of [E,U]){
 let masks=V.map(b=>Array.from({length:8},(_,i)=>B(R,1<<i,b)).reduce((m,x,i)=>m+(x<<i),0));
 if(new Set(masks).size!==256)throw Error("degenerate");
 for(let a of V)for(let c of V)if((masks[a]^masks[c])!==masks[a^c])throw Error("linear");
 const cw=V.map(b=>V.reduce((s,a)=>s+(B(R,a,b)?-1:1),0));
 if(cw[0]!==256||cw.slice(1).some(x=>x))throw Error("characters");
}
function partitions(n){let count=0,dist={},min=Infinity;
 function go(i,blocks){if(i===n){count++;let k=blocks.filter(x=>x%2).length;dist[k]=(dist[k]??0)+1;
   if(k===1)min=Math.min(min,n-blocks.length);return;}
  for(let j=0;j<blocks.length;j++){blocks[j]++;go(i+1,blocks);blocks[j]--;}go(i+1,[...blocks,1]);}
 go(1,[1]);if(min!==(n-1)/2)throw Error("merge");return {n,count,dist,min};}
console.log([3,5,7,9].map(partitions));
```

Observed distributions:
- 3: 5 partitions (k=1:4; k=3:1), minimum1 merge.
- 5: 52 partitions (31,20,1), minimum2.
- 7: 877 partitions (379,441,56,1), minimum3.
- 9: 21,147 partitions (6556,11740,2730,120,1), minimum4.

## 7. Next native acceptance test

Build the three-register fixture and reference-encoded four-register control on both E and U. Distinguish separate-read, joined even-block character, phase-sensitive signed reference, and all-joint read. On the actual flat ray, verify (i) every proper marginal uniform, (ii) the separability/partial transpose across every two-block cut, (iii) 5/8 distance certificate against fully separable preparation, (iv) exact two-block conditional recovery only after even character access, (v) fidelity versus classical/quantum message budget, (vi) reference cut obstruction when all parties remain separated. Use the original algorithm to generate the rank-eight signed words and character readout. Do not replace actual coherent execution with supplied table verification; distinguish when a native grade conjugation is an implemented physical operation. The general algebra and finite checks in this note do not claim original Rust, Lean or physical replay.

The earliest and newest sources now point to a very precise common task: preserve phase, actual history, and compositional reference while using the minimum legal groups and messages to recover genuinely hidden information. This should be the shared next pass for geometry, protected-code, non-Abelian descent, compiler, entropy, observer, and memory lanes. No main/consolidated/original files modified.
