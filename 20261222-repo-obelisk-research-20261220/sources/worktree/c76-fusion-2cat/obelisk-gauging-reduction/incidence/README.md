# Which boundary miss has to be exact?

[Interactive experiment](index.html) · [Lean reduction](Prune.lean) · [Signed detector](Joined.lean) · [Price proof](Optimal.lean) · [Verification](verify.log)

**Independent hidden uncertainty can be removed from the search for a single exclusive terminal hit.** Pull the requested test backwards through the apparatus. At each uncertain miss keep the current tests and add at most one cap. For m uncertain binary strengths, at most m+1 tests with calibrated operations alone determine the zero set of all 2^m settings. This is an exact statement about support at every finite depth.

For the C76 three-return experiment, this gives different answers for two resources.

| Fixed ordered first-hit experiment | Result |
|---|---|
| Native second strip, independent uncertainty at every retained miss | Every tested hit has support in both worlds. Early loss is common. No finite classical reset strategy can certify either world. |
| Native second strip, at most one calibrated miss | Two verdicts in one ordered apparatus are impossible. At least two calibrated occurrences are necessary. Sufficiency stays open. |
| Arbitrary common weighted strip, every retained miss uncertain | An untwisted-only hit is impossible, including at arbitrary finite depth. |
| Weighted strip, ideal planar tests, no terminal reflection | Both verdicts require three tests, two retained misses and a discarded hit possible in both worlds. One construction attains all three bounds. |
| Weighted strip, nonzero hit efficiency, mixed precise and uncertain tests | Exactly one calibrated miss suffices for both exclusions. L9 can be exact while L6 varies. Equal success rates below refer to ideal tests. |

![Three ports](apparatus.png)

## Experiment and quantifiers

Inherit the [three-return instrument](../three-returns/README.md) and [execution study](../execution/README.md). U is untwisted and V is C76. Eight alternating wires have Q₈ tags in order 1,i,j,k,−1,−i,−j,−k and offset bits e. X,Y denote bits 0,1. At position r the source site is Y(tag) XOR ((r mod 2)e), the target differs by e. Matched legs agree in tag and offset. A cut (a,l,b) rotates left by a, left multiplies l tags by the draw, and moves b positions to the end of that block. Active offsets XOR to zero and prefix offsets XOR to Y(draw). The sign exponent is t X(draw) times the sum of e X(tag) on the active interval, t=0,1. Each cut contributes 1/2.

Prepare L13. Use (0,4,2), strip A, (2,4,0), common strip x, then (a,4,2), a=0,2,4,6. A starts at D1426 with numerators 4I−E on bonds 0,1,6,7 and denominator 4⁴8². Terminal reflections are absent. L0 through L13 index planar eight-end matchings. D0 through D1429 index planar sixteen-end diagrams in [recursive partner order](../strip-intersection/census3.py), reversed input then forward output. A native strip composes paired cups, caps, identity and adjacent I−E/4 with E²=8E. The extension supplies x as one coherent list on D. No operation reads the start or draws. The verifier uses 512(a/2)+64g+8h+k. Each world has 2,048 addresses. Hidden histories contribute separate squares. Darkness means zero at every address, as required for a fresh full-support mixture. The exclusive hits exhibited here are live separately at every start.

Let Mj be the final raw amplitude row for Lj, with world and history implicit. Uj x and Vj x collect these in each world. Gij=8 to the number of closed components after gluing Li to Lj. The normalized overlap is Gij/4096, positive for every pair. A miss at cap c acts on each raw amplitude as

    Mj → Mj − r (Gjc/4096) Mc.

For real 0<r≤1 the retained operator is I−r Pc, with Pc the orthogonal projector. Its complementary hit effect is r(2−r) Pc. More generally a residual η on Pc has miss Qc+η Pc and hit effect (1−|η|²)Pc, Qc=I−Pc. All support arguments about observed hits require nonzero efficiency. Hits end the trial. The miss state continues coherently. Early losses, unused hits and the final miss can be reported together. No intermediate unitary, external memory across unclosed trials or setting-conditioned instrument is silently included. The all-depth statement concerns these terminal tests after three sampled returns.

## Backward elimination and the Obelisk record

For a target bra b and uncertain miss c acting on the preceding state X, evaluate

    d b(X) − r β Xc,     β = b(G·c),     d ≠ 0.

A gate has at least two distinct possible values of r in common-denominator units. Require all combinations of hidden values to be possible given any relevant earlier branch. Probabilistic independence suffices and exact probabilities are immaterial. Subtract the two zero equations. Both vanish iff b(X)=0 and either β=0 or Xc=0. This remains sufficient for every additional strength. A fixed but unknown common drift across the apparatus need not have this Cartesian support.

Start from the single desired bra. Sweep towards the source.

1. At a calibrated operation pull every active bra back through that operation.
2. At an uncertain miss retain every active bra. Add the single bare cap c iff some active bra couples to c. Multiple callers need the same cap.
3. At the source test each remaining bra for darkness. All must be dark for the original event to be impossible.

[Prune.exactMenu, extract, shortlist and size](Prune.lean) establish this reduction. The candidate list consists of the full calibrated subsequence and the calibrated prefix ending at each possible earlier stop. Remove unreachable entries by the coupling test. If V is dark and U live, at least one surviving test is V-dark and U-live. Its terminal may be earlier. This proves existence of a shorter experimental witness when these omissions and stops are permitted. The list bound counts evaluated bras, with no claim of linear arithmetic time or preserved success probability. The result for one hit does not put two separately extracted tests into the same apparatus.

When every miss is uncertain, [Leak.closure](Leakage.lean) collapses the criterion further. Every pair overlaps, so the only needed record is the union of raw caps visited, including the final cap. Repetition and order drop out of darkness. In particular the first possible hit in one world stays possible at every later test in a fully uncertain segment. With a native strip the [inherited crossing reduction](../strip-intersection/README.md) and [55 families](../three-returns/README.md) give live raw caps in both worlds. The first exclusive verdict requires a calibrated occurrence strictly before it. The opposite verdict needs one from the first verdict's miss up to, but excluding, the second. [Leak.twoIntervals](Prune.log) supplies the two segment obstructions. This applies to one fixed ordered sequence. Fresh adaptive trials inherit equal support in the fully uncertain native case by the [first-difference argument](../execution/Probe.lean).

## Why even perfect tests must discard a possible hit

A single diagnostic works simultaneously on all caps and all 1,430 input coefficients. Let J=[Y(g)=1][h∈{±i}], Z=J(−1)^Y(k). The common subspace D of history functions is spanned by

* four copies of Z supported on the four individual starts,
* J[k=1], with 1 the group identity, and
* [Y(g)=1,Y(h)=0,Y(k)=1,X(g) XOR X(h) XOR X(k)=1] (−1)^X(h).

[Frame](frame.json) stores the pivot-normalized rows B with pivots I=(131,136,137,648,1160,1672). Write Fv=v−Bᵀv[I]. Then

    ker Uj = ker(F Vj)   for all fourteen j,
    D = sum over j of Vj(ker Uj),     dim D = 6.

[certify.py](certify.py) checks full integer dependencies of the stacked rows and nonzero minors modulo 1009 on both sides. The exact upper bounds and lower minors agree. [gains.py](gains.py) takes independent U rows first, appends independent V rows, sets U to zero and uses each remaining basis coordinate in turn. These assignments are possible by row independence. It expresses their six pivot values by rational dependence and eliminates over fractions. The cumulative dimension reaches six. Any linear quotient making the kernels agree must kill every one of those images. Six is the minimum dimension discarded in this sense. The quotient is a verifier, with no physical six-bit assumption.

![Fourteen ranks](frame.png)

If Uc is dark, F Vc is dark too. Subtraction at c changes neither U nor F V up to a common nonzero scale. Initially a V-dark hit cannot be U-live. Thus the very first possible U hit must also be possible in V. To ever get an exclusive U hit, an earlier possible hit in both worlds must be rejected. [Vacuum.mustWaste and lower](Probe.lean) give the induction and exclude both orders of a two-test apparatus. The same proof works with a nonzero common scale and arbitrary contraction coefficient. This excludes replacing the discarded hit by any number of previously conclusive tests.

## Construction and calibration

Use the common [241 signed terms](opt5.json), 124 positive and 117 negative, with integer scale q=dx. Test L6 first, keep its miss, test L9 and discard its hit, then test L13. The three overlaps 6–9, 9–13 and 6–13 are 1/8, 1/8 and 1/64. Hence

    ⟨13| Q9 (I−r P6) = ⟨13| − ⟨9|/8

for every first strength r. The first component cancels because 1/64=(1/8)². Define P=M6, E=8M9−M6 and W=8M13−M9. At ideal strength the three hit amplitudes before the common denominator are P, E/8 and W/8.

| Hit | U at each start | C76 at each start | Report |
|---|---|---|---|
| L6 | 0 | −q Z, 64 live histories | C76 |
| L9 | 256 live | 256 live | inconclusive |
| L13 | 2q J[k∈{±i}], 16 live | 0 | U |

Both ideal successes have squared numerator 64q². L9 has a shared witness at g=h=k=1. The apparatus needs no public middle label. Dropping L6 completely leaves the two-test U-only detector. C76 alone needs only L6. The three-test minimum concerns both in a single ordered run.

For an ideal first test and middle residual η, the final C76 amplitude is ηE/64. At the identity triple P=0 and E≠0, so no first-strength change can cancel this leak. The exact ratio of false U rate to ideal success is |η|² times Σ|E|²/(64³q²), about 1111.4248 for starts 0,4 and 1110.9029 for starts 2,6. At 1% residual amplitude it is already about 0.111. This is a comparison of rates, independent of any prior on worlds.

![Leakage curve](leak.png)

## Balanced rates and exact preparation price

The forbidden rows P in U and W in V have rank 262. With the right exits added the rank is 265. [checksignal.py](checksignal.py) checks [106 exact row relations](signal.json), the 265-row minor and all duplicates. Write a,b for W in U at history 137 in starts 0,2 and d for P in V at history 136 in start 0. Let δ=b−a, B'=J[k∈{±i}], D'=J[k=−1]. The entire possible signal after forbidding both errors is

| Starts | W in U | P in V |
|---|---|---|
| 0,4 | a B' | d Z |
| 2,6 | b B' + δ D'/2 | (d−δ/8) Z |

For real coefficients equal success across starts and worlds requires 8a²=8b²+δ², (8d)²=(8d−δ)² and a²=(16d)². A nonzero δ forces 7a+9b=0 and δ=16d, incompatible with the last equation. Thus a=b and a=±16d. [Price.rigid](Optimal.lean) checks the integer proof after clearing denominators. The same factorization holds over the reals. This derives the shape used for optimization.

For a matching with m input caps there are m output cups. Normalize each cup and cap by √8, giving Dᵢ/8ᵐ. Charge Σ 8ᵐ |xᵢ| for a coherent linear combination of these contractions with the signal normalized to |d|=1. This price corresponds to a supplied controlled implementation with matched branch preparation and postselection, using squared branch weights proportional to 8ᵐ |xᵢ| and the chosen signs. It is specific to that resource model. The remaining denominator is 8192 × 4⁴ × 8² × 2³ = 2³⁰. For price K the success probability is 64/(2³⁰ K)².

| Architecture and sign | Terms in one optimum | Price | Success per trial |
|---|---:|---:|---:|
| [Previous reflected pair, +](opt0.json) | 255 | 18.051363 | 1.70357 × 10⁻¹⁹ |
| [Previous reflected pair, −](opt1.json) | 256 | 17.851152 | 1.74200 × 10⁻¹⁹ |
| [Three planar tests, +](opt4.json) | 230 | 5.801071 | 1.64954 × 10⁻¹⁸ |
| [Three planar tests, −](opt5.json) | 241 | 5.638969 | 1.74575 × 10⁻¹⁸ |

For the prior pair the comparison fixes the same signed history patterns, using its W/64 convention. The new apparatus improves the best of these two prices in probability by 10.0215×. At the displayed optimum independent retries still have an expected wait of about 5.73 × 10¹⁷ trials. No finite deadline gives certainty. This comparison uses the same normalization on both sides.

[direct.py](direct.py) checks the full integer signals independently of the LP. On the selected equations Mx=dx t, the dual y obeys |Mᵀy|≤dy w and dy Σ wᵢ|xᵢ|=dx yᵀt. Thus no input satisfying the selected equations can cost less, and the witness realizes the full equations. [Price.dual](Optimal.lean) proves the summation inequality. Floating-point optimization only proposed candidates. No coefficient-count optimality follows.

Even allowing an arbitrary relative phase between the two fixed patterns cannot reduce the best price. Fix the U phase and write the C76 phase as c+i s of unit modulus. If s≠0 and the complex input is x+i y, then x₊=x+(1−c)y/s and x₋=x−(1+c)y/s realize the two real endpoints. For λ=(1+c)/2 each squared coordinate magnitude is λ x₊²+(1−λ)x₋². Its square root dominates the convex combination of absolute values. Summing gives at least the smaller real price. For s=0 take real parts. This extension fixes the signal shapes. The real rigidity argument does not exclude more general complex signals with start-dependent phases.

A separate [positive combination](positive262.json) of 49 forbidden rows has all 1,430 entries between 9,999,316,752 and 19,538,263,121,920 inclusive. [positive.py](positive.py) verifies it. Any nonzero input whose phases lie in an open semicircle can be rotated to give strictly positive real part on its support. Pairing with this combination contradicts darkness. Thus at least two phases are needed for this exact three-port ordering and two antipodal phases suffice. Grouping arbitrary weights by sign is an extra choice.

## Native arithmetic and reproducibility

For the separate [56 directions](../execution/complements.json) after the exact L6 miss and at most one terminal reflection, the [prior joint sweep](../execution/jointq.log) ruled out both universal hits for 44 directions. For each of the other 12, [integer row certificates](certify.py) now give V-dark ⇒ U-dark even for freely weighted strips. Direction 27 gives equal rank 177 for U, V and the stack. For the native strip, [saturate.py](saturate.py) also eliminates 21,22,34,35. Row subtraction, multiplication by a unit and division of a divisible consequence by five preserve every exact zero. With 12 base-five digits initially, each division reduces precision by one. The [pairing engine](../three-returns/meet.cpp) tests the resulting mod-five conditions on all 2,027,025 projective pairings in each case. The [log](sat.log) uses index 2i+t for direction i and world t. Thus all 56 block U and 49 block both. Only C76-only support remains unresolved on 5,6,12,13,24,52,53. The modular survivors are candidates, without an integral lift.

The [language conventions](../concordance/Ontology.md) apply. [Frame](Frame.obl) and [Herald](Herald.obl) check bit assignments against compressed signed data. [Exits](Exits.obl) checks the two forced fibres, pooled free erasure and infeasible symbol. [Status](Status.obl) checks the three allowed zero patterns. [Robust](Robust.obl) illustrates elimination on a finite scalar grid. [Precision](Precision.obl) uses the common identity triple. [Pruning](Pruning.obl) checks the four precision choices across the full three-port witness. [Phase](Phase.obl) checks the generic Boolean cost of XOR versus conjunction. Its build units are separate from the circuit price. The [native requests](native.json) cover raw versus quotient status, raw and pooled reports, the exclusive subrecord and a synthetic 64-way control. The auxiliary bit counts are 1,0,1,1,0,6. The last control does not establish the dimension theorem. The dimension comes from exact linear algebra.

[Prune.lean](Prune.lean) includes [Probe.lean](Probe.lean) and [Leakage.lean](Leakage.lean)'s extension. It uses Obelisk.recovery_iff_constant_on_fibres for the quotient readout. [Joined.lean](Joined.lean) embeds the witness. [pack.py](pack.py) takes 343 distinct rows for both full verdicts and eight middle addresses, packs at radix 2⁶⁵⁶ and offsets digits by half the radix. The absolute product-sum bound has 649 bits. Lean checks the packed integer identity, every conclusive address, the common middle witnesses, Gram cancellation, exclusion and energy. [audit.py](audit.py) and [test.cjs](test.cjs) also sum all 569 distinct rows without packing. The kernel proves the generic integer implications and packed witness. Diagram generation, packing fidelity, matrix ranks, signs, LP certificates and native counts use separate executable checks. The scalar proofs extend by elementary linear algebra where indicated. No claim of a Lean derivation from the bulk category is made.

Run `source env.sh && python3 -B verify.py` for the short audit or `bash replay.sh` to reconstruct all 56 cap/start tensors, rerun exact certificate checks, the new modular scans, native programs, figures and single-file proofs. The source diagram routines and inherited large sweeps are pinned inputs. [rebuild.log](rebuild.log) records the tensor comparison. The inherited sweeps were verified by seed and count from two logs, without repeating the old C++ census. The local runtime uses macOS Core Graphics, Python with NumPy and SciPy, Node, the existing binaries and Lean 4.36.0 with one thread and warnings as errors. No project build. [Input hashes](INPUTS.sha256) · [Study hashes](SHA256SUMS) · [Lean reduction reports](Prune.log) · [Detector reports](Joined.log) · [Price reports](Optimal.log).

## What the record forced

The exact zero set of an uncertain terminal event factors through at most one clean test per uncertain gate plus the terminal itself. Under full uncertainty it reduces to the raw cap support set. Six exceptional history directions suffice and are necessary to make the two raw darkness tests agree by a common linear quotient.

## What it did NOT force

Neither the closed amplitudes nor the support decoder grants a weighted strip, a physical no-hit wire, reporting or permission. The [two laws](../execution/README.md) with identical static reads and opposite continuation permissions remain a collision. With a native strip and fully uncertain filters every hit and the pooled early loss occur in both worlds. Unequal probabilities can still convey statistical information. Arbitrarily correlated hidden settings, coherent memory across trials and other cut grammars require new premises.

## Exact minimum repair

For a common freely weighted strip and one ordered first-hit planar apparatus, three tests with one discarded live hit and two retained misses attain the zero-reflection minimum. Under the two-strength uncertainty model exactly one of those misses must be calibrated for two exclusions. In the displayed construction that miss is L9. With native strips two disjoint calibrated occurrences are necessary and a matching construction remains open.

## Next foundational reduction

For one exclusive event, search only calibrated prefixes and calibrated terminal tests. Uncertain insertions cannot improve the existence question when omissions and earlier stopping are permitted. For both verdicts on a native strip, the first unresolved resource level is two calibrated misses. Resolve the common-input constraints at both stops together. Separate optimizations of two exclusive witnesses do not give a single executable apparatus.
