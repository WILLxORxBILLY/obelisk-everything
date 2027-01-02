# Certifying a physical cut with one endpoint test

A device can pass every uninterrupted word test while exposing a completely mixed state on a specific intermediate wire. Inserting private Pauli words alone still permits a perfect simulation. On the actual signed Obelisk bank, **one terminal projection, with no intermediate measurement**, separates these possibilities for an arbitrary number of slots, even with unbounded finite quantum memory between calls.

| Hypothesis at even one specified cut | Sharp maximum terminal pass probability |
|---|---:|
| Carrier state independent of the input, including a replacement prepared with any hidden memory | 3/256 |
| Separable from the input reference in the real theory | 5/72 |
| Separable from the input reference in the complex theory | 151/2160 |
| Ideal process | 1 |

The hypotheses concern the exposed, aligned state as defined below. The bounds hold even if the apparatus keeps a perfect private copy of the missing information **instead of** transmitting it on that wire. A verifier implementing the trusted interventions and terminal measurement is required. This is a mathematical protocol and finite replay. The experiment has not been carried out on a physical source.

## 1. Formulation and the first collision

Apply [§4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) in the enactment layer. F12 cases are arbitrary finite-dimensional devices with n slots and an initialized private memory, on one fixed list of requested operations. The reading is an endpoint test scored under the declared distribution of challenges. The F14 target is replacement by the ideal process in **every** intervening strategy at those ports. Cost counts grade-changing turns, mask pulses, sampling and readout separately. Actual labels and comparisons come from [the original 32-word replay](NATIVE.md) and [the ten-case cancellation construction](CONCORDANCE.md). Channels, Bell pairs, private randomness, clocks and occurrence of a particular intervention are supplied outside the language.

At slot j the target is a known real rotation word Uⱼ on d=16, acting by a known signed permutation on Jₓ. The actual device supplies any isometry Vⱼ from system times prior memory to system times next memory. Include discarded registers and a purification of the fixed initial memory ξ. This covers noisy instruments with retained quantum or classical histories. Only the 16-dimensional carrier passes through each trusted intervention. Memory can bypass it. Each Vⱼ is fixed independently of the fresh challenge choices except through the available systems. In particular there is no challenge wire, timing cue, label-dependent leakage or test-mode flag into the device. The slot operations need not be identical, independent or Markovian.

Input half of Φ=Σᵢ |i,i⟩/4, retaining the other half. At each of the n−1 gaps, independently apply a trusted rotation word G. At the end project onto (I⊗W)Φ where W is the ideal composite including the **actual** interventions. This is one binary terminal test. One implementation applies the trusted inverse W followed by a Bell-basis read. An equivalent implementation uses the transpose of the inverse on the retained reference. Charge for this calibration and the input pair. The terminal test sees no memory.

**Collision.** In the two-slot case insert Jₓ just after U₁ and Jₓ⁻¹ just before U₂. With no intervention the answers coincide. With any intervention J_c they differ only by the scalar (−1)^B(c,x), invisible to this projector. This remains true if the device stores a uniform choice of x and uses it twice. Pauli averaging now replaces the exposed carrier by I/16, completely decorrelating it from the reference. The device can recover the data by using the retained label. A grade-changing intervention can break the collision. In [continuity.obl](continuity.obl) the histories 0,1 give equal comparison against 1 until the turn by 2. The native engine refutes both coverage and force of the changed response by the old response.

## 2. Exact terminal law for a quantum process with memory

At every gap use G=R J_c, where c is uniform on the 256 grades, independent of the rotation word R whose grade action is O. Write Tⱼ for the grade action of Uⱼ. All these maps are computable by the original turn compiler. Only conjugation matters here, so either scalar representative of J_c suffices. Define

    κ = max over x≠0,y of Pr[Ox=y].

Use the same distribution independently at each gap. Write p for the terminal pass probability. Define F by a different, hypothetical experiment. At every slot feed a fresh half of Φ and project the output and its partner onto the corresponding ideal pair. Keep the same device memory. F is the probability of **all** projections succeeding, or equivalently the normalized process Choi overlap with the pure product target. No such resets or intermediate measurements occur in the terminal experiment.

**Theorem.** For n≥2 the sharp comparison is

    F ≤ p ≤ F + κ(1−F).

For n=1 there is equality p=F. This allows a single terminal score to control the entire process tensor against the specified unitary sequence.

**Proof.** Expand the isometries in the orthonormal real grade basis, with normalized Hilbert–Schmidt inner product,

    Vⱼ = Σ_g (J_g Uⱼ) ⊗ Mⱼ,g,      Σ_g Mⱼ,g* Mⱼ,g = I.

The second identity follows by taking the normalized system partial trace of Vⱼ* Vⱼ. The expansion works over complex memory too. For each label string g put

    e_g = Mₙ,gₙ ⋯ M₁,g₁ ξ,       w_g=‖e_g‖².

These weights sum to one, and F=w₀ by the independent-pair definition. No premise of an underlying classical fault path was made.

Track the grade error relative to the ideal path. Its label just after slot j obeys

    x₁=g₁,       xⱼ = gⱼ + Tⱼ O_{j−1} x_{j−1}.

The error history contributes a sign times e_g and a final grade J_{xₙ} multiplying W on the left. The dependence of its sign on the masks is precisely the character

    (−1)^Σ_{j<n} B(cⱼ,xⱼ).

All section and ordering signs outside this character are fixed conditional on the O and their chosen representatives. The projector keeps exactly xₙ=0 by trace orthogonality. Among such paths the list of earlier xⱼ determines the full g recursively. Hence nondegeneracy and independent mask averaging kill every cross term even if all the memory vectors overlap. We get the exact **positive** formula

    p = Σ_g w_g Pr_O[xₙ=0].

A zero path passes. If the first nonzero g occurs last, it fails. Otherwise fix the later actions. To cancel at the endpoint, the action immediately after that first error must send one specified nonzero vector to one specified vector. This has probability ≤κ. For sharpness insert a deterministic pair of compensating errors on adjacent slots, choosing the second to cancel the most probable image, transported through the next ideal target. The process has F=0 and p=κ. Mix it with the ideal by a private flag for equality at every F. The lower bound is attained by a terminal error.

**Randomness qualification.** No competing distribution of the same grade depth, even with correlations between gaps or a different choice of signed representatives, can avoid the two-error lower bound from the worst single-gap transition probability. The positive proof above does use independent choices and masks. The timing or identity of the external challenges cannot be leaked as a separate control input.

## 3. Optimal cost curve of the random intervention

Price at most k native transvections in the grade-changing part of an intervention, addressing any of the 120 produced actors. Additional grade-trivial masks are priced separately. Here are the exact minima for κ. The brackets are **chronological actor lists**. In each draw conjugate the indicated list by a uniform element of the generated grade group. This just relabels all the actors by a known permutation and need not enact the conjugator.

| k | Minimum κ | Representative lists, with relative weights |
|---:|---:|---|
| 0 | 1 | empty |
| 1 | 8/15 | [224] |
| 2 | 4/15 | [68,2] |
| 3 | 2/15 | [140,176,64] |
| 4 | 1/17 | 8 × [203,78,230,202] and 9 × [207,113,48,104] |
| 5 | 7/255 | 6 × [97,232,116,209,229] and 11 × [49,94,5,200,103] |
| 6 | 1/85 | 5 × [68,76,104,197,34,113] and 12 × [218,197,97,42,138,68] |
| ≥7 | 1/120 | equal weights [140,43,211,162,141,157,64] and [68,110,187,142,124,157] |

**Lower bounds.** Every charged x has just 120 possible images. A product of k turns fixes pointwise the common orthogonal of its actors. Its number of nonzero fixed points is at least 2^(8−k)−1 for k≤8, so κ≥(2^(8−k)−1)/255. For k≤3 sharpen this by counting charged fixed points. The actor span of rank r has m charged directions, with m at least 0,1,2,4 for r=0,1,2,3. For r=3 either a hot basis pair adds its charged sum, or a silent triple adds its charged total. Fourier expansion of the orthogonal-subspace indicator gives the charged fixed-point lower bound

    [120 + 8(2m−(2^r−1))] / 2^r.

Indeed summing (−1)^B(x,a) over all charged x gives +8 for charged a, −8 for nonzero singular a by translating the plus-form Gauss sum. The resulting minima are 120,64,32,16. Divide by 120.

**Attainment.** The original eight actions have exactly three orbits on ordered pairs of nonzero grades of any one type, distinguished by equality, hit and distinct silence. [Replay](continuity.py) traverses all six directly. For each word count fixed and hit entries on the 120 charged and 135 nonzero singular inputs respectively. The residual entries give distinct silence. Divide the three counts by 120·(1,56,63) and 135·(1,64,70) componentwise. This gives every individual transition probability under uniform conjugation. The verified maxima are in the table. For a concrete sampler one may equally conjugate by the full q-isometry group. The six pair orbits cannot enlarge as the classifications are invariant. Map the four ordered hyperbolic pairs of [calibration.py](calibration.py) to a uniform hyperbolic frame. At each step choose a uniform remaining nonzero singular vector and a uniform remaining singular partner hitting it. Continue in the perpendicular complement. The choice counts in dimensions 8,6,4,2 are (135,64), (35,16), (9,4), (2,1). Each complement stays plus-type, so every full frame has equal probability. Linear extension is the unique isometry. The code for one such intervention is trial(rng) in [continuity.py](continuity.py). Its fixed-seed examples are reproducible fixtures. A physical random choice must actually be independent of the device. Sampling and the random bits are extra resources.

The last two representatives have respective (charged fixed, singular fixed, charged hit, singular hit) counts

    (1,0,56,72),       (1,2,56,56).

Their mixture sends **each** nonzero x uniformly over its whole type. Thus the two-orbit averaging of an orthogonal second moment is achieved with exactly 6.5 grade turns in expectation. This expected count is also minimal for exact uniformity on both types. The mean fixed count must be two and the fixed count at depth k is always ≥15−2k, by checking the integer depths through seven and using nonnegativity thereafter. The separate mask needs eight uniform bits. A charged mask uses R_c², a nonzero singular mask uses two such squares since charged pair sums exhaust V, and zero needs none. This adds at most four positive pulses. These are logical pulse costs. A physically private implementation must also hide scheduling and all challenge-dependent records from the device.

## 4. Locating a real interruption

Use the last, orbit-uniform design. For any fixed cut j<n define ρⱼ on retained reference and exposed carrier just before the intervention. For analysis align the ideal prefix to identity by applying its complex conjugate on the reference after each realized prefix, trace out the private memory and average the aligned states. This is a mathematical definition, with no measurement at the cut. Let a be the Φ fidelity, c the mass on the antisymmetric subspace, and s=1−a−c.

Then simultaneously at **every** cut

    p ≤ a + c/120 + s/135 = (1072a + c + 8)/1080.

Indeed the Bell vectors (I⊗Jₓ)Φ for charged x form an orthonormal basis of the antisymmetric subspace. The other nonconstant ones give the complement of Φ inside the symmetric space. The same mask averaging as in §2 computes each of these three masses by summing path weights whose xⱼ has the corresponding type. Summing over future errors preserves these masses by isometry. Conditional on a fixed label string, earlier actions and later actions, the j-th action must send xⱼ to a prescribed value. The three type bounds follow. In particular a≥(120p−1)/119 for every cut.

* **No causal return from the intervention.** If the final joint output is independent of the current mask conditional on all other challenges, the target runs through an orthonormal basis of 256 Bell states. Mean success is exactly 1/256. A carrier replacement need not imply this stronger independence.
* **Replacement.** For ρⱼ=I/16⊗σ the masses are a=1/256, c=120/256, s=135/256. This gives 3/256. The condition holds in particular when for every preceding challenge list the entire exposed channel is a replacement, including one entangled with the apparatus memory. The reference must be retained and isolated.
* **Complex separability.** On a product u⊗v of unit vectors, a=|uᵀv|²/16≤1/16 and c=(1−|u* v|²)/2≤1/2 by exchange. The bounds extend by convexity. The maximum is 151/2160.
* **Real separability.** In the real convex hull of real products the stronger identity 2c+16a=1 holds. The maximum is 5/72. This smaller ceiling requires a real separability premise. A violation by itself would not establish the scalar field of a physical system.

**Sharp constructions.** Choose the ideal prefix, inject Jₓ just before the named intervention and store x in private memory. After the intervention insert Jₓ⁻¹ before the next ideal slot and continue ideally. The pass probabilities conditional on x are exactly 1,1/120,1/135 by the return condition Ox=x. With x uniform on V this is the replacement example. To realize the two separable maxima, take x uniform in one of the following Lagrangians, in the same masks as [the real chart](calibration.py).

| Generators | Charged elements | Pass |
|---|---:|---:|
| 6,9,105,151 | 0 | 5/72 |
| 6+33,9,105,151 with binary addition | 8 | 151/2160 |

The commuting grade words on each such space dephase a complete joint eigenbasis. To see completeness, rephase charged generators by i in the second case. Multiplying the four spectral projectors gives trace one for each choice since the grades are independent. Averaging their characters kills every off-diagonal matrix unit in this basis. Thus this is a measure-and-prepare channel, real for the first row and complex for the second. The orbit-uniform intervention is also minimax against each of these three replacement or separability models among grade-permuting interventions. For any proposed distribution the apparatus can retain x and undo its **most probable** image y instead, attaining at least the table entries by pigeonhole. A deterministic Pauli error cancels exactly when Ox=y, up to an endpoint scalar.

The cut bounds concern the distribution actually tested. For repeated trials with fresh choices conditional on the past, if in every trial at least one fixed-in-advance cut satisfies a given null conditional on the past, the chance of r consecutive passes is at most the corresponding ceiling to power r. This uses conditional multiplication, with no i.i.d. device premise. A single successful trial does not determine which individual history was used. No proof for a test distribution automatically transfers to a device allowed to recognize an audit.

## 5. Why this controls reuse beyond the scored runs

Keep the fixed n-slot device, memory initialization and target schedule. Take any strategy through those ports, including arbitrary spectator systems, coherent feedback, ancillas and intermediate measurements with feed-forward, dilated to isometries. It may use interventions never sampled above, including identity at all gaps. Do not give it access to the apparatus's private memory. Let D be trace distance (half trace norm) between its actual and ideal final accessible states. Then

    D ≤ min(1, √(16 n (1−F))) ≤ min(1, √(16 n · 120(1−p)/119)).

This conclusion concerns an **ensemble success probability** p, not its observed frequency without a statistical bound. For independent trials use a lower confidence bound on p, for example sample mean minus √(ln(1/α)/(2N)) for N trials and failure probability α.

**Proof.** Define unnormalized memory vectors ξ₀=ξ and ξⱼ=Mⱼ,₀ ξⱼ₋₁. Let dⱼ=‖ξⱼ₋₁‖²−‖ξⱼ‖². The slot error map on a data input v,

    v ↦ Vⱼ(v⊗ξⱼ₋₁) − (Uⱼ v)⊗ξⱼ,

has squared Hilbert–Schmidt norm 16 dⱼ by grade orthogonality. Its operator norm, also after adjoining a spectator identity, is at most 4√dⱼ. Telescope replacing earlier slots by these ideal products and keeping later slots actual. The ideal strategy stays independent of ξⱼ. The vector distance to the ideal pure strategy output tensored with ξₙ is at most 4Σ√dⱼ ≤ 4√(n(1−F)). Project orthogonally to the ideal strategy-output line tensored with the full memory. The norm there bounds the accessible trace distance by purification and contractivity. This proves the estimate without dividing by small success probabilities.

The √n deterioration at fixed small joint loss cannot in general be dropped. Place a small common coherent error exp(θJ₁) after each slot, and let the intervening strategy undo the known ideal operations before the next use (also compensate the first target on input). The ideal service is then identity and the Bell input distinguishes with distance |sin(nθ)|, while F=cos(θ)^(2n). As nθ tends to zero, 1−F is asymptotic to nθ² and 1−p lies between (119/120)(1−F) and 1−F. Continuous error angles are allowed device faults, not additional nominal bank generators.

**Signed extension.** The terminal projector alone is blind to a scalar on a whole word. If a phase-calibrated route against the ideal word is also supplied, with reference memory output ζ fixed and independent of all challenges, measure the mean route X bias A. Averaging the masks in the **amplitude** retains only the path with all xⱼ=0, so A=Re⟨ζ,ξₙ⟩. The same proof now bounds vector error under reuse relative to that fixed reference by

    4√(n(1−F)) + √(1+F−2A) ≤ √((16n+1)·2(1−A)).

The second step uses Cauchy–Schwarz. This extra test can see an accumulated scalar or a residual path record. Even it cannot allocate invisible phases to individual slots, since opposite scalar changes on two slots cancel. To resolve individual physical signs requires further coherent cuts or the [one-letter comparison](BYPASS.md).

## 6. Scope and reproduction

The tested carrier must actually be inside the designated intervention boundary. A controller that knows the challenge and can apply an identical transformation on a separate device can let the intended carrier go idle and still pass. Even with protected interventions, a realization may swap its working state onto fresh internal bearers and back before each exposed cut, yielding the identical entire process. This proves a residual impossibility for literal identity of an unobserved material bearer. [Source Continuity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3301c195d42ec1182eed06be04000df275b70c92/new/source-continuity/README.md) already gives a rank-two carrier collision for classical operations. Here the positive theorem tests coherence at exposed ports against arbitrary hidden memory. Neither this criterion nor the detached counterexamples identify spin with physical parity or validate a historical occurrence.

If the complete implemented tester differs from the calibrated tester by at most τ in acceptance probability uniformly over devices, add τ to the null ceilings and subtract τ from any lower confidence bound used for p. A sufficient condition is a sum of half-diamond distances ≤τ on the trusted preparation, intervention and readout maps, including their environment interfaces, by telescoping. Calibration of only a public grade action supplies no such guarantee.

**Relationship to the other test.** [The one-route circuit](CIRCUIT.md) uses coherent controlled pre- and post-operations at slots. Its process Choi F is the same invariant as in §2. Moving the error labels from before to after each ideal word merely permutes and rephases them, fixing 0. Thus its rejection rate also controls **all adaptive use** by §5. For instance the charged-probe loss ℓ in that test gives D≤4√(15nℓ/7). The test here needs no coherent command superposition for the channel conclusion. It does require the entangled input, inaccessible reference, interposed rotations and final projector.

**Prior work.** The process framework is standard [quantum networks and combs](https://arxiv.org/abs/0904.4483). Compare [Kam et al., spatiotemporal Pauli processes](https://arxiv.org/abs/2603.05474) on multi-time Pauli twirling of non-Markovian errors, and [real randomized benchmarking](https://arxiv.org/abs/1801.06121) on the real Clifford orthogonal design. This proof uses the two-orbit structure rather than a complex unitary-design assumption. The claimed contributions concern the terminal-to-process inequality, the native depth frontier, the interruption ceilings and the adaptive-use estimate for this precise model. No priority claim for the general twirling method is intended.

**Replay from this directory**

```sh
lean Continuity.lean
python3 -B continuity.py "$OBELISK_LANG"
```

[Continuity.lean](Continuity.lean) checks the balanced counts, depth obstruction and integer inequalities for the ceilings with Lean 4.36.0 and Std. The displayed proofs apply to real masses by the same linear inequalities. [continuity.py](continuity.py) checks and uses the original compiled bank, verifies the bytes and responses of [continuity.obl](continuity.obl) and checks the count tables, extremizers and 64 schedules. The two-slot coherence example uses first (I+J₁⊗X)/√2 then, after one masked random turn, (I−J₁⊗X)/√2 on one shared memory bit initialized to zero. These errors can be placed immediately after and before the respective ideal operations. The two all-zero-endgrade amplitudes can interfere on the same memory. Their average gives p=(1+8/15)/4=23/60 over 30,720 settings, with F=1/4. [Expected log](continuity.log). General Hilbert-space proofs, statistical modeling and the identification of any actual port remain outside these finite checks.
