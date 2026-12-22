# C76 with mixed preparations and independent effects

**The original boundary cannot generate a detector at any finite depth in the stated operational language.** Discarding an environment, randomizing a preparation and using a separate generated measurement all preserve the obstruction. A charged environment can transfer population between the two sectors. The trace still forbids the off-diagonal term needed by the detector.

**The exact repair in the reduced channel model is two uses of operations that can convert between population and cross-sector coherence.** One writes that coherence and the other reads it. A mixed state and a distinct unsharp effect suffice. No pure input or matched dagger is required.

[Boundary paths](Words.lean) · [Channels and minimum](Channels.lean) · [Guarded link](Probe.lean) · [Universal tests](Panel.lean) · [Full-support proof](Bright.lean) · [Native results](verify.txt) · [Audit](audit.log) · [Manifest](SHA256SUMS)

![Two conserved blocks and the two required conversions](sectors.png)

## What counts as generated

The unknown bit t is the zero or C76 twist at the odd central crossing of the two-site quaternion boundary in Q₈ × C₂. The guarded simple product is (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e ⊕ f). Probe uses the actual CosetTransport.end_iff hypotheses and checks simultaneous relabelling of the two exchange parities. The detector receives no product table.

Keep the [prior boundary operations](../born-effects/README.md) including the free wire R, induction and restriction, adjunction, canonical monoidal and projection comparisons, matched wire duals, tensor, composition, adjoints, the separately multiplicative sign interactions, cyclic return and the shared translation of the whole closed word. Intermediate gates may depend on relabelling. A generated noisy protocol uses boundary-created ancillary wires, common coefficients in the two worlds, and the same environment coordinate on the two sides of a partial trace. Independent effects can use their own apparatus and coefficients. Generated means that the relevant paths are built in this language, including the apparatus. An open external reference and a separately addressed rotation on only part of an entangled closed word are extra operations.

The results below separate three domains.

* **Global paths.** All wires participate in the same boundary closure. Every detector outcome is a sum of admissible histories. Discarded registers can be retained as spectators when the whole evolution remains such a history. Use the full path result here.
* **Reduced channels.** Keep a fixed RR system with a sector bit. Between arbitrary words allow every common quantum instrument preserving the sector difference of a matrix entry. This is a larger noise class than demonstrated synthesis. The two-use price applies here. The intervention has a fixed location in a branch and is independent of the unknown twist. Each call to a non-preserving device counts, even when reusing hardware. The twist acts through the admitted word, not inside that added device.
* **Terminal tests.** For the number of deterministic settings, hold the devices fixed, apply one word of any length, average the two common lifts and read the independent effect. A setting means its exact outcome probability. No statistical guarantee from a single click follows.

## Why tracing out noise cannot unlock the original boundary

Write σ for the XOR of the low X bits of the exchange tags. SR.identity establishes the phase relation for every closed input path u → v, with twist exponent b and lift parity N,

    σ(v) = σ(u)
    b = correction(u) ⊕ correction(v) ⊕ (σ(u) AND N).

On an empty input σ is zero. Two arbitrary paths from empty input to the same complete output have the same twist exponent, even at fixed lift. Noise.same_phase and pointwise give equality term by term. Products of a ket coefficient and conjugated bra coefficient may be arbitrary common complex numbers. They multiply identical signs. A finite collection of these signs, its classical processing and any functions of the complete history record are blind by Noise.every_record and impossible. For the more general invariant closed cycles, the carried BE.born_blind uses the equal-lift average.

Noise.split_sector proves σ(x,e) = σ(x) ⊕ σ(e). In a partial trace, nonzero amplitudes for (x,e) and (y,e) from the empty input therefore require σ(x)=σ(y), even when σ(e)=1. Noise.local_grade identifies the sector on an RR orbit d with the ±k indicator. Noise.trace_rr applies the trace argument to this actual orbit. The independent detector has a different dilation. Noise.kraus_pair shows that a shared incoming and outgoing environment label on each branch preserves the relative charge. In particular Noise.independent_effect forces zero cross-sector entries in a generated effect. The preparation and the effect need never be adjoints.

### Arbitrary depth with population transfer

For a matrix entry (i,j) put δ = σ(i) ⊕ σ(j). A reduced step has kernel F(i,j,x,y), zero unless δ(i,j) = δ(x,y). In particular Channels.instrument admits all Kraus sums whose individual Kraus operators carry any definite shift sₗ. Ket and bra see the same shift, so it cancels. The allowed class contains more than sector-preserving unitaries. Channels.discard proves the block property for a traced Gram matrix. Neither trace preservation nor positivity is needed for the algebraic lower bound, which includes trace-decreasing branches.

A lift-fixed word in the central eigenbasis has mask (a,b,z,r), where r is rotation parity. Noise.density_sign gives the relative multiplier (−1)^(t r δ). An ordinary noise step has r=0. Channels.transport and all_depth move these signs through arbitrary length sequences. On every output entry the only remaining multiplier is (−1)^(t R δ) for total parity R. For A equal to the untwisted output of that sequence and E the independent effect,

    p₀ − p₇₆ = 0                                               if R = 0
    p₀ − p₇₆ = 2 Σ_{σ(i)≠σ(j)} Re(E[j,i] A[i,j])              if R = 1.

The sum uses both orders. For Hermitian inputs this equals four times the real one-way block pairing. For an unobserved lift or environment sum the signed contrasts with their actual weights before asking whether the answer vanishes. A nonzero contrast in one hidden branch can cancel another. Channels.criterion uses the Obelisk fibre theorem on a fixed calibrated pair. Channels.impossible proves collision for the entire sequence record if **either** end is block diagonal. This is uniform over all fixed-lift step lists. Equal branch weights imply equal adaptive histories by induction, with equal conditional probabilities whenever defined.

An arbitrary single extra device cannot help. The input to that device is twist-independent by fixed_state. Its output, however coherent, has only generated readout remaining. This is one_device. The proof even allows a nonlinear common map at that slot. It does not allow a higher-order device that surrounds the twist operation in one call.

## A physical two-use witness

Use the symmetric central modes J+ and K+ on the exchange pairs ±j and ±k. Noise.exchange_qubit proves that the relative phase is exactly (−1)^(t r) for every mask, including both lifts. With X the swap of these modes, take

    ρ = (I + X/2)/2,             E = (I + X/3)/2.

The source eigenvalues are 3/4 and 1/4. The detector eigenvalues are 2/3 and 1/3. Its other outcome is I−E. Reset an ordinary diagonal flag to ρ, apply the odd rotation, then send the two POVM probabilities to a diagonal flag. These are a replacement channel and a measurement channel. They are independently implementable given coherent exchange control. A constructive realization chooses the positive or negative X state with probabilities 3/4 and 1/4, measures X and independently reverses the reported outcome with probability 1/3. These coherent operations are supplied by the repair.

Channels.represented, trace_eq, implements and minimum_two evaluate the composed maps using FromOtherness.trace_rule. They recover **7/12 versus 5/12**. With independent sign error rates x and y, the exact probability difference is (1−2x)(1−2y). Either fair error erases the contrast. For general Bloch vectors s and e it is sₓeₓ+sᵧeᵧ. Two equal-magnitude nonzero transverse components in quadrature give zero. See Channels.quadrature. No positive universal minimum coherence magnitude exists for calibrated, aligned ports with exact probabilities.

![Projected Bloch vectors showing the effect of phase mismatch](vectors.png)

### Settings and unknown devices

On this two-mode space any known nonzero transverse pairing needs one odd setting. If the pairing is unknown but guaranteed nonzero, exactly two deterministic terminal settings suffice. Compare the identity and odd returns. Equality means zero twist. Unequal values mean C76. An odd setting alone is mimicked by reversing detector polarity in the other world. An even setting alone never depends on the twist. Noise.exchange_qubit, Channels.two_settings and single_fails cover this case.

On all eight modes unknown coupling locations cause a stronger collision. Write A,B,J,K for ±1,±i,±j,±k and ± for symmetric or antisymmetric modes. Let Hᵢⱼ be the real symmetric matrix with a 1 at ij and ji. In both worlds use

    ρ = (8I + 2Hᵢⱼ)/64,         E = (8I + Hᵢⱼ)/16.

Choose (i,j) = (A−,K+) at zero and (B−,K+) at C76. A− and B− acquire opposite rotation signs. Exchanging them compensates the bulk sign on K+. Noise.unknown_pair checks the phase identity before averaging, for every mask. For either fixed device pair all odd masks separate before averaging, and b=0 odd masks still separate after averaging. When the pair is unknown, both worlds have the same complete terminal record. Its values are 127/256, 1/2 and 129/256. Both devices have full rank. The calibration assumption matters even if each candidate is individually sensitive.

## Four tests cover the entire calibrated word menu

In the reduced RR model without added interleaved noise, there are only five potential contrast columns. Every even rotation has zero gap. For r=1 and b=1 the lift average eliminates neutral–exchange terms, leaving one common contrast. For b=0 the four choices of a,z give contrasts satisfying Δ₀+Δ₁=Δ₂+Δ₃. Thus three of those columns plus 0101 cover every device pair detectable by any word. This counts a panel fixed before learning the calibration. If a particular visible pair is known in advance one can select a single separating word.

Panel.twirl computes the coefficient of each edge from a non-K mode to K. Panel.relation and four prove the upper bound for any additive weighted sum of these edges. Panel.no_three and admissible check all ordered triples of the five columns against seven explicit weight vectors. Make those witnesses into physical devices by taking the four edges J+K+, J+K−, A+K+, A−K+. Use ρ=(8I+ΣHₑ)/64 and E=(8I+ΣwₑHₑ)/16. The diagonal dominates the absolute off-diagonal row sum strictly for ρ, E and I−E, and tr ρ=1. The probability difference is the displayed signed coefficient divided by 256. These matrix facts are an elementary deduction checked on the exact matrices in Python.

![Seven physical witnesses forcing four fixed terminal settings](panel.png)

The first native search with weights only −1,0,1 found a minimum of three. Four additional weight vectors with 2:1 ratios destroy that conclusion. The two searches are preserved separately in the receipts. Both engines find an exact minimum of four on the extended 84-pair family. Four works on the continuum by the coefficient identity.

## A full-support repair without selecting exchange lines

The exchange-qubit implementation used a specified subspace. There is a second implementation in which every mode participates. On the original n=8 orbit coordinates let u be the uniform normalized vector and v the normalization of an arbitrary real vector with all entries between 1 and 2. The common positive phase convention is a resource. The entries and their ordering can be unknown. Use the full-rank state and effect

    ρ = I/(2n) + |u⟩⟨u|/2,      E = I/3 + |v⟩⟨v|/3.

Their white backgrounds and coherent fractions differ. No equality of the two vectors is assumed. Their spectra make both the state and the two outcomes strictly positive. The source can mix the uniform state with the completely mixed state. The effect can use an unconditional click one third of the time, a projection on v one third, and an unconditional miss otherwise. This implementation supplies coherent preparation and measurement, even though their resulting operators are noisy.

Measure the mixed rotation 0101 with a fair average over its two lifts. Let N,J,K be the unnormalized detector amplitude means within the neutral half and the two exchange quarters. Let A and B be the mean squares on the neutral and exchange halves. For t=0 put Z=(J+K)/2 and for t=1 put Z=(J−K)/2. Neutral inversion preserves the uniform vector. The lift reverses the entire exchange contribution. Direct trace expansion yields

    p = 1/3 + 1/(6n) + q/6
    q = (N² + Z²)/(2(A+B)).

Bright.lean uses a finite probability distribution of triples of coordinates, for instance the product of the three uniform averages. The inequalities use 1 ≤ B, A ≤ 4, N² ≤ A, 2((J−K)/2)² ≤ B−1 and A+B ≤ 3(N+(J+K)/2)−4. They yield

    q₀ ≥ 4/9,                  q₇₆ ≤ 2/5.

Compare q to 5/12, or p to 1/3 + 1/(6n) + 5/72. This is one calibrated binary probability with unknown detector amplitudes in the box. Bright.uniform_recovery applies the fibre theorem with the amplitude distribution as a nuisance parameter. The guaranteed p gap is at least 1/135. The box is a sufficient promise. No optimality of its width is claimed.

![Certified full-support bounds and exact raw examples](full.png)

## Reproduction and proof boundaries

* [Audit](audit.log) and [hash manifest](SHA256SUMS) cover this study. Run `bash audit.sh` for the staged checks and `bash replay.sh` for sequential reproduction against the shared cache. Lean 4.36.0, one file at a time, `-j1 -DwarningAsError=true`, zero builds. The five kernel logs are [probe](probe.txt), [paths](words.txt), [channels](channels.txt), [panel](panel.txt) and [bounds](bright.txt). Every declared theorem is audited. The only permitted axioms are propext, Classical.choice and Quot.sound.
* [Native verification](verify.py) and [transcript](verify.txt) contain the 12 new finite tests. The core [request](request.json), [expected hash](expected.json) and [checked response](checked.json) preserve the exact replay. The [case order](cases.json) maps to local0 through local11 and their answer files. Equality labels are encoded injectively within columns. Calibration is the supplied record in the panel tests. It is deliberately omitted for the unknown-coupling collision. The charge-compatible Gram examples illustrate the larger channel class. No physical synthesis of every Gram matrix is assumed.
* [Original solver check](raw.py) recomputes the central signs using the frozen phase equations in 192 eight-dimensional and 24 auxiliary sixteen-dimensional cases. [Results](raw.txt) include 1,920 exchange tests and 1,920 full-support returns after lift averaging. Every exceptional detector coordinate was tried. [Full-support data](bright.json) and [exchange data](raw.json) are rational. These additional sixteen-dimensional rows check the particular return, without extending the eight-mode word classification. The separately preserved [66 previous fixtures](fixtures.log) were replayed. The native grid additionally tests all 256 endpoint vectors of the eight-mode amplitude box at both twists.
* [Figures](figure.py) use macOS Core Graphics and Python. The probability controls were exercised by [test.js](test.js). Numerical displays use rounded values. The exact assertions use integer and rational arithmetic or Lean real algebra.
* The Lean files are independently checked. The correspondence from physical diagrams to the guarded path language, the interpretation of the channel and Born formulas, the realization of reset and readout by stochastic devices, and the identification of the edge coefficients with trace terms are explicit mathematical steps. There is no formal claim covering unspecified laboratory hardware. A noncovariant bath, a retained external reference, unknown twist-dependent apparatus, or independently addressed subwords change the experiment.

## 1. What the record forced

The generated boundary remains blind at all finite depths. Ordinary charge-respecting noisy instruments preserve the sector difference even with charge transfer. In the enlarged reduced model one block-diagonal endpoint suffices for blindness. For a fixed calibrated sequence the criterion is odd rotation parity and nonzero real cross-block pairing.

## 2. What it did NOT force

Nonzero coherence at both ports leaves a quadrature collision. Unknown coupling locations leave the A− versus B− collision on every terminal word. The successful devices supply coherent mode conversion and a usable relative phase. Neither purity nor a matched dagger is required. The experiments do not establish a microscopic origin for either conversion.

## 3. Exact minimum repair

Starting and ending with diagonal flags, one arbitrary extra twist-independent device insertion fails at any location. Two suffice, with the explicitly realized 7/12 versus 5/12 witness. On the symmetric exchange pair one calibrated setting suffices, or two for an unknown nonzero overlap. For arbitrary calibrated devices four fixed words cover every visible terminal contrast. These are different resource counts.

## 4. Next foundational reduction

Strip the common phase convention of the full-support implementation. Determine whether two independently generated apparatuses connected only by a specified boundary reference can give a nonzero signed pairing after its environment is discarded. Test independent phase randomization against a correlated reference and require a synthesis of any permitted subword interaction. If the reference remains inside the original whole-word grammar, the all-depth obstruction already applies.
