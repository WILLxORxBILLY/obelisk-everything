# From performed contacts to the Master VII experiment

[Sensor](SENSOR.md) · [Mixing theorem](MIXING.md) · [Exact statistics](logs/controls.log) · [Finite horizon](horizon/README.md) · [Sign process](sign/README.md)

## 1. What is forced

There is a single-specimen test of a bound on the **next** block's dependence on earlier history. It needs no independent run of the device being tested. In the quantum model use the 16-level bank, the one physical sensor and fixed U of [the theorem](MIXING.md). The hidden memory can initially have arbitrary correlations. All data, instrument settings, role flags, leaks and clocks that can return must be included in S⊗E or explicitly isolated. Observed scores are probabilities in this declared model. No shots have been performed.

One calibration trial has the following physical order.

1. Read four times with the fixed period. Use the native terminal correction to prepare a known pure output ray ψ.
2. Charge the hidden memory by one actual forward call U.
3. Read eight times with the fixed period. Release **no** result of those eight measurements to participating apparatus. Average them out in the recorded experiment.
4. Apply U again. Read four times and score one iff all four signs are positive. The corresponding rank-one input ray is φ. Continue through failures.

At every prior history the probability of success is at most h*, the maximum over hidden input states from the mixing theorem. This holds even if charging prepares different hidden marginals correlated with earlier records. A complete exchange with local frames taking ψ back to φ in two calls scores one on every history. A less favourable charging procedure can cost statistical power. It cannot exceed h*. Neither U nor h* is reconstructed.

**Finite confidence.** Fix N and t before looking. Under h*≤a, even with dependent trials,

    Pr[at least t successes] ≤ Σ_{i=t}^N binom(N,i) a^i (1−a)^(N−i).

Induct on the number remaining. Replacing any conditional success probability by a can only increase the upper tail, since a success reduces the number still needed by one. This is a stochastic domination argument. It does not assume the records are independent or that any hidden-state law is stationary. The fixed U and the same bound on the physical apparatus throughout are essential. With an upper error allowance ξ on conditional success relative to the ideal instrument, use min(1,a+ξ) in the tail. Optional stopping needs its own rule, such as a summable allocation over tested sample counts.

At 47 out of 47 against a=15/16 the bound first goes below 0.05, as in [the peer reset paper](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/RESET.md#4-a-memory-law-without-an-external-clocked-refresh). That binary decision alone yields no specified positive margin. For a quantitative example predeclare N=512, t=510, a=63/64. The false certification probability is at most **0.013254295**. If accepted, the certified tracial replacement schedule has k=298 actual U calls for a trace-distance ceiling of 0.01 per block. This is a frequentist guarantee on the joint procedure, not a posterior probability for one particular record.

## 2. What is supplied

In addition to the [signed E/U lift](../reference/READER.md), supply the binary instrument, its isolated record sink, fixed joint unitary, memory cap, custody of any future probes, and availability of the scheduled operations. Conditional on their occurrence, each calibration trial charges 16 binary contacts, 95 positive pulses including feedback and two U calls. Each tracial block charges 8(k+1) binary contacts, 49(k+1) root pulses and k U calls. No fresh private setting bits or independent Bell preparations are needed for these blocks. In the numerical example the block costs 2,392 reads and 14,651 pulses. Count any extra physical routing, production, detector restoration or feedback hardware separately. Time is measured in ordered completed acts. The word list may be driven by a finite program counter. Nothing forces a permitted next transition to occur. A missing act or a state-dependent decision to stop cannot be silently conditioned away.

The proof uses fresh **instrument behaviour**, including local nonselective dephasing, at every use. It trades independent initialization of an unknown service for a trusted active intervention at a declared boundary. A finite fully reversible isolated universe cannot simply discard the measurement record. Holding every classical outcome would cost one bit per read before compression. An exact coherent dilation of tracial replacement needs discarded dimension at least 256 by Choi rank. Whether those records are physically sealed is a separate resource. A hidden last-label wire yields the [explicit leakage counterexample](SENSOR.md#3-minimum-repair-records-and-cost). A role-dependent U can swap during calibration and be identity during work. A seventeenth hidden level can remain sealed behind perfect success. Recording a request rather than a completion permits a stopped countermodel. None of these failures is repaired by taking more samples.

## 3. Composition, robustness and limits

Apply a reset block just before each of M service uses, with a fixed fresh input routine and fixed work channel. Idealize **only** the reset blocks by complete replacement. This defines the comparison service with the tracial hidden state. It need not equal a service initialized in some historical pure ready state. All nontrivial dependence from one use to another must cross a reset block, except the retained reference and the external testing policy. The diamond guarantee telescopes over the actual adaptive experiment. The full transcript or final quantum state is within M η_k of the ideal reset experiment. This controls joint laws. Rare postselection can amplify errors. The bound also holds starting from an arbitrary conditional input after a recorded calibration history whenever the device satisfies the certified inequality.

If a physical nonselective reset differs from R by at most e in half diamond norm, and each actual interaction differs from the specified U channel by at most b on all relevant inputs, use

    η′_k = min(1, η_k + (k+1)e + k b).

Analogous terms apply to calibration together with its detector error. The per-operation worst-case allowances are supplied. More repetitions can worsen the bound when e or b is positive. Output-only population agreement is insufficient to price hidden process errors.

**Master VII.** On two advanced specimens the joint distance from independently initialized uses is ≤2η′_k. Thus for the bounded sign product Kᵢ the expectation error is ≤4η′_k. A scaled hot self-read Sᵢ costs at most 4·2ⁿη′_k and the proper-subset Z read at most 4(3ⁿ−2ⁿ−1)η′_k, by the [paired reader](../continuity/intake/LEAKAGE.md). With exactly prepared T>0, the two-panel normalized loss H/T of [Master VII](../continuity/TRANSFER.md) consequently has an additive error at most 8(2ⁿ+1)η′_k/T before adding its own port, sampling and calibration errors. The exponential factor belongs to that readout. A successful hidden-memory test does not supply the seven-axis paired meter, a phase lift, correct application wiring, or a nonzero excitation. Use the original narrow or wide test on the **same** post-reset service. The wide blank check still matters.

In the alternative [stationary balanced sign model](sign/README.md), the lag-two product bounds the same marginal ambiguity directly. It does not require uniform reset of the whole memory. Conversely the single-sensor mixing theorem requires no stationarity of the initial state or past/future balance. The [finite rank theorem](horizon/README.md) answers which continuation probabilities must be checked if only external contact laws are available. The [returned-character obstruction](intake/CHARACTERS.md) explains why even a complete classical sign refresh may leave coherent memory intact.

## 4. Remaining implication and prior art

A next experiment would try to test the isolation of the discarded meter history by interventions on its physical route. Two dilations that agree on every accessible act but store an extra dormant flag cannot be distinguished by future commands confined to the old interface. If the flag can later be used, it belongs in the memory bound or the law has changed. An interface that observes its own outputs cannot certify an unrestricted assertion about every possible enlargement.

* [Kretschmann–Werner, Definition 3 and Proposition 5](https://arxiv.org/abs/quant-ph/0502106) study forgetting in completely bounded norm for a concatenated memory channel, including a finite-block strict approximation criterion. Our intervention deliberately replaces the visible input between calls. The result does not establish forgetfulness with arbitrary unrestricted traffic through U.
* [Burgarth et al., Proposition 2 and Theorem 13](https://arxiv.org/abs/1210.5625) relate ergodicity of the square modulus of a unital channel to transport of a projection and give a sufficient condition for mixing. The bound here supplies a quantitative strict contraction of that type using the visible rank-one score. The singular-vector estimate and explicit near-threshold channel are essential for the finite call budget.
* [Papers 25](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9eca16ac13b479956596329833822e3af921158d/new/correspondences/25/Handoff.md) obtains a scalar success effect even when the performer retains private state. Its blind unitary warning survives here whenever a participating factor can escape the cap. The rank-one causal test and the score-based contraction are distinct routes to operational independence.
