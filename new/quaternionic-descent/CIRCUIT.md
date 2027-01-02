# A five-qubit test of the physical pulse slots

**An exact endpoint can hide individual pulses with zero process fidelity.** Use the original four data wires and **one reused route qubit**, physically admit interventions immediately before and after each addressed slot, and collect a single final bit. A word of any length has the following loss bound in the ideal tester:

    (7/15)(1−F) ≤ Pr[1] ≤ (8/15)(1−F).

F is the squared overlap of the normalized many-time Choi state with the ideal word's *separate* slots. It can be zero when the ordinary endpoint channel is perfect. Both constants are sharp. The lower constant is minimax over all joint distributions of charged check grades in this protocol. The unknown operations can share arbitrary quantum memory. The apparatus need never coherently switch an unknown gate on and off. Each tested slot is traversed exactly once on both branches.

This test addresses **which operation occupied an accessible cut**. A second, blinded command intervention tests a causal dependence that one can fake by supplying the correct label to a terminal simulator. Together these tests still cannot exclude a replacement implementing the identical intervened process inside every admitted cut.

The [seven OpenQASM fixtures](circuit-fixtures/) and [integer simulator](circuit.py) are executable specifications. [Results](circuit.log) are mathematical replay only. There are no acquired hardware shots here.

## 1. A blind challenge on a physical pulse pair

Run [cold](circuit-fixtures/cold.qasm) or [hot](circuit-fixtures/hot.qasm). Start the route qubit in |+⟩. Independently choose a fresh fair bit b. Send actor x=1 or 7 according to b **only** to the addressed source. The same physical site must perform two consecutive positive pulses on the four data wires. Use p=39 in the trusted apparatus. Put J_p before the pair on route 1, after it on route 0. Then measure the route in X. With R_x=(I+J_x)/√2, the two arms implement J_p J_x and J_x J_p. The native comparison gives B(1,39)=0 and B(7,39)=1. The resulting bit is b for every incoming state, including data entangled with a spectator. This implements the balanced comparison in [BYPASS](BYPASS.md), using compiled controlled J_p with one fixed hardware order.

For a detached model in which the preregistered readout has no dependence on the fresh b conditional on the previous history, the success probability is at most 1/2, even with adaptive memory. A constant answer attains equality. This is a test of dependence under intervention. An independently informed output device can write b directly. A source can also convey the bit by a wrong operation. To see the problem physically, remove the two source pulses and apply a route Z iff b=1. This passes the blind comparison perfectly with identity action on data. The blind test needs a genuine exclusion of that wire and of label-dependent timing, routing, postselection or shared control electronics that could play the same role.

In [record](circuit-fixtures/record.qasm), a sixth qubit copies the path. The fringe disappears exactly. More generally an initially pure path marker with final branch states e₀,e₁ multiplies the bias by Re⟨e₀,e₁⟩. For example, with an ideal pulse and a stable unknown extra route phase φ the mean success becomes (1+cos φ)/2. A scalar phase common to both arms on a fixed command is unobservable. The phase of a physical path reference must still be tested.

## 2. Intervene inside the word

**Interface.** The tester supplies fresh data independent of the device's initial environment and a private route in |+⟩. The source acts on the four data wires and its own memory only. Each slot i has a fixed target R_i=R_{a_i} and a potentially different actual isometry U_i on data plus memory. Purify the initial memory and retain all formerly discarded registers. The U_i may process that memory and all incoming data, including the actual effects of the probes. They cannot also read the tester's settings, route or private drive records. Require this separation conditional on the preceding history. The tested process includes the socket boundaries. With information flowing around these boundaries one would test a different object.

Write W_i(b)=J_{v_i} J_{s_i}^b. For each slot choose a baseline v_i uniformly from all 256 grades and a probe s_i uniformly from the 120 produced actors, independently over slots. The baseline is a trusted grade word implemented by the tester. On route b apply

    W_i(b)  →  U_i  →  R_i W_i(b)† R_i†.

Only the middle operation is unknown. The last operation compiles to a signed controlled grade and an unconditional grade by the F18 transport table. It needs neither a trusted implementation of R_i nor an inverse call to U_i. It does need a fixed route sign convention. Use the **same** route b throughout. Measure X once after the last slot, with bit one denoting loss. Every word and every choice of the private settings has zero loss in the ideal realization.

### Why one measured bit suffices

Use the real grade basis orthonormal for normalized trace, also an orthonormal complex matrix basis after scalar extension. Write

    U_i = Σ_g (R_i J_g) ⊗ E_{i,g}.

This expansion is unique, including for rectangular memory maps. The normalized partial trace of U_i†U_i gives Σ_g E_{i,g}† E_{i,g}=I. For a history h=(g₁,…,g_n) put

    e_h=E_{n,g_n}⋯E_{1,g₁}e_initial,         p_h=‖e_h‖²,
    D_h=(R_n J_{g_n})⋯(R₁ J_{g₁}).

Thus Σ_h p_h=1. The normalized Choi state of the slots is defined operationally by feeding half of a fresh dimension-16 maximally entangled pair through each successive slot, storing that output and its reference, and tracing out the common memory at the end. A purification has coefficients e_h on the product of normalized vectorizations of R_i J_{g_i}. They form an orthonormal basis. Consequently the fidelity with the ideal pure product is F=p_0. This definition uses independent fresh systems to specify F. The five-wire circuit estimates it without keeping those systems.

For an arbitrary purified input ψ the branch output equals

    Σ_h (−1)^[Σ_i B(v_i+b s_i,g_i)] D_h ψ ⊗ e_h.

This follows by conjugating J_g through W_i(b). In the branch overlap, distinct histories h,k acquire a relative sign whose average over v is zero. At a differing slot translate v_i by a grade pairing to one with g_i(h)+g_i(k). Nondegeneracy supplies the grade. The diagonal terms are just p_h since D_h is unitary. Hence

    1−2 Pr[1] = Σ_h p_h ∏_i λ(g_i),
    λ(g) = average_s (−1)^B(s,g).

For uniform charged s the [native mask counts](circuit.log) give λ(0)=1, λ(charged)=1/15 and λ(nonzero singular)=−1/15. Indeed 56 charged probes hit a charged fault and 64 hit a nonzero singular one. For nontrivial h the product is bounded in magnitude by 1/15. This proves the two-sided inequality. Purely one-slot charged and singular errors attain the two ends. For **any** joint law of charged s, even correlated across slots, a uniformly chosen charged error at a fixed slot is detected with mean 56/120 by double counting. Some such error therefore has detection probability ≤7/15. This proves the minimax claim within the stated choice of probes.

If controls allow any grade as the *coherent* probe, uniform s in Vⁿ gives F=1−2 Pr[1] exactly. Omitting the all-zero tuple gives the sharper exact equality Pr[1]=(1−F)·256ⁿ/(2(256ⁿ−1)). This coefficient is again minimax by averaging over all nonzero histories. The fixture generator uses the more restricted charged menu.

### Locating a defect and measuring its type

If the trusted tester can control arbitrary grades, set s=0 everywhere except at the slot under investigation. Retain every random baseline. Measure the bias U for a uniformly random grade at that slot and C for a uniformly random charged grade. Write p₀,p_c,p_s for that slot's marginal Choi weights on zero, charged and nonzero singular grades. Orthogonality and the two native counts immediately give

    p₀ = U,       p_c = (1−U+15(C−U))/2,       p_s = (1−U−15(C−U))/2.

Thus 2n mean values resolve every location by type with the same five wires even when errors are correlated. They are diagonal masses in the specified expansion. A coherent error need never have sampled an actual classical history. In the cancellation example even the fixed probes (2,0) and (0,2) independently detect the two wrong slots with certainty. Replay verifies both and the marginal inversion on each basis fault. Estimating a difference from noisy data incurs the displayed factor 15.

More information is available if exact expectations are affordable. In each slot independently mix three probe menus with probabilities a,b,1−a−b, for identity, uniform charged and uniform full grades respectively. In the visibility formula a charged fault now contributes x=a+b/15 and a nonzero singular fault contributes y=a−b/15. The measured bias is the ordinary polynomial

    Σ_{j+k≤n} P(j charged faults, k nonzero singular faults) x^j y^k.

It recovers the **joint weight distribution** with (n+1)(n+2)/2 ideal means. For n>0 take a=i/n, b=j/n on the nonnegative integer triangle i+j≤n. The transformation is invertible. A degree ≤n difference vanishing at all nodes vanishes on the whole first row by univariate interpolation. Divide by the first row's linear factor and repeat on each next row. This proves uniqueness. The number of settings is polynomial, with no guarantee of polynomial shot count for stable inversion. No such extra menus are required for the original charged bound.

### Omission and cancellation

If some slot physically acts as identity on the data, tensored with a memory isometry, its zero-error coefficient is 1/√2 times that isometry since tr(R_i)=16/√2. Every other zero-error coefficient is contractive. Thus F≤1/2, and the charged test rejects with probability at least **7/30**. An isolated missing pulse among ideal others attains equality. More generally m such omissions imply F≤2^(−m). This statement does not apply to a detached component replaced by an active device on the very same data cut.

The [clean](circuit-fixtures/clean.qasm) and [twins](circuit-fixtures/twins.qasm) programs both give exactly R₁² when stripped of their test brackets. The second inserts J₁ just after the first pulse and J₁† just before the second. They cancel even on entangled inputs. As two slots the process has F=0. The displayed probes 1,2 and baselines 6,39 distinguish them with certainty. The [memory variant](circuit-fixtures/memory.qasm) controls those two slips by one private |+⟩ qubit, which returns to blank in the untested word. Now F=1/2, the example loss is 1/2, and the random charged loss is (1−1/225)/4=56/225. Device memory and coherent erasure of endpoint traces therefore do not invalidate the calculation.

F=1 forces the intervened process Choi state to be ideal. Its pure reduced state cannot retain correlations with a complementary record for that Choi experiment. A small measured loss constrains this particular normalized Choi fidelity. Translating that to worst-case adaptive use needs an additional norm estimate with potentially large dimension dependence. The test is insensitive to a common scalar on a slot, to private reversible changes of memory basis and to a physically different realization with identical intervened statistics. In particular it does not verify the absolute sign of a lifted pulse or identify an abstract grade with physical parity.

## 3. From the signed table to gates

[Native replay](NATIVE.md) gives the 32-word controls, source reconstruction and Rust stand-in boundary. The generator here reruns [native-bank.obl](native-bank.obl), checks every one of 30,720 signed transport entries against the [original profiles](chart.txt) and uses the returned transitions and sign columns to build the tester. [Calibration](calibration.py) derives the four hyperbolic pairs, masks m=X[t], n=Z[t] and section correction θ(t) from those profiles. On the four wires,

    J_t = (−1)^θ(t) X^m Z^n,
    R_a J_t R_a† = (−1)^[B(a,t) η(a,t)] J_{t+B(a,t)a}.

In a controlled call implement the scalar minus by Z on the route. Common unconditional signs may be dropped. Reverse the list of elementary self-adjoint gates to take the inverse. The apparatus costs at most 34 elementary gates per slot for the two brackets, plus two route Hadamards per word, with unrestricted wire connectivity. The eight-axis file uses 160 gates including the target bodies, excluding barriers and measurement. Sampling the charged probes and baselines consumes 8+log₂120 bits of entropy per slot with exact uniform randomness. No enumeration of histories is needed to run a trial.

To synthesize the reference pulse itself, choose a pivot j with m_j=n_j=1, possible since m·n=q(a)=1. On the pivot HZ=(I+XZ)/√2. Conjugate by the sequence of CNOTs from j to the other m sites followed by CZs from j to the other n sites. The sign from reordering the off-pivot overlaps vanishes since their number is even. Use ZH for the negative section sign. This costs ≤14 gates. The compiler checks the resulting **columns**, including signs, for all 120 actors. All ideal fixtures use real Clifford gates. A classical simulation of these circuits is expected. Distinguishing physical realizations needs additional observations of the apparatus.

### Trial protocol

1. Fix the trial count, source addresses, intervention boundaries, physical mapping, timing and rejection rules before collecting data. Prepare wires 0–3 in zero, route 4 in zero and any deliberate marker 5 in zero. In the paired experiment the two source windows lie between three successive barriers. In the word experiment each barrier pair encloses one source window. Replace the enclosed positive gate bodies by the addressed operations under test. Ignore the final isolated barrier immediately before the randomized readout in generated files. Keep every window even for identical consecutive commands. Disable cancellation, gate fusion, remapping or rescheduling that changes these events. Audit the pulse schedule on the apparatus. QASM barriers alone do not guarantee execution.
2. Separate the setting generator, pulse source and readout physically. Give the pair source only x at a common trigger time. Pad both choices to the same physical duration and compare traces for unintended command leakage. Give the word source only the fixed word. Keep every other setting at the tester. Match the timing of tester brackets across settings. Retain a record of triggers, addressed envelopes, environmental monitors, final bits and losses. Recording the occupied coherent path would itself spoil the experiment. The generated trial files add a fresh fair bit r separately for each readout. Apply a trusted Z^r immediately before the final Hadamard, with a constant-duration window and the choice hidden from the sensor. Keep the raw bit. The scorer removes this mask. A detached sensor always reporting zero otherwise passes the word test with certainty. With a hidden mask an output independent of r can score at most 1/2 even on that test. Label the hardware record by shot number and seal it before revealing the settings. A single controller consuming these complete QASM files knows every answer and fails the blindness requirement.
3. Interleave controls on separate scheduled trials. With the paired source disconnected the route should return zero for both commands. Inserting a calibrated route Z should complement the result. A deliberate orthogonal marker should give equal frequencies. With a trusted reference word the brackets should give zero. Use the cancellation and memory examples as positive fault controls. These checks can falsify the isolation or phase model. A statistical error allowance for arbitrary settings needs its own physical justification.
4. Score every preregistered trial. A lost or unreadable shot counts as failure. After unmasking, success on the blind pair means agreement with b and success on the word means zero. Under the respective nulls the conditional success caps are 1/2 and 23/30, the latter requiring at least one complete identity omission **on each tested word**. The location can vary with past trials. Add δ to a cap if the whole shot distribution is within independently justified total variation δ of the stated model conditional on past outcomes. The upper tail for k or more successes in N trials is bounded by the binomial upper tail with this adjusted cap. Indeed each adaptive Bernoulli success can be generated from a fresh uniform number below its conditional probability and is then dominated by thresholding the same number at the cap. Use separate tests with a familywise correction. An all-success 40-trial word series would have a raw bound (23/30)^40 at δ=0. This is a design calculation.

The two nulls concern different experiments. Rejecting both says neither that every intervening slot was correct on every shot nor that the paired source and the word source are the same physical object. A substitution at an inaccessible cut with exactly the same input-output process remains indistinguishable even in principle for this interface. Resolving that identification needs independent source-bound evidence.

### Replay

From this directory with the executable built as in [NATIVE](NATIVE.md) and Lean 4.36.0, run

```sh
python3 -B circuit.py "$exe" > "$work/circuit.log"
cmp circuit.log "$work/circuit.log"
python3 -B circuit_score.py
lean Circuit.lean
```

The parser checks the emitted OpenQASM 2 subset, with integer amplitudes over a common square-root denominator. Replay includes all 14,400 ordered charged comparisons, both control values, basis checks, the seven fixed programs and the sharp omitted-pulse mean. [Lean](Circuit.lean) checks the arbitrary-length count recurrence, extremal constants and sign cancellation step. The isometry, experimental and statistical arguments above are mathematical proofs outside Lean.

To generate fresh offline design files in a **new private** directory, run `python3 -B circuit.py "$exe" "$work/private" --draw 40`. Split the files into trusted settings and source commands as described above before any physical run. Supply a CSV headed `trial,pair,word` in increasing order starting at trial 0, each bit either `0`, `1` or `lost`. Run `python3 -B circuit_score.py "$work/private/settings.json" results.csv --tv 0` with the preregistered allowance. The script computes exact rational tails and displays upper roundings. It cannot validate physical records or certify independent sampling.

### Prior art and scope of the derivation

[Pauli check sandwiching](https://arxiv.org/abs/2206.00215) and [coherent Pauli checks](https://arxiv.org/abs/2212.03937) supply established circuit techniques. [Process tensors](https://arxiv.org/abs/1512.00589) and [non-Markovian process tomography](https://arxiv.org/abs/2106.11722) supply the multi-time operational framework. [BYPASS](BYPASS.md) and [ENACT](ENACT.md) delimit the previous balanced reference and physical pulse assumptions. The result derived here is the charged-menu minimax bound on **joint process fidelity** with arbitrary shared memory, using one reused route, independent baseline grades and the native signed inverse brackets, together with the omission threshold and explicit endpoint counterexamples. No claim of historical priority is required.
