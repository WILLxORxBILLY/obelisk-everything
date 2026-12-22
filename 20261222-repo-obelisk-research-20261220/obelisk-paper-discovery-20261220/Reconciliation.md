# Which results change when the records are joined?

[Search the library](index.html) · [Read all 269 entries](Catalogue.md) · [Scope of the search](Coverage.md)

The most consequential revisions concern the range of a theorem, the number of manuscripts built from one preprint, and the kind of evidence behind a counterexample. The identifiers below refer to the joined catalogue. Each entry links to the evidence, including earlier versions where available.

## 1. Six fermionic modes have a written global argument

[MS146](index.html#MS146) and [CONV-20](index.html#CONV-20) stop at a five-term family for twelve Majoranas. The [December 19 note](file:///Users/will/Downloads/Obelisk-Von-19Dec/N12-global.md) supplies the missing reduction and classifies equality. Its result for a normalized pure state of **either fixed parity** on six complex modes is

$$\min \nu_2=23/128, \qquad \max M_2=\ln(128/23).$$

Here the input to the balanced beam splitter is two copies of the state and ν₂ is the purity of one output marginal. The proposed optimizers are one Spin(12) orbit within each parity, up to global phase.

**Why the reduction works.** Simultaneous spin rotations preserve the Majorana contraction in the beam splitter, hence preserve the output purity. A single Majorana interchanges parity and reverses the beam splitter. Conjugating by parity on one factor reverses it back without affecting the purity for a fixed-parity input. It suffices to handle even states.

Maximize the absolute vacuum coefficient on the compact spin orbit. Even mode flips reach every even basis word, so the maximum is positive. For each pair of modes the two quadratures of pair creation and annihilation give independent tangent variations. Stationarity kills the real and imaginary parts of every two-particle coefficient. Only degrees zero, four and six remain. The Hodge dual of the four-form is a two-form. Its unitary skew normal form uses three disjoint pairs. Rephasing those pairs makes the three four-body coefficients nonnegative, leaving just the phase of the six-body coefficient. Thus every such orbit meets the span of the following words with the first four amplitudes nonnegative.

`000000   001111   110011   111100   111111`

**The independently tested part.** I expanded the two-copy amplitudes over swapped subsets, then contracted output rectangles for the purity. The 78 nonzero Laurent terms have phase powers 0 and ±2. The coefficients of both nonconstant harmonics are positive on the nonnegative amplitude domain, so π/2 is a minimizing phase. At that phase the eight supplied rational Gram blocks reproduce every coefficient of

$$128\nu_2-23\left(\sum_{i=0}^4a_i^2\right)^4.$$

All 60 leading principal minors were strictly positive. The independent calculation gives 23/128 on both proposed supports. [Checker](six_modes.py) · [Receipt](six-mode-check.txt) · [Gram data](file:///Users/will/Downloads/Obelisk-Von-19Dec/n12_exact_sos_cert.json)

**Equality.** Positive definiteness forces every block vector to vanish. The first block forces either equal support on the vacuum and the filled word, or equal support on the first four words. Encode each pair as 00 and 11. Three logical Hadamards generated up to phase by quadratic rotations take the cat to the four-word code. This explains why listing the two supports as independent extremal families would double count. The normal form and orbit steps are written proofs. My independent computation checks the finite arithmetic. Arbitrary superpositions of parities and the seven-mode problem fall outside this conclusion.

## 2. A second channel result was stored alongside the six-mode dossier

[When a discarded subsystem stops being free purification](index.html#P01) gives a candidate paper distinct from the finite-mode optimum. For finite N and a side channel F that measures orthogonal sectors and prepares states, merge identical outputs. Let m be the smallest sector dimension over the **vertices** of the resulting output hull. The written claim is

$$R(N\otimes F)=\max\{0,R(N)-\log_2 m\}.$$

R measures the asymptotic worst attainable output simulation cost in log input rank, with output-only trace distance. The upper construction resolves interior states into vertices and uses each vertex sector for purification with a common auxiliary space. For exact simulation, demanding an extreme output on every side marginal forces the input into that sector. This gives the converse rank bound at zero error. The note separately treats approximate simulation. Its ability to allow arbitrary correlations and nonorthogonal prepared outputs makes this worth reading alongside the resolvability drafts. The equality is reported from the [source argument](file:///Users/will/Downloads/Obelisk-Von-19Dec/Side-channels.md).

## 3. Two more observability sizes and one unresolved near-collision

[CONV-21](index.html#CONV-21) gives a conditional all-size result and unconditional sizes 2 through 10 in the frozen tree. The separate [landing record](file:///Users/will/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/LANDING.md) reports successful standalone compiles for [11](index.html#P02) and [12](index.html#P03). Both source hashes match the supplied manifest and both theorem names occur in each module. No integration or rebuild was performed. The general disjoint-sheet condition remains open. No checked size 13 is claimed here.

The [averaged-faces proposal](index.html#P04) concerns modified ring positions. It records exact elimination over the rationals and a smallest singular value around 1.2 × 10⁻²⁹⁹ at 300 digits. The author flags exact vanishing as unfinished. That is evidence for a counterexample, with no contradiction to the finite certificates above.

## 4. The proposed journal set has a different table of contents

The [journal rewrite pull request](https://github.com/WILLxORxBILLY/obelisk-v7-ship/pull/1) was open at inspection. Its [pinned tree](https://github.com/WILLxORxBILLY/obelisk-v7-ship/tree/df21893be803d4764f451caca28ea35aa1da62d9/papers) contains eleven article sources, one conference edition and one companion note. The author describes the proofs as unchanged. That description has not been established by a proof-by-proof comparison.

|Earlier source|Proposed article or edition|Why retain the distinction|
|---|---|---|
|MS001|[BR01](index.html#BR01) Binary constraints|Small dimension separations, exponential amplification and a seven-equation ceiling. The smaller variable conjecture is separate.|
|MS002|[BR02](index.html#BR02) Abelian-invisible cocycles and [BR03](index.html#BR03) sign-action note|The physical trace changes from +8 to −8. The companion is an abstract involution and probe result.|
|MS003|[BR04](index.html#BR04) Even Clifford contractions|Sharp Schatten thresholds and a finite entropy certificate have different hypotheses. Preserve the reviewed and maintained eight-mode versions MS156 and MS045.|
|MS004|[BR05](index.html#BR05) Walsh divisibility|Explicit cycle polynomials and gate versus width bounds.|
|MS005 and earlier MS019|[BR07](index.html#BR07) Holonomy|Preserve the later qualifications on the earlier proof.|
|MS006|[BR08](index.html#BR08) Hyperbolic quadrics|Odd-radius supersaturation and unique decoding.|
|MS007|[BR06](index.html#BR06) Alternating hexagon|The escape horizon 2d+1 is attained for every site dimension d ≥ 1.|
|MS007|[BR09](index.html#BR09) Carrier algebra|A fixed task drops from one bit to h₂(1/4). A different, balanced task is locked by its index.|
|MS008 and MS020|[BR11](index.html#BR11) Noisy parity and [BR10](index.html#BR10) conference version|Same research line, separately packaged.|
|MS009|[BR12](index.html#BR12) Doubled cube|The vector value stays at least 1/√29 while the operator value is bounded by (3/r)^(1/4) at weight two.|
|MS009|[BR13](index.html#BR13) Recorded qubits|At fixed public statistics a stabilizer reaches its exact ceiling 13148/78125. A nonflat instrument beats it.|

The other nine packaged manuscripts MS010–018 include the 24-cell, residual Pauli corrections, genuine fermionic multi-entropy, finite-group gauging, conditional Sibson inequalities, zested categories, Bell constraints, pure-state tomography and entangled reference states. These lie outside that nine-family rewrite. The remaining manuscript records include substantial revisions, alternative expositions, collections and standalone papers.

## 5. Research that would disappear under a manuscript-only rule

**Early foundations.** [ARC-001](index.html#ARC-001) and [MS138](index.html#MS138) locate the conjecture in multiple collections. [ARC-002](index.html#ARC-002) restores the companion mathematics. A broad time-forced scalar law can realize every positive smooth path, so realization alone cannot select growth followed by decay. The lag counterexample and the corrected hypotheses belong beside the positive result. [MS137](index.html#MS137) preserves the separate three-layer manuscript.

**Geometry and measurement.** [ARC-015](index.html#ARC-015) gives gap ratios unbounded in both directions at fixed bandwidth, even with equal shadow contributions in one construction. ARC-017 through ARC-021 cover motion and cell geometry. ARC-024 through ARC-030 distinguish altered dynamics from biased inference caused by shared starts, calibration and self-selected targets. [P29](index.html#P29) gives an exact certificate for discarding a redundant normal using at most two retained normals in its conic model.

**Access costs.** [CONV-01](index.html#CONV-01) separates log₂ N adaptive half-circle questions from at least N/2 fixed orientations. [P20](index.html#P20) separates three adaptive settings from four fixed ones for 56 oriented turns. [P05](index.html#P05) counts exact probability settings. [P35](index.html#P35) requires paired histories. Adding those costs together or substituting sample counts would change the question.

**Composition.** [P07](index.html#P07) distinguishes an affine obstruction from the number of actually preparable states. [P11](index.html#P11) shows that removing four mandatory rows erases a finite nonlinear advantage. [P13](index.html#P13) gives indispensable transmission with zero mixed response. [P30](index.html#P30) classifies complete nonzero records as signed stars in the specified shared-site model. Each source identifies a different assumption that can be tested or removed.

**Collections.** [MS021](index.html#MS021) is the edited Exchange and reconstruction volume. MS022 through MS038 are its seventeen papers. The [archive matches](archives/exchange-alternate-sources.csv) preserve alternate sources for those same chapters. P21 and P22–27 give separate routes through the derivation book and six foundations chapters. Repeated derivations are acknowledged throughout this catalogue. Establishing priority across them requires comparing the actual claims and hypotheses.
