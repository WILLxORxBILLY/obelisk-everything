# When the setting leaks, the task is exclusion

[Two-port theorem](BRIDGE.md) · [Checks](controls.py) · [Unmasked setting prices](port/README.md)

Keep both grade masks secret and independent. The hidden equipment may receive a quantum state ρᵢ correlated with the uniform paired row i before the ingress. This includes accessible purifying registers, classical transcripts and any other initial correlations seen by the equipment. Conditional on that state the physical circuit is fixed. Let δ=1−F for initial state ρ̄=Σρᵢ/8, and ε=1−p for the actual correlated audit. The matched work distribution uses ρ̄. There is no permission to extrapolate to a later switched source.

## Exact optimum for given states

The minimum rejection at defect δ is the following finite semidefinite program. Choose eight positive effects Mᵢ with sum at most I.

    minimize   Σ tr(ρᵢ Mᵢ)/8
    subject to tr(ρ̄ Σ Mᵢ) = δ.

Indeed the path weights of the masked test are measurement probabilities on the initial memory, with effects (Wₗ N_b Vₓ)†(Wₗ N_b Vₓ). Assign every bad path to one setting it fails, which exists by the matching proof. Discarding its other failures only reduces the rejection count. Coarsen good paths to abstention. This gives a feasible lower bound even for coherent use of the leak. Conversely measure that POVM before ingress, use the one-hit fault against the named axis or stay ideal on abstention. It fails only when the axis is actually selected. This attains the optimum. The apparatus need only name one axis **absent** from the run. Reliable identification of the selected row is unnecessary.

At ε=0 this is conclusive state exclusion, compare [Bandyopadhyay, Jain, Oppenheim and Perry](https://arxiv.org/abs/1306.4683). Here it arises as the exact dual task of a physical continuity test, with a fixed mass of departures. The reduction is specific to having a matching one-setting fault for every row.

## Sharp dimension-independent stability

Let f(ρ,σ)=‖√ρ√σ‖₁ denote root fidelity. Declare the leak budget

    α = 1 − [max_σ Σ f(ρᵢ,σ)/8]².

This is a condition on the entire available side channel. The audit score does not measure α. Then

    ε ≥ ( √(δ−α)₊ − √(7α) )₊² / 8,

where the inner root is of max(δ−α,0) and the outer positive part is taken before squaring. For an upper tolerance e on rejection this gives

    δ ≤ min(1, α + (√(8e)+√(7α))²).

In particular, perfect observed probabilities permit a defect as large as min(1,8α). At α=0 the original slope eight is recovered.

**Proof.** Let r be the objective value of the coarsened measurement. Apply the same measurement to a maximizing common state σ, with total nonabstaining probability q. Fidelity cannot decrease under a measurement. This also follows directly by projecting maximizing purifications onto outcome registers and applying Cauchy–Schwarz. In the joint distribution of uniform row and reported axis or abstention group outcomes into abstention, diagonal, and off-diagonal. Under σ the three masses are 1−q, q/8, 7q/8. Under the actual states they are 1−δ, r, δ−r. Cauchy–Schwarz within groups then over q gives

    √(1−α) ≤ √((1−δ)(1−q)) + √(q/8)(√r + √(7(δ−r)))
             ≤ √[1−δ + (√r + √(7(δ−r)))²/8].

Thus √(δ−r) ≤ √(8α)+√(7r). Squaring or solving for √r gives the two bounds since r≤ε. No assumption that the leaked states commute was used.

**Sharpness for every budget and defect.** Pick r equal to the lower bound. Supply an ordinary classical label with probability 1−δ of abstention, r of naming the true row and (δ−r)/7 of naming each other row. Guess that label as the axis to corrupt. This has exactly the displayed rejection. The maximizing common distribution can be taken diagonal by dephasing. Its root-vector is proportional to the average of the eight conditional square-root vectors. The exact cost is therefore

    α_used = (√(δ−r) − √(7r))²/8.

This equals α when the lower bound is positive and is δ/8≤α when r=0. At δ=1 a uniformly excluded axis costs log₂(8/7) bits of mutual information. A pure-state implementation uses the componentwise square roots as amplitudes and the same read. Even if every pair of leaked states has positive overlap, there can be perfect exclusion.

**Limits.** Leakage of the grade masks may restore interference between distinct path coefficients. This theorem does not price it by the axis budget. A uniform total implementation error in acceptance probability at most τ can instead be charged by replacing e with e+τ for the ideal masked test on the same device. Unbounded signalling of the settings voids the inference. Input, role and scheduling leaks require the separate transfer hypothesis.
