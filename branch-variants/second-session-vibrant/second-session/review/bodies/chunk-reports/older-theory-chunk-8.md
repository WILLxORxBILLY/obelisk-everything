# older-theory, chunk 8 of 8: what it holds that the thread lacks

Chunk: 690 lines, 19 September to 14 November 2026 (the obelisk-theory repo: the 14 November summary, draft Lean files, and the source records of September and October). All of it is before 26 November, so it needs a large grain of salt. Statuses are the source's own. I rebuilt no proof.

## 1. result | 2026-10-13 | thread holds partly
The reference cone is exactly the 2x2 symmetric positive matrices M=[[1-h+x,y],[y,1-h-x]] (h height, x,y horizontal). Inside: both eigenvalues positive; surface: smaller is zero; outside: smaller negative; tip: M=0. Departure = minus the smaller eigenvalue. A later record (13 Nov) reads it as weights over is, isn't, neither.
- ids: G-older-talk-014-013, I-older-rest-063-025
- section: 3.8 'The closed cone is the force table' and 3.5
- later work / note: The thread's 'my check M13' and the v6 one-remainder theorem state the same shape; the record had it in October.

## 2. result | 2026-11-14 (self-duality 2026-10-13) | thread lacks
The 45-degree cone is its own dual: the directions at most a right angle from every direction into it are exactly itself. For slope k and depth weighted by c, four conditions are equivalent to k*k=c: equal arms, arm-swap keeps distances, equal rates down and across, self-duality. Unit scales give 45 degrees. No meaning given.
- ids: I-older-rest-062-016, G-older-talk-014-012
- section: 3.5, and the section 5 row 'the 45 degree cone'
- later work / note: v6 names no angle. Another chunk's record says the angle is 30 degrees under the full qutrit inner product [K-older-extra-036-026], so the unit choice is a condition.

## 3. result | 2026-11-14 | thread lacks
Six Lean results of 13 November. In a flat slice, 'hidden information' (what one landing point of a point's two arms tells about the other) never rises, under equal non-negative rates and with solution curves assumed. Round the axis it can rise. A mirror swaps outside with inside. A threshold is a range; a lit resting state is never level.
- ids: I-older-rest-062-016
- section: 3.11 'An arrow', 3.5
- later work / note: Not replaced by a later result; the two-arm surface picture it uses was dropped from use in December. Details read in theory/CURRENT-POSITION.md lines 339-349. One encoding only; items 1-3 are about one instrument.

## 4. result | 2026-09-21 | thread lacks
The cone surface can carry any finite pattern of compatibility. Take any finite family of token packages closed under subsets; cut the surface (tip removed) into cells, one for each package. A set of tokens then meets exactly when it is a package. No meaning inside the cone is needed, and none is supplied.
- ids: I-older-rest-064-015, K-older-extra-038-033
- section: 3.5 'What overlap cannot show'

## 5. counter-model | 2026-09-21 | thread lacks
Counter-model at the tip: if every token has a closed region that reaches arbitrarily near the tip, all regions contain the tip, so all tokens are compatible there. Incompatible tokens cannot have closed regions, reach the tip and meet exactly. Dropping any one of these assumptions escapes it.
- ids: I-older-rest-064-016, K-older-extra-038-034
- section: 3.5 (the tip)

## 6. result | 2026-11-14 | thread holds partly
The test for a law, proved 14 November: a view predicts its own next value under a map exactly when what the view cannot see never changes what it sees of the output. For a table reading: it uses only the folded thing exactly when it is constant on each set of points folded together.
- ids: X-code-older-035, L10-before-december-059, X-code-older-033
- section: 3.7 'The test' and 3.9 'failed congruence square'
- later work / note: The thread has the later general form [ST-B050-016]; this is an earlier kernel-checked instance by the source's account.

## 7. counter-model | 2026-10-20 | thread holds partly
Exact Lean example: a four-state cycle, states merged in pairs. Two observed histories, (0,0) and (1,0), each of probability 1/4, end in the same observed state; the next observed state is 1 with probability 1 in one and 0 in the other. The hidden process is Markov, the observed one is not. A lumpable merge keeps it Markov.
- ids: K-older-extra-037-042, I-older-rest-062-035, G-older-talk-014-017
- section: 3.9; section 5 'indivisible stochastics'

## 8. counter-model | 2026-09-21 | thread lacks
A mean is not a sufficient record. Pairs (1/4,1/4) and (3/4,3/4) have both means 1/2, yet the mean of the products is 5/16, not 1/4. Two people with scores 1/4 and 3/4, costs 1 and 4: swapping the scores changes the removal from 7/16 to 13/16 while the mean score stays fixed.
- ids: K-older-extra-038-037, K-older-extra-039-004
- section: 3.8 'Two numbers carry the rest'

## 9. counter-model | 2026-10-13 | thread lacks
Points on or outside the cone are not closed under averaging: two points on opposite sides of the surface at one height average to a point on the axis, inside. So an uncertain estimate cannot be replaced by its mean. Stated beside the rule that the condition and its estimate are different objects (dialogue line 2741).
- ids: G-older-talk-014-016
- section: 3.5 'Pool the batches'; 3.8

## 10. formulation | 2026-10-13 | thread holds partly
An October form of the test with a law: 'Keep the reference fixed. Distinguish the represented condition from its estimate. Specify any probabilistic driving law separately. Test whether the chosen description preserves what that law needs.' Also: a revised estimate of the gap must not by itself count as progress.
- ids: G-older-talk-014-016, G-older-talk-014-018
- section: 3.14 dated list
- later work / note: The December test says this generally.

## 11. named thing | 2026-09-23 to 09-30 | thread lacks
A pyramid beside the cone. On 30 September the four corners arise because a statement using two neighbouring axes is hardest to say. On 23 September a right pyramid, set by height and volume, is the reference for a perfectly symmetric residual; error is measured against that wireframe, with several kinds of instability.
- ids: I-older-rest-063-007, G-older-talk-014-050, 09-theory-rest-00339, G-older-talk-014-051
- section: 3.1 table row 'A pyramid on four axes, against the cone'; 3.5
- later work / note: Both axis pictures were later replaced by the polarity and then by v6.

## 12. formulation | 2026-09-22 to 09-23 | thread holds partly
Meanings were proposed for the regions, none proved: the cone surface is the efficient frontier of meaning (most meaning at the right nuance for its height, an 'optimal compression'); inward keeps more detail; the outer cylinder is minimal meaning. Existence and uniqueness of the frontier are marked unproved.
- ids: G-older-talk-014-038, I-older-rest-064-022, I-older-rest-064-027, G-older-talk-015-012
- section: 3.1 'Do the regions carry meaning?' and gap 13
- later work / note: The cylinder was removed 11 November; the 'minimal meaning' wording was withdrawn 30 September. The thread's 'no text shows it' should read 'proposed, not shown'.

## 13. formulation | 2026-09-30 | thread lacks
A proposed way to prove the cone surface wrong: if any matched real expression lands inside the cone, it did not beat the ideal, so the surface is wrong at that point. 'Inward crossings are the surface's own falsifier'. It needs a sentence-to-ideal distance and a repeatable height reading, neither of which existed.
- ids: K-older-extra-037-021, K-older-extra-037-018
- section: 3.15 or gap 13

## 14. counter-model | 2026-09-30 | thread lacks
Exact envelope fact: the smallest right cone with the same tip that holds all the scaffold has a base that goes to infinity when a departure sits near the tip, so it exaggerates what it should report. A cylinder does not. Outcome: a same-tip cone of free angle plus a free-tip one; the cylinder kept as an add-on.
- ids: K-older-extra-037-024, I-older-rest-063-008, K-older-extra-037-025
- section: 3.5
- later work / note: Cylinder removed from the theory 11 November; later said to emerge (v5, v6 setpoints).

## 15. result | 2026-09-21 | thread lacks
The side surface of a cone has only two free coordinates away from the tip (height and angle). So three named axes (height and two base contrasts) cannot be three independent coordinates on the surface. One height number also cannot keep every case where two things are not comparable.
- ids: K-older-extra-038-040, K-older-extra-039-012
- section: 3.5; section 5 'the 45 degree cone' or axes
- later work / note: Later, one polarity replaced the two flat axes (November).

## 16. counter-model | 2026-09-22 | thread holds partly
Order plus landmarks do not fix distance: two calibrations agreed at bottom, middle and top and differed in between. A mapping law is needed, and the solver must use it.
- ids: G-older-talk-014-034
- section: 3.8 'The choice of entropy only sets how far apart two points count as'

## 17. counter-model | 2026-10-13 | thread holds partly
A fixed reference gives no motion toward it: a force pointing at a centre need not shrink the distance (ideal circular orbit), and an unchanged distance can coexist with ongoing change. A defined space and reference select no trajectory and supply no force that closes the gap.
- ids: G-older-talk-014-014, G-older-talk-014-015, I-older-rest-063-026
- section: 3.11 'What is not forced'

## 18. result | 2026-09-21 | thread lacks
A readout computed from the observed gap change cannot also predict that change. A synthetic exact-fraction check: same axiom, adoption, gap and contact, different chosen controls, give a shrinking gap or a widening one. So V = L2 x L3 is a definition, and a prediction needs a separately stated law.
- ids: K-older-extra-038-036, K-older-extra-038-038
- section: 3.11; section 5 'L1, L2, L3'

## 19. join | date unknown (draft Lean, obelisk-theory) | thread lacks
Control words are a factorization of the transition law, not a new primitive: the controller sees only a sensor reading, so two plant states the sensor cannot tell apart get the same control, and so the same next law if the effector ignores the state. A different next law needs a richer observation.
- ids: K-older-extra-037-043
- section: 3.7 (the test) and 3.11 'Choice is the test'

## 20. formulation | 2026-11-14 | thread lacks
An agent was defined by recovery, not by being a thing: whatever drives what is expressed across cells toward a target pattern and back to it when disturbed; not itself a cell. The earlier form: a pattern with a reference state as an attractor, returned to when disturbed.
- ids: I-older-rest-062-009, K-older-extra-037-035
- section: 3.13 'The unit'
- later work / note: December: expression = AI session = agent [18-pdfs-00019].

## 21. formulation | 2026-11-14 | thread holds partly
The State Law: a number V = L2 x L3 exists only if the axiom is fixed and in force over the whole window, L2 is known and positive, and L3 is readable. Otherwise the answer is Absent, Inoperative or Unsigned; clashing data is flagged first. Missing, inoperative and measured zero are never merged.
- ids: I-older-rest-062-013, I-older-rest-062-014, D6-early-ontology-006, K-older-extra-038-006
- section: section 5 'L1, L2, L3 and the State Law' (no content there)
- later work / note: The thread says v5 dropped the product.

## 22. join | 2026-11-13 | thread lacks
L3 had two statements that cannot both hold: a signed change of the gap between two records (approved), and the state's departure from the cone surface, with zero departure meaning no state (13 November). Left open.
- ids: I-older-rest-062-019, I-older-rest-062-020
- section: section 5 'L1, L2, L3'
- later work / note: Readings L1-L3 are not carried into v6.

## 23. formulation | 2026-09-21 to 09-22 | thread lacks
The tip is not the end of the falsifiability scale: at the tip falsifiability does not exist; the axiom is operative or not. An axiom that turns out falsifiable is not the one operating. An apparent change of axiom means a higher one was wrongly written down, or the change shows in the scaffolding.
- ids: K-older-extra-038-010, G-older-talk-014-028, K-older-extra-038-004
- section: 3.1 'The axiom at the tip'
- later work / note: Height was no longer falsifiability from about 24 September [I-older-rest-064-034].

## 24. route that failed | 2026-09-30 | thread lacks
Failed route that led to the cone: bottom-up semantic clustering failed badly for lack of a fixed reference. The local cone was adopted to supply one tip, one floor and one direction against which everything is measured.
- ids: I-older-rest-063-005, K-older-extra-037-015
- section: 3.1 or 3.2

## 25. result | date unknown (draft Lean) | thread lacks
Nested viability is only conditional: if each part stays within its tolerance, the whole does so when the whole's departure is a function of the parts', that function has an order-compatible bound, and the whole's tolerance covers it. Nesting alone does not give it; a doubling sum of two parts gives 4 against 1.
- ids: K-older-extra-037-044
- section: 3.13 (units made of units)

## 26. result | 2026-10-08 | thread lacks
Three equal right cones inside one: all upright, the largest scale is 2 times root 3 minus 3, about 0.464 (30 percent of volume); two upright and one inverted fit at exactly one half (37.5 percent). Optimality of one half is not proved. A side result, not adopted.
- ids: I-older-rest-064-044, K-older-extra-038-052
- section: section 5, a side line of the cone

## Names that section 5 lacks

- matrix form of the cone (2x2 positive-semidefinite)
- self-duality of the 45 degree cone
- four 45 degree conditions (k squared = c)
- the mirror in one flat slice
- hidden information (the one number of record C-081)
- finite compatibility representation on the surface
- apex limitation
- outer envelope (same-tip and free-tip cones)
- reference pyramid / pyramid wireframe
- optimal-compression frontier
- inward crossings as the surface's falsifier
- Controller as a factorization of the transition law
- nested competence preservation
- FoldBridge and FoldClosure (the fibre test for a law)
- agent as attractor
- higher-axiom contention
- L2 = 0.5 stability hypothesis
- cognitive light cone (Levin), with Deacon and Amari links
- centre of force against attracting state
- Three cones in one cone
- unsigned normative-force scoring and holonomy of core commitments (8 October side design)
- six-lanes synthetic test packet where all 36 cells read 'neither'

## Not read

All 690 chunk lines were read. The records with no summary (mostly one-line user turns in the September and October dialogues) were read as quotes cut at 260 characters, not in full. I opened only parts of the source files behind the items. The long dialogues (Kant, L3 closure, push, base axes, two-lane) were not read through. The supplied Google PDF and Godel text were not opened. No proof was compiled and no collection program was run.
