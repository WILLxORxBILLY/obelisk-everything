# C76 with independent phase conventions

**The specified boundary cannot supply its own detecting reference at any finite depth.** A reference can carry a phase relative to the data. Whenever a generated history uses this phase, the reference carries exactly the sector difference needed to cancel the bulk sign. This holds even before averaging the lift.

**Two separately addressed returns suffice with additional local controls.** The source and meter can have arbitrary unrelated phases on all eight modes. Each device must be able to write its own random phase settings and reuse them locally over the two returns in this construction. There is no shared phase standard, key, coherent link between devices beyond the data, or selected exchange line. The measurement is the frequency of agreement of two binary outcomes. The minimum of two counts returns per probability experiment in the private randomization model. One scalar probability suffices. The boundary-only model has no finite minimum.

[Guarded link](Probe.lean) · [Paths and masks](Words.lean) · [Channels](Channels.lean) · [Phase averages](Fourier.lean) · [Independent calculation](verify.py) · [Native results](verify.txt) · [Audit](audit.log) · [Checksums](SHA256SUMS)

![Comparison of a generated cup and two independently addressed returns](boundary.png)

## Experiment and assumptions

The two worlds have bulk bit t equal to 0 or 1 for zero or C76 in Q₈ × C₂. Keep the two-site quaternion graph boundary, odd central crossing, and cyclic axis from the [noisy preparation study](../noisy-effects/README.md). The guarded product in the reduced chart is (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e ⊕ f). The observer receives no product table. The theorems guarded_pair and differential in Probe.lean check that changing the exchange generator simultaneously preserves relative parity, whereas changing one side reverses it. This fixes a discrete ambiguity. Independent continuous apparatus phases are treated separately.

A generated protocol starts from the empty boundary. Its paths use the free wire R, induction and restriction, the adjunction, canonical monoidal and projection comparisons, matched wire duals, tensor, composition, adjoints, separately multiplicative sign interactions, cyclic return and shared action on the whole closed word. Use the inductive SR.Pathway in Words.lean for the exact grammar. Allow ancillary wires, discarded environments, common coefficients across worlds and independent preparations and effects. The ket and bra can follow different paths. A partial trace identifies the final environment label in both paths. Parked registers still participate in the same closure. Rotating one independently closed vacuum space while another is held fixed is extra access.

| Record | Untwisted | C76 | Decision |
|---|---|---|---|
| All boundary-generated linked histories | Same phase bit at every lift | Same as zero | Collision at every depth |
| Fresh phase average at either endpoint | Same law | Same law | Collision including adaptive fresh repetitions |
| Fixed, uncycled adversarial quarter turn | Same full word panel | Same as zero | Collision even with stable settings |
| One private randomized terminal return | 1/2 | 1/2 | Collision |
| Identity and mixed return with both private keys retained | 8199/16384 | 8191/16384 | Agreement below 1/2 detects C76 |
| Same experiment with either key redrawn independently | 1/2 | 1/2 | Collision |

A fixed but unknown phase is different from a freshly averaged one. Some fixed pairs can work on the first trial at the level of probability laws. A guarantee for all fixed phases needs additional control. The positive construction assumes each device can keep its own phases stable within a pair. Its initial phases may vary from pair to pair independently of the private draws and of the twist.

## Why the generated reference fails

For the ket and bra, write the joint intermediate labels as x ++ r and y ++ s. Let σ be the XOR of the x-parities of the flattened wire labels. SR.identity shows that on a closed input u the output v keeps σ, with twist exponent

    correction(u) ⊕ correction(v) ⊕ (σ(u) AND n)

where n is the path's lift bit. Both preparations begin empty, so both joint sectors vanish. In particular

    σ(x) ⊕ σ(y) = σ(r) ⊕ σ(s).

This is Ref.compensation. Ref.real_cup exhibits actual odd data and odd reference arms. Tracing out the reference sets r = s and kills cross-sector entries. Keeping it for later interaction does not help either. Composing each arm to the same final label makes the total exponents equal by SR.identity. Ref.linked proves both facts at once. Ref.all_depth equates the complete generated record pointwise, including the lift. Ref.no_decoder then uses Obelisk.recovery_iff_constant_on_fibres on the two distinct targets. Noise.every_record covers arbitrary common postprocessing. The proof is inductive in paths with no depth or reference-size cutoff.

In the reduced channel model, a density entry (i,j) has charge δ = q(i) ⊕ q(j). Channels.project averages the identity and a local half turn. This removes every δ = 1 entry. Full uniform phase averaging is invariant under this half turn. Channels.privateStep conjugates an arbitrary operation by the same local half turn at input and output and averages. Its surviving coefficients preserve δ. Channels.all_depth moves every twist to the terminal entry. Channels.fresh_no_reference and fresh_adaptive give equal records and equal binary history probabilities for any adaptive word choices with fresh copies and a block endpoint. The conjugation includes all local memory acted on by that frame. A conditional branch retaining the random frame is outside fresh averaging.

Even a nonzero entry |i,j⟩⟨j,i| is neutral for the simultaneous rotation. Channels.relational and coherent_inside allow arbitrary weights on all such entries. A simultaneous flip acts twice. A differential flip acts once. Neither parity conservation alone nor a correlated pair licenses separate addressing in the original grammar.

## Independent phase experiment

The two-wire RR vacuum coordinates are d = 1, i, j, k, −1, −i, −j, −k. BE.coords, vacuum, unique and action recover them from the 64 ordered pairs (a,ad). The odd sector K is ±k. CT.all_depth reduces signed words to four bits (a,b,z,r). The rotation r inverts the label. The shift is by the central minus sign controlled by b on ±j,±k and by a elsewhere. Lift l replaces z by z ⊕ (l AND b) on ±j,±k. A further sign appears on K when both t and r are 1. Ref.chart checks the finite coordinates used in Fourier.lean against this action. Ref.static_collision takes a flat real source and a meter with phase i on K and 1 elsewhere. Any word is a real signed permutation preserving K. The real part of the overlap is unchanged and the imaginary part can only reverse. Its squared modulus is unchanged on every word and lift.

For the repair, each device uses all eight tags. Write u and v for two arbitrary unit phase vectors. Draw p and h uniformly and independently in (ℤ/4)⁸. Each device reuses only its own draw and phases across two conditionally independent copies. No outcome reveals the keys. With the imaginary unit written ι, set

    fᵢ = uᵢ ι^pᵢ / √8                 gᵢ = vᵢ ι^hᵢ / √8
    ρ = I/16 + |f⟩⟨f|/2              E = I/2 + (|g⟩⟨g| − I/8)/2.

The density eigenvalues are 9/16 and 1/16 with multiplicities 1 and 7. The effect eigenvalues are 15/16 and 7/16, so E and I−E are both strictly positive. For word U the click probability is 1/2 + (|⟨g,Uf⟩|² − 1/8)/4 by expansion of the trace. Coding a click as +1 and the other outcome as −1 gives mean (|8⟨g,Uf⟩|² − 8)/128. Its diagonal has canceled. Private.agreement gives the conditional agreement probability (1 + mean₁ mean₂)/2.

Use identity 0000 followed by mixed turn 0101. Its permutation P exchanges i and −i. Its signs on the six fixed labels are +1 on ±1, (−1)^l on ±j and (−1)^(t⊕l) on ±k. Average the two lifts equally and incoherently.

![Ordered edge contributions after both phase averages and the lift average](edges.png)

Private.no_first kills each off-diagonal edge in a single return. Private.second shows that two edges with the same private mask survive exactly if the second is the reverse of the first. The surviving value is 1 for arbitrary continuous offsets. The source and meter keys are independent. Applying this result twice requires both endpoints to be fixed by P. Private.surviving, reduceTerm and contract handle all ordered indices before reducing to the reversed edges. The signed contribution equals the squared sum of fixed signs minus the number of fixed labels. The latter subtraction removes the diagonal.

| Twist | Lift 0 | Lift 1 | Mean S | Agreement |
|---|---:|---:|---:|---:|
| 0 | 30 | −2 | 14 | 1/2 + 14/32768 |
| C76 | −2 | −2 | −2 | 1/2 − 2/32768 |

The two neutral edges contribute 2 in both cases. Mixed neutral–exchange edges cancel under the lift average. The 12 exchange edges contribute 12 versus −4. Exactly eight ordered j–k edges reverse. The agreement gap is 1/2048. Neither outcome by itself is informative. This is statistical identification from exact probabilities, with overlapping finite-sample distributions.

![Agreement shift as joint memory retention varies](memory.png)

For independent retain-or-redraw memories with respective retention probabilities r and s, the shift from 1/2 is multiplied by rs. Either full redraw kills the paired signal. Private.retention proves recovery exactly when both probabilities are positive. Private.universal permits arbitrary unrelated initial phases and unknown positive common scale in its stated range. A zero scale gives both targets at 1/2. Arbitrary correlated drift, unreported selection of favorable runs, unknown additive bias and gains of unknown sign are outside this guarantee.

## Complete menu and verification

![Exact separation across the sixteen by sixteen word menu](pairs.png)

Ref.fixed and combined reduce label matching and the relative sign to the difference mask. Ref.menu checks the signed-square formula over all ordered pairs and independent lifts by kernel reduction. Exactly 64 pairs work, precisely when b and r both differ. All have S = 14 versus −2. The 192 collisions are listed alongside them in [pairs.json](pairs.json) with rows [first, second, S₀, S₁] and index 8a+4b+2z+r. This menu describes the private randomized measurement with two signed words. It does not bound arbitrary instruments outside that model.

The [native computation](verify.py) factors all 3,136 pairs of directed off-diagonal edges, checks the full menu directly and independently counts the two squared overlaps by integer convolution over permutation cycles. Each [00](distribution00.json), [01](distribution01.json), [10](distribution10.json), [11](distribution11.json) file gives [first squared numerator, second squared numerator, multiplicity] for twist and lift. Each sums to 2³² assignments at unit initial phases. Lean handles the continuous offsets. Obelisk core finite and local recovery run ten tests on equality-coded columns. The seven distinct paired score columns are grouped before the native minimum search. Its minimum one counts a probability column. Private.min_returns counts the two returns used to obtain that column. The native finite tests include grid checks and collision witnesses. The all-depth result comes from Lean.

Run `bash audit.sh` to verify the sealed study and parent hashes. Run `bash replay.sh` from this folder to reproduce the 79 earlier fixtures, four sequential Lean checks, native records, figures and controls. The logs are [Probe](probe.txt), [Words](words.txt), [Channels](channels.txt) and [Fourier](fourier.txt). All 440 declared theorems across the four files, including inherited results, have axiom reports. Lean 4.36.0 used `-j1 -DwarningAsError=true` with the existing cache and no builds. The audit allows only propext, Classical.choice and Quot.sound. The native SHA-256 is `2c7022ac2460eda8873e54dbe289b4b637414e5d223f885bffe5e9c1821a3150` in [expected.json](expected.json) and [checked.json](checked.json). The visualization controls were checked against every menu entry with [test.js](test.js).

The files are checked separately. Interpreting a laboratory diagram as a permitted path, expanding the Born trace into the stated edge coefficients, normalization by the physical density and effect, and identifying independent classical sampling with the factored finite averages are mathematical steps documented here. The Lean claims concern the defined paths, channels, finite sign tables and phase moments. They do not certify a laboratory implementation or all operations of an unrestricted fusion 2-category.

## What the record forced

Every boundary-generated reference compensates the data-sector difference. Every linked phase record consequently has a fibre containing both bulk bits. The independent fresh-frame model also collides under adaptive repetition. No finite length or reference dimension repairs either stated obstruction.

## What it did NOT force

Stable private devices alone do not guarantee detection. The quarter-turn meter on K gives the same entire panel for both bits. The positive protocol supplies local phase writing, private retention, two separately scheduled closures, full-support mixed preparation and unsharp readout, the lift distribution and a calibrated midpoint. None of those additional device capabilities follows from the generated-reference proof.

## Exact minimum repair

Within the private randomized terminal experiment, all single-return marginals collide. Two returns with different b and r and one agreement probability separate. Any positive joint retention in the independent retain-or-redraw model suffices at exact precision. Zero joint retention leaves an exact collision. This does not establish the fewest local phase settings, the optimal finite-shot cost, or an absolute minimum over larger device languages.

## Next foundational reduction

Remove the supplied per-tag phase controls. Test whether the boundary can realize a second-moment preparation and readout with a surviving j–k edge through a specific operation allowing separate returns. Prove that operation from the wire grammar or exhibit a new obstruction. A cup rotating both arms together already fails.
