# Neil Turok's physics and Obelisk: where they touch


**Merged Dec 28 (commits 600c747c and b3b3baef, with Billy's yes):** `checks/turok/Hide.lean` (added to `build.sh` after `SizeInput`, which it imports; rebuilt here with Lean 4.36 and Mathlib), `checks/turok/obl/Hide_1_Signs.obl` and `checks/turok/obl/Codes_1_Swap.obl`, all matching the session's sha256; both `.obl` files pass `obelisk-lang run`. That the twins' difference after the sign sum is 1344 · 2^7 times Hide's expression is computed in Python (`hide.py`), not Lean. Codes_1_Swap's columns are a marked INPUT; its length-32 search reached 30 block structures, not all codes.

**Merged Dec 28 (commit 315725ab, with Billy's yes):** `checks/turok/obl/Four_1_Parts.obl`, matching the session's sha256; it passes `obelisk-lang run`. Its columns are a marked INPUT from exact counts (`four.py`, `why4.py`, `why1.py`).

**Merged Dec 28 (commit 86b10d93, with Billy's yes):** `checks/turok/obl/Balance_1_Parts.obl`, matching the session's sha256; it passes `obelisk-lang run`. Its columns are a marked INPUT from exact counts (`count.py`, `analyse.py`) over all 1028 stage-2 tables.

**Merged Dec 28 (commit de71ca82, with Billy's yes):** `checks/turok/obl/Why_1_Parts.obl`, matching the session's sha256; it passes `obelisk-lang run`. Its columns are a marked INPUT from exact counts (`why1.py`); stage 2 is one table.

**Merged Dec 28 (commit 663a2b43, with Billy's yes):** `checks/turok/obl/Digits_1_Stages.obl`, matching the session's sha256; it passes `obelisk-lang run`. Its columns are a marked INPUT from exact counts (the stage-3 table counted two independent ways, agreeing cell by cell; only one family of stage 3 counted).

**Merged Dec 27 (commit 4bc8df8c, with Billy's yes):** `checks/turok/obl/Signs_1_Stages.obl`, matching the session's sha256; it passes `obelisk-lang run`. Its columns are a marked INPUT from exact counts (checked against direct counting four ways; the first differing table recounted by a separate program).

**Merged Dec 27 (commit 146c800f, with Billy's yes):** `checks/turok/obl/Stages_1_Finite.obl`, matching the session's sha256; it passes `obelisk-lang run`. Its columns are a marked INPUT from exact counts in Python; one vector is fixed per symmetry class, and each class is checked on six random members, not proved.

**Merged Dec 26 (commit 2ef0cf8f, with Billy's yes):** `checks/turok/SizeInput.lean` and `obl/Size_1_Places.obl`, both matching the session's sha256; the Lean file builds with `build.sh` and the `.obl` file passes `obelisk-lang run`. The session's limits: that four places are needed (two and three are not enough) beyond the odd example is computed in Python, not proved; the `.obl` columns are a marked INPUT.

**Merged Dec 26 (commit fba9d760, with Billy's yes):** `checks/turok/CellCarry.lean` and `obl/Cells_1_Digits.obl`, both matching the session's sha256. The Lean file builds with `build.sh` and the `.obl` file passes `obelisk-lang run`. The session's limits: that readers built from cells cannot give the tie at three is computed, not proved; the `.obl` columns come from Lean and Python as a marked INPUT.

**Merged Dec 26 (commits 065a9ab1, 6e13ea42, 104595f6, 3877947d on `claude/turok-files`, with Billy's yes):** `checks/turok/Maxwell.lean`, `BitMaxwell.lean`, `CarryBound.lean` and four `.obl` files (`Carry_1_Readers`, `Gauss_1_Weights`, `Compare_1_Lift`, `Bound_1_Carry`). All seven match the session's sha256. The Lean files build with `checks/turok/build.sh` (Lean 4.36, Mathlib via the v6 root), and the `.obl` files pass `obelisk-lang`. The session's limits: Maxwell's theorem is classical (the proof is the session's); the `.obl` files take their columns from Python as a marked INPUT, so a pass tests the judgments, not the columns; that the bit reader still differs at three words is an exact count in Python, not Lean.
Agent-written, 2026-12-26, for Billy, by a nested research session (Opus 5.6, high effort) that the framework session started at Billy's request. It was saved here verbatim from the report that session sent back. Its checks are small scripts, not Lean. It did not rebuild Obelisk's Lean files, and nobody has rechecked its citations.

**Corrections sent later by the same session (Dec 26), not yet rechecked here.** A deeper pass by that session withdrew five points of this report:
1. "Obelisk's B cannot see negative norm" (§2.3) is wrong. Once a ghost parity κ is chosen, Prob(A) = 2ⁿ Σ_w (−1)^{B(w,κ)} |A_w|², so B is the sign in the Bateman–Turok probability rule (arXiv:2607.00096). That session reports Lean for one cell and a numeric check for one to three cells.
2. "The form of the interaction picks the ghost parity" (§2.3) is wrong. The action allows a whole family, and its members combine by Obelisk's crossing rule 2x − y (Lean, per that session).
3. "Obelisk's two exchanges have no such difference between them" (§2.1) is wrong. `FourStates.lean` shows only one of them respects fusion. On Turok's side, only the mirror keeps the action; the bang–future swap keeps only the equation.
4. The firing-gap framing (§2.4, §2.9) is out of date. Billy's decisions of Dec 24–26, recorded on branches `claude/modest-ramanujan-xt1cwm` and `claude/charming-lamport-jwhw0a`, lead to "every positive comparison is performed" (see `CHAIN.md`, step 50).
5. arXiv:2201.07279 is published: Phys. Lett. B 849, 138443 (2024).

That deeper report and its 15-theorem Lean file went to Billy in that session. They are not saved here.

**Later still (Dec 26): a finite ghost model, built in that session at Billy's request, not rechecked here.** As that session reports it:
1. In finite dimensions there is no negative probability in the process algebra exactly when one ghost parity makes every process weakly ghost-symmetric. Bateman–Turok state the sufficient direction. The converse is proved on paper, not in Lean, and may already be known. *Update from the same session:* both directions are now proved in Lean (`GhostParity.lean`: Lean 4.36.0, Mathlib v4.36.0, 37 theorems, no `sorry`, standard axioms only), for a family of processes on a finite space closed under sums, products, complex multiples and the G-adjoint. It reports that `leanchecker` passes and that nanoda, a separate checker, accepts the theorem and its 56,158 dependencies. Whether the result is already known, and whether it carries over to infinitely many states, are still open. The file went to Billy in that session and is not saved here.
2. On one cell, Obelisk's exterior and boundary are safe and the interior is not (Lean).
3. Turok's free box-squared field sits exactly on the boundary (Lean).
4. A ghost sector can perform exact transposition, with −1/2 on the singlet (Lean).

*Later still:* run with interactions on, that session reports four things. In the exact perfect-square theory the field stays on the boundary at every loop order; this rests on two symmetries and on published loop results. Any nonzero mass split sends the interacting field to the interior, where some process has negative probability; this corrects its earlier claim that a split one way is safe, which holds only for a free field. Loop numbers alone do not decide the side; one fact does: is the mass split zero? And a new Lean theorem shows that in finite systems one complex energy forces a negative probability, so no ghost parity exists. Its files went to Billy in that session. *And later:* asked whether ghost parity survives the Einstein term, that session reports no if it is added by hand in a real spacetime, for both signs. It survives if curvature makes the term in a de Sitter background, but that term has the opposite sign to real gravity's. Its test worlds are small computed models, and only the conformally flat part of gravity was treated. *With gravity's constraints kept* (full quadratic gravity, lowest-order waves), it reports that the clash changes form. In de Sitter space there is a window where ghost parity holds and the graviton has the right sign, but there the ghost mass must satisfy m² < 2H². That leaves no room for Newton's law inside the horizon, about 3 × 10³¹ short of the published bound. *Graviton and ghost:* no ghost parity that respects de Sitter symmetry can pair the graviton with its spin-2 ghost once gravitons interact. The only candidate is broken by the three-ghost coupling, which that session computed from the Weyl action in Turok's limit; the literature says symmetry fixes it, so it cannot be tuned away. A new Lean theorem: if detectors can tell ghosts from normal states, ghost parity must be exact or some probability is negative. *Merged report:* that session has merged its reports into one document, `turok-ghost-parity.md`, which went to Billy there and is not saved here. Its newest result: one number, the vacuum length q, decides where ghost parity can work. The Einstein coefficient is M² = −q/(6φ²). A Lean theorem says that if gravity is attractive (q < 0), no ghost parity that acts linearly on the fields leaves the vacuum unchanged. That matches the gravity/antigravity sign in Bars, Chen, Steinhardt and Turok (arXiv:1112.2470). **Rechecked here (Dec 26):** the session's 13 Lean files and 12 `.obl` files are saved in `checks/turok/`; all Lean files compile with Lean 4.36 and Mathlib, and all `.obl` files pass on `obelisk-lang` (see `checks/turok/README.md`). *Version 7* (section 7f) builds matter from the register and `.obl`. A donut's two loops form the four-charge plane; the crossing number mod 2 is the comparison B (F8); cut-turn-glue is the turn (F18). From B and the turns, with one marked physics input, `.obl` derives that fermions count with a minus sign (also in Lean). Asking for one graviton and whole numbers of states then leaves five known heterotic worlds. On one hidden circle: balanced matter gives zero energy at every size; SO(16)×SO(16), with more fermions, gives a valley at R = 1; worlds with more bosons have a tachyon; type II with a sign flip slides to a tachyon. Main limit: the valley is along the size only; arXiv:2307.13745 finds the same point goes downhill along Wilson lines, so nothing here is at rest. One guess (hot signed count tends to the loop energy) failed and was dropped. *Version 6* (section 7e) asks whether anything forces which space the string lives in. For the bosonic string on flat space and hidden circles, the amount is forced and the choice is not. Counting all states round a loop works only at a total of 26 directions among the cases tested (4, 10 and 25 fail). Circle size is not forced: five sizes pass, and size R and 1/R give identical products (Lean; the known T-duality). Smooth hot averages forget the size, while sharp counts stay 14 to 42 percent apart. The 16-dimensional spaces E8+E8 and D16+ agree on all level counts tested and on questions about 1, 2 or 3 shortest vectors, and differ at 4. Nearly all of this is known physics; the framing by records is the session's. Curved spaces and the superstring not tested. *Version 5* (section 7d): the closed bosonic string at lowest order, three waves in and three out, levels 1 and 2, built from the sphere integral. The test gives the known states with none negative: 3 at the massless level (graviton 2, dilaton 1) and 21 at level 2 in 4 dimensions. A 1% change of the first kind gives 13 states, 6 negative, at level 1. For six kinds of small change, a numerical certificate shows no mixture survives (repeated with three other wave sets and grids). A positive control survives: a small hidden direction of space gives 6 and 55 states, none negative. So these tests fix the string but not its space. Limits: the closed-string rival of section 7b is not one of the six kinds, so it is not settled; the superstring was not tested; small changes only; 85 of an expected 91 states at level 3 is unexplained. *Version 4* (section 7c) uses the record's own tools: smallest memory as the number of distinct futures (a matrix rank) and worst-case pair entropy. For the open bosonic string at lowest order, levels 2 and 3, in 4 dimensions, with three waves in and three out, the string has no negative state (6 and 13 states, matching the known ones); a rival with e = −0.01 jumps to 17 and 48 states, 5 and 15 of them negative. In a family of 8 kinds of small change a numerical certificate shows no mixture survives; a Lean theorem covers the step from certificate to conclusion. Not the closed string with gravity, so version 3's closed-string rivals are not settled; small changes only; the direction is known (arXiv:2312.07652, 2505.05553, 2603.04485). *Version 3* (section 7b) corrects version 2: an endless positive tower falls no faster than any single member (Lean), so endlessness does not escape the theorem. For the closed superstring amplitude, gravity's pull equals the sum over the tower (checked at five values); that rules out finite towers and, with bounded angle factors, towers with a highest spin. The critical dimensions 10 and 26 came out of the positivity tests, but a one-parameter family of rival towers passes the same tests in 10 dimensions up to level 10, so strings are not singled out. Lowest order only; not checked by a physicist. *Version 2 of its merged report* adds three results. (A) A Lean theorem for finite systems: with one negative direction, ghost parity can fix the vacuum only if its length is positive; if gravity is attractive, the only ghost is overall size. (B) Boyle and Turok's 36 dimension-zero fields have c = −8 per field, and c is a pair-creation rate, so gravity makes them with negative probability; the version ghost parity protects has c = +2 and cannot cancel the anomaly. Cline and Hell (arXiv:2603.05683) already argue that these fields break unitarity. (C) In a rule-based search of 16 worlds with attractive gravity, none with matter and only fields is safe at every energy; that uses matter loops only. It also withdrew the toy model proposed in section 7 of its second report: a turn that is other to κ does not preserve the indefinite inner product (it is not Krein-unitary). Its files went to Billy in that session.

**How to read the labels.**
- **[source]**: a paper or an Obelisk file says it.
- **[checked]**: I computed it myself in this session with a small script (sympy, mpmath or numpy). It is not a Lean proof.
- **[my reading]**: my interpretation. No source says it.

I did not rerun Obelisk's Lean files. Where I call an Obelisk step proved, that is the word of `CHAIN.md`.

## The answer in one paragraph

Turok and Obelisk do not say the same thing about the world. Turok's work is physics: fields, gravity, energies and numbers a telescope can test. Obelisk is an algebra of comparison: one yes/no pairing, its turns, and what a record can recover. But four pieces of the mathematics are the same. (1) In the simplest Boyle–Turok universe, the mirror through the bang and the swap of bang with far future are exactly Obelisk's two exchanges, and their signed forms obey XZ = −ZX. (2) Turok's 2022 result that the bang is a different kind of mirror from a wall turns on the same sign as Obelisk's quaternion step, with the same "no preferred axis" pattern. (3) Turok's 2026 "ghost parity" reduces, mod 2, to an Obelisk turn. (4) The rule for how path-integral contours change, reduced mod 2, is Obelisk's turn. All four are small, standard structures that appear in many places. So they show shared grammar, not that either theory supports the other. The most useful shared lesson is the firing gap: in Turok's own papers, symmetry also leaves a choice open, and an extra rule must close it. Obelisk today predicts none of Turok's numbers.

---

# Part 1. Turok's work

## 1.1 The CPT-symmetric universe

CPT means: swap matter with antimatter, reflect space, and reverse time.

**Core claim.** The universe after the big bang is the CPT image of the universe before it. The bang is a mirror. No inflation is needed. (Boyle, Finn, Turok, "CPT-Symmetric Universe", *Phys. Rev. Lett.* 121, 251301, 2018, arXiv:1803.08928; longer version *Annals of Physics* 438, 168767, 2022, arXiv:1803.08930.)

**Key objects.**
- The scale factor a(τ), the size of the universe in conformal time τ. Near the bang a ∝ τ, so it passes through zero and changes sign: a(−τ) = −a(τ).
- The vacuum. Early and late observers disagree on what "empty" means. Their two descriptions differ by a rotation through an angle λ(k) for each wave number k. The CPT-symmetric vacuum sits halfway, at λ/2.

**What is derived.**
- The mirror condition removes the badly behaved waves at the bang. This gives the right phase for the ripples in the cosmic microwave background, and no early vorticity.
- With the CPT vacuum, late observers see heavy neutrinos come out of the bang.

**What is assumed.**
- The universe is flat and full of radiation all the way back.
- The state is CPT-symmetric.
- One right-handed neutrino is exactly stable. A separate yes/no symmetry is put in for this.
- CPT alone does not pick the vacuum. The paper says there is "a continuous family of CPT-invariant vacua". It picks one because it minimises the energy at early and late times.

**Predictions.**

| Prediction | Where it stands |
|---|---|
| Dark matter is a right-handed neutrino of mass 4.8 × 10⁸ GeV | Not directly testable now. I redid the calculation and got 4.84 × 10⁸ GeV [checked]. |
| No long-wavelength primordial gravitational waves | Consistent. The limit is r < 0.036 (BICEP/Keck, *Phys. Rev. Lett.* 127, 151301, 2021). A clear detection would hurt the model badly. |
| The lightest neutrino has zero mass | Open. DESI finds a lightest mass below 0.023 eV, but also reports tension with the minimum from oscillations (Elbers et al., arXiv:2503.14744, 2025). |
| Light neutrinos are their own antiparticles | Not seen yet. The limit is 28–122 meV (KamLAND-Zen, *Phys. Rev. Lett.* 135, 262501, 2025). With a massless lightest neutrino in the normal order I estimate about 1.5–4 meV, far below reach. |

**An important update.** In 2026 the authors looked at a problem with their own picture. If the radiation era goes back to the Planck temperature, simple estimates give far too much dark matter. They now use quadratic gravity, which has a coupling f₂. If f₂ is below about 7 × 10⁻⁵, the old mass (about 5 × 10⁸ GeV) survives. If it is larger, the mass is lower, about 2 × 10⁻⁴ f₂⁻³ GeV. (Boyle, Turok, Vaibhav, arXiv:2609.11750, 2026.) So the mass is no longer a single fixed number unless f₂ is small.

**The arrow of time.** All fields must meet a boundary condition at the bang, but not at the far-future end. The authors say this "seems to suggest" why entropy grows away from the bang. (Boyle, Turok, "Two-Sheeted Universe, Analyticity and the Arrow of Time", arXiv:2109.06204, 2021.)

**The strong CP problem.** This is the puzzle of why the strong force treats matter and antimatter alike. They claim the mirror solves it without a new particle, by treating the Standard Model as the limit of a left-right symmetric theory. (Boyle, Teuscher, Turok, arXiv:2208.10396, 2022.)

**Status.** A serious minority proposal. The first papers are peer reviewed. It is not refuted and not the mainstream view. Volovik published a short comment on other ways to continue through the bang, including one with negative temperature (*JETP Lett.* 109, 682, 2019, arXiv:1902.07584).

## 1.2 The entropy of the universe

**Core claim.** Count the gravitational entropy of whole universes. The count favours universes that are flat, smooth and have a small positive cosmological constant, like ours. (Turok, Boyle, arXiv:2201.07279, 2022; Boyle, Turok, *Phys. Lett. B* 849, 138442, 2024, arXiv:2210.01142.)

**Key objects.** The exact solution a(τ) is an elliptic function. It repeats in real time and also in imaginary time. A repeat in imaginary time means a temperature. That is the method Gibbons and Hawking used for black holes in 1977.

**What is derived.** The entropy formula. For nearly flat universes with radiation it scales as the radiation entropy times λ^(−1/4).

**What is assumed.** That the Gibbons–Hawking method applies to a whole expanding universe; which contour to integrate on; and that λ may vary between members of the ensemble. The papers do not give the microscopic states being counted. They promise that for later work.

**A detail that matters below.** For universes like ours the global temperature comes out *negative*. The paper calls this a possible "important clue".

**Status.** The 2024 paper is peer reviewed. The entropy argument is an interpretation, and I found no independent confirmation. It explains known facts, so it is not a sharp new test.

## 1.3 The Weyl anomaly and "36 fields"

**Core claim.** A theory with no built-in scale usually picks one up from quantum effects. This is the Weyl anomaly. Boyle and Turok add 36 unusual scalar fields of "dimension zero". These cancel the vacuum energy and both parts of the anomaly at lowest order. (arXiv:2110.06258, 2021.)

**The arithmetic.** Let n₀ be ordinary scalars, n½ Weyl fermions, n₁ gauge fields, and n₀′ dimension-zero scalars. Three sums must vanish:

- n₀ − 2n½ + 2n₁ + 2n₀′ = 0
- n₀ + (11/2)n½ + 62n₁ − 28n₀′ = 0
- n₀ + 3n½ + 12n₁ − 8n₀′ = 0

The only solution is n½ = 4n₁, n₀′ = 3n₁, n₀ = 0 [source; checked]. The Standard Model has n₁ = 12. So n½ = 48, which is three generations of 16.

**What is assumed.** The gauge group (that is where 12 comes from), 16 fermions per generation, free fields only, and no fundamental Higgs field (n₀ = 0). So it does not derive the number of generations from nothing. It ties that number to the gauge group. The authors say they have "no conclusive answer" to "Why 36?".

**The ripples.** A follow-up uses these fields to explain the primordial density ripples. It predicts a spectral tilt n_s ≈ 0.958 and an amplitude of (12.9 ± 4.5) × 10⁻¹⁰, against a measured 21 × 10⁻¹⁰. (Turok, Boyle, arXiv:2302.00344, 2023.) The abstract says this rests on "two key theoretical assumptions", which the paper says are not yet verified. It also extrapolates over more than 30 powers of ten in length.

- Planck gives n_s = 0.9649 ± 0.0042 (arXiv:1807.06211). The prediction is 1.6 standard errors low.
- ACT combined with Planck and DESI gives 0.974 ± 0.003 (Louis et al., arXiv:2503.14452, 2025). The prediction is about 5 standard errors low.

Those two gaps are my arithmetic. They ignore the theory's own uncertainty, which the paper does not state for n_s. The paper compared itself with a looser Planck fit, 0.9587 ± 0.0056.

**Status: disputed.**
- *Against.* Cline and Hell, "Pathologies of dimension-zero scalar fields" (arXiv:2603.05683, March 2026). They say the fields contain a ghost (a state of negative norm), do not properly cancel the vacuum energy, and cause a new force that is ruled out.
- *Caution.* Tseytlin (arXiv:2212.10599, 2022) discussed how a related interacting theory fails to be unitary, meaning its probabilities do not add up properly.
- *For.* Bateman and Turok, "Escape from Ostrogradsky via Hidden Ghost Parity" (arXiv:2607.00096, June 2026). They accept that the ghosts exist. They work in a Krein space, where lengths may be negative, and show that all tree-level probabilities are still positive in one such theory. "Tree-level" means the simplest order. They say the extension to higher orders is not done.

This changes the 2021 position. Then, a gauge symmetry was said to remove all particle states. Now, the authors say the key is ghost parity, "not shift symmetry".

## 1.4 Path integrals in real time

**Core claim.** Feynman's sum over histories can be done directly in real time. You bend the integration path into complex numbers, onto surfaces called Lefschetz thimbles, where the sum converges.

**Key objects.** Saddle points (complex classical histories), a thimble J for each saddle, and a whole number n that says whether that saddle counts. The number n is how often the original path crosses the matching uphill surface K.

**Main papers.**
- Witten, arXiv:1001.2933, 2010: the general method.
- Turok, "On Quantum Tunneling in Real Time", arXiv:1312.1772, 2013.
- Tanizaki, Koike, *Annals of Physics* 351, 250, 2014, arXiv:1406.2386. They are not Turok's coauthors here; they worked in parallel, and they flagged a hard problem in infinitely many dimensions.
- Feldbrugge, Lehners, Turok, "Lorentzian Quantum Cosmology", *Phys. Rev. D* 95, 103508, 2017.
- Feldbrugge, Pen, Turok, arXiv:1909.04632, 2019: the same method for radio astronomy.
- Feldbrugge, Turok, "Existence of real time quantum path integrals", arXiv:2207.12798, 2022.

**The fight over the beginning.** Feldbrugge, Lehners and Turok used the method against the Hartle–Hawking "no boundary" idea. They found that gravitational ripples would be wildly unsuppressed (*Phys. Rev. Lett.* 119, 171301, 2017). Diaz Dorronsoro, Halliwell, Hartle, Hertog and Janssen answered with a different contour (*Phys. Rev. D* 96, 043505, 2017). Turok's side replied that no contour works (*Phys. Rev. D* 97, 023509, 2018). Halliwell, Hartle and Hertog then defined the state without any path integral (*Phys. Rev. D* 99, 043526, 2019). Di Tucci and Lehners found that changing the boundary condition gives a stable answer (*Phys. Rev. Lett.* 122, 201302, 2019).

**Status.** The mathematics is sound and used widely. The verdict on "no boundary" is still disputed, because it depends on the chosen contour and boundary condition.

## 1.5 Earlier work

**Hawking–Turok instantons.** Open inflation can start without a false vacuum (*Phys. Lett. B* 425, 25, 1998). The simplest version gave a matter density of about 0.01, far too low. Vilenkin argued that such singular solutions have unacceptable consequences (*Phys. Rev. D* 57, 7069, 1998). Linde also objected (*Phys. Rev. D* 58, 083514, 1998). *Status:* the simple version conflicts with the nearly flat universe we see.

**Ekpyrotic and cyclic models.** The bang is a collision of two sheets (branes), and it can repeat. (Khoury, Ovrut, Steinhardt, Turok, *Phys. Rev. D* 64, 123522, 2001; Steinhardt, Turok, *Phys. Rev. D* 65, 126003, 2002.) Kallosh, Kofman and Linde raised fine-tuning problems (*Phys. Rev. D* 64, 123523, 2001). *Prediction:* very small long-wavelength gravitational waves. *Status:* not refuted as a class, and not accepted. The hard part is the crossing from crunch to bang.

**Passing through the bang.** Bars, Steinhardt and Turok used local scale symmetry to continue through it (*Phys. Rev. D* 89, 043515, 2014). Gielen and Turok did it in a simple quantum model (*Phys. Rev. Lett.* 117, 021301, 2016). These lead into the mirror universe.

## 1.6 Other recent work, 2024–2026

- **Black mirrors.** The horizon joins to its own mirror image, with no inside and no singularity (Tzanavaris, Boyle, Turok, arXiv:2412.09558, 2024). Dray and Hellaby agree that there is no singular layer at the horizon. But they find that smooth paths cannot stay timelike across it, and say this "suggests that the black mirror spacetime may be unphysical" (arXiv:2606.21805, 2026).
- **Fixed points.** Free fields like the Standard Model plus 36 scalars can give finite gravitational sources (Boyle, Turok, Vaibhav, arXiv:2509.09346, 2025).
- **Free boundary at the bang.** If the action may vary freely there, chaotic beginnings are excluded and smooth ones are allowed (Tzanavaris, Boyle, Turok, arXiv:2606.18128, 2026). This gives the mirror condition a new footing.
- **Loop calculations.** Anderson, Bateman, Herzog, Turok, arXiv:2608.12210, 2026.

The papers cited here by arXiv number alone showed no journal reference on arXiv when I looked, or I did not look one up. Treat them as preprints.

---

# Part 2. How Obelisk relates

## 2.0 What the repository already says

Almost nothing. The one real mention of Turok I found is a row in `4-outside-problems/.../frontier-second-pass-20261220/Deposits.csv`. It is the abstract of somebody else's paper, which compares its idea with "Boyle and Turok's CPT-symmetric universe". The other hits for "Turok" are random letters in encoded data. Boyle appears as an author in two saved arXiv listings.

The nearest existing thread is Philip Mannheim, in the v6 `research/thinkers-2026-12-10` notes: "CPT from three iπ boosts". That bears on point 2.5 below. I searched text files, not the contents of zip archives.

## 2.1 The two exchanges: same object, exact

This is the strongest match I found.

**Turok's side [source].** Take a universe with radiation r, vacuum energy λ and curvature κ. The equation for its size is

ȧ² = (r − 3κa² + λa⁴)/3 (arXiv:2109.06204, eq. 3).

The paper notes two symmetries:
- the **mirror**: a → −a, through the bang;
- a **duality**: a → 1/a with r and λ exchanged. After rescaling, this is a → a₀²/a, where a₀ = (r/λ)^(1/4). It swaps the bang (a = 0) with the infinite future (a = ∞).

**Obelisk's side [source].** `Obelisk/Distinctions.lean` puts *is, is not, both, neither* on a projective line, with two exchanges:
- `exchBoth (u, v) = (u, −v)`, which swaps *both* and *neither*;
- `exchIs (u, v) = (v, u)`, which swaps *is* and *is not*.

**The match [checked].** Write a/a₀ = u/v. Then the mirror is `exchBoth` and the duality is `exchIs`, exactly:

| Obelisk | Point on the line | In the Boyle–Turok universe |
|---|---|---|
| is | 0 | the bang |
| is not | ∞ | the infinite future |
| both | +1 | radiation equals vacuum energy, our sheet |
| neither | −1 | the same moment on the mirror sheet |

As maps on a, the two exchanges commute. As signed 2 × 2 matrices they are Z and X, and XZ = −ZX. That is Obelisk step 8.

There is more. The full solution a(τ) lives on a torus. The mirror, the duality and both together are shifts by its three half-periods. I confirmed this numerically to about 15 digits. So the three nonzero profiles of Obelisk's "one other pair" match the three half-shifts of the Boyle–Turok torus, and B records which signed lifts anticommute.

**Limits.**
- Obelisk did not predict this. Any two such reflections give the same pattern.
- It holds only for radiation, vacuum energy and curvature. Add ordinary matter (a term μa) and both simple forms fail [checked]. Three paired exchanges of the four roots still exist, and their signed forms still anticommute [checked], but they no longer mean "mirror" and "bang–future swap". Boyle and Turok save the mirror by arguing that matter density goes as |a|⁻³ far from the bang.
- The duality is a symmetry of the background only. The paper says massive fields behave well at the bang but not at the far-future end. So real matter breaks the swap. Obelisk's two exchanges have no such difference between them.

## 2.2 The bang as a mirror and the quaternion step: same sign, same pattern

**Turok's side [source].** arXiv:2208.10396 asks how a spinor (an electron-like field) reflects. The simplest rule ties a field to its own antimatter partner. For fermions this rule is consistent only if (−n²) = 1, where n is the direction normal to the mirror. An ordinary wall passes. The bang fails, because its normal points along time. So at the bang each field must pair with a *different* field. The authors use this to explain why Standard Model fermions come in matching left and right pairs.

**The math [checked].** Write the rule as J(φ) = (n·σ)ε φ*. Do it twice.
- At a wall: J² = +1. J commutes with rotations about **one** axis, the wall's normal.
- At the bang: J² = −1. J commutes with rotations about **all three** axes.

**Obelisk's side [source].** Step 28 compares two signed lifts of the same two tests. The real lift gives the dihedral group, which has a preferred axis. The lift by i gives the quaternion group, which has none. `noPreferred_forces_q8` proves that "no preferred axis" forces the quaternion case.

**The match.** The two cases differ by the standard real-or-quaternionic sign (the Frobenius–Schur indicator): +1 for the dihedral group and −1 for the quaternion group [checked]. J² carries that same sign.

| | Preferred axis | No preferred axis |
|---|---|---|
| Obelisk | dihedral, sign +1 | quaternion, sign −1 |
| Turok | wall in space, J² = +1 | the bang, J² = −1 |

**Same or analogy?** The sign is the same mathematical object. That "no preferred axis" goes with −1 on both sides is my reading. Obelisk's theorem is about four finite charges, not spinors in spacetime. It does not prove Turok's result, and his does not prove Obelisk's.

A related textbook case: the lifts of space reflection P and time reflection T give the dihedral group in one sign convention for spacetime and the quaternion group in the other [checked]. Berg, DeWitt-Morette, Gwo and Kramer (*Rev. Math. Phys.* 13, 953, 2001) argue that experiments can sometimes tell the two apart. That is the closest known physics to Obelisk's "shared sign reference".

## 2.3 Ghost parity: same object, mod 2

**Turok's side [source].** The 2026 paper uses two fields, Ω and Υ, with pairing <ΩΥ> nonzero and <ΩΩ> = <ΥΥ> = 0. Ghost parity swaps Ω and Υ.

**The match [checked].**
- That pairing is <u, v> = u₁v₂ + u₂v₁. Reduced mod 2 it is Obelisk's B((a,b),(c,d)) = ad ⊕ bc.
- Ghost parity is the reflection that flips the ghost direction (1, −1). Reduced mod 2, it is Obelisk's turn by *both*. It swaps *is* and *is not*.
- The crossing law T_a T_q T_a = T_{T_a q} is the general rule for reflections, so it holds here too.

**What is lost.** Mod 2 throws away the minus sign that makes a ghost a ghost. Obelisk's B cannot see negative norm. So Obelisk has the skeleton of ghost parity, not its physical content.

**A shared remark.** The paper says there is "no preferred choice of ghost parity" in a Krein space. Something must pick one. In their theory, the form of the interaction does [my reading].

## 2.4 Thimbles and the turn: same formula, different job

When a path integral is changed smoothly, thimbles can jump. The classical rule for going around a singular point is the Picard–Lefschetz formula (textbook mathematics):

x → x ± <x, a> a.

Obelisk's turn is T_a(x) = x ⊕ B(x, a)·a. Reduced mod 2, they are the same formula.

**Example [checked].** The simplest integral with two saddles is the Airy integral, the basic model of tunnelling. Its two cycles generate a group of order 6. Obelisk's one other pair also generates a group of order 6 (step 22). The generators agree exactly mod 2.

**Limits.** Turok's papers mainly use thimbles to choose a contour and decide which saddles count. They do not mainly use this group. Mod 2 also loses sizes and signs, so it can say whether a coefficient is odd or even, not what the amplitude is.

**The deeper contact is the firing gap.** The action gives the saddles. It does not say which ones count. The contour says that, through n = Int(C, K). The no-boundary fight was a fight about C. In Obelisk's words: the comparison gives the possible turns, and a supplied datum says which one fires. This is an analogy [my reading], but a close one.

## 2.5 Boost, temperature and imaginary time: shared formula, different meaning

**Obelisk [source].** β = log((1+m)/(1−m)) is a distance in the disc, a boost parameter and an inverse temperature. Every value β ≥ 0 occurs (`beta_onto`), so nothing in Obelisk fixes a temperature.

**Turok [source].** Temperature is T = i/Δt, where Δt is a period in imaginary time. The geometry fixes it.

**The link.** Both rest on the same standard fact: a thermal state e^(−βH) repeats in imaginary time. In Obelisk the energy gap is set to 1. A real temperature needs a real Hamiltonian, which `CHAIN.md` lists as supplied.

**Three exact but modest checks [checked].**
1. A boost through the imaginary angle iπ turns (t, x) into (−t, −x). This is the known route from boosts to CPT. It needs complex numbers, which Obelisk also supplies by hand.
2. In the radiation and vacuum universe, let p be the vacuum share of the energy. Then Obelisk's β equals 4·ln(a/a₀). It is zero when the two are equal, and the bang–future swap flips its sign. This β measures expansion. It is not a physical temperature.
3. For each neutrino wave, let n be the CPT vacuum's occupation as late observers count it. Then Obelisk's δ = 4n(1−n) equals sin²λ, the mixing strength between the early and late vacuum. For long waves n goes to ½, so δ goes to 1: a fair coin. The state halfway between two opposite ends has weight ½, as in Obelisk step 41.

Both sides allow a negative temperature. In Obelisk it is only the exchange of the two answers. In Boyle and Turok it is unexplained.

## 2.6 Entropy: the same word, two different quantities

- Obelisk's entropy steps (13–18) concern one yes/no answer. δ = 1 is one full bit.
- Turok's entropy counts states of a whole universe, of order 1/λ in Planck units for pure vacuum energy. It comes from an action, not from a record.

There is no shared object here. One Obelisk result is still a fair warning: "Equal entropy can hide opposite energy" (step 18), and the weights are supplied (step 41). In the same way, Turok's argument needs a rule that says all universes in the ensemble may be compared by e^S. That rule is assumed.

## 2.7 Economy and "nothing supplied": same attitude, different ledger

Both programmes try to add as little as possible. Obelisk keeps an explicit list of what is supplied. Turok's papers state assumptions, but in the text and not as a ledger. This is my list for him:

| Turok supplies | Closest item on Obelisk's list |
|---|---|
| Einstein or quadratic gravity, and an action | a generator with a time |
| the gauge group and 16 fermions per generation | none |
| CPT symmetry of the state | the two swaps that the v6 core starts from |
| minimum energy, to pick one vacuum from a family | the criterion that selects among allowed actions |
| the contour, or the boundary condition | whether and what fires |
| a stable neutrino, by a yes/no symmetry | a record that breaks the symmetry |
| a dimension-zero field for each of 36 slots | none |
| complex numbers and the Born rule | the complex scalar and the trace rule |

The anomaly argument has the same style as Obelisk step 2, where the constant appears only if a parity condition holds. Both are counting conditions. The counts have nothing to do with each other.

## 2.8 Scale-free geometry: analogy with one exact part

Obelisk's disc and cone ignore overall scale: if you multiply all counts by one number, m, δ and β do not change. Turok's local scale symmetry also keeps the light cone and discards size. In both, the cone carries the structure that survives.

But Turok's scale can change from point to point in spacetime, and quantum effects break the symmetry. That breaking *is* his anomaly. Obelisk has one global scale, no spacetime points and no anomaly. So this is an analogy.

## 2.9 Real conflicts

1. **Can geometry give time a direction?** Boyle and Turok suggest that it does: a condition at the bang and none at the far end. Obelisk's record says "The geometry will never "establish" any "dynamics"", and step 47 says one orientation bit always remains. The clash is partly softened, because the mirror universe has *two* arrows, one on each sheet. The pair is symmetric, which fits step 47's pair {a, T_x a}. But their claim that analyticity separates the two ends goes beyond what Obelisk's rules allow.
2. **Finite against continuous.** Obelisk's core is finite and mod 2. Turok's needs smooth, complex-analytic functions. Obelisk itself lists the real completion as supplied.
3. **Is the choice closed?** Turok hopes the state of the universe is unique. Obelisk says no law built from comparison alone can make a unique choice (step 48). These agree only if Turok's extra rules, such as energy, contour and boundary condition, count as added data. In his papers they are.

## 2.10 What each could give the other

**What Obelisk could offer.** All of these are small and possible.
1. *A Lean file* for the exact facts in 2.1–2.3: the exchanges of the Friedmann equation, J² = ±1, ghost parity as a turn mod 2, and the anomaly equations.
2. *A supplied-and-forced ledger* for the mirror universe, in the style of `CHAIN.md`. The 2026 change from "gauge symmetry removes the ghosts" to "ghost parity controls them" shows why this helps.
3. *An odd/even check* on which saddles count, using turns mod 2. It would be a consistency test, not a calculation of amplitudes.
4. *A precise question.* Turok's CPT vacua form a continuous family, and minimum energy picks one. What is the least extra datum that picks it? Obelisk has the right form for the question but would need continuous states to answer it.

**What Obelisk would need to borrow.**
- an action or Hamiltonian, with a unit of energy and time;
- fields on spacetime, not only finite profiles;
- negative norm and the Krein-space Born rule, if it wants ghosts;
- the contour idea, as a worked example of a supplied firing rule;
- data. Obelisk has no number here that an experiment could check.

## 2.11 What is open or untestable

**Turok's side.**
- *Testable:* primordial gravitational waves, neutrino masses, double beta decay, n_s, and relic gravitons through N_eff.
- *Open:* ghosts beyond the simplest order; interactions in the anomaly cancellation; how the Higgs could be composite; the value of f₂; the ensemble behind the entropy.
- *Hard or impossible to test directly:* the mirror sheet itself, and a dark matter particle that only gravity touches.

**Obelisk's side.**
- *Open:* what supplies the firing; whether the light cone follows from recoverable distinctions (its own notes say this is not established); any physical unit.
- *Not testable by experiment as it stands:* the chain. It is mathematics. You can check its proofs, not measure it.

**Open between them.** The four exact matches use only the smallest structures: order 4, order 6, order 8 and one sign. A real link would need Obelisk to force something in Turok's theory that is not already standard. I found no such thing.

## 2.12 Table of contact points

| Contact | Turok | Obelisk | Verdict | Basis |
|---|---|---|---|---|
| Two exchanges | mirror a→−a, duality a→a₀²/a | `exchBoth`, `exchIs`; XZ = −ZX | **Same object**, in the radiation + λ + curvature model | checked |
| Three half-shifts of the torus | elliptic a(τ) | three nonzero profiles, B | **Same object**, same limits | checked |
| Bang against wall | J² = −1 against +1 | quaternion against dihedral | **Same sign**; the shared pattern is my reading | checked |
| Ghost parity | swap Ω and Υ | turn by *both* | **Same mod 2**; the ghost sign is lost | checked |
| Thimble jumps | Picard–Lefschetz | the turn | **Same formula mod 2**; different use | checked |
| Which saddle counts | contour | firing gap | Close analogy | my reading |
| Which vacuum | minimum energy | selection criterion | Close analogy | my reading |
| Vacuum mixing | sin²λ | δ | Exact identity, small content | checked |
| Temperature | imaginary period | Hilbert distance | Shared formula, different meaning | sources, my reading |
| Entropy | states of the universe | one yes/no answer | Different quantities | sources |
| Scale-free | local Weyl symmetry | projective disc | Analogy | my reading |
| Economy | few new fields | supplied list | Shared attitude | my reading |
| Arrow of time | from the bang condition | geometry gives no dynamics | **Conflict**, partly softened | sources, my reading |
| Uniqueness | one preferred state | no unique choice without added data | Conflict in aim, agreement in practice | my reading |

## Suggested next step

Write the 2.1 match as one short Lean file. It is exact, it uses objects already in the v6 core, and it would be the first checked statement that joins Obelisk to a published cosmology. It should say plainly that it covers only the background with radiation, vacuum energy and curvature.

## What I did not check

- I read Turok's main papers from 2018 to 2026 in full or in large part. I relied on abstracts for most of the earlier work, for the experimental papers, and for arXiv:2606.18128, 2509.09346 and 2608.12210.
- I read `CHAIN.md` in full and the relevant parts of `FRAMEWORK.md`, not every line. I read the Lean statements for the exchanges, the four states and `noPreferred_forces_q8`, but did not rebuild them.
- My checks are numerical or symbolic. For the dark matter mass I used the standard 106.75 particle types and the inputs printed in the 2018 paper.
