# J3. Judge: practicality and fit with how Will works

Pass 2, judge 3. Started 16:49:38 CDT 2026-10-10 (`date`). Everything here is PROPOSED unless tagged. A is the axiom; V is the score. A's word string is not reproduced (it is cited as RULINGS 12:54). What V's inputs measure is called "the OS mapping". Will's entries 3-15 are positions, not rulings.

Read in full: pass2/SCOPE.md; WILL-WORDS 1-15; D1-D5 in full. Checked in LEDGER: rows 4 and 193-198 (the scalar readings), plus l.174 (Hermes and the leads share one uid; walls are assumed per entry 9, but content leakage still matters).

## 0. The lens, made concrete

FACT, from the record and the task:
- Will thinks in plain words and in dialogue. He cannot choose from jargon (memory: will-plain-english).
- He writes Notes, and he rules through Hermes.
- Hermes is one agent with memory.
- The lead loops are off today.
- The bridge, the objective and the backstop are on hold (RULED 01:50 item 5). So a "course" has no settled boundary or objective yet.

I scored each design on five tests:

| Test | Question |
|---|---|
| T1 Start | What can run this week, with no producer and the leads off? |
| T2 Will-cost | Will's hours at setup and per month, against how much alignment they buy |
| T3 Dialogue-native | Does the learning happen in the Dialogue, Notes, Disposition and Source Will already uses, or in new rituals and new formal objects? |
| T4 Growth | Does it plug in leads, V and the held items later without a redesign? |
| T5 Executable | Can Hermes and Will actually run every mechanism, or is some of it notation that nobody can compute? |

The consequence that matters most: **today only the Will↔Hermes loop is live**. Lead-side machinery is dormant and can't be tested. So the design that wins on practicality is the one whose Will↔Hermes loop is cheapest, most Dialogue-native and least self-graded, with a lead side that is minimal and ready to switch on.

## 1. Scores (0-10, this lens only)

### D3 org-intent: **8.0** (winner on this lens)

**Strengths:**
- **T3, the best Dialogue fit.** Its core is a weekly intent review held inside Dialogue. In it:
  - Hermes gives a closed-book back-brief;
  - Will judges it;
  - 2-3 new cases are judged ("catchball");
  - Will checks the dials.
- The four channels map to concrete roles:
  - Notes give candidate rewordings and cases;
  - Disposition gives candidate dial moves, which Will alone sets;
  - Source feeds the after-action reviews.
- This is how Will already works: talk to Hermes, then rule. The marginal cost rides on dialogue that Will says will happen anyway (entry 15).
- **The no-flip gate uses a fresh reader from another model family.** The gate is the test that a rewording or dial change classifies all the cases the same way. With a fresh reader it costs Will nothing per rewording, and the reader is not contaminated by Hermes's memory. This is the cheapest honest version of the same-A test in any of the five designs.
- **One case set (24, with 8 held)** does three jobs: the same-A test, the dial test and the Hermes audit. That is fewer artifacts than D1 (two sets), D2 (two sets) or D4 (two sets plus pole examples).
- **The dials are ordinal (−2..+2) and Will sets them.** That is the right grain for someone who thinks in words. "+1 toward local" is sayable; 0.70 versus 0.65 is not.
- **The case set grows where it is needed.** Adding 2-3 cases a week places new cases where Hermes's back-briefs wobble, so setup can start small.

**Costs:**
- **(a) Too little README calibration for Hermes.** Hermes may set only §0 (ι and ρ). That falls short of Will's entry 15, which wants Hermes to calibrate the README itself.
- **(b) Case corrections can ratchet.** The gate checks against the current cases, and a logged "case correction" can slowly move them. The rule that more than 2 corrections per course defaults to a switch is keyed to courses, which are undefined while 01:50 item 5 is held.
- **(c) Hermes grades itself in places.** Hermes writes the after-action reviews and the order verdicts.
- **(d) Pole glosses are a jargon tax.** Will has to write glosses for the obelisk axes in every profile.

All four can be fixed by grafting elements from the other designs (§2).

### D1 will-literal: **7.5** (close runner-up)

**Strengths:**
- **T1, the most explicit start.** Phase 0 is about 2 hours of Will's time and needs no producer.
- **The best answer to "Hermes calibrates the README" (entry 15).** Hermes gets bounded knobs:
  - how finely V is shown (κ₁);
  - how often V is shown (κ₂);
  - course boundaries ∂c, declared before the course starts.
- The knobs may change only at course boundaries, and only within bounds Will sets. Declaring the boundaries in advance blocks Hermes from cutting windows after the fact.
- **A weekly sample of 3 real orders, judged by Will against Level 2,** is the most direct and lowest-jargon signal Hermes gets in any of the five designs.
- **A fixed list of reasons for rewording** (clearer / shorter / Hermes misread X / dial mis-set) is simpler for Will than a free-text trigger field, and "V fell" is not on the list.

**Costs:**
- **Two case sets** (24 K-cases for A plus 24 C-cases for orders): about 48 judgments at setup.
- **The same-A test rests on Will's "blind" re-judging of his own 24 cases.** It isn't blind, because Will remembers his own verdicts. It also costs Will time on every rewording.
- **"Hermes drafts them" (§5) contaminates the held-out third.** Hermes is one agent with memory, so any case Hermes drafted is not held out from Hermes. This flaw is flagged as wrong in §3.
- Monthly back-brief and held-out prediction misses are slower than D3's weekly rhythm. That is a slight mismatch for someone in constant dialogue.

### D5 goodhart-proof: **6.0**

**Strengths:**
- **The lowest setup cost:** 12 control cases, which is good for starting.
- **README §8 is cheap and practical.** It says a no-state the lead causes itself inside an order counts as a breach of that order. That closes the go-dark escape with no new machinery.
- The design is compact: 94 lines, the clearest principle of the five.

**Costs:**
- **(a) Scalar changes become switches.** The profile's identity is set to ρ_A = h(K, T), so changing T (the three scalars) is a switch. That defeats Will's own stated purpose for the scalars: "that way you don't have to worry as much about subtly shifting the wording of A" (entry 14). Each dial move would cut the invocation and split V's history. Wrong on fit (§3).
- **(b) The checked party runs its own check.** In the K-check, *Hermes* labels the cases blind. But Hermes is the one being checked, and it holds K in memory (§3).
- **(c) Brier-scored sealed course predictions need course verdicts,** and courses are undefined under the hold. That signal is unusable today.
- **(d) The Ladder display, and the permanent rule that leads never learn from V, rub against two things:**
  - the fixed invariant that the OS agents see V;
  - Will's entry 15, which says the leads calibrate "around the collective os solving for the mandate".
- It has a fine Goodhart principle, but it fits poorly with Will's scalar idea.

### D2 nested-loops: **5.5**

**Strengths:**
- **The anchor-to-version-1 rule** is the single best anti-ratchet device in the set. Every rewording or weight change is tested against the profile's first cases, never only against the previous version. It is also free to run.
- **Splitting lead memory into cross-run skill and per-run lessons** is the most practical memory rule for when the leads reload.
- **Source as the place new control points come from** grounds the cases in real work, not in Hermes's paraphrase.
- The divergence alarm (V rising while Hermes's held-case agreement falls) is useful.

**Costs:**
- **(a) The timescale rules can't be run today.** They require Hermes epochs of at least 4 courses (target 10), and Will's period at least 4 Hermes epochs. With no defined course, the leads off and nothing streaming, these ratios gate nothing, and the numbers are invented (D2 admits this). Binding Will's rewording cadence to Hermes's epochs also cuts against "recursively self learn" (entry 15). D2 calls it a soft rule.
- **(b) Two control-point sets, one of them on lead conduct** (judging work products). That one is idle until the leads run, and it is the most expensive kind of judgment for Will.
- **(c) Weights in [0,1]³ (0.70, 0.35, 0.60)** are false precision for a plain-words principal. M5 also warns against numerical axes.
- **(d) The 10% blind self-re-judging** has the same memory problem as D1.
- It is elegant control theory without a plant to tune yet.

### D4 formal-norms: **4.0** (elegant but unworkable as written)

**Strengths:**
- **Will sets θ only after he has seen two reports of where the work actually lands.** This is the most humane dial onboarding in the set. Will gets a feel for the poles before committing, and setup becomes lighter.
- **Each channel item is typed before it binds anything** (ruling / candidate case or θ move / context). That matches the memory rule "preference ≠ ruling until his yes".
- **The leads' lexicographic learning target** (compliance first, course V second) is the clean growth path to stage B.
- The three cuts are a clear mental model: a rewording cuts nothing, a θ change cuts the course, a switch cuts the invocation.

**Costs:**
- **(a) The validity test can't be computed.** valid_θ is defined over I/O-logic constrained output (outfamilies) built from Will's natural-language cases. Neither Hermes nor anyone else can compute out₂ᶜ over prose cases. In practice the test reduces to Hermes's judgment, presented as logic (§3).
- **(b) Hermes grades its own admission.** The tolerance d(τ̂(o), θ) ≤ ε uses τ̂, which is Hermes's own classifier. So Hermes decides which of its own orders are admissible.
- **(c) An empty form-of-A file inside.** D4 installs the F_A sibling file with its content deferred. That puts an empty agent-facing object inside the OS. It tells the leads an A-form exists and buys nothing now.
- **(d) The heaviest setup:** 20-40 Level-1 control points, about 20 order cases, and judged pole examples for each axis. Will also has to read I/O, dyadic and STIT notation to sign the core.
- The most rigorous design, and the least runnable by Will and Hermes as they work today.

### Summary

| Design | T1 Start | T2 Will-cost | T3 Dialogue | T4 Growth | T5 Executable | Score |
|---|---|---|---|---|---|---|
| D3 | 8 | 8 | 9 | 8 | 7 | **8.0** |
| D1 | 9 | 6 | 7 | 8 | 7 | **7.5** |
| D5 | 8 | 9 | 6 | 5 | 5 | **6.0** |
| D2 | 6 | 5 | 6 | 7 | 4 | **5.5** |
| D4 | 5 | 3 | 5 | 6 | 2 | **4.0** |

## 2. Winner on this lens: D3. What it should graft in

Every graft is PROPOSED.

1. **From D1: bounded README knobs for Hermes.** These replace D3's "Hermes sets §0 only". The knobs:
   - how finely V is shown;
   - how often V is shown;
   - course boundaries, declared before the course starts.

   Hermes changes them only at a declared course boundary, within bounds Will sets, and each change is logged with a reason that comes from Level 2 and is not about V. This is what makes Will's entry 15 ("calibrate ... the README") real without letting Hermes tune the core toward V. Any coarsening of how V is shown changes how agents see V, so its bounds need Will's yes (fixed invariant: agents see V).
2. **From D1: the weekly sample of 3 real orders,** judged by Will in the weekly review. It is the most concrete, least jargon Hermes signal. Also from D1: **the fixed list of rewording reasons**, which replaces D3's free trigger field.
3. **From D2: the anchor-to-version-1 rule.** The no-flip gate always checks against the profile's first case set, as well as the current one. Case corrections are logged separately and never edit the version-1 verdicts. This closes D3's ratchet. Replace "more than 2 corrections per course" with "more than 2 per month", because courses are undefined under the hold.
4. **From D2: lead memory split into cross-run skill and per-run lessons,** with the per-run lessons set aside at a switch. It sits ready for when the leads reload. **Also from D2: Source as the supply of new control points.**
5. **From D4: start the dials blank.** Will sets them after he has seen two reports of where orders actually land. That moves the pole-gloss work from setup to a moment when Will has concrete examples, which fixes D3's jargon tax. **Also from D4: type each channel item before it binds** (ruling / candidate / context). **Also from D4: the lexicographic stage-B learning target** (compliance first, then course V) as the growth path. It answers entry 15's "around the collective os solving for the mandate" better than D3's "window V is never a learning target".
6. **From D5: README §8,** which counts a no-state the lead causes itself inside an order as a breach of that order, judged outside the leads. It is cheap and closes go-dark without the 5c backstop. Will must rule on it, because it sits next to the held item. **Also from D5: start at 12 cases** and grow toward 24 through the weekly catchball, which lowers setup to under an hour.
7. **A practical fix none of the five makes explicit: the held cases must never pass through Hermes.**
   - The held third is drafted by a separate model session (or by Will from Source and Notes).
   - It is stored where Hermes does not read, and it is judged by Will.
   - Hermes drafts only the visible cases.

   Hermes is one agent with persistent memory. Any case it drafted, or any Note that quotes a case, is in its context for good. This is content leakage, not a wall question, so it still matters under entry 9.

What the grafted design costs Will, as an estimate:
- **Setup:** one session of about 60-90 minutes. He writes 3-6 profile sentences, marks one live, and judges 12 visible plus 6 held cases for the live profile.
- **Weekly:** about 30-40 minutes, inside Dialogue he already has:
  - Hermes's closed-book back-brief;
  - 3 sampled orders;
  - 2-3 new cases;
  - dial check (after week 2).
- **Per rewording:** zero, because the fresh reader runs the gate. Will rules only on a flip.

## 3. Elements flagged as wrong (cite why)

| Design | Element | Why it is wrong |
|---|---|---|
| D5 | ρ_A = h(K, T), so a change of scalars is a switch | It contradicts the purpose of entry 14: the scalars exist so Will can mediate A without rewording it. Making a dial move a new invocation cuts V's history on every trim. That makes the dials as costly as switching profiles. |
| D5 | Hermes runs the K-check, labeling K "blind" from the new sentence | Hermes is the party the check audits, and it holds K in memory. A self-administered audit is not a check. D3's fresh reader from another model family is the fix. |
| D1 (§5), and D3's catchball if applied to held cases | Hermes drafts the control cases, held ones included | A held-out case drafted by a one-agent-with-memory Hermes is not held out. That voids Hermes's hidden number (Q2) and the held-case audit. |
| D1, D2 | Will's "blind" re-judging of his own cases as the same-A test or self-drift test | It isn't blind, because Will remembers his own verdicts. It measures little and costs Will time each time. Keep it only as an occasional self-check, never as the gate. |
| D2 | Hard timescale ratios (Hermes epoch at least 4-10 courses; Will at least 4 Hermes epochs) | Courses are undefined while 01:50 item 5 is held (RULED), the leads are off and nothing streams. The ratios are invented (D2 §4) and gate nothing. Binding Will's cadence cuts against entry 15. |
| D2, D4 | Continuous weights or θ in [0,1]³ with two-decimal values | They are false precision for a principal who thinks in words. M5 says the axes are not independent numerical coordinates. Ordinal −2..+2 (D1, D3) is right. |
| D4 | valid_θ via out₂ᶜ over Will's prose cases, and the tolerance ε on Hermes's own τ̂ | Nobody can compute it over natural-language cases. It hides Hermes's own judgment behind notation and lets Hermes admit its own orders. Replace it with order role and scope (Adm⁻) plus Will's weekly order sample. |
| D4 | Installing an empty F_A sibling file inside now | An empty agent-facing object signals that an A-form exists and does nothing. Install nothing until Will rules on 22:48 item 1. |
| D3 | Hermes sets README §0 only | It is under-scoped against entry 15 ("calibrate ... the README"). Fixed by graft 1. |
| D5 | §10, a permanent ban on lead learning from V, plus the Ladder | It is in tension with the invariant that agents see V and with entry 15's collective-mandate calibration. Prefer D4's lexicographic stage B after the bridge ruling. |

## 4. Rulings (for the synthesis)

The grafted D3 keeps D3's ruling list. On top of it:
- (i) The bounded-knob README needs Will's word on Q4 17:21 "No README line", and on the knob bounds.
- (ii) Graft 6 (§8, the self-caused no-state as a breach) needs Will's ruling next to the 01:50 5c hold.
- (iii) The rest of D3's list stands:
  - 22:48 item 1 (form of A enters) is deferred;
  - 21:24 "two contained statements" becomes cases plus dials;
  - the root placement (ARCHITECTURE l.29; 02:47 item 5) becomes outer-only;
  - 10-08 "human-written" holds if Will's judgment counts as authorship of cases that other models proposed.

Kept:
- 01:50 items 1-3 and the item 5 hold;
- 23:10 refinement 1;
- 02:47 4a, 4b, 4d and item 5's registration role;
- 22:48 item 3, with the pairing code added;
- Q1;
- Q2, realized later as Hermes's agreement on held cases that never passed through Hermes.

Practical sequencing for Will is one Dialogue block per ruling, asked one at a time in plain English (entry 13).
