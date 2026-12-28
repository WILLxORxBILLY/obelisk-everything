**Saved by the framework session, Dec 26. Notes before reading:**
- Its three Lean files are saved in `checks/` and rechecked here: each matches the sha256 the session gave. `Wedge.lean` (Mathlib) and `SmallCodes.lean`, `Cuts.lean` (core) compile with exit 0 and no `sorry`; `Wedge.lean` uses the three standard axioms, the other two only `propext`. Items marked [computed] were not rerun here.
- Its suggestion that "the division into cells" be added to the supplied list was tested by Force: it is not needed. One named cell forces its complement, and the start plus the order of disclosure name the cells (`CHAIN.md` step 65).
- The arXiv numbers it gives for 2026 papers (2601–2611) were not checked here.
- **Update from the session, Dec 26: the (2,1) test.** Pooled counts can make the area of a cut depend on the state; one (2,1) pool is not enough, two are. A pool is p + qJ with J² = −1; step 25's turn is 1 + J and (2,1) is 2 + J. On four cells, with z readable from both sides and J moving one cell on each side, applying 2 + J then 2 + zJ gives (2+i)² = 3 + 4i on the block z = +1 (shares 9 and 16 of 25, area 0.9427 bits) and (2−i)(2+i) = 5 on z = −1 (area 0). Reason: 1 + i = i(1 − i), so a turn differs from its mirror only by a word, and words never change a cut's entropy; 2 + i is the first count that is not its own mirror. One pool is blind for every size and count (Lean, for codewords that differ by a word). **Correction from the session's third update:** 25 is the smallest size for a responding area only for a line made of one pair of cells; with two pairs, size 4 works (`PoolCode.lean` is unaffected; the comment on its last theorem is about one pair). Sweeps (Python): one pool 0 of 8,272 cases respond; two turns 0 of 3,360; turn plus (2,1) 0 of 2,270; ordered pairs of words on the four-cell code, 256 of 64,770. Price: in the glued-pentagon code, 78 to 91 of 127 cuts lose exact two-sided recovery. No law for how much the area changes; the second move is chosen by hand; small codes with non-constant area were already known (Cao–Lackey 2010.05960; Pollack–Rall–Rocchetto 2110.14691). Its Lean files `Pool.lean` (Mathlib) and `PoolCode.lean` (core) are saved in `checks/`, match the session's sha256, and compile here (exit 0, no `sorry`).
- **Second update from the session, Dec 26: gluing.** Joined by the loop rule of steps 35–39 (one piece per edge, an even number of line ends at each vertex), responding areas add exactly: the area of a vertex cut is 0.9427 bits times the number of loop lines crossing it, with exact two-sided recovery on all 24 vertex cuts of the triangle, square, square with diagonal and K4. Built from 12 real cells with words and (2,1) pools, 1,984 of 2,047 splits recover exactly on both sides with area = 0.9427 × lines split; the other 63 are the splits where one side holds every copy of the shared questions (Python). Joined by merging legs, so that two surfaces compete, the smaller should win: with one piece per link it fails; with 9 pieces per link and random turns at the joint it holds closely for unequal links (0.9427 and 0.1405 against 0.9427 and 0.1414), and the least surface moves with the state; for equal links it stays about 5% low. Lean, every size: loops cross every vertex cut an even number of times (`crossings_even`), and n crossing lines have n times one line's entropy (`area_counts_lines`) (`Glue.lean`, saved in `checks/`, hash-matched, compiles here with Mathlib; the two-sided recovery is Python only). Limits: adding and least area hold in two different models; superposed loops break the Ryu–Takayanagi inequality (a square loop with weight p fails by h(p)); the graph and the loops are supplied; no dynamics. Precedents: Donnelly 0802.0880; Cheng et al. 2206.10482.
- **Third update from the session, Dec 26: one model with both.** Four boundary vertices in a ring, one hub, a spoke from each to the hub, the loop rule at every vertex; a line is four equal counts (2 bits), an empty edge 0 bits; the hub joins its lines with a perfect joint. With one extra check (an even number of ring edges), 8 loop states: on all 7 cuts, in superposition too, exact two-sided recovery, area = 2 bits × lines crossed by the least surface, and the least surface moves with the state (Python). Definite loop states on trees of 1, 2 and 5 hubs: 14,080 of 14,080 cases; a ring of three hubs fails 126 of 3,968. Without the extra check, 2 of the 7 cuts are not exact: there the least area is 2 lines × (i AND j), with i readable only on one side and j only on the other; the miss shrinks as lines grow. Lean, one hub (`checks/Joint.lean`, hash-matched, compiles here, core): `least_area` (all 16 loop states, all 16 regions), `surface_moves`, `least_is_and`, `even_family_readable`. Limits: no dynamics; the graph, joint, extra check and firing are supplied; superpositions can still break the holographic entropy inequality, by up to 1 bit in the case tried.
- **Fourth update from the session, Dec 26: moving loops.** One-hub model in 36 cells, 8 loop states, 7 moves. Sixteen mutually silent turn words do every move exactly, on every loop state (Lean, `checks/Moves.lean`, `moves_exact`), with 8, 12 or 8 turns, and no list of turns can be shorter (`MovesGen.turns_needed` in general; `Moves.counts_are_least` from the empty state). The area rule holds before and after every move (`Moves.area_rule`); two different loop states differ in area on some cut, so every move changes some area (`areas_fix_loops`). A turn keeps an area exactly when its word is silent with it (`MovesGen.turn_keeps_iff`). Turns alone never make a superposition of loop states (`never_flat`, plus two standard facts); turns that fire only when a question says yes do, with one helper cell (`helper_half_move`). Both files match the session's sha256 and compile here (`Moves.lean` core; `MovesGen.lean` Mathlib). Limits: one graph; no energy law; the controlled turn is an added power; the rule holds before and after a move, not during it; all areas here are silent with each other, while in gravity areas of crossing surfaces in general are not (Held, Kaplan, Marolf, Wu 2401.02487; Akers, Soni, Wei 2404.03651; abstracts only).
- **Fifth update from the session, Dec 26: crossing areas that are other.** Four cells are enough: the code is every state unchanged when all four cells make the same turn (2 dimensions, spanned by the pairings 12|34 and 23|41). All 7 cuts recover exactly from both sides; each pair cut has area 0 or log₂ 3 bits; the readings of crossing cuts are not silent (`checks/FourCells.lean`, core, whole numbers). Triangle law: with one cell at vertex 1 and n₂, n₃, n₄ levels at the others, the three crossing readings square to n²/4 and add to zero, so they act like the sides of a triangle; two areas are exactly other when n₃² = n₂² + n₄², and the squared commutator is minus the squared area of the triangle (`checks/Crossing.lean`, Mathlib: `cosine_law`, `right_angle`, `commutator_square`); smallest right angle 3, 4, 5 levels (`FourCells.three_four_five`). Cuts that do not cross always have silent areas in any exact model (`Crossing.apart_silent`). Both files match the session's sha256 and compile here. Known mechanism, credited by the session: the four-cell code is the quantum tetrahedron of Baez and Barrett (gr-qc/9903060, p. 14) with the smallest spins, and Akers, Soni and Wei (2404.03651, §3.3, eq. 4.9) already built networks with non-commuting areas this way. Limits: no energy law; the triangle law needs a single cell at one vertex; this area does not count lines; it is stacked on the loop model, not merged with it.
- **Sixth update from the session, Dec 26: only labels, B and turns.** At the user's request the session dropped motion and started from the comparison alone. (1) *What can be said:* two lists of n items differ by shared turns exactly when they have the same comparison table and the same vanishing sums, and at most 2n turns are needed; so every question that looks the same after every turn is read from that table (Lean with Mathlib, every finite dimension, `checks/Invariants.lean`: `complete_invariants`, `carry`, `question_reads_table`). This is Witt's theorem for turns. (2) *What can be made:* an item made from given items without choosing is a sum of them, with coefficients read from the table (`made_is_a_sum`, `coefficients_from_table`); with neither item first, a pair can leave only nothing or x + y (`pair_leaves_its_sum`). (3) *Acting all at once* keeps the comparisons exactly when a second pass adds nothing (`together_keeps_iff`); on one pair it merges nothing exactly when at most one meaning has an odd count (`checks/Together.lean`, `safe_iff`), and step 58's run from (1,1,0) never changes which counts are odd, so acting at once would merge x and y at every round (`odd_stays`, `always_merges`). The session's reading, not proved: with no priority and step 53's "merges no two", a firing cannot rewrite, only add an item, which by (2) is x + y; that assumes rewriting and adding are the only options, which is the user's call. **Withdrawn by the session (Dec 26):** it had ruled out only rewriting at the same moment. From one x and one y, rewriting one after the other merges nothing, both orders leave the same table, and that is the start's table; from three mutually other items the order does change the table. So decision 2 stays supplied. It also reports two findings not yet sent as files: if the listed items make up the frame (F7), the comparisons alone fix which sums vanish, so a bare start supplies F2's table and nothing more; and if only charged items may act, the table is not enough, but the table plus the charge is, for one connected piece of actors (scan: two pairs, up to three items). (4) With the order sign on, the exchange readings of two crossing cuts fail to be silent by twice the sum over all other pairs (`crossing_is_the_other_pairs`). Both files match the session's sha256 and compile here (`Invariants.lean` with Mathlib v4.15.0, axioms propext, Classical.choice, Quot.sound; `Together.lean` core). The session then replaced `Invariants.lean` (new sha256 `510943ac…2a716a`, matched and rechecked here, same three axioms) to add `case_22`, `case_46`, `case_47` and `case_51`, which prove the claim that steps 22, 46–48 and 51 are cases of (1) and (2). **Its recommendation (not Billy's approval):** add (1) and (2) as two chain steps, since they hold for every size and add no premise; add only the proved part of (3) (`always_merges`) as a note under steps 46–48; do not make "decision 2 is forced" a step. `CHAIN.md` is held unchanged until Billy decides.

# Juan Maldacena's work and Obelisk: where they touch

Agent-written, Dec 26, 2026, for Billy, by a nested research session. No repository file was changed.

## The answer in one paragraph

The two meet at one exact place: codes made of words. Toy models of holography are built from Obelisk's words. In them, "this boundary region can rebuild that bulk question" is the same statement as "the question is constant on the fibres of the record". I proved that in Lean for every size. The entropy across a cut is the number of other pairs that the cut leaves in the words. That match is exact too, and most of it was already known, partly in your own v6 core. The limits are just as sharp. These facts use only B, not the sign, so Spekkens' classical toy theory has them as well. They contain no gravity, no area that can respond to matter, no time, and no temperature except zero and infinite. Nothing in Obelisk derives AdS/CFT, the chaos bound, or the island formula. On ER = EPR, "pair" means two different things. In the bare register there is one cell, so entanglement cannot even be stated. The second pair of step 59 is a second cell, a ledger. The trace is the one actor that entangles the ledger with the first cell.

**Labels**
- **[source]**: a paper or repository file says it.
- **[Lean]**: I proved it; the kernel checked it. Three files come with this report.
- **[computed]**: my own Python, exact unless I say otherwise. Not a proof.
- **[mine]**: my reading, or a short argument on paper.

---

# Part 1. Maldacena's work

## 1.1 AdS/CFT (1997)

**Claim.** A certain quantum theory without gravity, in 3 + 1 dimensions, is the same theory as string theory in a curved space (AdS₅ × S⁵). The first is N = 4 super-Yang–Mills with gauge group U(N). [source: Maldacena, hep-th/9711200, 1997, §2]

**What is derived.** Take N stacked branes and go to low energy. The theory on the branes separates from the rest. The nearby geometry becomes AdS₅ × S⁵, and gravity there can be trusted when N is large. The symmetries on both sides agree. [source: §§1–2]

**What is conjectured.** That the two are fully equal. The paper says "We are led to the conjecture". [source: §2]

**The dictionary.** The 1997 paper gave no recipe for computing. Witten and Gubser–Klebanov–Polyakov gave one in 1998: the gravity action, as a function of its boundary values, generates the correlations of the boundary theory. Masses in the bulk fix scaling dimensions on the boundary. [source: Witten, hep-th/9802150, §1; Gubser, Klebanov, Polyakov, hep-th/9802109]

| Bulk (gravity) | Boundary (no gravity) |
|---|---|
| Symmetry of AdS | Conformal symmetry |
| Field with a given mass | Operator with a given dimension |
| Black hole | Hot state |
| Size of space in Planck units | N |

**Status.** Conjectured, not proved. Witten matched the spectrum of a protected class of operators (§2.6).

## 1.2 Entropy as area

- **Ryu–Takayanagi (2006).** The entropy of a boundary region A is S(A) = Area(γ)/4G, where γ is the smallest bulk surface ending on the edge of A. It was a proposal. It matched the known answer exactly in the lowest dimension. [source: hep-th/0603001, eq. 1.5]
- **Time-dependent version.** Hubeny, Rangamani, Takayanagi (2007) proposed it. [source: 0705.0016]
- **Derivation.** Lewkowycz and Maldacena (2013) derived the formula from the gravity path integral. They assume that the symmetry between copies is not broken, and they assume the form of the metric for a non-whole number of copies. [source: 1304.4926, §§4.1–4.2]
- **Quantum correction.** Faulkner, Lewkowycz, Maldacena (2013): add the entropy of the bulk fields inside γ. They call their derivation a sketch. [source: 1307.2892, §1, §2.2]
- **All orders.** Engelhardt and Wall (2014) conjecture: choose the surface that makes area plus bulk entropy stationary. [source: 1408.3203, §3]

**Rebuilding the bulk from a region**
- Jafferis, Lewkowycz, Maldacena, Suh (2015): at leading order, the "modular Hamiltonian" (minus the log of the state) of a region is Area/4G plus that of the bulk region behind it. So relative entropies agree. [source: 1512.06431, eqs. 1.2–1.3]
- Dong, Harlow, Wall (2016) used this to prove that a region can rebuild every bulk operator in its *entanglement wedge*, the bulk region between A and γ. The proof takes the previous result as input. [source: 1601.05416]
- Almheiri, Dong, Harlow (2014) explained the puzzle that one bulk operator has many boundary forms: the bulk is the protected message of an error-correcting code. They call this "more than an analogy". [source: 1411.7041, §§2.3, 4]
- Pastawski, Yoshida, Harlow, Preskill (2015), "HaPPY", built explicit codes from pentagon tiles. Theorem 2: in such a network with no bulk legs, the entropy of a connected region equals the smallest number of legs cut, if the tiling has non-positive curvature. Theorem 6: these codes are stabilizer codes, when a simple absorbing rule reaches every tile. [source: 1503.06237, §§4.1, 5.7]
- Harlow (2016), Theorem 1.1: for a code and an algebra of questions, an area-type entropy formula, two-sided rebuilding, and equal relative entropies are three forms of one statement. He adds that nothing in it makes the "area" a minimum; "This must be a special property of holographic codes". [source: 1607.03901, §§1, 6.4]

**Status.** The code theorems are proved. For real gravity the results hold at leading orders and inherit the assumptions above.

## 1.3 Eternal black holes and ER = EPR

- **2001.** A two-sided black hole is two copies of the boundary theory in one entangled state, the *thermofield double*. A proposal within AdS/CFT. [source: hep-th/0106112, §2]
- **2013, with Susskind.** Any entangled pair is joined by an Einstein–Rosen bridge, even two particles, though that bridge would be "a very quantum-mechanical bridge". They call it "the radical position". The support is a list of matching rules: no signals through the bridge (§3.1), and no making one by local acts plus messages (§3.2). [source: 1306.0533, §3]
- **Status.** Conjectured. For classical bridges there is a constraint: Gharibyan and Penna (2013) show that they need "monogamous" entanglement, which the four-party GHZ state violates. [source: 1308.0289] Engelhardt and Liu (2023) give an algebraic version. [source: 2311.04281, abstract] Fields and coauthors (2024) claim an "operational theorem". It concerns what two agents limited to local acts and messages can tell apart. It does not derive a geometry. [source: 2410.16496, abstract; the last sentence is mine]

## 1.4 Chaos, SYK, two-dimensional gravity

- **The chaos bound (with Shenker and Stanford, 2015).** Take F(t), a correlation with operators in the order V, W(t), V, W(t). In a hot system with many parts, its decay grows at most like e^{λt} with λ ≤ 2πT. [source: 1503.01409, §2]
  - *Derived:* a theorem about functions that are analytic and bounded in a strip of width set by 1/T (§4.1).
  - *Assumed:* time-ordered correlations factorize, and there is a long gap between settling and scrambling (§4.2). They list systems where the bound fails to apply (§4.3.3). Their own words are "a strong argument".
- **SYK (with Stanford, 2016).** N Majorana operators ψᵢ with random four-body couplings: H = Σ j ψψψψ. Sachdev, Ye and Kitaev introduced it. At large N and low temperature it can be solved, and it reaches the chaos bound. The authors warn that it seems to have low string tension, so it is not ordinary Einstein gravity. [source: 1604.07818, §§1, 3.6]
- **JT gravity (with Stanford and Yang, 2016).** Near-extremal black holes share a simple two-dimensional theory with one boundary mode. The same low-energy action appears in SYK. [source: 1606.01857; 1604.07818, §6] Saad, Shenker, Stanford (2019) showed that pure JT gravity matches a matrix integral: an average over random matrices. [source: 1903.11115, abstract and §2]

## 1.5 Traversable wormholes and teleportation

- **Gao, Jafferis, Wall (2016).** Couple the two sides of an eternal black hole briefly, and the bridge opens. They suggest a link to teleportation. [source: 1608.05687, §5]
- **Maldacena, Stanford, Yang (2017).** For the receiver, the coupling can be replaced by a measurement, a classical message and a local act. Then it *is* a teleportation protocol. [source: 1704.05333, §2.1.1]
- **Maldacena, Qi (2018).** Two SYK systems with a constant coupling iμ Σ ψ_L ψ_R stay open. The ground state is close to a thermofield double. [source: 1804.00491, §3.2]
- **Maldacena, Milekhin, Popov (2018).** A long traversable wormhole in four dimensions, which can be fitted into the Standard Model at very small size. [source: 1807.04726, abstract]
- **Disputed.** A 2022 experiment claimed wormhole dynamics on a quantum chip. Kobrin, Schuster and Yao (2023) object that its Hamiltonian has five terms that all commute, does not settle to equilibrium, and matches SYK only for the operators it was trained on. The authors replied that these objections concern situations outside the experiment. [source: 2302.07897; 2303.15423]

## 1.6 Black-hole information

- **The problem.** Hawking's calculation makes the entropy of the radiation grow for ever. If evaporation keeps information, the entropy must rise and then fall (the Page curve). [source: 2006.06872, §5]
- **2019.** Penington, and separately Almheiri, Engelhardt, Marolf and Maxfield, found that the entropy surface of the *black hole* jumps at the Page time, and the curve turns. [source: 1905.08255; 1905.08762]
- **Islands.** Almheiri, Mahajan, Maldacena, Zhao (2019) proposed the rule for the *radiation*: S(R) = min ext [ Area(∂I)/4G + S(fields in R and I) ]. The island I is a region inside the black hole. [source: 1908.10996, §4]
- **Replica wormholes.** Almheiri, Hartman, Maldacena, Shaghoulian, Tajdini, and separately Penington, Shenker, Stanford, Yang, derived the rule in two-dimensional models by adding wormholes that join copies. [source: 1911.12333, §1.3; 1911.11977]
- **What is assumed.** That a black hole seen from outside is an ordinary quantum system. The 2020 review calls this "an unproven assumption". The method gives the entropy, not the state itself. It is "not clear" how the path integral is defined. [source: 2006.06872, §§3, 11.2]
- **Disputed.** Geng and coauthors (2021) argue that islands conflict with ordinary long-range gravity. Antonini, Chen, Maxfield, Penington (2025) answer with examples that have a massless graviton. [source: 2107.03390; 2506.04311; abstracts]
- **A cost.** Akers and coauthors (2022): after the Page time, the map from the apparent interior to the true states must lose states. They argue that only operations of exponential complexity could notice. [source: 2207.06536, §1]

## 1.7 Cosmology

- **Non-Gaussianity (2002).** In inflation with one field, when one wavelength is much longer than the other two, the three-point function is −n_s times a product of two-point functions. Here n_s is the departure from scale invariance. Derived for one field at slow roll, by a simple argument and by direct calculation. [source: astro-ph/0210603, eq. 1.2]
- **Cosmological collider (with Arkani-Hamed, 2015).** New heavy particles would leave power-law or oscillating marks in the same limit. [source: 1503.08043, abstract]
- **Two-dimensional de Sitter (with Turiaci and Yang, 2019).** A solvable model of the wavefunction of an expanding universe. [source: 1904.01911, abstract]
- **No-boundary proposal (2024).** Maldacena reviews the Hartle–Hawking rule for the start of the universe. He calls it compelling, and says it "seems to give the wrong answer" for our universe: far too much curvature. [source: 2403.10510, §1]
- **Observers (2024).** Counting the states of de Sitter space gives a puzzling phase. Adding an observer removes most of it. A minus sign remained; a note in the latest version says later work removed it. [source: 2412.14014, §1]

## 1.8 Newest (2025–2026, abstracts only)

- Almheiri, Lao, Maldacena (Nov 2026) conjecture that a near-extremal black hole touching a field theory acts, at low energy, like a boundary condition with its own entropy. [2611.35086]
- Cotler, Ivo, Maldacena (Sept 2026): the no-boundary wavefunction in a slow-roll limit where fluctuations stay finite. [2609.38052]
- Maldacena, Maloney, McPeak (2026): wormholes limit how far couplings can be continued to imaginary values. [2605.05336]
- Biggs, Lin, Maldacena (2026): an SYK-like model with no random couplings. [2601.08908]

---

# Part 2. How Obelisk relates

## 2.0 What the repository already has

- **The cut formula.** The v6 core proves, for every number of cells, that |A| − dim L_A is the same from both sides of a cut (`AreaLawN.area_law`). `PauliAreaLawN` proves the matching statement for signed matrices, up to the final step to von Neumann entropy, which it lists as open.
- **An honest limit, already written.** `THEORY.md` C23 says that this is "not a spatial gravitational area law without a locality structure". It says that setting S = A/4ℓ² fixes the area of one crossing "by convention (not as a prediction)". I agree. An older conversation (`memory-session-weave/Parent.md`) hoped to reach the Planck length this way. That route is a calibration.
- **Walls.** `FoldedWall.lean` shows that the entangled records of two cells are exactly the graphs of the six symmetries of one cell's words.
- **The toric code**, as an algebra and as a 13-qubit planar code.
- **A trap in the words.** v6's "bulk and boundary" and "topological holography" (the SymTFT sandwich) are about symmetry. They are not AdS/CFT. Only the word is shared. [mine]
- I found no formal work on region-by-region reconstruction, chaos or the Page curve. One history note covers islands carefully (`light-inquiry/histories/07.md`).

## 2.1 Error correction and recovery: the same object, for word codes

**Setup.** V is the space of word labels. B is the comparison. A code is a set C of words, the *checks*, that are silent to each other. A region A of cells is a subspace V_A. Its complement is V_A^⊥, everything silent to A. A bulk question is a word ℓ.

**Holography's statement.** ℓ can be rebuilt on A: for some check s, the word ℓ + s lives on A.

**Obelisk's statement.** Suppose the cells outside A are lost.
- *Worlds:* the words e that could have hit the lost cells.
- *Record R:* how e compares with each check.
- *Question Q:* B(ℓ, e).
- *Test:* Q is constant on R's fibres.

**Theorem.** These two statements are equivalent, in every finite dimension. [Lean: `recovery_is_reconstruction`, `Wedge.lean`]

*Why:* the test says that ℓ is silent to every lost word that no check notices. That set is (C + V_A)^⊥. Two complements give the set back, so ℓ lies in C + V_A.

Three more facts, same file:
- **No copies.** If ℓ is recovered from A and m from the rest, then B(ℓ, m) = 0. Two questions that are other are never both recoverable from separate regions. [Lean: `disjoint_regions_silent`]
- **Complementary recovery.** The rest recovers exactly the questions that are silent to everything A recovers. [Lean: `complementary_recovery`] Harlow has to assume this for a general code. For word codes it is automatic. Cao cites it as known.
- The equivalence and complementary recovery need one thing: only the empty label is silent to everything (B is nondegenerate). On one cell that is step 1.

This is close to the "cleaning lemma" of Bravyi and Terhal (0810.1983, Lemma 1). It is not new mathematics. What is new to Obelisk is that its one test *is* the holographic one.

**Small cases**

| Code | Result | Check |
|---|---|---|
| [[5,1,3]], all 32 regions | Any 3 cells recover everything; any 2 recover nothing | [Lean] |
| [[4,2,2]], all 16 regions | 2 cells recover 4 of 16 questions, all silent to each other; 3 cells recover everything | [Lean]; the 3-cell part [computed] |
| Two glued pentagons (8 cells, 2 bulk cells), all 256 regions | Each tile's questions are recovered exactly when the picture puts the tile in the wedge | [Lean] |
| Centre plus five pentagons (20 cells, 6 bulk cells), 380 arcs and 3,000 random regions | Same agreement | [computed] |

**Force on the five-cell code** [computed], over the 16 possible records, for each question X, Y, Z:

| Cells lost | Force answers |
|---|---|
| 1 | forced for 4 records; "neither" for 12 |
| 2 | forced for all 16 |
| 3 or more | "both" for all 16 |

"Neither" is useful here. It says that the record cannot come from the cells you thought were lost.

**Something the tile picture misses.** Keep two legs of each of the two pentagons. Neither tile's question is recoverable, but four *joint* questions are. [Lean: `eight_joint`] In the 20-cell patch, one arc recovers a full joint pair of questions shared by three tiles, and none of those three alone. [computed] This is step 35: two things together force an XOR that neither forces alone. The HaPPY authors know that their tile-by-tile rule can fall short (§4.2, App. E).

**Where the match stops**
- **The sign does no work.** The theorem uses B only. The sign fixes the ± on the rebuilt word, not which region can rebuild it. So Spekkens' classical toy theory has the same wedges. Disilvestro and Markham (1608.09012) already built error correction and secret sharing there. In the toy theory the ordinary Shannon entropy of the hidden state on A is |A| + S(A). [computed, 1,140 cases] So a word code with a correct wedge is not evidence of anything quantum. [mine]
- **Only exact codes of words.** AdS/CFT is an approximate code. Penington's rebuilding depends on the state after the Page time. Obelisk's test never does.
- **A deeper mismatch.** Harlow's theorem is about algebras of operators. Words that are other cannot be read together, so there is no single record holding all of A's words. That is why the record above is the checks, not "everything in A".

## 2.2 Entropy and area: exact for words, analogy for gravity

**Exact.** Let L be the record of a pure word-state: a maximal set of mutually silent words. Cut every word down to its part on A. Then:

S(A) = |A| − dim(words of L that live on A) = ½ · rank of B on the cut words.

So the entropy is the number of independent other pairs that the cut leaves. [Lean, every size: `cut_radical`, `cut_pairs`; also 1,140 cases computed] Fattal and coauthors proved this in 2004 (quant-ph/0406168, Theorem 1). `cut_symmetric` repeats v6's `area_law`.

**Ryu–Takayanagi in the small codes.** With every bulk question fully mixed, S(A) = min over cuts of (legs cut + tiles inside). This held in all 256 regions of the two-tile code and all 3,380 regions tried in the 20-cell patch. [computed] It is a finite form of "area plus bulk entropy, minimized".

**Who can change the entropy** [Lean, every size]:
- A turn by an actor inside A, or outside A, never changes S(A). [`local_turn_keeps`]
- Any single turn changes S(A) by at most one. [`one_turn_one_pair`, `one_turn_one_pair_back`]

So, from an unentangled start, a cut holding S pairs needs at least S firings by actors that straddle it. HaPPY has the same kind of bound: entropy ≤ legs cut (eq. 4.4).

**Where it fails, bluntly**
1. **The area cannot respond.** Cao (2306.14996, Theorem 2.1) proved that in *every* stabilizer code the area term is a constant. In gravity, matter bends space, so area must depend on the state. Words alone can never do that. **Update from the session (Dec 26):** two (2,1) pools can: see the note at the top.
2. **The spectrum is flat.** All Rényi entropies of a word-state are equal. In gravity they differ in general (Dong, 1601.06788). Word-states look only like gravity states with the area held fixed (Dong, Harlow, Marolf, 1811.05382).
3. **Many records have no geometry.** Every Ryu–Takayanagi entropy obeys I(A:BC) ≥ I(A:B) + I(A:C) (Hayden, Headrick, Maloney, 1107.2940). The record {XXXX, ZZII, IZZI, IIZZ} breaks it. [Lean: `ghz4_breaks_monogamy`] On four cells, 162 of the 2,295 maximal silent sets break it. [computed]
4. **B does not know what a region is.** Turns carry any maximal silent set to any other: 15 of 15 on two cells, 135 of 135 on three. [computed] So an entangled record and a product record look the same to B. The division into cells is a supplied datum. It is not on `CHAIN.md`'s list, and I would add it.
5. **The count of futures is not an area.** 6, 60, 1,080 counts all pure word-states. Its logarithm grows as n²/2. It belongs to no cut.
6. Steps 12–18 concern one binary question and its weights. A word-state has a cell at m = 0 or ±1 only. The rest of the disk needs supplied weights.

## 2.3 Loops and gauge: the same theorem as recovery, one rule short of the toric code

**Same theorem.** Step 38 says two labellings are gauge-equivalent exactly when all loops agree. Take the checks to be the vertex words X on the edges at each vertex. The Z-words silent to all of them are the closed loops. "Silent to all loops means a product of vertex words" is again: two complements give the set back. So step 38 and holographic reconstruction are one fact about B, read twice. [mine; `Wedge.lean` proves the general form]

**One rule short.** The toric code also demands that every small loop is trivial. On an L × L torus [computed for L = 2, 3, 4]:

| | L = 2 | L = 3 | L = 4 |
|---|---|---|---|
| Step 38's classes | 2⁵ | 2¹⁰ | 2¹⁷ |
| After the small-loop rule | 2² | 2² | 2² |

Step 38 is gauge theory with free curvature. The toric code is the flat part.

**Edge modes.** In a gauge theory, both sides of a cut can read the electric flux through it. Harlow (§6.1) ties the area operator to such shared questions, and Donnelly and coauthors (1611.05841) built HaPPY codes that have them. Word codes have them too: two cells of [[4,2,2]] recover two classical bits, and the other two cells recover the same two. [Lean: `four_pairs_are_classical`; mine] But by Cao's theorem the area stays constant even then.

**A real constraint.** HaPPY §5.8 shows that when the entanglement wedge reaches past the causal wedge (the smaller region that signals from A can probe), the checks cannot all be local. Step 38's vertex rule is local. So the loops of steps 35–39 alone cannot give such a code. [mine, from their argument]

## 2.4 ER = EPR: one exact link, one name clash

**The clash.** These are different objects:
- *Obelisk's pair:* two words that are other, such as X and Z. That is **one cell**.
- *An EPR pair:* a maximal silent set on **two cells**, {XX, ZZ}, with S = 1.

On two cells there are 60 pure word-states: 36 products and 24 entangled. [computed; v6 has the same 9 and 6 before signs]

**The link.** Cut the EPR record. XX and ZZ are silent; their halves X and Z are other. So an EPR pair *is* one Obelisk pair, once you look at it from one side. Section 2.2 is this, counted: S(A) = number of Obelisk pairs on the cut.

**The bare register.** Steps 56 and 60 force one pair, so one cell. With one cell there is no cut and no entanglement. ER = EPR cannot be stated there, true or false. [mine]

**What step 59's second pair is.** `Grown.lean` has u, v, their trace t, and the reader W. Write u = X₁, v = Z₁, W = Z₂. The comparisons then force t = Y₁X₂, up to a relabelling. [Lean: `ledger_gram`] So:
- The second pair is (t minus its twin u + v, W) = (X₂, Z₂). It is a second cell: the ledger. [Lean: `second_pair_is_the_ledger`]
- Start with the first cell sharp in u and the ledger sharp in W. Turns by u, v and W never entangle them (`local_turn_keeps`; also checked directly for three in a row). One turn by t creates exactly one EPR pair between them. [Lean: `trace_makes_one_pair`]

In plain words, disclosing a trace couples the system to a record. That is how entanglement is made in the laboratory, and it is not a wormhole. [mine]

**Making pairs.** Maldacena and Susskind say that neither entanglement nor bridges can be made by local acts and messages; the parts must first meet (§3.2). `local_turn_keeps` is the word version for local turns, proved. On the bridge side it is an argument.

**Teleportation as recovery** [computed, 24 cases]. Bob's sign for a question q is Alice's sign times (−1)^{B(q, o)}, where o is the outcome word.
- Bob's record alone: Alice's answer is *not* constant on the fibres.
- Bob's record with o: it is.
- The four outcomes flip the three questions in four different ways, so two bits are needed. [Lean: `two_bits_needed`]

This is steps 35 and 37 exactly. It also shows the difference from step 59. In teleportation, disclosing the outcome uses up a pair that already exists. In step 59, disclosing a trace adds a cell. Do not identify them.

**The 2022 experiment, in Obelisk's words.** Its five Majorana words, as printed by Kobrin and coauthors, are all silent to each other. [Lean: `model1_all_silent`] For two random four-Majorana words on seven, the chance of being other is 47%. [computed] So B alone shows their first objection: no term acts on any other.

**Verdict.** EPR side: same object. ER side: nothing. Obelisk has no geometry for a bridge to live in. v6's "entangled means an invertible wall" is the nearest thing. It matches the thermofield double only at infinite temperature.

## 2.5 Chaos and SYK: shared alphabet, no bound

**One exact identity.** For signed words at infinite temperature, the chaos correlation is Obelisk's sign:

<W(t) V W(t) V> = (−1)^{B(w_t, v)}, where w_t is W's label after the turns.

[one line on paper; checked on 300 random circuits] It is always +1 or −1. It cannot decay smoothly. A turn at half strength gives 0, but then the result is no longer a word. [computed]

**Averages do grow.** On 64 cells, let each cell sit in one random four-cell turn per layer. A one-cell word spreads to 3.5, 10.5, 23.6, 37.5, then levels near 48 cells. [computed, 20 runs] That is fast spreading. The rate is per layer, and no temperature enters.

**Why the bound cannot be stated**
1. It needs a generator with a time. `CHAIN.md` lists that as supplied.
2. It needs a finite temperature. A word-state has only β = 0 or β = ∞ on each cell, so 2π/β is infinite or zero and says nothing.
3. It needs factorization over many parts. Nothing in the chain gives it.

Step 17's temperature is a real contact, but a small one. β = log((1+m)/(1−m)) is exactly the gap of −log ρ for one cell, the modular Hamiltonian of section 1.2. [computed; two lines of algebra] The number is shared, the bound is not. Hosur, Qi, Roberts and Yoshida call word-type circuits only "marginally chaotic" (1511.04021, §5.2).

**SYK's words**
- Majorana words are Obelisk words, with B(S, T) = |S||T| − |S∩T| mod 2. Single Majoranas are all mutually other.
- **Step 23's charge shows up in Maldacena–Qi.** Let I be the maximally entangled state of two copies. Carry an even word S from left to right through I. It picks up the sign (−1)^{|S|/2}. [computed, every even word on 6 + 6 Majoranas] Maldacena and Qi put this sign in their couplings: J_R = (−1)^{q/2} J_L (§3.2). Read as a charge q(S) = |S|/2 mod 2, it is what step 23 needs. So turns by two-body and six-body words keep it, and turns by four-body words do not. [computed for 6 to 12 Majoranas]
- **Four-body is a supplied choice.** Turns by four-body words carry any even word to any other, apart from 1 and the product of all. [computed, 6 to 12 Majoranas] So B has no notion of "few-body". SYK puts it in by hand.
- **Firing.** Obelisk asks how "every positive comparison fires" can work without an order. SYK has an answer: add all the words in one exponent, e^{−iHt}, so they act together. The price is time, a complex scalar, and one weight per word. All three are on Obelisk's supplied list. [mine]
- **Cost.** A turn by a fixed actor is linear, so it needs no AND. Spreading is free by Obelisk's count, so the AND count does not measure chaos.

**Verdict.** The words and the sign are the same object. The bound, the temperature and the solution of SYK have no counterpart.

## 2.6 Page curve and records: the turnover is there, the island rule is not

**The curve.** In 200 random records on 16 cells, S(first r cells) rose 1, 2, 3, … to 7.06 at r = 8, then fell the same way. [computed] This is Page's effect in words. It is finite and needs no gravity.

**The handover.** Hide one cell's questions in 16 cells by random turns [computed, 200 runs]:

| Cells radiated | Radiation has all | Remainder has all | Each has the same one question |
|---|---|---|---|
| 6 | 0% | 91% | 10% |
| 8 | 15% | 16% | 69% |
| 10 | 91% | 0% | 9% |

`complementary_recovery` makes this exact: as one side recovers more, the other recovers less. At halfway, the usual case is a classical copy. Both sides can read the same single question, and neither can read anything other to it.

**An old black hole.** If the remainder is already paired with earlier radiation, two late cells recover the questions 82% of the time and three do 96%. [computed, 400 runs] That agrees with Hayden and Preskill's "just a few more than k qubits" (0708.4025, §1).

**Compared with islands**
- *Shared:* "the radiation can answer questions about the interior" is ordinary recovery, ℓ ∈ C + V_R.
- *Missing:* the point of the island formula is that a *semiclassical gravity* calculation gives the right entropy, through wormholes between copies. Obelisk has no path integral, no area and no semiclassical description. The curve above comes from random turns that I supplied. It says nothing about whether real black holes behave so.

**"The process never forgets its start."**
- *Agreement:* turns are undoable, so the whole keeps everything. That matches the assumption behind the Page curve. A part can still lose questions, and then the rest recovers more.
- *A real tension:* step 37 says an update that merges states loses distinctions, unless it emits a transcript. Akers and coauthors accept a merging map for the interior, and argue that only exponentially complex acts could notice. Obelisk has no observer limited by complexity. By its own test, such a map fails. So Obelisk must reject that proposal or borrow the notion of a limited observer. [mine]
- *Memory classes* count futures under all allowed tests. The Page curve counts one number for one cut. They are different quantities.

## 2.7 Cosmology: one point only

Steps 56 and 58 say that the start fixes the frame and the weights, and the start is supplied. The no-boundary proposal is a rule for exactly that kind of datum. It chooses the start. So it is the *type* of thing Obelisk lacks. It is not a ready answer: Maldacena himself says that it disagrees with observation. The non-Gaussianity work has no counterpart in Obelisk. [mine]

---

## Points of contact

| Point | Maldacena side | Obelisk side | Verdict |
|---|---|---|---|
| Rebuilding from a region | Entanglement wedge in stabilizer codes | Steps 10, 19: constant on fibres | **Same object**, all sizes [Lean] |
| Same, in real AdS/CFT | Approximate, state-dependent | Exact test | Finite special case |
| No copying | Quantum secret sharing | B(ℓ, m) = 0 across a split | **Same object** [Lean] |
| Entropy of a cut | RT in tile codes | ½ rank of B on cut words | **Same object** for word-states |
| Area | Responds to matter | Constant in every word code | **Conflict**, if read as gravity |
| Entropy inequality | RT entropies obey monogamy | 162 of 2,295 records break it | **Conflict**, if every record is called a geometry |
| Fisher metric, δ, count of futures | — | Steps 13–18, 20 | Analogy at most |
| Loops | Gauge constraints; toric code | Step 38 | Same theorem; one rule short of the toric code |
| EPR pair | {XX, ZZ} | One other pair on each side of the cut | **Same object**, after the cut |
| ER bridge | Geometry | None | No counterpart |
| Second pair, step 59 | — | A ledger cell joined by the trace | Not a wormhole; ordinary coupling to a record |
| Teleportation | Two bits plus a pair | Steps 35, 37 | **Same object** |
| Chaos correlation | Decays, rate ≤ 2πT | (−1)^{B} | Exact at T = ∞; the bound cannot be stated |
| SYK words | ψψψψ | Words, B, step 23's charge | **Same alphabet** |
| Page curve | Gravity plus islands | Random records | Finite special case of Page; not of islands |
| Merging interior map | Allowed, hidden by complexity | Step 37 forbids silent loss | **Conflict** |
| No-boundary rule | Chooses the start | Start is supplied | Same slot, no match |

## What Obelisk could contribute

1. **Kernel-checked wedges.** The recovery theorem plus small codes, region by region. Lean libraries for error correction exist: QECert (2611.05047, Nov 2026) covers correctable regions and uses cleaning. In one search I found no Lean work on holographic codes. That is not proof that none exists.
2. **A checker for "could this record be a geometry?"** Test a record against the entropy inequalities before calling it space.
3. **One test for four things**: reconstruction, gauge loops, teleportation and the Page handover.
4. **A clean split of what B alone gives.** Wedges, cut entropy and teleportation need no sign. So they are not evidence of quantumness.

## What Obelisk would have to borrow

- a division into cells, and which cells are near each other;
- weights, for any finite temperature;
- a generator with a time;
- a rule for *how much* the area responds to matter (the response itself is already in reach with (2,1) pools; update, Dec 26);
- approximate recovery, and an observer with limited computing power;
- the gravity path integral, for anything about islands.

## What is open

**Obelisk**
- What supplies the division into cells? This comes before every question in 2.2 and 2.4.
- Does any admitted interaction disclose a trace (A1)? If yes, the calculation in 2.4 applies.
- Can the features be merged? Small exact models now have areas that add, a least surface that wins, turns between loop states, and crossing areas that are not silent. The last is stacked on the others, not merged. What the comparison alone can say and make is now settled. (Line replaced at the session's request, sixth update, Dec 26. Having no energy law is a difference from gravity, not a gap in Obelisk.)
- v6's last step, from the word count to von Neumann entropy for every size.

**Maldacena's side**
- a proof of AdS/CFT;
- the exact state of the radiation, not only its entropy;
- whether islands hold in ordinary gravity;
- whether ER = EPR holds beyond special states;
- which rule for the start of the universe fits what we see.

---

## What I checked, and how

- **`Wedge.lean`** (Lean 4.15.0, Mathlib v4.15.0): 9 headline theorems, every finite dimension, any field. Exit 0, no `sorry`, standard axioms only.
- **`SmallCodes.lean`** (Lean core): the three small codes, by kernel evaluation. Uses `propext` only. About two minutes. The five-cell and four-cell results run the fibre test itself and compare it with reconstruction. The eight-cell results use reconstruction; `Wedge.lean` proves that the two agree.
- **`Cuts.lean`** (Lean core): the ledger pair, the experiment's words, teleportation, the broken inequality. Uses `propext` only.
- **Python:** the items marked [computed]. Random runs used fixed seeds. The scripts are not attached; I can send them.
- **Not rechecked:** any v6 file or step of the chain. Where I use them, it is on the repository's word.

**How much I read.** I opened every arXiv paper cited here. For most I read the abstract and the sections named. Where I say "abstract", I read only that. I did not follow the long calculations. I make no claim that any mathematics here is new.
