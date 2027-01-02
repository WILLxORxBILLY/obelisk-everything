# Exact reset can carry an arbitrarily long parity record

[Native program](issue.py) · [Native log](native.log) · [Exact matrix checks](check.py) · [Check log](check.log) · [Master XI assumptions](../../matching/COEFFICIENT.md#1-what-is-forced)

**Result.** One fixed contact has perfect calibration, identical tags, zero balance defect and one-call tracial replacement. Repeat it N times. With the outgoing records encoded in pairs, a joint filter on any strict subset of the 2N waste shares has zero influence on the payload, even relative to a spectator. One parity over all 2N can bias it maximally at half acceptance. All eight address bits can restore the entire input against the spectator. These are different continuations of the same source. Every delivered crossing can be exactly honest.

For a real pure input the 61,440 flat rays are precisely the minimizers of the worst balanced postselection bias. The value is 1/6. A stabilizer ray gives 1/2. The biases of 135 individual parity tests recover the variance of all 12,096 quaternionic splits.

## 1. Derive the missing distinction

Use [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190). Start with the 256 addresses of each issued table, the terminal readings and the question of address zero. [E](data/AccessE.obl) and [U](data/AccessU.obl) reissue the productions, comparisons and four positive turns 1,2,8,32 from XI. The host orders the terminal comparisons with grade 6 first and appends the four turned comparisons. At rank four the least unresolved pair is (0,6) in both charts. At each prefix of length r there are 2^r equal cells. At eight the zero address is forced. With linear questions fewer than eight leave a nonzero kernel. Dualizing the second panel against the first by the returned otherness table gives these actual axes.

| Chart | X | Z |
|---|---|---|
| E | 85,240,153,234 | 6,135,147,255 |
| U | 165,240,153,234 | 6,142,147,255 |

All 65,536 binary comparisons in each chart equal the hyperbolic pairing in these coordinates. The charge agrees on the eight original generators and thus everywhere by polarization. In the supplied signed representation take d=16 and V the eight-bit address space. For b=(j,i) use the representative J_b=Z^i X^j, where X shifts the four-bit label by j and Z multiplies by its dot-product sign with i. Independent word signs cancel in the conjugations and even tensor powers below. Put χ_a(b)=(−1)^B(a,b) for the comparison character.

For a fixed symmetric word a, the waste readings are 2N binary signs. Their joint comparison is the product of signs, computed by 2N−1 binary otherness operations with no paid product nodes. Deleting reading k leaves the least twin (0,2^k) for the even-parity question. The [three](data/Gate3.obl), [five](data/Gate5.obl) and [nine](data/Gate9.obl) register programs derive this by force and collision tests. The unrestricted count follows by flipping the missing bit. One sign of storage suffices for serial accumulation. A zero-bit summary cannot distinguish the signs. These are sufficiency and logical cost results. Executing comparison instruments is an additional grant.

## 2. The same calibrated contact

Take the fresh uniform visible label i, both programs identical and their processor the identity on the memory E. Set

    U |i⟩|x⟩ = (1/√d) Σ_j |j⟩ Z^i X^j |x⟩.

For two label columns i,k the inner product operator is the mean over j of X^j Z^(i+k) X^j, equal to I when i=k and zero otherwise. Thus U is unitary. With the uniform superposition e as clean hidden preparation, the output factors as e on the visible port and Z^i e on the hidden port. The visible clean test passes with certainty. This is the two-program contract with h=f=1 and ε=0. On service discard the visible port. For every input σ_ER, including arbitrary spectators R, the resulting state is I/d ⊗ σ_R by averaging all signed conjugations.

Now retain a copy of the **classical** label i and read the outgoing visible j in its computational basis. The pair b=(j,i) is uniform and independent of the incoming state. Conditional on b, the memory and spectator are in σ_b=(J_b⊗I)σ_ER(J_bᵀ⊗I). This is a random-unitary realization of depolarization. The old and new labels together supply the two halves of the address.

Encode this outgoing pair in two waste shares as the Bell state with unit vector |J_b⟩⟩/√d, the vectorization of the signed matrix. Keep the raw label copies, all preparation records and other bypasses **inaccessible** to the receiver. Each waste share alone is tracial. On the two shares J_a⊗J_a acts on this vector by χ_a(b). This follows by conjugating J_b by J_a. No sign convention for the vector matters.

Repeat the same contact N times with prescribed fresh labels, identity crossings and no return of the waste into the processor. The b's are independent uniform addresses. The net action is conjugation by J at their XOR, since scalar signs drop out. On W, the 2N waste shares, the operators J_a^(⊗2N) form an ordinary commuting group. Let Π_b project onto joint character χ_a(b). The product Bell basis shows that its rank is d^(2N−2). Grouping by the net address gives

    Ω_n(σ_ER) = d^(−2) Σ_b σ_b ⊗ Π_b/rank Π_b,     n=2N+1.

Indeed Π_b=d^(−2) Σ_a χ_a(b) J_a^(⊗2N). Expand σ_ER in the orthogonal signed word basis on E. Character orthogonality then replaces every J_a by J_a^(⊗n)/d^(n−1), retaining the same coefficient on R. This is precisely [Core XI's odd address permutation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md#L35-L49) applied to σ_ER with tracial auxiliaries. In particular actual repetition of this contact builds the entire higher-order state.

**Resource contract.** The same U can be implemented with four controlled Z gates between corresponding bits, four Hadamards on the label and four controlled X gates from the label to the memory, in that order. Per contact supply an XI label, this U, classical copying and visible measurement, and a fresh pair of 16-level waste registers. Four Hadamards and four controlled X gates prepare their Bell seed from eight clean bits in the computational basis. At most eight local X/Z gates set its address. A decoder can invert the Bell preparation, accumulate eight bits and apply the inverse net word to E. These costs use a supplied two-register gate library and physical routing. No claim of minimum F18 pulse cost or generation of that library by the register alone is made. Classical label copies and instruments need independent isolation and disposal. Mere possession of raw b already suffices for the attack. The Bell encoding adds the strong proper-subset privacy.

## 3. Exact complete selection profile

Assume the selector acts only on the specified waste, with no pre-existing side correlations beyond the displayed state. It can decline delivery or transmit the payload exactly. Thus every accepted live term is identity in [the Master XI wire test](../../matching/WIRE.md). A strict subset of W misses at least one factor in each nonidentity word. Tracing that factor kills it. Every such subset factors from ER, so every positive-probability selection using only that subset gives exactly I/d ⊗ σ_R. This also covers a branch whose effect is supported on a strict subset. A summary already computed from all shares is full access for this purpose.

For full access any quantum effect T reduces to numbers t_b=tr(TΠ_b)/rank Π_b in [0,1]. Conversely every such family is possible by a diagonal effect. Its probability is p=mean_b t_b. For p>0 the selected state is the mixture of σ_b with weights t_b/(d²p). Every component has the same R marginal. Trace distance to I/d ⊗ σ_R is bounded by total variation from the uniform address. Equality holds for a maximally entangled input because the σ_b are then orthogonal Bell rays.

If only r independent comparison signs of the net address are exposed, there are M=2^r equal cells. The cell probabilities after selection are bounded by 1/(Mp). For any prescribed p>0 the exact worst trace distance over inputs and such selectors is

    max over 0≤k≤M integral of [ min(1,k/(Mp)) − k/M ].

Indeed the total variation is the maximum excess over subsets of cells. The bound is attained by filling ⌊Mp⌋ cells completely, a possible fractional next one, then zeros, on the Bell input. At p=1/M the distance is 1−1/M. The full menu at p=1/256 attains **255/256**, with no faulty delivery. At half acceptance every nonzero rank attains 1/2. One may select on a skew word's even tensor power as well. Its unreferenced real marginal signal vanishes, while it still gives 1/2 against the spectator. This separates local geometry from complete memory.

### Recovery against selection

Allow L≥1 classical correction labels on acceptance and an arbitrary label-dependent channel on E. The selector may randomize from the available M cell outcomes. Exclude coherent side inputs to the correction. For prescribed probability p>0, the **maximum entanglement fidelity** to the identity on the normalized accepted channel and the **minimum half diamond error** are

    F_opt = min(M,L/p) / d²,        error_opt = 1 − F_opt.

For a fixed correction y put f_y(b) equal to the entanglement fidelity of its composition with conjugation by J_b on the tracial input. Then Σ_b f_y(b)=1. Indeed, averaging all d² inputs to the correction gives replacement by I/d, which after any trace-preserving correction has overlap 1/d² with the original Bell ray on output and reference. Let u_y(c) be the probability of accepting with label y on cell c, with Σ_y u_y(c)≤1. Since the total accepted weight in cell units is Mp, one gets

    p d² F = Σ_y Σ_b u_y(c(b)) f_y(b)
           ≤ Σ_y max_c u_y(c) ≤ min(L,Mp).

Choose min(L,M) distinct cells and correct one address per chosen cell by its inverse. If Mp is no larger than that cell count, accept on the chosen cells with common probability Mp/min(L,M). Otherwise accept all chosen cells and route the remaining accepted mass from other cells to an existing label. This attains equality. Corrected branches are signed conjugations. A Bell input distinguishes every residual nonidentity conjugation from identity perfectly. Convexity gives the matching upper bound on half diamond error. For any candidate correction, the Bell projector gives the lower bound 1−F.

Consequently exact unconditional recovery needs all eight independent syndromes and at least 256 labels, regardless of N. Eight bits of accumulated XOR attain it. With L=1 and p=1/M a single cell both attains worst conditional selection bias D=1−1/M and maximizes correction fidelity. **(1−D)F_opt=1/256** for these matched contracts. Here recovery is an alternate continuation granted a correction operation, whereas pure selection leaves the live wire untouched.

## 4. Exact unreferenced bias and the geometric extremum

Take a real unreferenced density σ and x_a=tr(J_a σ) for nonidentity symmetric grades a. Write α=max |x_a|. The selected state has traceless part

    Δ = (1/(dp)) Σ_a x_a t̂_a J_a,        t̂_a=mean_b χ_a(b)t_b.

Parseval gives Σ_{a≠0} t̂_a² ≤ p(1−p), since t_b²≤t_b. By trace orthogonality and the trace versus Hilbert–Schmidt norm inequality,

    T_selected = ‖Δ‖₁/2 ≤ (α/2) √((1−p)/p),
    p T_selected ≤ α/4.

Both bounds are sharp at p=1/2. A positive-parity selector for a gives t_b=(1+χ_a(b))/2 and selected state (I+x_a J_a)/d. Its trace distance Q_a=|x_a|/2 since J_a is an involution. Choose a maximizing |x_a|. This one parity competes with **all** quantum effects on W at half acceptance. At much lower acceptance, selecting one address with p=1/256 gives distance 15/16 for every pure input.

For a real pure ray, Σ x_a²=15 over the 135 grades. Substitution in [Master V's split moment](../../descent/ENTROPY.md) gives

    Σ_a Q_a² = 15/4,
    Var(t) = (16 Σ_a Q_a⁴ − 5/3)/54,
    (max Q_a)² ≥ 1/36 + (9/10) Var(t).

The inequality uses Σ Q_a⁴ ≤ (max Q_a)² Σ Q_a² and is sharp at both stabilizer and flat rays. The least possible worst half-acceptance distance equals 1/6. Equality requires every |x_a|=1/3 and conversely, exactly the flat orbit by the [peer classification](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d86d4614f8e997cd71b7040b6a6c8c600d117fcf/new/quaternionic-descent/FLAT.md). [Core XI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md#L64-L76) places these encoded rays at distance 5/8 from full separability. A fully separable stabilizer encoding has larger balanced bias 1/2. These extrema concern different tests. The moment identity requires separate preparations for incompatible settings and access to the real signed observables.

## 5. December parity on the same experiment

Read J_a on each waste share and on E. All proper moments vanish and the product moment is x_a, giving the [December noisy parity law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md#L9-L46) by Walsh inversion. The same waste comparison used for acceptance therefore realizes the old parameter |λ|=2Q_a. For flat inputs the optimal Wyner conditional-law support is **1+2^(n−1)** at every odd n≥3. To check the branch, at u=1−1/(2n) one has atanh(u)=log(4n−1)/2 < nu/2, since log(4n−1)<n−1/2 at n=3 and the right side subsequently grows faster. The binary deficit f(u)≥u²/2 in nats. Hence u atanh(u)−nf(u)<0 and the unique positive interior root a_n is larger than u. Thus a_n^n>1/2>1/3. The [historical optimizer theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md#L30-L54) applies. Exponential optimizing support for a conditional-independence model coexists with one running parity bit for selection. Even the one-shot common entropy has a separate optimization.

This construction uses standard Pauli averaging, Bell labels and environment-assisted correction. [Gregoratti and Werner, Proposition 2 and Example 2](https://arxiv.org/abs/quant-ph/0209025) give correction by a Kraus label when each Kraus operator is proportional to an isometry, including depolarization. Here the one-step Kraus operators are J_b/d. Section VI of that paper also distinguishes access to an actual realization with mixed environment. Our copying of the incident classical label is an explicit access grant. The specific joins here are the calibrated contact, its exact odd-register output at every horizon, the complete acceptance profile and the operational split-variance identity. No general priority or hardware claim is intended.

## Replay

Run `bash replay.sh /path/to/obelisk-lang` from this directory. Without an argument only the independent integer and rational checks run. The native reader reissues the XI controls, probes the new questions, commits its returned verdicts to generated programs and checks both polarities twice. The 88 judgments include historical reissues. [Exact checks](check.log) cover signed products, contact unitarity, every matrix unit of the reset, the three-address permutation on all supported Bell bras, both seed orbits under the 255 selectors, 9,216 acceptance profiles against all subset sizes and parity controls. The general N and extremal results are written proofs. Matrix verification takes polynomial time in d using explicit matrices, exponential in the number of address bits. The selection calculation needs O(M) rational candidate values or O(1) using the two integers bracketing Mp. The serial parity computation takes O(N) binary operations.

[Lean 4.36.0](Parity.lean) proves four rational components for the moment cap, variance price, joint bias and arbitrary subset bound. Replay with `lean -DwarningAsError=true Parity.lean | diff lean.log -`. The [axiom log](lean.log) reports only the standard three Lean axioms.
