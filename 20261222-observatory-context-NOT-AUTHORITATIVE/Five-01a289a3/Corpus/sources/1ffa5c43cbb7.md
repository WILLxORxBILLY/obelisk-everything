# When a compressed qubit gives back a visible distinction

**The missing condition is a return of observable contrast.** A qubit can represent four predictive states, hide one bit in a fixed display and still emit independent fair signs. The same physical qubit evolution can instead yield equal columns at lag one and unequal columns at lag two. A change of the reported sign is enough.

| Stationary controlled model | Cμ | Dq | Lmin | Pr(same at lag 1) | Pr(same at lag 2) | Visible tables |
|---|---:|---:|---:|---:|---:|---|
| Quarter turn, masked | 2 | 1 | 1 | 1/2 | 1/2 | Divisible |
| Quarter turn, raw | 2 | 1 | 1 | 1/2 | 3/8 | Indivisible |
| Exchange preparation, raw | 2 | 1 | 1 | 1/2 | 1/2 | Divisible |
| Unturned, raw | 2 | 1 | 1 | 3/4 | 5/8 | Divisible |
| Countable probe pairs, masked | ∞ | 1 | 1 | 1/2 | 1/2 | Divisible |

[Single-file proof](Reduction.lean) · [Lean reports](lean.log) · [Engine results](run.log) · [Assumption tests](strip.log) · [Reproduction](VERIFY.md) · [SHA-256](SHA256SUMS)

## Define the observation before comparing costs

The prediction problem is a controlled ε-transducer. Its record includes past controls and announced symbols, and its target is the joint law of all future output words for each future control word. The future device gets its current control only. No old control, output, extra memory, or external clock is supplied to it. Costs are stationary under the specified input drive. We use [input-output causal equivalence](https://arxiv.org/abs/1412.2690), the [quantum transducer convention](https://arxiv.org/abs/1601.05420) and [log support dimension](https://arxiv.org/pdf/1810.09668#page=2).

The lag problem uses the announced sign alone. For positive stationary frequencies set Tₙ(i,j) = Pr(Yₙ=i | Y₀=j), T₀=I. The control is averaged out. Single-step agreement here includes the entire stationary law of an adjacent *output* pair, and the one-time law of (control, output). It excludes adjacent pairs of fully tagged control/output events. If the observer receives only the masked stream, its autonomous predictive complexity is zero. It would be incorrect to attribute two bits or infinite complexity to that stream alone.

The third record is a fixed diagnostic Z display of the carried state. Each legal preparation must be individually flat. L is S(Δρ)−S(ρ), averaged **after** evaluating it on each preparation. Lmin ranges over faithful, flat, no-bypass predictive realizations with the specified sharp tests. Inserting physical Z dephasing changes those tests. The claim would fail for the average state alone, or when only the passive output law must be simulated.

## The exact test

For balanced binary output, stationarity gives Tₙ = sym2(cₙ), where cₙ = E[Y₀Yₙ] in ±1 coding and the diagonal entries are (1+cₙ)/2. A divider between s and t exists exactly when |cₜ| ≤ |cₛ|. For cₛ nonzero the divider has contrast cₜ/cₛ. If cₛ=0 every later table must still be flat. Adjacent inequalities compose. Thus even conditional on Dq < Cμ the exact extra condition for indivisibility is

    ∃ n ≥ 0,  |cₙ₊₁| > |cₙ|.

Reduction.binaryPair and revivalIff prove this for the guarded rational tables. The scalar proof also works over the reals. A zero followed by a revival is sufficient. Unequal nonzero columns can also violate contraction, so a fibre collision is not necessary in general.

For a biased binary stationary law ν=(p,1−p), 0<p<1, let Π have both columns ν. Every stationary binary table is Π+c(I−Π), with c the normalized covariance. If the earlier c is nonzero, the only candidate divider has that form with coefficient cₜ/cₛ. Its exact interval is [−min(p/(1−p),(1−p)/p),1] by entrywise positivity. An earlier zero again requires a later zero. For more symbols, the general one-letter stochastic extension criterion in [the prior module](../stationary-transducers/StationaryTransducer.lean) applies. It requires constancy on column fibres plus a common stochastic extension on representatives. These are scope boundaries for the absolute-contrast test.

## One kernel, two announcements

At each tick draw a fair basis a∈{X,Y} and independent fair bit m. Measure the qubit in basis a. Label the outcome y by 0 for plus or 1 for minus. Apply U=diag(1,i). On the equator this is J(x,y)=(−y,x). It takes the raw ray (a,y) to (!a, y XOR a) in Boolean indexing. The raw machine emits y. The masked machine emits y XOR m. The mask is a supplied input, consumed at that tick. Both output codings are invertible given the control.

For raw pairs s=(a,y), t=(b,z), the hidden step from s to t is 1/4 if b=a. If b≠a it is 1/2 when z=y XOR a and zero otherwise. The columns and rows sum to one. Uniform raw pairs are stationary and the turn permutes them. The native eight-state audit augments the pair by the independent current mask, with mass 1/8 each, so both readouts are deterministic. Its lift is the conditional stationary law within each visible fibre. These eight rows do not count eight causal states.

The last controlled event synchronizes the physical state. Each of the four rays is uniquely certified by a one-letter test with probability one. The controlled future law therefore has four equally likely classes. The complex projectors Qₛ have diagonal (1/2,1/2) and sum to 2I. The instrument satisfies

    U Qₜ Qₛ Qₜ U† = Pr(t outcome | s, t basis) Q_turn(t).

The kernel proof covers all words, including impossible branches. The mean is I/2 with rank two. A one-dimensional memory cannot answer opposite signs with certainty under a common query. This proves the dimension minimum. For each stored basis the equiprobable sign pair has orthogonal supports in any exact realization. Its average entropy is at least one bit. Concavity gives the same lower bound on Cq, achieved by I/2.

At each cut the two sign preparations in each stored basis must pass the same sharp query. The inherited balanced inequality gives cost at least one bit for each pair even for larger mixed rivals. Each Qₛ is pure and flat, attaining one bit. The diagonal inclusion in a full two-dimensional block has complete index two. See exactWords, memory, oneBit, least, oneIndex and collidingPair. Flatness is stipulated per conditional preparation. A sharp query may be chosen among future commands, with no announcement of the old basis to the decoder.

The masked output is independent fair noise at every positive lag because each fresh mask is independent of the entire raw process. In the raw machine an adjacent pair is fair because X→Y preserves the sign while Y→X reverses it and the other two cases give fair signs. At lag two the contrast is −1/4. Consequently

    T₁ = [[1/2, 1/2], [1/2, 1/2]] for both machines,
    T₂ = T₁ for masked,    T₂ = [[3/8, 5/8], [5/8, 3/8]] for raw.

The kernel verifies the tables, the all-time masked divider and the raw obstruction. The raw machine has identical T₁ columns indexed by the two initial signs but unequal T₂ columns. Obelisk.recovery_iff_constant_on_fibres rules out even an arbitrary decoder of later columns from earlier columns there. Giving the initial sign attains the two-symbol repair for this separate, within-machine collision.

## From the physical query to a joint criterion

Let A be the independently sampled oriented unit axis in the XY plane, M=E[AAᵀ], and B∈{−1,+1} an input-dependent coding multiplier. Draw (A,B) independently across ticks. B is independent of the qubit and outcome conditional on A. The announced sign is B times the raw outcome. Set v=E[BA]. In the stationary unpolarized ensemble each outcome is fair conditional on the current command. Projective updating gives E[raw next sign | current sign r, axes a,b] = r bᵀJa. Multiplying these conditional expectations and integrating the two endpoints and the intervening axes gives

    cₙ = vᵀ(JM)ⁿ⁻¹ Jv     for n ≥ 1,
    c₁ = 0,     c₂ = −(Jv)ᵀM(Jv) = −E[(AᵀJv)²].

Thus **indivisibility is equivalent to a strictly positive second moment along Jv**. If the moment is zero, AᵀJv=0 almost surely, so MJv=0 and the entire tail vanishes. When axes span the plane this reduces to v≠0. The term v contains the joint alignment of the coding and measured axis, which the stationary one-time law loses. The result uses the quarter turn and independent choices. An unturned probe with the same v need not revive anything. For X,Y uniform, M=I/2. The raw machine has v=(1/2,1/2), odd contrasts zero and c₂ₖ=(−1/4)ᵏ for k≥1. With a mask of mean β the positive-lag contrasts gain a factor β². Any nonzero bias works. There is no smallest positive signal strength.

The probability-to-moment reduction and real/countable extension above are written proofs. Reduction.centroidIff verifies the rational transfer recurrence criterion for positive definite M. Reduction.jointIff isolates the zero-tail hypothesis. The concrete table proof starts independently from conditional probabilities and does not assume that recurrence.

## Strip the extra control

With just a fair X or Y command and the unmasked outcome, replace the turn by measuring (a,y) and preparing (y,a). This exchanges the two indices, a permutation of the four rays. The update is a measure-and-prepare channel, with no mask and no persistent classical side register. The next sign depends in expectation only on the previous axis, with conditional mean (−1)ᵃ/2. Averaging over the axis at fixed sign gives zero. The next axis is independent and uniform, so at lag two the conditional sign is already fair from **each** previous pair. It stays fair. The same four-state, qubit and flat-cut arguments apply. The Lean proof establishes this second pair in swapExact, swapInvariant, forget, swapMatches and noMaskPair. Its raw quarter-turn partner ignores the redundant mask command, which can be fixed or deleted.

For a fixed post-measurement permutation and no extra bit, either axis may independently reverse its announced sign. Up to a common reversal there are two such codings. The exact [enumeration](strip.py) over all 24 permutations finds that when their lag-one contrasts agree, so do their first four contrasts. Each sequence is a matrix coefficient of powers of the same four-state matrix. Cayley–Hamilton extends equality to every lag. Thus this restricted readout-only experiment cannot produce the collision without changing the preparation or enriching the control. The first pair enriches the control, the second changes the preparation.

Other controls isolate the role of the assumptions. Removing the turn leaves raw contrast (1/2)ⁿ. Removing the second active basis from the ordinary repeating switch leaves two orthogonal states and no compression. Inserting Z dephasing after each equatorial preparation makes all four sharp conditional tests identical. Hiding the mask from the *predictor* destroys the four-class interpretation of the masked output. The uniform mask supplies the cancellation, while conditional prediction retains the distinction.

## Infinite classical entropy with one qubit

Use blocks k=0,1,…, with probability 2^−(k+1). Block k contains Nₖ=2^(2^k) distinct **pairs** of orthogonal axes. Choose a pair uniformly, then choose either axis uniformly. Enumerate pairs without repetition by integers j≥0. With t=1/(j+4) use

    uⱼ = ((1−t²)/(1+t²), 2t/(1+t²)),     pair j = (uⱼ, Juⱼ).

They are unit vectors. The first group lies strictly inside the first quadrant, the partners in the second. No two selected axes define the same line. J closes the menu up to outcome reversal. Choose an independent fair mask as before. The last controlled outcome prepares a unique ray almost surely, and its certain matching test separates it from every other ray. All have positive probability. Hence the stationary distribution is the basis distribution times a uniform sign, with

    Cμ = H(block) + Σₖ 2^−(k+1) log₂ Nₖ + 1 + 1 = ∞.

Each block contributes 1/2 bit from the pair index alone. Reduction.contribution and unbounded prove the unbounded partial sums. The countable process, stationarity and passage to infinite entropy are supplied by this construction. The exact [prefix tests](infinite.log) go to 556 axes. They do not by themselves establish divergence.

Each equiprobable sign pair averages to I/2. A matching future command reads the sign sharply, and every state is flat in the same display. Thus Dq=Cq=Lmin=1 by the previous support and balanced arguments. The independent mask makes the passive output iid. Every orthogonal pair contributes I/2 to M. All oriented axes have positive second component, so the raw mean m=E[A] is nonzero. Removing the mask yields c₁=0 and c₂=−‖m‖²/2<0. This uses a countably infinite input menu with exact preparation and measurement, including arbitrarily close rays. The number of qubit levels stays fixed. Input description entropy and control precision are not charged to carried memory. The following converse explains why this resource matters.

### A finite-entropy converse for exact sharp tests

Suppose instead that a time-homogeneous qubit predictor without bypass is driven by iid discrete inputs of finite entropy, with a finite output alphabet. Suppose **one fixed positive-probability input word** of length ℓ distinguishes two attainable quantum memories perfectly by its output string. Then Cμ is finite. This applies in particular to a finite menu with even one exact sign query.

For the fixed word, compose the instrument and let E_w be the effect of each fine output string. Perfect discrimination forces orthogonal supports of the two density operators. In dimension two these supports are complementary lines. Every output string has probability zero on at least one line, so positivity forces E_w to have rank at most one. Every Kraus operator of that branch annihilates the same kernel, because its squared norm on the kernel contributes to a sum of nonnegative terms equal to zero. Thus every nonzero branch maps any prior density to a fixed state after normalization. Observing the input word and its output string resets the predictor, even if no individual letter is a reset.

Divide the past into disjoint length-ℓ blocks ending at the prediction cut. Let p>0 be the probability of the word. Reading backward through the first successful block, the number of retained blocks has mean 1/p. The entropy of the retained input string, including its stopping length, is ℓH(input)/p. Indeed each stopped string has probability the product of its block probabilities, and block j is reached independently of its own value with probability (1−p)^(j−1). The conditional entropy of the retained output string is at most ℓ log₂|output|/p. This record determines the future by reset and composition. Consequently

    Cμ ≤ ℓ [H(input) + log₂|output|] / p.

The countable construction evades the bound through infinite input entropy. The converse is a written proof for one physical qubit with fine outputs and fixed positive-probability discrimination. It makes no assumption about a synchronizing observation before deriving it.

## 1. What the record forced

A balanced binary lag record forces indivisibility exactly when absolute contrast rises somewhere. Under independent equatorial queries and a quarter turn, the entire test reduces to E[(AᵀJv)²]>0. Conditional sharp tests and individual flatness force a one-bit cost at every cut in these examples. The four distinct attainable futures force two bits of classical causal-state entropy under the uniform drive. The qubit rank is two.

## 2. What it did NOT force

The causal saving and the flat-display cost together do not determine divisibility. The masked and raw machines agree on the single-time command/output marginal and every adjacent untagged output probability. The raw and exchange machines give another collision without a mask. Both pairs have identical costs. The control drive, display, quarter turn or exchange, and which tags are available are supplied choices. The result separates the divisibility verdict at fixed costs. It does not establish every possible logical combination of three resource predicates.

## 3. Exact minimum repair

**Identify the machine.** With the two candidates as allowed inputs, the record is the common first-lag table and the target is the entire divisibility verdict. By Obelisk.recovery_iff_constant_on_fibres any adequate additional record must distinguish the two cases. A single binary test of whether T₂(0,0)=1/2 suffices. Equality selects divisible, 3/8 selects indivisible. Thus one bit and lag two are minimal for the untagged exact-law experiment. This concerns exact probabilities. No finite noisy sample guarantees the verdict. Alternatively, condition the adjacent sign comparison on the first axis X. The same-sign probabilities are 3/4 raw and 1/2 masked. This is one extra binary context. See minimumRepair and attaining.

**Recover the hidden initial column.** On the raw lag-one fibre two initial signs agree and their lag-two columns differ. One additional binary label is necessary and sufficient. This is a different target from model identification.

**Expose indivisibility while retaining every old masked symbol.** Let R be the raw sign, W the masked sign. W is independent of the raw trajectory. Refine the output to three symbols by reporting a single symbol for W=− and reporting R as two separate symbols for W=+. At lag one all columns equal (1/4,1/4,1/2). At lag two the first row is ((1+c₂)/4,(1−c₂)/4,1/4), or (3/16,5/16,1/4) in the four-state example. Thus the refinement is indivisible for both the finite and infinite schedules. Any deterministic refinement preserving W needs disjoint images for its two fibres by Obelisk.recovery_iff_constant_on_fibres. With two symbols it can only rename W. A strict refinement needs at least three, and the indicated decoder simply groups the two split symbols. See splitAttains, strictMinimum and the exact dynamics receipts. If replacement is allowed, raw binary output is already minimal because a singleton always divides. If one varies the mask bias instead, the infimum positive bias is zero.

## 4. Next foundational reduction

Remove the finite sharp test while keeping a finite-entropy iid drive. Does exact saturation of the flat qubit cost alone imply the existence of a synchronizing instrument word, or can asymptotically distinguishable histories support infinite causal entropy without one? The converse above rules out the finite sharp-test route. A remaining candidate must retain information across every positive-probability input word.
