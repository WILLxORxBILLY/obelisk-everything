# Don Lincoln's physics and Obelisk

Agent-written, Dec 26, 2026, for Billy, by a nested research session (Opus 5.6, xhigh effort) that the framework session started at Billy's request. Saved here verbatim from the report it sent back. Its Lean file is `checks/Lincoln.lean`, rechecked by the framework session (exit 0, no `sorry`; the finite checks use at most `propext`). Its Python checks, its paper proof and its citations have not been rechecked. No repository file was changed by that session.

**Correction from the same session (Dec 26), applied below.** Billy asked that session to answer the report's "next question" with Force. One claim is withdrawn: that "the number five" and "the 3 + 2 split" are separate inputs and that nothing selects five. What holds instead:
1. On r other pairs, the largest mutually other set has 2r + 1 members: 3, 5, 7 (exhaustive for r = 1, 2, 3).
2. An even mutually other set always gains one more member, its own free XOR; an odd set never does. This is step 2 seen from the other side (`checks/Five.lean`, all sizes).
3. On two pairs, any four mutually other profiles force the fifth (Lean).
4. Each five-set has exactly 2 members inside one pair and 3 joint members (Lean). So 3 + 2 is forced if the record keeps which two pairs they are.
5. By Force: the question "is the largest mutually other set five?" is free on the chain as it stands, forced 0 on one pair, and forced 1 on exactly two pairs.

So what is supplied is **a second other pair** (and the charge rule), not "five" and "3 + 2" separately. The open question becomes: does anything in the chain force a second other pair, and no third? Performing comparisons never leaves the first pair (Lean), so the growth process does not supply it. `checks/Five.lean` was rechecked by the framework session (exit 0, `propext` only). That session's `.obl` checks (116 judgments) and Python checks are not saved here.

**Final verdict from the same session (Dec 26), replacing its follow-up.** Billy asked it to follow the math, so it put its own candidate premises through Force. From Obelisk's own start (F2: one witnessed positive pair), with reading I and nothing put in beyond the ledger in `CHAIN.md`, there is exactly **one** other pair, at every depth. So there are three mutually other meanings, not five. Its earlier premises A and B are withdrawn as choices:
- **A** (two different things, neither of them nothing, silent to each other) is already true on one pair for items: a and trace(b, trace(a, b)) are different items with one meaning, and no comparison tells them apart. For meanings, A is the same as putting in a second pair.
- **B** (a mutually other start reaches everything) is already true on one pair: 3 of 3.
- **The loophole is closed.** Reading I keeps one bit beyond the profile (whether a comparison has acted). No comparison can read that bit in any frame: two acted things would cancel, but their trace has acted. And whatever reads 0 on the first pair reads 0 on everything made from it.

The register's axioms alone leave the size open (F7: |V| ∈ {4, 16, 64, …}). The verdict rests on the ledger's words "What is supplied, and only this". A second starting pair, or the receiver's wiring (rank 8, four pairs), is something put in. So the 16-word match in §2.1 needs a second starting pair put in by hand; it is not Obelisk's own. This agrees with `CHAIN.md` step 56, found independently. Files: `checks/Ledger.lean` and `checks/Pairs.lean`. Both match the hashes the session gave and were rechecked here (exit 0, no `sorry`).

A further correction from the same session concerns §2.3, Route 3. Obelisk does have a law of threes: if a and b are other, "turn by b, then turn by a" returns everything exactly when 3 divides the number of rounds, and silent turns return after 2. It counts rounds and the three meanings a, b and a + b, not copies. So three generations are still not reached. Its file is `checks/Threes.lean`, which matches the hash it gave and was rechecked here (exit 0, no `sorry`).

**Two more results from the same session (Dec 26), at Billy's request, not yet rechecked here.**
- **Correction to §2.4: the weighted sums SU(3) needs are already in the chain.** Sums come from pooled counts (steps 9 and 41), and equal weights from step 46 (the only invariant weighting is uniform). On two pairs, pool a full silent set equally. What is silent to the pool is SU(3) + U(1): 9 dimensions, for all 60 sharp states. The step from that space to "SU(3)" is Python, not Lean. By Force, "SU(3) × U(1) is what is silent to what is kept" is forced 0 on one pair, forced 1 on two pairs with a kept silent set, and free otherwise. So SU(3) hangs on the same missing input as the 16 words: a second other pair (step 59: an interaction that discloses a trace). It also needs one silent set kept. As a by-product, the pool reads −1 on one state and +1/3 on three, the B − L charges of a lepton and three quark colours (Pati–Salam 1974, not new). This is an algebra only: no strength, no local gauge field.
- **§2.12, "what is a particle in Obelisk?": one other pair.** The test, after Wigner (1939): it holds a distinction, every turn keeps its kind, and it has no two parts that leave each other alone (the third test is the session's addition). By Force, "particle" is then forced to mean one other pair. With signs, one pair needs two states, and eight quarter turns bring a state back, four give −1: the spin-½ sign rule, as a label only. So Obelisk's own start has one particle at every depth, and a second pair is a second particle. Mass, place, and boson or fermion are free (von Weizsäcker's "urs" are the closest earlier idea). Files `checks/Sums.lean` and `checks/Particle.lean`: both match the hashes the session gave and were rechecked here (exit 0, no `sorry`).

**Last open question on Obelisk's side (same session, Dec 26, not yet rechecked here): can copies of one meaning ever differ?** Not to any comparison. Any question built from comparisons, `other`, `change` and constants gives the same answer on two items with one meaning, and they act alike (Lean). Counted with signs and both orders, the number of copies never changes: swapping actor and target flips a trace's sign, so all traces cancel, and each meaning's signed count stays at its start value for ever (1, 3, 19, 723 copies have net 1, 1, 1, 1). So the process cannot make three generations; a net three would have to be in the start. Physicists also count generations as a net number, because mirror pairs cancel, and in string models the number comes from the hidden space's shape. Obelisk has that kind of count, but its value is an input. Files `checks/Copies.lean` and `checks/Net.lean`: both match the hashes the session gave and were rechecked here (exit 0, no `sorry`). `Net.lean` needs signed words with both orders of each pair kept; its signed words are one pair.

## The answer in one paragraph

Lincoln's central question is why matter comes in three copies, called generations. **Obelisk does not answer it, and I found no Obelisk claim that it does.** My brief said the repository has claims that force particle content and the number of generations. I searched the text files, including those inside the zip archives, and found none. There is one exact contact, and it is about a single generation. Take five mutually other items. Obelisk's step 2 gives exactly 16 derivable readings, and the constant is not one of them. Those 16 readings are the 16 particle states of one generation in a well-known 1970s scheme, and the missing constant is the known left–right imbalance of matter. A second other pair and the charge rule are supplied, not derived (corrected; see the note above). Beyond that, Obelisk gives no strong force, no masses, no difference between matter and antimatter, and no number with a unit. By Lincoln's own test, it is mathematics so far, not yet physics. The first number it would have to produce is **3**, from premises that do not already contain it.

**Labels**
- **[Source]**: a paper, a page, or a repository file says it.
- **[Checked]**: I checked it. The method is at the end.
- **[Textbook]**: standard physics that I did not re-derive.
- **[Mine]**: my own reading.

---

# Part 1. Lincoln's work

## 1.1 His research

Lincoln is a senior scientist at Fermilab. He took his PhD at Rice University in 1994. He joined the DZero experiment in 1994 and CMS at CERN in 2008. His Fermilab page says his interests are tests of the Standard Model and searches for new physics, "especially ones that might answer the question of why there are additional generations". [Source: cms.fnal.gov/don-lincoln] His own page says his expertise is the strong force, and his recent interest is particles smaller than quarks and leptons. [Source: drdonlincoln.com/research]

**A caution about "his" results.** DZero had hundreds of authors, and CMS has about 3,000. The papers below list him as one author. I found no public statement that he led a particular search. What carries his own name is mostly jet physics, detector work and reviews.

| Work | Result | His part |
|---|---|---|
| Top quark (DZero, *Phys. Rev. Lett.* 74, 2632, 1995) | Discovery. Accepted. | Co-author |
| Higgs boson (CMS, *Phys. Lett. B* 716, 30, 2012) | Discovery near 125 GeV. Accepted. | Co-author |
| Jets split into sub-jets (DZero, *Phys. Rev. D* 65, 052008, 2002) | Compared quark jets with gluon jets | Co-author; he also gave talks on this jet method from 1997 |
| Jet rate at 1.96 TeV (DZero, *Phys. Rev. Lett.* 101, 062001, 2008) | Tested the strong-force theory | Co-author |
| Two-jet angles (DZero, *Phys. Rev. Lett.* 103, 191803, 2009) | No sign of quark parts | Co-author |
| "Jet Physics at the Tevatron" (*Annu. Rev. Nucl. Part. Sci.* 60, 267, 2010) | Review. Gives a compositeness limit of 2.8 TeV | **One of two authors**, with A. Bhatti |
| Two-jet angles (CMS, *JHEP* 05, 055, 2012) | Limits from 7.5 to 14.5 TeV | Co-author |
| Two-jet angles (CMS, *Eur. Phys. J. C* 78, 789, 2018) | Limits of 12.8 or 17.5 TeV in the benchmark model | Co-author |
| DZero fiber tracker and light sensors (1995–2002) | Detector development | **Named author of a small group** |

**How the search for parts works.** If quarks have parts, very hard collisions should scatter at wide angles more often than point particles do. The test gives an energy scale, Λ. No excess means Λ is higher than the limit. So far there is no excess.

## 1.2 The questions he stresses

This section is popular and teaching work, unless a line says otherwise.

| Question | What he says | Status |
|---|---|---|
| **Why three generations?** | "one of the great unanswered questions of physics" (Big Think, Aug 2024). The field has "collectively shrugged its shoulders and said 'I dunno.'" (*The Physics Teacher*, 2018) | Open |
| **Do quarks and leptons have parts (preons)?** | The pattern hints at it, as the periodic table once did. He explains the Harari–Shupe model in detail ("The Inner Life of Quarks", *Scientific American*, Nov 2012; 2018 article). But preon theories are "not well regarded", and in 2024 he said the whole idea "could be wrong". | No evidence. He put the size limit at about 2 × 10⁻²⁰ m (2018). |
| **Masses** | Why does mass rise from one generation to the next? Why are neutrinos so light? (2017 and 2018 articles) | Open |
| **The Higgs and fine tuning** | Quantum effects should push its mass very high. Something must cancel them, and "we don't know why" (*Phys. Teach.* 55, 204, 2017). | Open. Supersymmetry is the popular answer and has not been seen. |
| **Dark matter** | Probably a particle. With B. Dobrescu he wrote about dark matter with its own force ("Mystery of the Hidden Cosmos", *Scientific American*, July 2015). | Open |
| **Missing antimatter** | Energy makes both equally, but we see only matter. (2017 article; a chapter in *Einstein's Unfinished Dream*, Oxford, 2023) | Open |
| **Unification, quantum gravity** | A full theory is the goal, but it lies about 10¹⁵ times beyond LHC energy (2017; podcast 2026). | Open |
| **Muon g−2** | See 1.3. | Mostly resolved |

## 1.3 Muon g−2 and its 2025 resolution

- **2021.** Lincoln wrote in a CNN opinion piece that the first Fermilab result "tells scientists that their theory about what is called the standard model of particle physics is incomplete". He thought the full data would likely confirm it.
- **2025.** The final measurement came in at 127 parts per billion (*Phys. Rev. Lett.*, 2025, arXiv:2506.03069). The theory group had just replaced its prediction with a new one from computer lattice calculations. The gap is now 38 ± 63, in units of 10⁻¹¹. That is "no tension" (arXiv:2505.21476).
- **What remains.** The older way to predict it, from electron–positron data, has not been reconciled. *CERN Courier* (July 2025) calls the anomaly "severely undermined, but not yet definitively resolved".
- I found no Lincoln article on the 2025 result. On a June 2026 podcast he said theory and data agree for ten figures and disagree only at the very end, so "maybe there's some interesting stuff going on there".

## 1.4 What he says a theory must do

- **Predict.** Asked about alternative theories of everything: "They have fans. People love them, but they don't do what science needs to do, which is make predictions." (Lex Fridman Podcast #497, June 2026)
- **Predict something you can measure.** Superstrings are attractive, but the idea "has made no predictions that are testable by existing technology" (2018).
- **Mathematics is not enough.** "But math is not science." Mathematics "has absolutely nothing to do with physical reality" by itself. A model earns trust when its predictions match measurements, and then predict new ones. (Big Think, Jan 2025)
- **Do not jump to the top.** To project today's knowledge up a quadrillion times is "the pinnacle of arrogance" (2026). He prefers small steps from known puzzles.
- **Distrust yourself.** On preons he says "I think there probably is" another layer, "But you shouldn't believe me. I certainly don't. It is a scientific sin to make the mistake of believing what you think." (2018)

**Outsiders' theories.** His FAQ has this question: "I have a great physics theory. Can you read it/help me publish it/intervene…?" His answer: "Sadly, I cannot. I receive far too many such requests to do this. But I wish you the best of luck in your efforts." [Source: drdonlincoln.com/faq] I do not read him as hostile. On generations he wrote: "Perhaps it is time to step back and entertain innovative proposals", and "The field is wide open" (2018).

---

# Part 2. How Obelisk relates

## 2.0 What the repository already says

- **No claim about particle generations.** The phrase "three families" appears many times. In every case I read, it means families of rules, words or equations. The clearest is the "Three Families Theorem", about ways to compose binary pairs.
- **The only count of generations is not Obelisk's.** It is in `TUROK.md`: Boyle and Turok's sum gives 48 = 3 × 16. That sum takes the known forces as input. A few other hits are abstracts of other people's papers, saved in literature searches.
- **Preons, hypercharge, quark mixing:** I found nothing from Obelisk.
- **An older Obelisk note has the right warning.** "An agreement with quantum algebra alone cannot establish a physical particle or a prediction gain." [Source: `6-older/20261222-repo-obelisk-v3/reports/20261203-graph-wall-tome.md`]

So everything below about particles is new work in this session, built from chain steps and textbook physics.

## 2.1 One generation: step 2 at five items [the strongest contact]

**Obelisk's side.** Take n items that are all other to each other. Their comparison rows have 0 for self and 1 for the rest. Step 2 says free XOR can build the constant 1 from these rows exactly when n is even. [Source: `constant_in_Kn`]

**At n = 5** [Checked: Lean]:
1. The five rows build exactly 16 words. These are the five-letter words with an even number of 1s.
2. The constant 11111 is not one of them.
3. So no word's opposite is one of them either.

**The physics side.** In the grand unified schemes of the 1970s, one generation is described by exactly these 16 words. [Textbook: Georgi and Glashow 1974; Wilczek and Zee 1982; Baez and Huerta 2010] Call three letters "colour" and two letters "weak". Let N be the number of colour letters that are 1. Let w be the first weak letter. Then:

**electric charge = w − N/3**

| N | Particles (all written as left-handed) | Charge | How many |
|---|---|---|---|
| 1 | up, down | +2/3, −1/3 | 3 + 3 |
| 2 | anti-up, anti-down | −2/3, +1/3 | 3 + 3 |
| 3 | neutrino, electron | 0, −1 | 1 + 1 |
| 0 | positron, anti-neutrino | +1, 0 | 1 + 1 |

All 16 come out right. [Checked: Lean] The last one, the left-handed anti-neutrino, has never been seen. The scheme requires it.

**What the missing constant means.** Adding the constant flips every charge. [Checked: Lean] So the "opposite" of a word is its antiparticle with the opposite handedness. Point 3 says no opposite is in the set. Physicists call such a set *chiral*. Nature is like this: the weak force treats left and right differently. Obelisk's step 2 at an odd number is the same fact. [Mine; the mathematics is standard]

**What is supplied:**
- **The number five.** Every odd number has no constant. Step 2 does not pick five.
- **The split 3 + 2**, and the charge rule.
- **The reading of a word as a particle.** Obelisk has no fields, no space and no spin law for these words.

**Verdict.** Same mathematics, exact, small. It does not derive a generation. It shows that Obelisk's first counting law already has the shape of one, if someone supplies the five.

## 2.2 Preons: the same table, with a different meaning

Lincoln's 2018 article prints a preon table. It is the Harari–Shupe model. Each quark or lepton is three letters. A letter is either charge +1/3 or charge 0.

- That gives 8 three-letter words. They split 1, 3, 3, 1 by charge. The three quark colours are the three positions of the odd letter out. [Textbook]
- These are exactly the three colour letters of the table in 2.1. Each three-letter word has two completions to an even five-letter word. [Checked: Lean]

**So the preon table is the colour half of the Obelisk set.** But the meaning differs:
- For Harari and Shupe, letters are **parts**. Parts have a size. That gives Lincoln something to search for.
- In Obelisk, letters are **labels**: answers to comparisons. Labels have no size.

This cuts both ways. Lincoln's main objections to preons are that light particles would need very heavy parts, and that three spinning parts would also make spin-3/2 particles that nobody sees. Labels avoid both. But labels also predict no Λ, so there is nothing for a collider to find. [Mine] Lincoln cites a 2016 paper by Żenczykowski that also reads the table without real preons.

Both readings share the failure he stresses: the table covers one generation and does not say why there are three.

## 2.3 Three generations: Obelisk is silent, and the easy routes fail

**Route 1: consistency sums.** A quantum theory needs certain charge sums to vanish. They vanish inside one generation. [Checked: Lean] So one, two or ten copies are all fine. This condition cannot give three.

**Route 2: Obelisk's own threes.** One other pair has three nonzero profiles. The turns permute them in every possible way. [Checked: Lean] It is tempting to call them the three generations. Test it. If no profile is preferred, the table of masses must look the same after every permutation. Then it has one value *a* on the diagonal and one value *b* off it. Its masses are

**a + 2b, a − b, a − b.**

Two of the three masses are equal. [Checked: Lean for the table, Python for the values] The real charged leptons are 0.511, 105.66 and 1776.93 MeV. No two are close. So "three equal profiles" is **ruled out** unless a record that breaks the symmetry is supplied. That record would then carry all the content. If only the three-step cycle is kept, and complex numbers are supplied, the masses can differ, but then all three are free inputs. Physicists have tried this symmetry since the 1970s (Harari, Haut and Weyers 1978).

**Route 3: a counting law.** Obelisk's counting laws work by twos and fours (steps 2, 5 and 42). A law that singles out three needs threes. One exists. Dobrescu and Poppitz (*Phys. Rev. Lett.* 87, 031801, 2001) showed that three generations follow if the known particles live in two extra dimensions and all generations have the same charges. Dobrescu is also Lincoln's co-author on dark matter. That is the kind of argument Obelisk would need. It has the form of step 2, but it takes the particles, the forces and six dimensions as input. [Mine]

## 2.4 The forces

The known forces use three symmetry groups: SU(3) for the strong force, SU(2) for the weak force, and U(1) for hypercharge.

- **SU(2): the algebra is there.** The three signed words of one cell are its three generators. This needs real weights and i, which Obelisk lists as supplied.
- **SU(3): words alone cannot make it.** Take any set of signed words, on any number of cells. Close it under exchange. The result is never SU(3). [Checked: a short proof, given at the end, and an exhaustive search on two cells] A published classification agrees: words give only so(n), sp(2ⁿ), su(2ⁿ), and copies of these (Aguilar, Cichy, Eisert and Bittel, arXiv:2408.00081, 2024). SU(3) is in none of them.
- **Why, in plain words.** A word that swaps two colours also turns "neither letter" into "both letters". That changes the electric charge. Only a **sum of two words with equal weights** cancels the bad part. [Checked] Obelisk can hold SU(3) inside a bigger word algebra, but it must supply the sums, the weights, and a reason to stop there.
- **Step 38 is a different gauge theory.** Its labels are 0 or 1. That is the simplest lattice gauge theory (Wegner 1971). The strong and weak forces need continuous labels, plus a rule for how the labels change and how strongly they act. Obelisk has the loops. It has no such rule and no strength.

**Verdict.** Obelisk does not force the known gauge group. Read as "words and turns only", it **conflicts** with having the strong force.

## 2.5 Masses and mixings

**Masses.** Obelisk has no unit of energy, so it can give no mass. It could give ratios, but it gives none.

**Mixings: one exact count.** The quark mixing table links n up-type quarks to n down-type quarks. You may re-label the phase of each quark freely. What survives is the set of loops. Step 38 counts independent loops as E − V + 1. Here that is n² − 2n + 1 = **(n − 1)²**. This is the textbook count of physical mixing numbers: 1 for two generations, 4 for three. [Checked by arithmetic; the match is Mine] The subtraction is the same on both sides: 2n − 1 phases can be removed. One difference: for quarks, n² counts all the numbers in the table, angles included. Either way, Obelisk counts them and does not give their values.

**A warning about a tempting number.** Koide's 1983 formula links the three charged-lepton masses. In geometric form (Foot 1994), the list of square-root masses makes an angle of 45° with the "all equal" direction. From current masses I get cos² = 0.500002. Obelisk's half law (step 12) also says ½. **Do not claim this.** Nothing in Obelisk says why square roots of masses should be directions, or why these two should be "other". Expect a physicist to call it a coincidence.

## 2.6 Matter against antimatter

Two exact statements:

1. **In the 16-word set, antimatter is "add the constant".** For five items the constant must be supplied (2.1).
2. **Signs alone cannot tell matter from antimatter.** Swapping them replaces each loop value by its complex conjugate. [Textbook] Step 38's loops are +1 or −1. Conjugation leaves these unchanged. So in Obelisk's gauge step, as it stands, matter and antimatter behave identically. [Mine]

The known difference needs a loop with a true complex phase. With two generations the one loop is always real, because the mixing must conserve probability. With three, one free phase appears. [Checked numerically; Kobayashi and Maskawa 1973] So this question and the three-generation question are linked. The measured size is J = 3.16 × 10⁻⁵ (Particle Data Group, 2026).

Obelisk lists a complex scalar as supplied. The Pusey session reports that two cells force an i. If so, a loop could in principle be ±i, and matter could differ from antimatter. Nothing yet says that it does, or by how much.

Obelisk says nothing about where the antimatter went in the early universe.

## 2.7 The muon

The magnetic number g has two parts:
- **The 2.** Dirac's equation gives exactly 2. The step that does it is the product rule for signed words. [Checked with symbols; textbook result] The motion, the magnetic field and the complex numbers are supplied.
- **The extra 0.1%.** The leading part is α/2π = 0.00116. It needs a coupling strength and a sum over virtual particles. Obelisk has neither.

The 2021–2025 dispute was about the ninth decimal place of g. Obelisk reaches the 2.

## 2.8 Nothing to say

Obelisk makes no statement that an experiment can check about the Higgs mass, dark matter, dark energy or neutrino mass. For gravity and cosmology, see `TUROK.md`.

## 2.9 Real tensions

1. **Charge.** Obelisk's charge is one bit, joined by XOR (step 6). Electric charge comes in thirds and adds up. The bit can be at most the odd-or-even shadow of a real charge. The shared word "charge" will mislead a physicist.
2. **Equality.** "No preferred axis" is a strength in step 28. In flavour it is a problem, because the three generations are very unequal.
3. **Firing.** Billy's decisions lead to "every positive comparison fires". A particle that can decay in several ways takes one of them at random, at a measured rate. Obelisk would have to say what a comparison is in a decay, and supply the weights (step 41). This is a question, not a refutation.
4. **Signs only.** As in 2.4 and 2.6, words with signs give no strong force and no matter–antimatter difference. Both need complex sums.

## 2.10 What Obelisk needs before an experimentalist could test it

Lincoln's published standard, turned into steps [Mine]:

1. **A dictionary.** State which Obelisk object is a particle, a collision, and a count in a detector. There is none now.
2. **One input with a unit**, such as one measured mass. Without it there is no energy scale.
3. **A rule that gives rates.** Experiments count events. Obelisk needs weights and a clock.
4. **The first number: 3.** Derive the number of generations from premises that do not contain it. It needs no unit and no rates, so it is the cheapest real test. The measured value from the Z boson is 2.9963 ± 0.0074 light neutrino types (Janot and Jadach 2020).
5. **The first new number.** Three is already known, so it earns attention, not belief. An experimentalist then needs something not yet measured. In Lincoln's own field that is **Λ in TeV**, with the shape of the effect. To survive the CMS benchmark limits it must be above about 13 to 17.5 TeV, depending on the sign of the effect. If Obelisk's letters are labels and not parts, it must say so, and offer a different number.
6. **A way to lose.** Say in advance which result would kill it.

**A warning from 2.1.** The five-letter scheme does give a number at once. If all the forces have equal strength at some high energy, the weak mixing number there is **3/8**. [Checked: Lean] This is the famous 1974 prediction, not Obelisk's. Brought down to today's energy with only the known particles, it gives about 0.208 [Checked: simplest estimate]. The measured value is 0.231. The simplest version also makes protons decay too fast [Textbook]. The measured limit is over 2.4 × 10³⁴ years (Super-Kamiokande 2020). So if Obelisk adopts this scheme, it also adopts a prediction that already failed in its simplest form.

## 2.11 What each side could give

**Obelisk could offer:**
- **A clean ledger.** List what is supplied and what is forced for each generation model. For the 16-word scheme: a second other pair, the charge rule and the number of copies are supplied (corrected). The charges, the vanishing sums and the left–right imbalance then follow.
- **Quick no-go checks.** Two are here: words alone give no strong force, and signs alone give no matter–antimatter difference. They save time.
- **The recovery test for searches.** Lincoln notes that a deviation from point-like scattering "would not resolve" whether quarks have parts. In Obelisk's terms, the record does not recover the question, because several causes share one fibre. Asking which extra measurement splits the fibre is useful, though physicists already do this in their own terms.

**Obelisk would have to borrow:**
- fields on spacetime, with spin and motion;
- continuous groups, and sums of words with weights;
- coupling strengths, and how they change with energy;
- the Higgs or another source of mass;
- one measured scale;
- real data and error bars.

## 2.12 What is open

**On Lincoln's side:** why three; what sets the masses and mixings; whether quarks have parts; what dark matter is; where the antimatter went; why the Higgs is light; and how the two ways to predict g−2 fit together.

**On Obelisk's side:**
- Does anything in the chain select **five** items, or a 3 + 2 split? The answer must not use the known forces.
- Does anything in it count by threes?
- What is the smallest premise that turns single words into weighted sums?
- What is a particle in Obelisk?

## 2.13 Points of contact

| Point | Lincoln / particle physics | Obelisk | Verdict |
|---|---|---|---|
| One generation | 16 states | 16 readings of five other items (step 2) | **Same mathematics**; a second other pair and charges supplied (corrected) |
| Left–right imbalance | Matter is chiral | No constant when n is odd | **Same mathematics** |
| Antiparticle | All charges reversed | Add the constant | **Same**, inside that scheme |
| Preon table | Three letters, 1-3-3-1 | Three of the five letters | **Same table**; parts against labels |
| Three generations | Open | Nothing | **Does not reach** |
| Three equal profiles as generations | Masses very unequal | Forces two equal masses | **Ruled out** without added data |
| Weak force algebra | SU(2) | Three words of one cell | Same algebra; weights and i supplied |
| Strong force | SU(3) | Words alone never give it | **Conflict** if words are all there is |
| Mixing numbers | (n − 1)² | Loops, E − V + 1 (step 38) | **Same formula**, no values |
| Matter–antimatter difference | Needs a complex loop | Loops are ±1 | **Does not reach** |
| g = 2 | Dirac's result | Sign law | Same algebra; motion and field supplied |
| g − 2 | Coupling and virtual particles | Nothing | **Does not reach** |
| Charge | Thirds, adds | One bit, XOR | Different things, same word |
| Koide's ½ | Unexplained | Half law | **Coincidence until derived** |
| Masses, Higgs, dark matter | Open | Nothing | **Does not reach** |

## Suggested next step

Ask one narrow question inside Obelisk: **does anything already in the chain pick out five mutually other items?** If yes, 2.1 becomes interesting. If no, record 2.1 as shared grammar and stop. Do not show a physicist the 16-word match as a result. Most will know it, and they will ask why five and why three.

---

# What I checked, and how

**Lean 4.15.0, core only** (`Lincoln.lean`, exit 0, no `sorry`, only standard axioms): the 16 words; the missing constant; no opposites; all charges; the reversal of charges; the four vanishing sums; 3/8; the preon counts; the turns on one cell; the two equal masses; and that no single flipping word keeps the colour count.

**Python:**
- All 32,768 sets of two-cell words. The exchange-closed connected ones have 1, 3, 6, 10 or 15 words. None has the 8 that SU(3) needs. A random sample on three cells also shows no 8.
- Ten pairwise-other words on five cells give 45 exchange products. All keep the even–odd split, and the even half has 16 states.
- Sums of words do give the 8 strong-force generators, and they keep the charge.
- The mixing loops for two and three generations; g = 2; the 0.208 estimate; the Koide value.

**Short proof that words alone never give SU(3).**
1. Suppose a set of words spans SU(3). Each word *a* is silent to a word or other to it. So *a* acts on the algebra with only the sizes 0 and 2.
2. In SU(3) this forces *a* to have two equal eigenvalues. Then exactly four independent elements commute with *a*, so four words are silent to it: *a* and three more.
3. Take one of the three, *b*. Different words are orthogonal, so *b* must act inside the equal pair. It then has eigenvalues *s*, 0, −*s*.
4. That gives sizes *s* and 2*s*, both nonzero. This contradicts step 1.

This proof is on paper, not in Lean.

**Repository search.** I searched text files by keyword, plus 25,964 text files inside the zip archives, including the split ones, with a narrower keyword list. I did not search images, PDFs, or anything only on the Mac mini. I did not rerun the framework's own Lean files.

**How much I read.** In full: Lincoln's 2017 and 2018 articles, and his 2024 and 2025 Big Think articles. In part: his CNN piece, the podcast transcript (the theory-of-everything section and passages found by keyword), and the 2010 review (the limits and the summary). Abstracts or search summaries only: his 2012 and 2015 *Scientific American* articles, the chapters of his 2023 book, and most experimental papers. I make no claim that any point here is new to physics.

# References

**By Lincoln: research and reviews**
- Bhatti, Lincoln, *Annu. Rev. Nucl. Part. Sci.* 60, 267 (2010), arXiv:1002.1708
- DZero and CMS papers as listed in 1.1. Authorship was checked on INSPIRE.

**By Lincoln: popular and teaching**
- "The Inner Life of Quarks", *Scientific American* (Nov 2012)
- With Dobrescu, "Mystery of the Hidden Cosmos", *Scientific American* (July 2015)
- "God's Thoughts: Practical Steps Toward a Theory of Everything", *Phys. Teach.* 55, 204 (2017), osti.gov/servlets/purl/1410794
- "And So Ad Infinitum: The Search for Quark and Lepton Substructure", *Phys. Teach.* (2018), doi:10.1119/1.5028231, osti.gov/servlets/purl/1438043
- CNN opinion on the muon (Apr 7, 2021)
- *Einstein's Unfinished Dream* (Oxford, 2023)
- "Subatomic puzzle" (Aug 5, 2024) and "Is mathematics the empress of science?" (Jan 16, 2025), Big Think
- Lex Fridman Podcast #497, transcript (June 2026), lexfridman.com/don-lincoln-transcript
- FAQ and research pages, drdonlincoln.com

**By others**
- Preons: Harari, *Phys. Lett. B* 86, 83 (1979); Shupe, *Phys. Lett. B* 86, 87 (1979); Żenczykowski, *Acta Phys. Pol. B* 47, 1011 (2016), as cited by Lincoln
- One generation as words: Georgi, Glashow, *Phys. Rev. Lett.* 32, 438 (1974); Wilczek, Zee, *Phys. Rev. D* 25, 553 (1982); Baez, Huerta, *Bull. Amer. Math. Soc.* 47, 483 (2010)
- 3/8 and its running: Georgi, Quinn, Weinberg, *Phys. Rev. Lett.* 33, 451 (1974)
- Three generations: Dobrescu, Poppitz, *Phys. Rev. Lett.* 87, 031801 (2001); Harari, Haut, Weyers, *Phys. Lett. B* 78, 459 (1978); Janot, Jadach, *Phys. Lett. B* 803, 135319 (2020)
- Mixing: Kobayashi, Maskawa, *Prog. Theor. Phys.* 49, 652 (1973); Jarlskog, *Phys. Rev. Lett.* 55, 1039 (1985); Particle Data Group, quark-mixing review (2026)
- Koide, *Phys. Rev. D* 28, 252 (1983); Foot, hep-ph/9402242 (1994)
- Word algebras: Aguilar et al., arXiv:2408.00081 (2024). Lattice gauge: Wegner, *J. Math. Phys.* 12, 2259 (1971)
- Muon: arXiv:2506.03069 and arXiv:2505.21476 (2025); *CERN Courier* (July 8, 2025)
- Proton decay: Super-Kamiokande, arXiv:2010.16098 (2020)
