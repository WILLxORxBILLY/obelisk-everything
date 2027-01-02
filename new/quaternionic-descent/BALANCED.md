# Where did the minus come from?

[Master V](https://github.com/WILLxORxBILLY/obelisk-everything/blob/95b28fe532c25503d819dfaa448a8ebc7f8a836a/new/master-unification/descent/source/SOURCE.md) exhibits two orders of six positive pulses with opposite products. A device ignoring every pulse can write that final minus directly. Here is a way to test the process **at the source sockets** using the same two active histories, one private rebit and one binary readout. The device may move the route, damage the data and communicate across all six slots by arbitrary quantum memory.

In the three-call version every verifier gate is **independent of the source command**. Write χ for the mean of a ±1 score. The bit success probability is (1+χ)/2.

| Model | Three doubles | Six individually occupied slots |
|---|---:|---:|
| Intended coherent pulses with any stable per-actor scalar | 1 | 1 |
| Write a route minus directly, do nothing to data | 0 | −1/64 |
| Any operations on route and private memory only | 0 | at most 1/64 |
| No causal effect of a fresh uniform command on the entire slotted device | at most 1/6720, sharp | at most 1213/71680 |
| One specified slot has identity data action on both routes, everything else unrestricted | 0 | at most 1/2 |

These are predictions under the stated isolation assumptions. No hardware data are assumed.

## 1. Formulate the collision and supply the intervention

Use [the literal 32 words, Rust production and sign transport](NATIVE.md) and [the original ten cancellation cases](CONCORDANCE.md). Apply [the algorithm](../../algorithm-20261223/ALGORITHM.md) again with cases now the *physical processes*. The fully occupied history and a route-only operation collide under the endpoint reading. The added input is an identified route and data socket between successive calls. A software address alone does not supply it.

Pick a uniform ordered native hit (a,b), produce c=a+b, and use the words

    r=0   a a b b c c           r=1   a a c c b b .

Each of the 120 produced a has 56 hot b. The six-pulse targets are Uⱼᵣ=Rₓ=(I+Jₓ)/√2 and the three-call targets are Uⱼᵣ=Jₓ. In either case the ordered products W₀,W₁ are opposite scalars because Jₐ,Jᵦ anticommute, Jₐ²=Jᵦ²=−I and J_c=±JₐJᵦ. Any stable per-actor phase multiplies both products equally.

Send the command **only via the proposed source**. The apparatus receives four data wires and an active route r. It supplies arbitrary isometries Vⱼ on these five wires plus private memory, including history-dependent controls and retained environments. Fix the command and prior history when defining those maps. Tester choices are private, without hints through timing, gate records or other access. The device may infer what it can from the five wires. A sixth, private two-state system never enters a slot. Prepare route plus, arbitrary data independent of the device and private rebit zero. Mixed data and a spectator are allowed.

At every slot independently choose two uniform 8-bit grades v₀,v₁ and uniform m in {0,1,2,3}. Before the slot apply J_{vᵣ} on data and L^(mr) on the private rebit, controlled by the route, with L=XZ and L²=−I. After the slot apply L^(−mr) on the private rebit and

    Uⱼᵣ J_{vᵣ}† Uⱼᵣ†

on data, controlled by the **outgoing** route. For a single positive pulse this is the inverse native signed turn of the grade, including its central bit. Compilation uses only controlled grade words. No trusted copy of a positive source pulse is needed. A complex implementation can substitute a random fourth-root phase on the route and its inverse for the private rebit.

For a double the inverse is J_{vᵣ}† times (−1)^B(xᵣ,vᵣ). **Omit these signs** to make the verifier independent of the command. This changes the phase of histories that flip routes. The proof removes all those terms anyway. Score the final route X reading by

    Y = −X · (−1)^Σ B(xⱼᵣ,vⱼᵣ).

For the six individually corrected calls use Y=−X. In the paired protocol the verifier can seal all settings and raw readings before the scorer receives the command. This costs 54 screening bits plus a uniform ordered hit. The individual protocol costs 108 screening bits. Neither needs Bell pairs, a calibrated idle arm, inverse device calls or intermediate measurements. Hiding exposure times, controlling grades, initializing a reference and collecting reliable bits cost extra.

## 2. Exact cross term, including malicious changes of route

Write Vⱼ,rs for the r,s block, with s incoming. Let τ be the data partial trace divided by 16, leaving a rectangular memory operator. Define

    Aⱼᵣ = τ[(Uⱼᵣ† ⊗ I)Vⱼ,rr],       eᵣ = Aₙᵣ ⋯ A₁ᵣ ξ,

where ξ purifies the initial memory. Each A is contractive by projection of the map on a normalized Bell pair. Put Fᵣ=‖eᵣ‖². Then

    χ = E Y = Re ⟨e₀,e₁⟩,          2(1−χ) = (1−F₀)+(1−F₁)+‖e₀−e₁‖².      (1)

**Proof.** Expand the terminal off-diagonal route element in two histories with route differences δⱼ in {−1,0,1} just after call j. Fix δₙ=1. Tracing the private rebit gives the matrix element in zero of a single power of L with exponent ±Σ mⱼ(δⱼ₋₁−δⱼ). All powers commute and no slot touches that bit. For k=±1,±2 the average of L^(mk) is zero. Only constant δ=1 survives. This forces opposite, unchanging routes for the entire pair of histories. The private rebit can be reused. A sign alone would let k=±2 survive.

On these histories the masks are independent even across the two sides of the inner product. In arm r the mean slot map is

    Uⱼᵣ E_v [J_v† (Uⱼᵣ† Vⱼ,rr) J_v] = Uⱼᵣ ⊗ Aⱼᵣ .

Conjugating grade g multiplies it by the literal comparison character (−1)^B(v,g), whose sum vanishes unless g=0. For the omitted double signs the classical multiplier restores this expression on the surviving terms. Independence permits products of means even with a shared memory. W₁† W₀=−I, plus preparation and X readout give (1). No premise of classical faults enters. ∎

**Occurrence implication.** At χ=1 each norm loss vanishes. On each reached arm memory ξⱼ₋₁,ᵣ every input t therefore satisfies

    Vⱼ (|r⟩ t ξⱼ₋₁,ᵣ) = |r⟩ Uⱼᵣ t ξⱼ,ᵣ,        ξⱼ,ᵣ=Aⱼᵣ ξⱼ₋₁,ᵣ.

This follows by orthogonal projection in normalized Hilbert–Schmidt norm, including the wrong-route component. The last memories agree exactly. Intermediate coherent route records can differ. One can insert a scalar on one arm at one slot and undo it later. Individual absolute phases remain unidentified.

For arm r, the sum of squared normalized Hilbert–Schmidt residuals equals 1−Fᵣ. Telescope against any sequence of data operations, even with spectator feedback, preserving each route and making no private memory accesses. The vector error from that arm's ideal strategy times eᵣ is at most 4√(n(1−Fᵣ)) by the operator norm bound and Cauchy–Schwarz. For a superposition use Cauchy–Schwarz on the two branch weights. Replacing both eᵣ by their midpoint adds at most ‖e₀−e₁‖/2 by orthogonality of the ideal arms. Project away the ideal output tensored with arbitrary memory and use purification as in [Continuity §5](CONTINUITY.md). Accessible trace distance is at most

    min(1, √((16n+1/4)·2(1−χ))).

This covers the undisturbed continuation under the same controls. [BRACKET](BRACKET.md) handles arbitrary mixing of the two paths halfway through at the price of calibrated targets.

**Controls.** An identity-data slot has diagonal coefficients τ(U†) times contractions. This factor is zero for a double and 1/√2 for a single. Multiply over missed slots. Direct route Z flips the correlation. Orthogonal unerasable records kill it. A perfect pass on one shot does not identify its individual history.

## 3. A blind source test with sharp information cost

Let H be the fresh uniform ordered hit, N=6720. For an arbitrary fixed physical process, consider **all commands as possible targets** while holding the actual maps fixed. The following argument also applies when the actual process depends on H. Feed fresh Bell halves in all slots in a hypothetical experiment. Fix the input route at r each time, keep the emitted route and ask for r on all outputs. On this subspace the vector of outputs, partners and memory has norm at most one. Its projection onto the vectorized product of the ideal slot operators for command h gives precisely eᵣ(h). Use the equally weighted classical mixture of the two **fixed-input-arm data Choi states**, retaining the arm label and all output routes. This normalized ensemble includes unsuccessful route outputs. It differs from the ordinary full-port Choi input, which also probes changing routes. A device can behave arbitrarily there. It need never run during screening.

**Doubles.** For either arm the N triple products are pairwise orthogonal as *tensor products* of the three grade vectors. Even though all uninterrupted ordinary products are scalars, any two distinct triples differ in at least one of the three slots. Bessel and (1) give the simultaneous constraint for any fixed apparatus

    Σ_h |χ(h)| ≤ Σ_h (F₀(h)+F₁(h))/2 ≤ 1.                              (2)

This caps the mean at 1/N under no effect of H, even with stored entanglement. A device programmed to one triple and its companion attains equality. The mask statistic is just one character on two profiles. Write vⱼᵣ for the masks of the three doubles. The exponent reduces by native composition to

    B(a, v₁₀+v₁₁+v₃₀+v₂₁) + B(b, v₂₀+v₃₁+v₃₀+v₂₁).

The two arguments are independent and uniform. Thus every advertised source has a distinct score function. The much stronger simultaneous bound (2) uses the location of interventions and the five-wire quantum interface. Orthogonality of classical parities alone gives only a squared-sum bound.

**Information forced into the process.** When the process actually depends on H, choose a random arm, prepare it as above and measure the orthogonal triple projectors. Guess arbitrarily on failure. This fixed decoder has success at least the observed population χ averaged over H. Hence the best probability of guessing H from the *ensemble of fixed-input-arm data Choi states with recorded arm* is at least χ. This is a counterfactual input experiment, not information obtained from the one-bit transcript. With e=1−χ and χ≥1/N, Fano and data processing give at least

    log₂ N − h₂(e) − e log₂(N−1)

bits of mutual information between H and that ensemble (h₂ is binary entropy). Indeed the decoder error flag costs at most h₂ and there are at most N−1 alternatives on error. At χ=1 the demand is log₂6720 ≈ 12.714 bits.

If the sole influence of H on the device is an M-valued classical message, then χ≤min(1,M/N). A code sending M distinguished labels and reusing one reply on the others attains this. The same bound holds for an M-dimensional quantum program supplied before the slots, **without** prior side information correlated with it. Pull the decoder POVM back to the program and sum tr(E_h ρ_h)≤tr(E_h). Orthogonal programs attain equality. Thirteen classical bits or thirteen unassisted qubits are necessary for perfection. With prior entanglement the unassisted statement fails. For a single transmitted M-dimensional system A with fixed receiver marginal ρ_B one has ρ_AB^h ≤ M I_A ⊗ ρ_B by pinching the M diagonal blocks and bounding each by their sum. Thus χ≤min(1,M²/N), attainable in complex theory by dense coding. Seven transmitted qubits then suffice and are necessary in this one-message model. These bounds describe alternative supply models, not a measured size of the Obelisk device.

**Single pulses.** Two distinct normalized pulse vectors have inner product 1/2. For one scheduled triple there are 3·55 others sharing exactly one same-position letter and 6554 sharing none. Two shared letters force the third by production. The six-slot Gram row sum is therefore 1+165/16+6554/64. The nonnegative constant row sum is the top eigenvalue, also the norm of the frame operator. Replace Bessel's unit bound in (2) by this number. Division by 6720 gives 1213/71680. This is an upper bound. An idle device already gets 1/64. Thus grouping trades internal resolution for an orthogonal, verifier-independent command test.

## 4. What is identified

A violation of (2) in the uniform experiment forces an influence from the command into the tested process under the isolation model. A device silently given H by another wire can answer perfectly with the named source absent. Even under perfect isolation a different microscopic implementation inside a socket can supply the exact same controlled maps. No continuation at those sockets distinguishes it. The doubled test can be implemented with one direct grade gate in place of two pulses. To test that distinction place the individual brackets too, and require the same apparatus if using the two conclusions jointly. A recognizable test mode limits every inference to that mode.

[Circuits](BALANCED-CIRCUIT.md) · [native checks](balanced.py) · [finite Lean checks](Balanced.lean) · [statistical interpretation and physical checklist](OCCURRENCE.md).
