**Grounded (Dec 27):** `related/ELLIS-grounded.md` restates this report in the register's own words and removes the premises it had brought in; where they differ, that page is right.

**Note (Dec 26, framework session):** this report uses the Pusey session's earlier words (witness, asker, held fact, "let go") and the earlier wording of steps 62–76 (even), 78 and 80. Those steps were reworded on Dec 26 in the register's own terms (charge planes, silent sets, turns), with the same proved algebra; see `related/PUSEY-grounding.md`. Whether to reword this report is Billy's call.

**Saved by the framework session, Dec 26. Notes before reading:**
- Its two Lean files are saved in `checks/` and rechecked here: `Levels.lean` and `Growth.lean` match the sha256 the session gave and compile with Lean 4.15.0 core (exit 0, no `sorry`). Items marked [computed] (its `levels.py`, `ask.py`) were not rerun here.
- §2.3 says step 67 "needs pools with real weights". Step 67 was corrected the same day: Born's rule needs pooled answers, either real-weighted on two cells (Gleason) or whole-number from one cell (Busch; step 78).
- Its point that step 73's "direction" is the signed direction within a pair, not the direction of time, is adopted in `CHAIN.md` step 73.

# George Ellis's work and Obelisk: where they touch

Agent-written, 2026-12-26, for Billy, by a nested research session that the framework session started. Two Lean files and two Python scripts go with it. No repository file was changed.

**How to read the labels.**
- **[source]**: a paper or an Obelisk file says it.
- **[Lean]** or **[computed]**: I checked it myself. The last section says how.
- **[mine]**: my reading. No source says it.

Obelisk steps are taken from `CHAIN.md` on its word. I did not rebuild them.

## The answer in one paragraph

One match is exact and central. Ellis says a higher level has its own law when all the lower states that make up one higher state lead to the same next higher state. That is exactly Obelisk's one test, applied to one question: is the next level-state recoverable from the present one? The coarsest such level that still answers a question is Obelisk's memory. From this I proved a limit that matters for Ellis: if the lower law can be undone and there are finitely many states, no such level can have an arrow of time. So his arrow needs a step below that cannot be undone, and he says it is quantum collapse. On causal power, Obelisk gives his weak sense (change the level, and the result changes reliably). It does not give his strong sense (the lower level is incomplete without the higher one). In the bare frame there is no room for it, because every positive comparison fires and there is one future. Room appears only at Obelisk's supplied items, and Obelisk does not say that a higher level fills them. On time, the bare run grows by inclusion, as his evolving block universe does, but its future is not open, which is his main reason for it. On measurement the two conflict: step 76 makes asking undoable once the asker is counted in, and Ellis and Drossel deny that this holds for a real detector. On cosmology the logic of recovery is the same, but Obelisk has no spacetime, no "almost" and no numbers. Obelisk predicts nothing that Ellis's own test of science could check today.

---

# Part 1. Ellis's work

## 1.1 Describing a universe without assuming its symmetry

**The 1+3 covariant formalism.** Choose the average flow of matter, a field of 4-velocities uᵃ. Split everything into parts along uᵃ and parts across it. The motion then has four pieces: expansion Θ, shear σ, rotation ω and acceleration u̇:

∇ₐu_b = −uₐu̇_b + ⅓Θh_ab + σ_ab + ω_ab

(Ellis and van Elst, "Cosmological models", Cargèse lectures 1998, arXiv:gr-qc/9812046, §2.1, eq. 11.) Exact equations for these pieces follow from Einstein's equations and the Ricci and Bianchi identities. *Assumed:* general relativity and a well-defined average flow. *Status:* exact mathematics, and standard.

**What observations can determine.**
- *The data limit.* We see only along our past light cone, from in effect one event. Ellis states an "Observational Cosmology Theorem": ideal data on the past light cone are "just necessary and sufficient to determine the space-time geometry on that null cone". From there one can find its past. The future needs an extra "no-interference" condition. (Ellis, "Issues in the Philosophy of Cosmology", astro-ph/0602280, §4.2.1, citing Ellis, Nel, Maartens, Stoeger and Whitman, *Phys. Rep.* 124, 315, 1985.) I read the statement in the review, not the 1985 proof.
- *The Copernican step.* "Establishing a Robertson-Walker geometry for the universe relies on plausible philosophical assumptions" (same paper, Thesis B3).
- *A sharper limit, by others.* Apart from "causally bizarre" cases, every spacetime has a different one that no observer can tell from it (Manchak, *Stud. Hist. Phil. Mod. Phys.* 40, 53, 2009, proving a 1977 conjecture of Malament).

**The Ehlers–Geren–Sachs (EGS) theorem.** (*J. Math. Phys.* 9, 1344, 1968.) In the modern form of Clarkson and Maartens (arXiv:1005.2165, §2.1): in a region, suppose collisionless radiation is exactly isotropic for a family of observers. Suppose its 4-velocity is geodesic and expanding, and the rest is dust plus dark energy. Then the metric there is exactly Friedmann–Lemaître–Robertson–Walker (FLRW). Ellis, Treciokas and Matravers (1983) showed that only the first three multipoles need to vanish. *Status:* proved. Note that *all* the observers in the region must see isotropy.

**Almost-EGS.** Stoeger, Maartens and Ellis (*Astrophys. J.* 443, 1, 1995): if the radiation is almost isotropic for all observers in the region, the universe is almost FLRW there. *The key assumption* is that the time and space derivatives of the multipoles are small too (gr-qc/9812046, §8.5.1, eq. 283). *Status:* proved under that assumption, and the assumption is disputed. Nilsson, Uggla, Wainwright and Lim (*Astrophys. J.* 522, L1, 1999) give models with an almost isotropic temperature and a large Weyl curvature. Clarkson and Maartens say it is not settled whether the derivatives are small in general (§2.2).

**Fitting, averaging, back-reaction.**
- *The fitting problem* (Ellis and Stoeger, *Class. Quantum Grav.* 4, 1697, 1987): which smooth model best fits the lumpy universe, and by what procedure?
- *The averaging problem:* averaging the geometry and computing the field equations "do not commute" (Ellis, arXiv:1103.2335, §2.2). So a smoothed universe obeys Einstein's equations with extra terms.
- *Buchert's exact version* for dust (gr-qc/9906015): <Ψ>˙ − <Ψ̇> = <Ψθ> − <Ψ><θ>, and the extra term is Q = ⅔<(θ − <θ>)²> − 2<σ²>. The averaged equations do not close: there are more unknowns than equations.
- *Size:* disputed. Green and Wald (arXiv:1011.4920) prove, inside their framework, that small lumps cannot mimic dark energy. Buchert, Ellis and others (arXiv:1505.07800) say that this framework does not settle the question. Green and Wald stand by their work (arXiv:1506.06452). In simulations, the size changes by orders of magnitude with the time slices chosen (Adamek and coauthors, arXiv:1706.09309). Wiltshire's group reports supernova support for a back-reaction model (arXiv:2412.15143). In 2011 Clarkson, Ellis, Larena and Umeh called the problem "still unanswered" (arXiv:1109.2314). I found no later settlement.

## 1.2 Hawking and Ellis, *The Large Scale Structure of Space-Time* (1973)

I did not have the book. I used Steinbauer's review (arXiv:2206.05939, §3), which follows its results.

The theorems share one pattern (§3.1). Assume (E) a condition on curvature, (C) a condition on causality, and (I) an initial or boundary condition. Then some freely falling path, of light or matter, cannot be extended.
- *Penrose:* matter never defocuses light rays (null energy condition), there is a non-compact Cauchy surface, and there is a closed trapped surface.
- *Hawking–Penrose:* the strong energy condition, a "generic" curvature condition, no closed timelike curves, and one of several starting conditions.

*What is concluded:* geodesic incompleteness. *What is not:* that curvature becomes infinite, or that black holes form (Steinbauer, §1, note 1). *Status:* proved. The physical doubt is in the assumptions. A positive cosmological constant, or inflation, breaks the strong energy condition.

## 1.3 The evolving block universe

**The claim.** Spacetime is a block with a fixed past edge and a moving future edge, the present. Formally it is a family of spacetimes M(t), and a later one "contains the corresponding manifold M(t₁, 0) as a subset". The direction of time *is* this order of inclusion (Ellis and Drossel, "Emergence of time", arXiv:1911.04772, §3.1). The past exists. The future does not, because "irreducible quantum uncertainty" has not yet decided it.

**The present.** It is the surface of equal proper time since the start, measured along preferred world lines. Those are the timelike eigenlines of the Ricci tensor on a chosen averaging scale (arXiv:1407.7243, §2.2). Ellis says simultaneity is "irrelevant to physical causation". He admits that the surface can become timelike in places (§2.4).

**The crystallizing version** (Ellis and Rothman, arXiv:0912.0808, §6). Near the present, small patches stay undecided and settle later, as delayed-choice experiments suggest. On large scales it looks like the evolving block.

**Arrows of time.** The expansion of the universe sets one direction. It passes down through heat baths to the thermodynamic, wave, quantum and biological arrows.

*Assumed:* that collapse is a real event; a special early state; an averaging scale. *Status:* argued, not derived. Relativity allows the growing family but does not ask for it. Riggs ("Questioning the Emergence of Time", *J. Gen. Phil. Sci.*, 2024) is a critic; I did not read that paper. Cangiotti (arXiv:2607.03415, 2026) accepts the structure and says it leaves out the experience of passage.

## 1.4 Top-down causation

**Causation.** "If making a change in a quantity X results in a reliable demonstrable change in a quantity Y in a given context, then X has a causal effect on Y." (arXiv:1212.2275, Definition 1.)

**Levels as equivalence classes.** The central statement (Ellis, "On the limits of quantum theory", arXiv:1108.5261, §3.4.2, Diagram 1): "A coherent higher level dynamics T emerges from the lower level action t if the same higher level action T results for all lower level states i that correspond to the same higher level state I [43], so defining an equivalence class of lower level states". Later: "it is the equivalence class to which they belong" that matters, not the single lower state (arXiv:2004.13591, §4.7, eq. 17).

**Multiple realizability** means that many lower states make one higher state. Ellis treats it as "a key indicator that downward causation is taking place" (Ellis and Drossel, arXiv:1908.10186, §2.3).

**Room at the bottom** (1212.2275, §6). Higher levels act by setting constraints "which break symmetries", by changing, creating or deleting lower-level parts, and by selecting from chance variation.

**Five kinds** (*Interface Focus* 2, 126, 2012, [DOI](https://doi.org/10.1098/rsfs.2011.0062)): algorithmic; non-adaptive control with fixed goals; adaptive selection; adaptive control; and intelligent.

**The strong claim.** Physics at the bottom "is not by itself causally complete" in real contexts. Only the levels together are closed (*Found. Phys.* 50, 1057, 2020, [DOI](https://doi.org/10.1007/s10701-020-00366-0); I read this and the previous item through PubMed). Denis Noble's related principle is that no level of causation is privileged (*Interface Focus* 2, 55, 2012).

*Status:* argued and disputed.
- *Butterfield* (*Interface Focus* 2, 101, 2012, arXiv:1406.4732, §§2–4) puts Ellis's coherence in ordinary dynamical-systems form and calls it "meshing": coarse-graining and time evolution commute. He finds that Ellis's types need more than this, and he does not accept multiple realizability as an argument against reduction.
- *List and Menzies* (*J. Phil.* 106, 475, 2009) show that whether a lower cause excludes a higher one depends on the case.
- *Craver and Bechtel* (*Biol. Phil.* 22, 547, 2007) argue for top-down effects without top-down causes. I know this one by its title and reputation only.
- *Voosholz* (2021) argues that Ellis's "level picture" is not needed. I read only the abstract.

## 1.5 Contextual wavefunction collapse

Drossel and Ellis, *New J. Phys.* 20, 113025, 2018, arXiv:1807.08171.

**The claim.** Collapse is a real, random, local event. It happens because a real detector contains a heat bath. A heat bath has a limited number of bits, so it cannot be described by one wave function that evolves by Schrödinger's equation (§§1, 1.5, 5.2). The apparatus fixes which outcomes are possible. The arrow comes from cosmology (§5.6).

**What is derived.** Standard open-system theory turns the electron's density matrix into blocks, one for each outcome. For detectors at places xₙ, the chance of a click goes as |A(xₙ)|² (§4).

**What is assumed.**
- The step from "a mixture of outcomes" to "one outcome". It rests on the claim about heat baths, not on a calculation (§5.1).
- That chances are the traces of the blocks. So Born's square rule goes in as well as out [mine].
- Bath effects on different electrons are uncorrelated.

*Status:* a proposal, disputed. Halvorson (*Scientia et Fides* 13(2), 2025) replies that not knowing the bath's wave function does not show that it has none, and that a bath still has an ordinary Hamiltonian. Koons, Simpson, Drossel and Ellis answer in the same issue that quantum theories of solids do not in practice assume one unitary evolution, and that decoherence gives "a logical AND" where we observe "a logical OR". Within that joint reply, Simpson warns of a regress: what makes the bath classical?

Ellis notes that his "contextuality" is not the technical one of quantum foundations (1108.5261, §3.4.2, note 3).

## 1.6 The multiverse, testability, and the cosmological constant

- *Ellis, Kirchner and Stoeger* (*MNRAS* 347, 921, 2004, astro-ph/0305292): to speak of a multiverse you need a space of possible universes, a distribution over the real ones, and a measure. Nothing fixes the measure.
- *Theses* (astro-ph/0602280): multiverses "are unprovable by observation or experiment, but some self-consistency tests are possible" (H1). Claimed physical infinities are "questionable" (I2; also Ellis, Meissner and Nicolai, *Nature Phys.* 14, 770, 2018).
- *Ellis and Silk* (*Nature* 516, 321, 2014) ask: "what potential observational or experimental evidence is there that would persuade you that the theory is wrong and lead you to abandoning it? If there is none, it is not a scientific theory."
- *The cosmological constant.* Ellis, van Elst, Murugan and Uzan (*Class. Quantum Grav.* 28, 225007, 2011, arXiv:1008.1196) keep only the trace-free part of Einstein's equations and assume energy conservation separately. Then vacuum energy does not gravitate, and Λ returns as "an integration constant". They say plainly that this does not explain its value.

*Status:* the logic on observation is hard to dispute. Whether testability is the whole of science is disputed; Sean Carroll is the opponent whom Ellis and Silk name.

## 1.7 Recent work, 2023–2026

- *Physical Time and Human Time* (*Found. Phys.*, 2023, arXiv:2210.10107): the evolving block, applied to experienced time.
- *Quantum physics and biology: the local wavefunction approach* (arXiv:2301.06516, 2023) and *Quantum Physics, Digital Computers, and Life from a Holistic Perspective* (*Found. Phys.*, 2024, arXiv:2403.06306): no wave function of the universe, only local ones.
- *The Synge G-Method* (with Garfinkle, *Class. Quantum Grav.*, 2024, arXiv:2311.06881): against traversable wormholes. It calls ER = EPR "vague and unbridled speculation". Obelisk's own check found no ER side either (`related/MALDACENA.md` §2.4).
- *Reframing the free will debate: the universe is not deterministic* (Potter, Ellis and Mitchell, *Synthese*, 2026, arXiv:2503.19672): the present state itself is indefinite, not only the next step.
- *How We Come to Be* (Oxford, 2026). Not read. Only the chapter list was open to me.

---

# Part 2. How Obelisk relates

## 2.0 What the repository already says

Almost nothing. I searched the text files, not the zips. The name "Ellis" mostly belongs to other people. The one real contact is a note on Figure 31 of Hawking and Ellis (light cones in Gödel's universe), in the not-authoritative `Grand150` folder. "Top-down causation" appears only in reading lists and in other people's senses. The nearest Obelisk mathematics is F21 and F22 (state = same futures) and v6's `coarsest_closed`, which concerns one particular object.

## 2.1 Levels and causal power

### (a) Ellis's coherent level is Obelisk's one test. Same object, all sizes.

Let t be the lower-level action. Let L send each lower state to its higher state. Ellis's equivalence classes are the fibres of L. His condition says that L(t(x)) depends only on L(x). That is: *the question "what is the next level-state?" is constant on the fibres of the record L.*

- A higher-level law T with L(t(x)) = T(L(x)) exists exactly when this holds. [Lean: `coherent_iff_law`, any types]

This is not new mathematics. Butterfield calls it meshing. It is step 10 with one particular question.

**So "multiple realizability" alone shows nothing.** Any many-to-one record has fibres. What makes a level is that the fibres are *respected by the action*. [mine]

### (b) Obelisk's memory is the coarsest such level.

Fix the allowed acts and a question q. Put two states together when every sequence of acts gives the same answer to q. This is F21, the smallest memory. Then:
- it answers q, and it is coherent for every act; [Lean: `memory_answers`, `memory_coherent`]
- every other coherent level that answers q already contains it. [Lean: `memory_is_coarsest`]

So Ellis's levels that answer q form a family, and Obelisk picks out the one with no waste. Ellis has no rule for choosing a level. This gives him one, once q and the acts are named. [mine]

### (c) A small case: which levels exist in Obelisk's own world

Take two cells: 16 labels and 15 actors, each acting by its turn.

| Who may act | Coherent levels |
|---|---|
| All 15 actors | Only three trivial ones: every label by itself; "neither" against all the rest; everything together. Same for 1 and 3 cells. |
| Only the 7 actors silent to a kept item J | New ones appear: the answer to J alone, and the answers to everything silent to J |
| Only actors inside one cell | Each cell becomes a level |
| The last case plus any one joint actor | Both cell-levels are destroyed |

[computed. The first row covers all partitions. The others cover levels made of a set of questions closed under XOR.]

The rule behind it: a single question w is a coherent level for actor a exactly when a is silent to w. [Lean: `question_level_iff`, any size] A closed set of questions is a level for a exactly when a is silent to all of it or belongs to it. ["if" in Lean, any size: `questions_level`; both directions computed for all 67 sets and 15 actors]

This agrees with Ellis on one real point. He says that structure makes higher levels possible because it *breaks symmetry*. Here that is exact: with every actor admitted there is no useful level, and a kept item makes some. In Obelisk a kept item is a supplied, symmetry-breaking record (step 46).

### (d) No arrow at a coherent level of an undoable law

Suppose the lower law returns to where it began after some number of steps. Every law on finitely many states that can be undone does this. Then every coherent level returns too, and its law merges no two states. [Lean: `level_returns`, `level_merges_nothing`, no axioms]

With infinitely many states this fails. Shift an endless row of bits, and look at only one half of it. The shift can be undone, the level is coherent, and its law forgets one bit each step. [Lean: `half_coherent`, `half_forgets`]

**Why it matters for Ellis.** He holds three things: a finite region holds finite information, physical infinities do not occur, and real higher levels have an arrow. With these, one of two things must hold. Either something *below* cannot be undone, or the level is not coherent. He chooses the first, and says the loss is "based in the properties of the underlying quantum physics" (1407.7243, §1). So his arrow is not a gift of the higher level. It stands or falls with collapse. [mine]

**For Obelisk.** Turns can be undone, so on a fixed set of labels no coherent level has an arrow. The bare *run* is different. It adds items, so its state is never the same twice.

### (e) Does anything in Obelisk give a higher level causal power?

**Weak sense: yes.** By Ellis's Definition 1, a level has a causal effect on q when setting the level gives a reliable result and different settings give different results. For a many-to-one level, "reliable" means that it does not matter which lower state realises the setting. That is recovery. [Lean: `effect_iff`, no axioms] So every coherent level whose law is not constant has causal power in this sense.

But the lower state always has the same effect too. [Lean: `lower_level_has_it_too`] Definition 1 cannot tell the two apart. The best further case for the higher level is (b): the memory is the exact difference-maker, because any two of its states differ in some future. [mine; close in spirit to List and Menzies]

**Strong sense: no.** Ellis writes the lower law as depending on a higher context c. There are two cases:
- *c is fixed by the lower state.* Then one closed lower law does the same thing. [Lean: `context_absorbed`]
- *c is not fixed by the lower state, and it matters.* Then no closed lower law exists, and c is an extra datum. [Lean: `context_supplied`]

Both proofs are one line. They say that the dispute with Ellis is not about levels. It is about whether the lower state is closed.

Obelisk's place in this:
- *Bare frame.* Every positive comparison fires (steps 51–52). The run has one future. [Lean: `one_future`] There is no room at the bottom.
- *With held facts.* Which question is asked is not fixed by what is known (step 76). Here there is exactly Ellis's kind of room. But Obelisk only says "supplied". It could be chance, the start, or a higher level.
- *When the asker is counted in* (step 76), it becomes more witnesses in a larger world. It is not a higher level. That is the reductionist's move, not Ellis's.

Steps 46–48 support half of his case: a symmetric description cannot choose among its enabled actors. They do not support the other half, that a higher level is what chooses.

### (f) Adaptive selection

Ellis's selection keeps some states and deletes the rest. That is a merging map. Step 37 prices it: to lose nothing, the least transcript has as many values as the largest fibre. Ellis says that selection can "generate useful information by throwing away what is meaningless" (1212.2275, §4). Step 37 is the bill for the same map. [mine] Obelisk has no goal and no fitness. The criterion is on its supplied list (step 11).

**Verdict.** Level and coherence: **same object**. Weak causal power: **same object**. Strong causal power: **conflict in the bare frame**, and only an open slot elsewhere.

## 2.2 The evolving block universe and the run

### Where they agree

**Growth by inclusion: same order structure.** In the run of step 73, each round contains the one before, item by item and in order. [Lean: `grows_by_inclusion`; `step73_grows_by_inclusion` for the chain's own run, both sign rules, every start] Ellis defines the direction of time by exactly this inclusion. So the bare run has a direction of time in his formal sense.

**A name to correct.** Step 73 is called "the run forgets its direction". That direction is the signed share of a meaning, a direction *within* the pair. It is not the direction of time. The number of items still grows every round. So step 73 does not conflict with Ellis's arrow. [mine]

**No global order inside a round.** In the bare frame, which of two actors fired first cannot be read (step 63). Ellis likewise says that simultaneity has no physical role. The closest physics is causal-set growth, where birth labels are "pure gauge" (Dowker, arXiv:1405.3492).

### Where they conflict

1. **The future is not open.** Ellis's future does not exist because it is undecided. The bare run is fixed by its start. By his argument, the bare run is an ordinary block universe that is written out in steps.
2. **The present cannot be read from inside.** For Ellis the present is a physical surface. In the bare frame no comparison tells a new trace from an old item with the same meaning (`Ledger.no_comparison_reads_the_bit`; step 60).
3. **Rounds are not durations.** His t is proper time from a metric. A round is a depth of derivation. Step 43 says that order is counted, not timed. Nothing in the chain turns a count into a length.

### The crystallizing version and held facts

With several witnesses there is something like crystallization. A question g that is not yet settled has both answers open. Asking it fixes one of them, and the answer is an order record (step 74).

| Crystallizing block universe | Held facts |
|---|---|
| Undecided patches near the present | Words other to some held fact |
| Collapse decides one | The act decides g |
| The past stays decided | **The old fact f is let go**, and is open again |

The last row breaks the match. In Ellis's picture decided facts pile up for ever. In Obelisk, once knowledge is full, learning is one for one. A fixed number of facts is held, and there is no growing past. A growing past would need a record that is never let go.

**Verdict.** Inclusion order: **same object**. Open future and a readable present: **conflict**. Crystallization: **analogy**, which fails at the past.

## 2.3 Contextual collapse and held facts

**What is shared.**
- *The apparatus chooses the question.* For Drossel and Ellis the detector fixes the possible outcomes. In Obelisk the question g is supplied (steps 74 and 76). It is the same slot, and neither side derives what fills it.
- *Some answers are not there beforehand.* The nine readable words between two witnesses form the Mermin–Peres square, so no table of fixed answers fits them (step 66). This is contextuality in the technical sense. Ellis's word means "depends on the setting". They are different claims with one name.

**The conflict, worked out.** I wrote step 76 as two qubits. The world holds f. The asker holds β. The act is f + g + α. [computed]

| | f | g | g agrees with α | f agrees with β | Three more firings |
|---|---|---|---|---|---|
| Before | held | open | open | held | |
| After Obelisk's act | open | open | held | **held** | everything returns |
| After a collapse on g, answer unread | open | open | held | **open** | does not return |
| After a collapse on g, answer read | open | **held** | held | open | does not return |

So in step 76 *no single answer ever happens*. World and asker end up correlated, and that is all. This is the ordinary entangling step of quantum theory. It is where the measurement problem begins, not where it ends. Drossel says this directly: it gives a logical AND, and we observe a logical OR.

- *Ellis and Drossel:* a real detector cannot be counted in, because its heat bath has no joint state that evolves reversibly.
- *Obelisk:* any asker made of witnesses can be counted in, at any size. No step gives a limit.

If Obelisk is to describe real measurement, it needs one more thing: a kind of record that cannot be undone, or a size at which counting in stops. The two pictures differ in a reading, "f agrees with β". So this is an experiment, not a matter of algebra. But that experiment tests collapse theories against ordinary quantum theory. It does not test Obelisk by itself.

**Chance.** In Obelisk an open question is a fair coin, from "no priority" (steps 64 and 74). Drossel and Ellis take chance from the bath. For one word asked of a full set of held facts, both give 0, ½ or 1.

**Born's rule and step 67.** Step 67 shows that "one share per menu" on words alone allows non-quantum tables. It needs pools with real weights. Drossel and Ellis's detectors have those weights, in the amplitude A(x). But they also put in the rule that a chance is a trace. So neither side derives Born's rule from less. Step 67 says exactly what is missing. [mine]

**Verdict.** The choice of question: **same slot**. Step 76 against collapse: **conflict**. "Contextual": **a name clash**.

## 2.4 Cosmology: recovery, with much missing

### (a) The logic is the same

| Cosmology | As recovery |
|---|---|
| Light-cone data fix the geometry on the cone | The question is constant on the fibres, once Einstein's equations are assumed |
| Global structure cannot be known (Manchak) | It is not constant on the fibres of what one observer sees |
| EGS: isotropy for all observers gives FLRW | The fibre of one special record holds only FLRW geometries |
| One observer's isotropy is not enough | That record is coarser, so its fibre is larger |
| The Copernican principle | An added premise that shrinks the fibre |

This is a **finite special case at best**. Obelisk supplies the form of the question. All the content (metric, light, matter) is borrowed.

**An Obelisk analogue of Manchak.** Step 34: on a ring of six nodes and on two rings of three, no local procedure can tell a node which one it is in. Manchak's proof also joins locally identical pieces into a different whole. **Analogy**, but a close one. [mine]

**A toy for "one point against every point".** Colour a ring of m places with two colours. Reflection about c is y ↦ 2c − y, which is Obelisk's step 5 rule. [computed, m = 3 to 12]

| Ring | Symmetric about one place | Symmetric about every place | Uniform |
|---|---|---|---|
| m = 5 | 8 | 2 | 2 |
| m = 4 | 8 | **4** | 2 |

On odd rings, symmetry about every place forces uniformity. On even rings, and Obelisk's rule is mod 4, a two-place pattern survives. So the cosmologist's step from "isotropic everywhere" to "homogeneous" depends on the space. It is not a law of logic. This toy is about the geometric step only. EGS itself uses radiation dynamics, which has no counterpart here.

### (b) "Almost" is missing

Obelisk's test is yes or no. Almost-EGS asks something else: if the record is *nearly* right, is the answer *nearly* right? That needs a distance on records and a distance on answers. The dispute with Nilsson and coauthors is exactly that a small record can hide a large curvature. Obelisk cannot state this today. This gap is wider than cosmology: no real measurement is exact.

### (c) The averaging problem is a level that fails to be coherent

"Averaging and the field equations do not commute" is Ellis's own Diagram 1 failing to close. So it is 2.1(a) again, in the negative.

**The small case is already inside Obelisk.** Take one pair and count items by meaning.
- *Shares are not a level.* From (1,1,0) and from (2,2,0) the shares are the same: ½, ½, 0. The next shares are ¼, ¼, ½ and ⅙, ⅙, ⅔. [Lean: `shares_not_coherent`]
- *Counts are not a level either.* The counts (1,1,2) go to (5,5,4) if they are the start. They go to (5,5,2) if they came from (1,1,0), because one comparison has already been performed. [Lean: `counts_not_coherent`]
- *Counts and the start together are a level.* Next = start + 2 × products of the counts. [Lean: `start_and_counts_coherent`]

This says something about the chain. Billy's decision 4 is that selection reads the present state only. For the bare run, "the present state" cannot mean the counts by meaning. It must also hold the start, or which comparisons are done. If items carry their makers, as traces do, they already hold this. [mine]

**Buchert's rule in counts.** Let patches with values Ψᵢ grow by factors gᵢ. Then the new average minus the old one is exactly Cov(g, Ψ)/<g>. [computed, 2,000 random cases, exact fractions] This is his commutation rule in steps. The first part of his Q, ⅔ of the variance of the expansion rate over the region, is the same quantity as step 15's U, up to a factor. U is the part of a question that the record leaves unexplained. Here the record is "which region" and the question is "how fast does this place expand". It is zero exactly when the region's name recovers the rate. The shear part of Q has no counterpart. It has the opposite sign, so Q = 0 does not mean smooth. [mine]

**Step 73 is not the averaging problem.** It says that a kept total is shared among ever more items, so its share goes to zero. That is dilution, like a fixed charge in a growing universe. It is not back-reaction.

### (d) Beginnings

Singularity theorems say that some path cannot be extended. Step 54 says that no step is the last. These are different kinds of statement about different things. The theorems need a manifold, a metric and energy conditions, and Obelisk has none of them. They point to an edge. Obelisk *assumes* a start.

One slot does match. In the trace-free theory Λ is an integration constant: a fact of the initial data, which the dynamics keeps and never explains. In Obelisk the start fixes the frame, the weights and the signed totals, and running never produces them (steps 56, 58 and 73). **Analogy.** Neither side explains its datum.

## 2.5 Testability and the supplied list

**Same logic.** Ask whether a claim is constant on the fibres of every record we could have. If it is, that record forces it, true or false. If no record ever forces it either way, it is open for ever. Ellis's complaint about the multiverse is the last case: "the necessary causal relations allowing observation or testing of their existence are absent" (Thesis H1). Force has the words for this: forced true, forced false, open.

**Same slot for the measure.** Ellis, Kirchner and Stoeger say a multiverse needs a distribution and a measure that physics does not give. Steps 41 and 58 say that weights between the forced points are supplied, and that running does not make them. Both refuse to read a probability off a list of possibilities.

**Infinity.** Ellis says infinities do not occur in nature. Obelisk reduces the question to one bit, whether limits are taken (step 71), and the bare frame never reads it (step 63). **Agreement in the bare frame.** Outside it, Obelisk leaves open what Ellis denies. Note that 2.1(d) uses this: with infinitely many states the argument against an arrow fails.

**Obelisk under Ellis and Silk's test.** What evidence would show that Obelisk is wrong? For the theorems, none. They are mathematics. For Obelisk as a claim about nature, nothing in the chain names such evidence yet. By their rule it is mathematics, not physics, today. Its supplied list is still useful here, because it shows where a physical claim would have to be made: how many disclosures there are, which item is kept, which question is asked. One sharp claim is near. "Any asker can be counted in, at any size" is a statement about nature, and collapse theories deny it. But ordinary quantum theory already makes it.

**Verdict.** Logic of testability: **same**. Multiverse content: **no counterpart**.

---

## Points of contact

| Point | Ellis | Obelisk | Verdict |
|---|---|---|---|
| Coherent higher level | Same result for all states in a class | Next state recoverable from the level (step 10) | **Same object**, all sizes [Lean] |
| Choosing a level | No rule | Memory = coarsest coherent level (F21) | Obelisk adds something [Lean] |
| Multiple realizability | Sign of downward causation | Any fibre; proves nothing alone | Conflict on what it shows |
| Structure breaks symmetry | Makes higher levels possible | Kept item: levels appear (step 46) | **Finite special case** [computed] |
| Causal effect, Definition 1 | Reliable change | Recovery, not constant | **Same object** [Lean] |
| Lower level incomplete | Yes, in real contexts | No, in the bare frame; a supplied slot elsewhere | **Conflict** |
| Arrow at a higher level | Yes, from irreversible physics below | None for undoable laws on finite sets | Agrees with his route; limits it [Lean] |
| Adaptive selection | Deletes states by a criterion | Merging map, priced by step 37; criterion supplied | Same map, no goal |
| Direction of time | Inclusion of growing spacetimes | Inclusion of rounds | **Same order structure** [Lean] |
| Open future | Essential | One future in the bare frame | **Conflict** [Lean] |
| The present | A physical surface | Not readable in the bare frame | **Conflict** |
| Crystallization | Decided facts pile up | One fact in, one fact out | Analogy, breaks at the past |
| Apparatus / question | Context picks the outcomes | Question supplied (steps 74, 76) | Same slot |
| Asking | Irreversible | Undoable, no single answer | **Conflict** [computed] |
| "Contextual" | Depends on setting | Mermin–Peres square | Name clash |
| Light-cone data, EGS | Theorems about spacetime | Recovery form | Same logic, borrowed content |
| Almost-EGS | Near in, near out | No "almost" | Missing in Obelisk |
| Unknowable global shape | Manchak's theorem | Step 34 | Close analogy |
| Averaging | Does not commute | Shares and counts are not levels | **Finite special case** [Lean] |
| Back-reaction, variance part | ⅔ Var(θ) | Unexplained variance U (step 15) | Same quantity up to a factor; no shear |
| Step 73 | — | Dilution of a kept total | Not back-reaction |
| Λ as integration constant | A datum, unexplained | The start (steps 56, 58) | Analogy |
| Testability | Evidence that could refute | Forced or open | Same logic |
| Physical infinity | Denied | One supplied bit (step 71) | Agree in the bare frame |

## What Obelisk could contribute

1. **An exact test for "is this a level?"**, with a procedure that finds the coarsest one. Ellis argues levels by example. This can be computed.
2. **The no-arrow theorem.** It shows where Ellis's irreversibility must enter, and that adding levels cannot replace it.
3. **A clean form of the closure dispute.** Either the context is fixed below and is absorbed, or it is an extra datum. The argument can then be about which one holds.
4. **A price for selection** (step 37).

## What Obelisk would have to borrow

- spacetime: a metric, light cones, matter, proper time;
- a distance on records, for "almost";
- real chance, or an open future, if it wants Ellis's time;
- a limit on counting the asker in, or a record that cannot be undone, if it wants single outcomes;
- a goal or fitness, for selection.

## What is open

**Ellis's side**
- Is a heat bath really outside unitary quantum theory? At what size?
- Does a higher level do more than an open lower level does?
- Can Born's rule be reached without assuming that chances are traces?
- Are the derivatives in almost-EGS small in our universe?
- How large is back-reaction, and on which slices?

**Obelisk's side**
- What sets the question asked (step 76)? Ellis's answer would be a higher level.
- Is there any size at which an asker cannot be counted in?
- What does "present state" in decision 4 contain? 2.4(c) shows that counts are not enough.
- Is there an "almost" version of recovery, with bounds?
- Which coherent levels exist for each admitted set of actors, beyond two cells?

---

## What I checked, and how

- **`Levels.lean`** (Lean 4.15.0 core, no Mathlib): 20 theorems. Exit 0, no `sorry`. At most the three standard axioms; the first theorem uses choice, and several use none. sha256 `339f617d41873e1e354b7b839d39838d238e0b475858c5c76586a116bba32eb9`.
- **`Growth.lean`** (same): growth by inclusion for any trace rule, then for step 73's run. That run's definitions are copied from `checks/Drift73.lean`, and I compared the text. sha256 `f586636cd73af0e8792d7055174182b9cd3ad379b897776cc6431b59b5d32a55`.
- **`levels.py`**: all coherent partitions for one, two and three cells; question sets on two cells; the rounds; the rings; the average rule in exact fractions. About 5 seconds.
- **`ask.py`**: step 76 against a collapse, as two qubits (floating point).
- **Not rechecked:** any step of the chain or any v6 file. None of this is stated in `.obl`.
- **Novelty:** I claim none. 2.1(a) to (d) are elementary, and (a) is in Butterfield.

**How much I read.** I worked from the full text of the arXiv papers, but I read the sections named and searched the rest. I did not read any of them from start to end. For Manchak I read the first pages and the theorem's setting. I did not follow the long calculations. These I know only from abstracts, titles or other papers' accounts: Ehlers–Geren–Sachs 1968, Ellis and coauthors 1983 and 1985, Ellis and Stoeger 1987, Stoeger and coauthors 1995, Hawking and Ellis 1973, Ellis's 2016 and 2026 books, Noble 2012, List and Menzies, Craver and Bechtel, Voosholz, Riggs, Ellis–Meissner–Nicolai, Nilsson and coauthors, Adamek and coauthors, and Wiltshire's group. I checked almost all the titles, years and journals against OpenAlex. Some volume and page numbers are from the papers' own reference lists or from memory.
