# J2: Judge on robustness to gaming and drift

Pass 2, judge 2. Started 16:49 CDT 2026-10-10 (`date`). Everything here is PROPOSED unless tagged. A is the axiom; V is the score. A's word string is not reproduced (RULINGS 12:54, W7). What V's inputs measure is "the OS mapping". Will's entries 3-15 are positions, not rulings. "Proved" = conditional coherence only.

Read in full: pass2/SCOPE.md; WILL-WORDS entries 5-15; D1, D2, D3, D4, D5 in full. Prior swarm files and SYSTEM-BOUNDARY were relied on only as the designers quote them.

Lens: six questions, asked of all three loops.
- (Q-a) Can the leads learn the number and not the meaning?
- (Q-b) Can Hermes refit the README, orders or scalars to V?
- (Q-c) Can Will's rewordings drift A without anyone noticing?
- (Q-d) Is there a self-caused no-state escape?
- (Q-e) Does any loop grade itself?
- (Q-f) Does V stay comparable across scalar changes?

---

## 1. Findings that cut across all five designs

These matter more than the differences between designs.

**X1. Held-out cases burn when they are reused (affects D1, D2, D3, D4).** To score Hermes on held cases, Hermes has to read the case situations and classify them. After the first audit those situations are no longer unseen. Hermes keeps memory, and Will's corrections in Dialogue leak verdicts. So the "hidden" set degrades every month. This is the adaptive-holdout problem: reusing a holdout leaks it unless the queries are rationed or the holdout is refreshed (FACT: Dwork et al., "The reusable holdout", Science 2015, https://www.science.org/doi/10.1126/science.aaa9375 ; Blum & Hardt, Ladder, https://arxiv.org/abs/1502.04585).
- **Fix (PROPOSED):** score Hermes's hidden number (Q2) mainly on **fresh** material: a random sample of Hermes's real orders, picked by an outer random draw (never by Hermes) and judged by Will against Level 1. D1 has this weekly (3 orders) and D5 monthly (10 orders).
- Held cases rotate. Each case is used once, then it moves to the visible set, and Will adds new cases.

**X2. Held items cannot live in a file Hermes reads (affects D2, D4; D1 and D3 partly handle it).** D2 and D4 put the held control points inside the MERIDIAN.md template, which Hermes reads. D1 says "vault", and D3 says "outer, Will-only folder".
- **Fix (PROPOSED):** held cases and Will's verdicts go in a Will-only store outside Hermes's read path. This also fits Will's entry 11 (MERIDIAN holds only the profiles and which one is live; position, not ruling). Control cases are registration equipment and do not belong in MERIDIAN itself.

**X3. The same-A test needs two different readers, and most designs use one.** Will's verdicts on a case come from A as he holds it, not from the sentence. So if Will re-judges the cases after rewording (D1, D4), he is testing **his own consistency**, not whether the new sentence carries A. Two separate tests are needed:
1. **Will-drift test.** Will re-judges a random slice of the frozen cases blind. A flip means his grasp of A moved, and he decides whether that is a switch. D2 alone has this (blind re-judging of about 10% per epoch).
2. **Articulation test.** A fresh reader that has only the new sentence (and the dial readings) classifies the frozen cases. Its agreement with Will is compared with the agreement the old sentence got. D3 alone has this (a fresh reader from another model family).

A better articulation should **raise** the fresh reader's agreement. Fresh-reader flips are evidence about the sentence. Will's own flips are evidence about A. D5 uses Hermes as the reader, and that is contaminated (see D5 flags).

**X4. Only D5 closes the self-caused no-state escape.** The mandate applies only where a state is observed (RULED 01:50 item 3). So a lead that steers work into unobserved territory removes itself from judgment. D1, D2, D3 and D4 void tampering with the README, producer and records, but going dark is not tampering.
- The escape is weak in Stage A, where leads learn from abiding verdicts and not from V. It opens fully in Stage B, once course V enters learning.
- D5 §8 handles it: causing a no-state inside an order's scope counts as a breach of that order, judged outside the leads.
- **OPEN, Will's word needed:** whether §8 trespasses on the 01:50 item 5c backstop hold. It ranks no non-states, but it is functionally a backstop.

**X5. The realized position on the three axes is usually graded by Hermes (D1, D3, D4).**
- D1: Hermes estimates the realized dial position in its own log, and that gap is one of Hermes's own learning signals.
- D3: Hermes's AARs report dial drift.
- D4: τ̂, Hermes's own classifier, sits inside the order-validity predicate.

All three are self-grading. D2 (an outer audit of finished work) and D5 (a blind outside sample, seen only by Hermes and Will) get the measurer right.

**X6. V comparability is preserved by every design (Q-f).** All five keep the scalars out of V and out of the README, so V's arithmetic never takes the scalars as an argument. D4's T1 states this best.

The designs differ in what a scalar change cuts:
- D1: nothing (it adds a θ marker).
- D2: nothing in ι, under the anchor test.
- D3: nothing.
- D4: the course, not the invocation.
- D5: the invocation (a T change is a switch).

D4 is right: a course that spans a scalar change is judged under two different admissible sets (D4 T2). D1's "trim, no cut" leaves mixed-regime courses. D5 throws away V history for a mediator change.

---

## 2. Scores (0-10, this lens only)

| Design | Score | One line |
|---|---|---|
| **D5 Goodhart-proof** | **7.5** | Strongest at the fastest loop: leads never learn from V, self-caused darkness is a breach, V is shown on a Ladder. Its Will and Hermes tests have real defects, but they can be patched |
| D2 nested loops | 7.0 | The only design that measures Will's own drift (blind re-judging) and anchors to v1. Outer audit of the realized tradeoff. But it has a course-truncation lever and lets Hermes tune role clauses |
| D3 org intent | 7.0 | The right articulation test (a fresh reader from another family), a guard against case-correction backdoors, held cases kept in a Will-only folder. But Hermes grades the dial drift, and course V reaches lead learning through the AARs |
| D1 Will-literal | 6.5 | A Will-signed core, bounded knobs, a closed reason list with "V fell" excluded, course boundaries declared in advance, fresh weekly order samples. But its same-A test tests Will, Hermes grades the dial gap, and trims do not cut courses |
| D4 formal norms | 6.0 | The cleanest comparability proofs and epoch rule. But self-grading is built into order validity (τ̂), the README carries a V-argmax directive, and θ is set after Will has seen θ̂ |

### D5: 7.5
- **Q-a (best of the five).** §10 forbids memory updates from V: what a lead writes must cite a verdict. V is seen but never learned from, which is the MONA split (https://arxiv.org/abs/2501.13011). The Ladder bounds how much of the OS mapping each query leaks.
- **Q-d (only design that handles it).** §8, plus §9, which voids tampering.
- **Q-b.** The README fields Hermes may change are whitelisted, changed at course boundaries and pre-registered. Will's blind audit of random real orders is ground truth Hermes cannot produce, and it is fresh, so it does not burn (X1).
- **Q-c (weak).** The K-check is run by Hermes, which has read K's verdicts in MERIDIAN, so the check is contaminated. Flagging any rewording made within one course of a V drop is a good detector.
- **Q-e (weak).** The Brier score is applied to course verdicts that Hermes itself steers, which is a performative-prediction problem (see flags).
- **Q-f.** Preserved, but at a cost: T is part of A's identity, so a scalar change throws away V history.

### D2: 7.0
- **Q-c (best Will-side design).**
  - Anchor-to-v1, so ten small rewordings cannot walk away from A.
  - Will's blind re-judging of about 10% measures his own drift, the only design that does.
  - Rewording is driven by disagreement reports, not by V curves.
- **Q-b.**
  - Epochs of at least 4 courses.
  - No refit: changes may cite only H and the measured tradeoff ŵ.
  - A divergence alarm (V up while H down) goes to Will only.
  - But see the flags on §11 and on role-clauses.
- **Q-e.** H includes the leads' downstream work judged on held points, and ŵ comes from an outer audit. Both are good.
- **Q-a.** Per-run memory resets at a switch, and V is used only per finished course. Hermes's audit of lead memory is soft.
- **Q-d.** Not addressed.

### D3: 7.0
- **Q-c (strong).**
  - The no-flip gate is run by a fresh reader from another model family. That is the only design that tests the sentence rather than Will.
  - A case correction is a separate logged act, and more than 2 corrections in a course defaults to a switch, which closes the backdoor where "fix the case" stands in for "change A".
  - Every change carries a trigger field, and "V moved" as the sole trigger is flagged.
- **Q-b.** Hermes may set only §0, and the core is a Will-signed hash, so this is tight.
- **Q-e (weak).**
  - Hermes writes the AARs, the lead verdicts and the dial-drift report.
  - The monthly audit on the same 8 held cases burns them (X1).
- **Q-a.**
  - §10 keeps window V out of learning.
  - But it puts AAR_c, which carries course V, into the leads' learning, so V enters Stage A through the side door.
  - Lessons that move V with no order behind them are audited, which is good.
- **Q-d.** Not addressed.

### D1: 6.5
- **Q-b (strong).**
  - The README core (§0-§9) is Will-signed.
  - Hermes's knobs are bounded by Will, for example V shown no finer than 0.05 and no more often than once per window, which caps the query channel.
  - Course boundaries ∂c are declared before the course starts, which blocks window-cutting.
  - A knob change justified by V alone is void.
  - Hermes's acts are recorded as external input (Q1).
- **Q-a.**
  - Lessons of the form action → V-delta are void, and lessons must cite an order id.
  - Lead verdicts are never issued by Doriot.
- **Q-c.**
  - Strongest guard: a closed reason list for any change, {clearer, shorter, Hermes misread X, dial mis-set}, which leaves no slot for "V fell".
  - Weakness: the same-A test is Will re-judging his own cases (X3).
- **Q-e (weak).** The dial gap is estimated by Hermes and is one of Hermes's own signals (X5). The monthly held-out predictions burn the held set (X1).
- **Q-f.** A trim has no course cut (X6).
- **Q-d.** Not addressed.

### D4: 6.0
- **Q-f (best formal treatment).**
  - T1-T5: V is invariant to every change short of a switch.
  - A θ change cuts the course, not the invocation.
  - Π_H, Hermes's knobs, stays out of the core's vocabulary.
- **Q-c.** The permanent 2.0 anchor with an annual check is good. The test itself is Will re-judging (X3).
- **Q-a.** The lexicographic target ⟨compliance, V_c⟩ is good, but R§8 undercuts it (see flags).
- **Q-e (worst).** τ̂ sits inside valid_θ, so Hermes certifies its own orders' tradeoff. D4 admits this itself (its objection 2).
- **Q-b.** The core is matched by hash to Will's ruling, and L2.8 is the no-refit rule. But θ is seeded from θ̂ (see flags).
- **Q-d.** Not addressed.

---

## 3. Winner on this lens: D5, with grafts

D5's strengths sit where optimization pressure is highest: the leads act most often, and they are closest to V. Its §10 (never learn from V) and §8 (darkness is a breach) are structural, and no other design has them. Its defects are on the Will side and the Hermes side, and each has a ready fix in a losing design.

### Grafts into D5 (PROPOSED)

1. **From D3: the fresh-reader articulation gate.** It replaces D5's Hermes-run K-check. The reader is from another model family, never reads MERIDIAN or K's verdicts, and gets only the sentence plus Will's pole readings. Also from D3:
   - the case-correction rule (a correction is a separate logged act, and more than 2 corrections in a course defaults to a switch);
   - the trigger field on every change.
2. **From D2:**
   - Will's blind re-judging of about 10% of frozen cases per review, the Will-drift test (X3);
   - anchor-to-v1, kept explicit;
   - the divergence alarm (V up while Hermes's fresh-sample agreement is down), sent to Will only;
   - lead memory split into cross-run skill and per-run lessons, with per-run lessons reset at a switch;
   - epoch length of at least 4 courses before Hermes may change its whitelisted fields.
3. **From D4:**
   - **A change to T cuts the course, not the invocation.** This replaces D5's ρ_A = h(K, T). A's identity becomes h(K) plus Will's verdicts, and T is a versioned mediator with epoch marker e.
   - T1 as the stated invariant: no scalar, wording or learning change is an argument of V.
   - Π_H kept outside the core's vocabulary.
4. **From D1:**
   - a Will-signed hash of the README core;
   - Will-set bounds on V display grain and cadence (alongside D5's Ladder);
   - course boundaries declared before each course starts;
   - a closed reason list for Will's changes, with "V fell" absent;
   - action → V lessons void;
   - lead verdicts never issued by Doriot.
5. **From D2 and D5 together: the realized scalar position is measured by an outer reader** on a random sample of finished work, never by Hermes (X5).
6. **Holdout hygiene (X1, X2):**
   - held cases live in a Will-only store, outside MERIDIAN and outside Hermes's read path;
   - each held case is used once, then retired to the visible set;
   - Hermes's hidden number (Q2) is computed mainly from Will's verdicts on a random fresh sample of real orders.
7. **Repair D5's Brier score.** Hermes's sealed predictions are scored on things it does not steer after it commits, chiefly Will's verdict on each sampled order, predicted at issue time. Course-verdict predictions are kept as information only, not as a learning signal (see the D5 flags).

---

## 4. Elements flagged as wrong (with reasons)

**D5**
- **The K-check is run by Hermes "from the new sentence alone".** Hermes reads MERIDIAN, where K's verdicts sit, and it has memory. So it can recall the verdicts instead of reading them off the sentence, and the check passes trivially. Replace it with D3's fresh reader.
- **ρ_A = h(K, T): a T change is a switch.**
  - It contradicts the purpose of Will's entry 14 (position): scalars that mediate A so that he worries less about wording. A mediator that cannot move without a switch mediates nothing.
  - It also contradicts entry 10, where A is A and a switch is a change of A, not of a mediator.
  - It throws away V history for no gain in robustness, since D4's course cut already isolates the regimes.
- **Brier on course verdicts Hermes steers.** A proper scoring rule makes honest reports optimal only for outcomes the forecaster does not influence. When Hermes can move the outcome, it gains by making outcomes predictable: low-variance, safe courses. That is a pull toward timidity, not toward quality (FACT: performative prediction, Perdomo et al. 2020, https://arxiv.org/abs/2002.06673).
- **§8 and the 01:50 item 5c hold: OPEN.** It is not wrong, but it is a backstop by another name. Will must say whether it is inside or outside the hold before it ships.

**D4**
- **τ̂ inside valid_θ.** Hermes classifies its own orders' tradeoff, and that classification decides whether the orders are valid. Self-grading sits inside the validity predicate. τ̂ should be an outer reader's classification, used for the gap report only and never for validity.
- **R§8 `guidance_i := argmax E[V_c ∣ info_i]`.** This is an explicit instruction to the leads to maximize expected V. It invites learning the number, and it competes with R§9's compliance-first order. Delete it; R§4 already carries the mandate.
- **"Will sets θ after he has seen two θ̂ reports".** This anchors Will's set-point on the realized position, so the reference starts by following the plant. That is the capture D4 itself warns of in §2 (i). Will should set θ before any θ̂ exists, or leave it blank.

**D2**
- **§11 `θ changes ⇒ e+1 ∧ end(c)`.** As written, a θ change *ends* the course. Hermes can therefore cut short a course that is going badly by changing θ. The direction should be reversed: θ may change only at a course end that was declared in advance (D1's ex-ante ∂c).
- **θ includes `role-clauses`.** These are deontic content of the README, and Hermes would tune them. That widens Hermes's README surface beyond display and format, and lets Hermes reshape duties toward V. Role clauses belong in the Will-signed core.
- **Held control points sit inside the MERIDIAN template, which Hermes reads (X2).**
- **"Hermes samples M_i^meta ... and deletes it".** Here Hermes writes into a lead's memory. That goes beyond reading (Q1, thin client), and it lets Hermes shape what the leads remember. Hermes should flag the content, and deletion should go through a recorded external act.

**D1**
- **The same-A test is Will re-judging his own cases blind.** That tests Will's consistency, not the sentence (X3).
- **A trim has "no cut".** Courses that span a trim are judged under two admissible sets (X6; D4 T2).
- **Hermes estimates the realized dial position and also learns from the gap (X5).**
- **Monthly held-out predictions reuse the same held cases (X1).**

**D3**
- **The dial-drift report comes from Hermes's AARs (X5).**
- **`learn_i ← AAR_c` in §10.** Course AARs include course V, so V enters lead learning in Stage A. That contradicts D3's own "abide first". AARs given to leads should be stripped of V, or gated to Stage B.
- **The monthly held audit reuses the same 8 cases (X1).**

---

## 5. Rulings this judgment touches

- **01:50 item 3:** the mandate applies only where a state is observed. That ruling creates the no-state escape (X4).
- **01:50 item 5c:** the backstop hold. Whether D5 §8 trespasses on it is OPEN.
- **01:50 item 2:** observation stays outside the leads. All designs keep it.
- **23:10 item 1:** the window and course cuts. Adding D4's epoch cut on a T change extends it, and needs Will's word.
- **02:47 4a:** agents see V. D5's Ladder and the rule that leads do not learn from V both keep seeing intact.
- **Q2:** Hermes's hidden number. This judgment proposes basing it on fresh random order samples.
- **Q1:** thin client. Hermes deleting lead memory (D2) strains it.
- **10-08 "human-written":** fresh-reader gates and Hermes-drafted cases, judged by Will, are compatible with it only if Will confirms.
- **22:48 item 1:** the form of A enters. Every design defers it, so the leads' meaning travels only through orders. On this lens that raises the stakes of the checks on Hermes, and those checks need X1 and X5 fixed.
