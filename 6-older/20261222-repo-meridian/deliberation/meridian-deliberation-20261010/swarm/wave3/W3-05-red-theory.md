# W3-05 Red team: theory fidelity (wave 3, agent 5)

Started 15:04:07 CDT 2026-10-10 (`date`). Read-only audit of the nine wave 2 files against MODEL M1/M2/M30, proofs/height-composition.md H1-H2, proofs/axiom-allowance.md Theorem A, and SYSTEM-BOUNDARY 22:48 items 1-9, 23:10 refinements, 01:50 and 02:47. All verdicts and fixes are PROPOSED. "Proved" means conditional coherence under the stated premises. Obelisk has no empirical validation. Only Will changes tags.

What I checked: proved vs conditional, physics words, Goedel, A vs V, containment and height, label vs A, syntax-recovers-meaning, citation accuracy. What I did not get to: a line-by-line read of every wave 2 file (I read the theory sections and grepped the rest), MODEL M5/M15/M31 in full, surface.md S9 in full, deep-scan 1H.

## 1. Theory anchors used (read this session)

- [FACT] H1: falsifier sets F_e are *declared* subsets of one context Omega. "The theorem does not establish that supplied falsifier data are an empirically correct analysis of a natural-language expression." F_e strictly inside F_f requires h(e) > h(f). No implication runs back from height to inclusion. The apex is "inapplicable, a separate type, rather than zero". The weak height h(e) = 1 - (r(e)+1)/(m+1) depends on m, the number of distinct falsifier sets in the whole record set E. (height-composition.md H1)
- [FACT] H2: free representatives are placed "at pairwise distinct angular directions". Externally fixed representatives must pass the merged-site test (P_x in K, P_x and N_x disjoint, one height per site). (height-composition.md H2 proof)
- [FACT] H1 takes K as "supplied by the declared interpretation of A" and keeps "the immutable local axiom A" fixed. (height-composition.md H1)
- [FACT] Theorem A: under one invocation A_K is fixed. "Choosing a different K would choose a different candidate axiom." For a preexisting natural-language axiom, K(A) "must be supplied by an evidenced application interpretation", and the witness does not prove an arbitrary K matches that axiom. (axiom-allowance.md l.18, l.22)
- [FACT] M1: A is immutable through the invocation. Actual A is kept apart from a revisable label Â. Falsifiability is "inapplicable at the apex, not measured zero or failed testing" (IC1001). Tenet is "not ... truth". (MODEL.md M1)
- [FACT] M2: "The operative system readout lies in (0,1]." R and P need not coincide. (MODEL.md M2)
- [RULED] State Law: a state needs L2(W) known and > 0. Exception: L1 = 1 throughout W with known L2(W) = 0 "is an incompatible pairing (M4). It is not a state." How the OS reports that rejection is an [OS line] under declaration 2. (SYSTEM-BOUNDARY 22:48 item 3)
- [RULED] 23:10 (1): windows are cut at every L1 change, so L1 is constant on each window. 23:10 (2) OPEN: under option (i), an issued but not yet held order is L1 = 1 with L2 = 0. (SYSTEM-BOUNDARY 23:10, m135769)
- [RULED] The model declines Goedel as a premise. "Warp" supplies no units or evolution equation. In recorded text, say "mediated by time". (SYSTEM-BOUNDARY 22:48 item 5, GLOSS that cites M8, A7, A8 and CONJECTURE Q4)
- [FACT] 02:47 m135811 has items 1-6. It has no item 8 and no item 9. Items 8 (STILL OPEN) and 9 (HYPOTHESIS, edges as limits) belong to 22:48 m135696. (SYSTEM-BOUNDARY l.533, l.546, l.633-682)
- [RULED] 01:50: "OPEN: whether the obligated agents are also the measured participants." (SYSTEM-BOUNDARY l.625)

## 2. Cross-cutting findings

X1 [FACT] Physics words and Goedel. Wave 2 contains no Goedel, entropy, energy, warp, continuum or physics claim. The only "collapses" (W2-08 l.55) is the logic sense, used about SDL and free choice. **Clean.**

X2 [FACT] A vs V. No wave 2 file uses A for the score. The one live misuse in the record is still the ARCHITECTURE l.32 README line, which W1-08 and W2-02 already flagged. **Clean.**

X3 [FACT] Syntax vs meaning. Every file keeps 22:48 item 1's "syntax alone does not recover a human axiom's meaning". The strongest statements of it are W2-03 l.119 and W2-04 F1. **Clean.**

X4 [PROPOSED] Labels: a real violation, in two files. 21:24 says do not label the parts L1, L2, L3.
- W2-08 uses L1/L2/L3 for the MERIDIAN levels (l.18-20, l.129-161, "CTD at L2", "conflict between L1 and L2"). At l.85 it uses "L2" for the activation readout. In one file, "L2 validity" (a level) and "L2 > 0" (a readout) now sit side by side.
- W2-02 bakes the same collision into file names: `profiles/P-xxxx/{L1,L2,L3}.md` (l.58, l.76).
- Fix: use part 1/2/3, I/II/III or μ1-μ3, as W2-01 and W2-03 already do.

X5 [PROPOSED] Labels: a second collision. Three different things are called "H1":
- the height-composition theorem H1 (W2-01);
- the deep-scan exit rank H1-H7 (W2-08 "H1 rank");
- the hop H1 (Hermes's internalization) in W2-05.

The synthesis should prefix them: HC-H1, DS-H1, hop-1.

X6 [PROPOSED] "Registration" is being stretched.
- Will's 02:47 item 5 "registration" is a relation between the outer layer and the closed system. He chose the word to replace "calibration and alignment".
- S9's "registered comparison" is comparison of two surface profiles at the same apex, height and semantic directions.
- W1-02 R1-R4, W1-09 and W2-04 ("re-registration") treat the first as an instance of the second. That is an extension, PROPOSED, not a theory fact. The model has no cross-layer registration theorem.

X7 [PROPOSED] The one-generator-line geometry does not follow from nesting. Hermes 22:00 item 5 already says containment does not prove the placement. H2's construction gives free representatives distinct directions, so nested parts also land on different directions by default. One line means *fixing* the representatives on one direction. H2 allows that if and only if the merged-site test passes, and distinct heights on one line are distinct sites. So one line is a placement declaration Will would make. It is not a consequence of S1. This affects W2-01 (S1 "keeps one line") and every file that repeats it.

X8 [PROPOSED] Heights are relative, not intrinsic.
- What nesting fixes is the *order*. Under the complement declaration, strict inclusion forces h(part 2) > h(part 3).
- Numeric heights change whenever E gains expressions, such as each work order or inside form, because m changes.
- Part 1 sits above parts 2 and 3 by *type*: the apex is Inapplicable, and every nonapex height lies in (0,1). It does not sit higher by inclusion, because the apex has no falsifier set.
- Any claim that a level "has height x" should be read as an order claim only.

X9 [PROPOSED] Level 1 = A vs Â. The faithful phrasing: "Level 1 is A, written as Will's sentence. The sentence is M1's identification label Â, and the invocation fixes A." Do not write "Level 1 is not A, only a label". That reads against invariant 3 and is not what M1 says. M1 keeps a label *for* A and does not demote the operative sentence. W2-01 F8 ("part 1's sentence is Â") is fine. The 02:47 advisor reading "MERIDIAN is M1's revisable expression of A" is too broad: it covers the whole of MERIDIAN (W1-02 is right on this).

X10 [PROPOSED] Any formal form of A with breach conditions sits below the apex.
- Give A_K a falsifier set in Omega (the valuations it forbids) and, under H1, it is an ordinary nonapex expression with a height in (0,1).
- So the form of A is *never* A at the apex. W2-04's realization declaration is therefore required by the theory, not merely recommended, and it applies to every formal realizer.

X11 [PROPOSED] Every stream and README design omits the incompatible-pairing case.
- The State Law has three report types plus an exception (L1 = 1, known L2 = 0) that is "not a state". Its OS reporting is an [OS line] under declaration 2.
- W2-03 (R in {τ0, τ1, τ2, μ}) and W2-07 (r in {Absent, Inoperative, Unsigned}) give that case no value. In W2-03 a-full, the case satisfies none of the four conditions, so R(W) is undefined. That leaves the function non-total.
- Fix: either a declared fifth code or an explicit "rejected; reporting per declaration 2 (OPEN)" slot. Never map it to τ1 (Inoperative), and never to 0.

X12 [FACT about source] Skalse is necessary, not sufficient.
- Skalse et al. 2022 show that nontrivial unhackable pairs need a restricted policy set: over all stochastic policies only constant pairs qualify, while some finite sets admit nontrivial pairs.
- W2-03 ("only a restricted set like this can be unhackable"), W2-04 F15 ("supplies that restriction") and W2-07 read this correctly as a necessary condition. None shows that Adm(orders) or A_K *is* an unhackable set. Recommendations should say "makes unhackability possible, not established".

X13 [OPEN] A record tension W2-07 builds on.
- 01:50 leaves OPEN whether the obligated agents are the measured participants.
- A 22:48 item 3 [OS line], not restated here because it is OS mapping, speaks to who the L2 participants are.
- W2-07's main question for Will may already be partly answered by that line. Will should reconcile the two entries. The swarm should not resolve it.

## 3. Per-file verdicts

**W2-01 structure: PASS WITH FIXES.**
- Its reading of H1 is correct. It marks the complement reading as a declaration H1 permits but does not force, and it closes W1-02's open check conditionally. This is the best theory work in wave 2.
- Fix 1 (X7): S1 does not "stay on one line" by construction. One line is a fixed-representative declaration.
- Fix 2 (X8): heights descend in order only, and E-relative.
- Fix 3: F7 "breaks the one-line geometry" overstates. Incomparable falsifier sets leave the order *undetermined*. On one line at equal weak height, two parallel statements would be a merged site and need their union package in K. Parallel statements at different heights on one line are not ruled out; their order would just be arbitrary.
- Fix 4 (X10): the "allowance" in Mod(part 2) ⊆ Mod(A's allowance) is a nonapex expression. Say so, and cite W2-04's realization declaration.
- Fix 5: "nesting holds by construction" is true of conjunction (part 3 = part 2 ∧ more). Strict inclusion holds only if the added conduct clause actually excludes something in Omega, and Omega is undeclared. W2-01 says this itself.

**W2-02 location: PASS WITH FIXES.**
- Fix 1 (X4): rename `{L1,L2,L3}.md`.
- Freezing Level 1 per invocation is a policy *stricter* than M1, which permits rewording under fixed A. Label it a policy choice, not a theory requirement (W2-02 roughly does).
- Correct: a rev hash detects wording change, not A change (M1). Never reusing an inv on switch-back is consistent with M1 (separate invocations) and 23:10 (1).
- No theory overclaims found.

**W2-03 README: PASS WITH FIXES.**
- Fix 1 (X11): R(W) is non-total in a-full and has no slot for the pairing case.
- Fix 2: a-full's "|rec(W)| ≥ 2" is weaker than the State Law's "records at t′ and at t". Two records in the interior of W do not meet it. Use rec(t′) ∧ rec(t).
- Fix 3: μ means three things: the Measured code, the tiers μ1-μ3, and M2's distribution μ_t. Rename the code, e.g. τ3 or m.
- Fix 4: §5 "V ↑*" builds the *rise* reading into the symbol. The rise vs level form is still OPEN (22:48 item 8), and W2-08 shows the level form is the robust one. Use a neutral operator plus the empty Φ slot.
- Fix 5 (OPEN, already flagged): ρ, a commitment over the μ1-μ3 text including A's sentence, sits in the file with V. Whether that is "beside A" under 22:48 item 1 is Will's call.
- Correct: §3′ V = 0 ⇔ ℓ3 = 0; non-states carry no number; the P13 point that unanchored A_K fits every axiom with that K (QL2).

**W2-04 form of A: PASS WITH FIXES.**
- Its core F12 is right and, by X10, theory-required: the inside form is a *realization*, A governs, and there are three records (inv, rev, kver).
- Fix 1: F13's asymmetry is unsupported. M30 rows 6897/6950 exclude any object with determinate breach conditions from being the unfalsifiable ideal. A_K has determinate breach conditions (its forbidden valuations) just as a deontic form does. Once the realization declaration is made, neither is at the apex and both are admissible as realizations. The valid reasons to prefer A_K over a deontic or STIT form are others: STIT sits closest to a paraphrase (4b); obligation belongs to the mandate (21:24, 22:48 item 1); A_K is the weakest realizer (deep-scan D1, PROPOSED). Restate F13 on those grounds.
- Fix 2: "K change = re-registration under fixed A" is a new premise, not in the model. Theorem A covers A_K-as-axiom only, and H1 takes K "supplied by the declared interpretation of A". The realization declaration needs Will's explicit word. It also needs a guard tied to M1: a K change that follows V or contradictions is "replacing A to excuse contradictions" in disguise. W2-04 has a no-refit rule; make it a precondition of the declaration.
- Fix 3: any K change changes what the producer compares against, so V history must split at every kver even under fixed A. W2-04 says a "marker"; it should say "split".
- Fix 4 (X12): Skalse wording.

**W2-05 travel and drift: PASS WITH FIXES.**
- Fix 1: "Level 2 drift ... invisible in V by construction" overstates. Translation loss does move V, because orders shape work. What V cannot do is *attribute* the loss to a joint. Say "unattributable from V". (Hermes 22:00 item 8 supports the narrower claim: "A higher V alone cannot certify Hermes's semantic fidelity.")
- Fix 2 (X5): rename hops H0-H6.
- Theory content is light and otherwise sound. The control-point flip test for rewording vs replacing is an operational criterion, PROPOSED. M1 says no retrospective identification theorem is proved, so the test can flag but never prove "same A".

**W2-06 leakage: PASS WITH FIXES.**
- Fix 1: "A grounded A_K leaks all of A's prohibitions" equates K(A) with A's content. Axiom-allowance l.22 says the witness does not prove a K matches the axiom. What leaks is the *declared interpretation* K(A), Will-approved, which is the best available proxy for A's content, not A's content as such. This matters for X6: a mis-formalized K leaks the wrong content and also misguides.
- "V alone cannot reveal or teach A" has *in-model* support beyond Skalse: QL2 (indistinguishable packages under different candidate axioms) and M30 ("text alone supplies neither L2 nor L3"; the map is primary). Cite these. They are conditional, not empirical.
- The rate model is correctly tagged PROPOSED, order of magnitude only.

**W2-07 learning loop: PASS WITH FIXES (one substantive error).**
- Error: G1 says that at the L2 floor "the window becomes Inoperative". Under the State Law, Inoperative needs L1 = 0. L1 = 1 with known L2 = 0 is the *incompatible pairing*, rejected and not a state, with OS reporting under declaration 2. With 23:10 (1), L1 is constant per window, so lowering L2 cannot make a window Inoperative. Approaching the floor gives V near 0 from below. Reaching it gives a rejected pairing, or, under 23:10 (2), the OPEN issued-but-not-held case. The exploit stands, but its endpoint and the needed 5c clause change: 5c must cover the pairing and Unsigned starvation, not Inoperative.
- Correct: F2 sign(V) = sign(L3) follows from the RULED State Law core (L2(W) > 0 for any state). It does not need the 22:48 item 9 hypothesis. This closes W1-04 G4.
- X13 bears on its main question.
- The stream set omits the pairing case (X11).

**W2-08 deontic stress: FIX REQUIRED (citations and labels; the logic is sound).**
- Fix 1 (X4): replace L1/L2/L3-as-levels throughout. As written the file is ambiguous at l.29, l.31 and l.85.
- Fix 2: "02:47 item 8" and "02:47 items 8 and 9" (l.12, l.81, l.85, l.95, l.116, l.213) should be 22:48 items 8 and 9 (m135696). 02:47 has no items 8 or 9.
- Fix 3: the no-sign-flip claim (l.85) rests on the RULED State Law (L2(W) > 0 for a state) and M2's (0,1]. It does not rest on "item 9 HYPOTHESIS". Upgrade the premise; the conclusion is stronger than stated.
- Fix 4: "L1 [= A] is a pure norm with no truth value ... fits the apex being Inapplicable" (l.48, l.131) overclaims. The model types the apex's *falsifiability* as Inapplicable (IC1001). It does not say A lacks a truth value, and M1 separates Tenet from truth. Will's A may be descriptive in grammar. Jørgensen's mapping onto the apex is ANALOGY. Keep the useful consequence (parts 2-3 need truth-apt breach conditions; deep-scan D7, PROPOSED) without the claim about A.
- Its survival claims are correctly marked conditional on DDL, Horty semantics and the deep-scan premises.

**W2-09 hypothesis test: PASS.**
- It separates consistency from fidelity. It uses the checker arm as the M30 control, keeps A and the OS mapping out, and reports results as FACT about the test only, transferring by ANALOGY.
- Minor: M30's "model-independent" concerns *edges set by a formal object and checker*, not agreement among readers. Cross-family alpha measures reading consistency and is evidence about the M30 claim, not a test of it. W2-09's decision table already treats it this way.

## 4. What this means for MERIDIAN

- Location: theory-neutral. The model prescribes no file location (Hermes 22:00 item 6). Every location claim is exposure engineering, not theory.
- Travel, Will to Hermes to closed system and back:
  - Theory allows only uninterpreted or anchored *realizations* inside. The meaning link (K(A), atom key, map) stays outside (X10, axiom-allowance l.22, Putnam/Lewis per W1-09).
  - V comes back invocation-indexed and must split at every inv *and* every kver (W2-04 fix 3).
  - V cannot attribute drift (W2-05 fix 1) or certify fidelity (22:00 item 8).
- Forms:
  - Part 1 = A as Will's sentence (Â), apex, falsifiability Inapplicable, not a codified law.
  - Parts 2-3 are truth-apt nonapex expressions whose order follows from nesting plus the complement declaration (X8).
  - One generator line is a separate placement declaration (X7).
  - The form of A is a realization below the apex, never A (X10).

## 5. Recommendations (PROPOSED)

1. Before synthesis, apply the X4 relabel everywhere (part 1/2/3 or μ1-μ3; never L1-L3 for parts) and rename the hops and the deep-scan H labels (X5).
2. Put three explicit theory declarations to Will as separate yes/no items:
   - (a) falsifier set = complement of model set in one declared Omega of system histories (enables ordered heights);
   - (b) the inside form is a *realization* of A's allowance, not A; K changes split V and may never follow V or contradictions (enables refinement without new invocation);
   - (c) parts 1-3 are fixed on one generator direction (the 21:24 geometry as placement, checkable by H2's merged-site test).
   Without (a) no height claim stands. Without (b) every K edit ends the invocation (Theorem A). (c) is optional geometry.
3. Add the incompatible-pairing slot to every README and stream design (X11). Correct W2-07 G1's endpoint and re-aim the 5c question accordingly.
4. Correct W2-08's citations (22:48, not 02:47) and upgrade its no-sign-flip premise to the RULED State Law.
5. Restate W2-04 F13 on non-M30 grounds. State that M30 bars *every* formal realizer from being A, which is why the realization declaration is required.
6. In synthesis, tag "registration as S9-style comparison" as PROPOSED extension (X6), and "unhackable" as "possible, not established" (X12).
7. Ask Will to reconcile 01:50's OPEN (obligated vs measured) with the 22:48 item 3 OS line before any loop design relies on either (X13).

## 6. Risks

- If the synthesis carries "nesting gives one line" or "nesting gives heights" without declarations (a) and (c), it presents a geometric constraint as a theory result, against Hermes 22:00 item 5.
- If W2-08's L-labels are copied forward, a reader can confuse "Hermes's part-2 validity" with the activation readout. That is the exact collision 21:24 forbade.
- Without the realization declaration, any adopted A_K becomes the operative axiom under Theorem A, which displaces Will's sentence (invariant 1) and freezes K.
- A README with no pairing code invites the producer to encode the rejection as Inoperative or 0, which the State Law forbids.
- Equating K(A) with A's content (W2-06) hides mis-formalization risk: a wrong K leaks and misguides at once.
- Everything here is conditional coherence over Obelisk premises. Nothing is empirically validated. This file describes evaluation structure and is readable by uid 502 (02:47 4e), so an exposure-register note is owed.

## 7. Rulings touched

- Will 14:46 invariants 1-3: kept. X9 phrasing protects invariant 3; recommendation 2(b) protects invariant 1.
- SYSTEM-BOUNDARY 21:24 (m135447): "do not label L1-L3" is violated by W2-08 and W2-02 (fix). The one-generator geometry is kept as a proposed constraint only (X7). Contained statements are kept under declaration (a).
- SYSTEM-BOUNDARY 22:00 Hermes items 5, 6 and 8 (assessment, not ruling): used as the standard for placement, location neutrality and the limits of V.
- SYSTEM-BOUNDARY 22:48 item 1 (m135696): kept. "Syntax alone does not recover meaning" is respected by all files. ρ beside V is OPEN (W2-03).
- 22:48 item 3 State Law: kept. The pairing exception is missing from W2-03 and W2-07 (X11). W2-07 G1 is mislabelled.
- 22:48 item 5 GLOSS (no Goedel, no warp): kept. No violations.
- 22:48 items 8 and 9: misattributed by W2-08 to 02:47.
- 23:10 refinements (1) and (2) (m135769): used to correct W2-07 G1.
- 01:50 (m135802) OPEN on obligated vs measured: tension with the 22:48 item 3 OS line (X13).
- 02:47 (m135811) items 4a, 4b, 4e and 5: kept. "Registration" (item 5) is not identical to S9 (X6).
- MODEL M1, M2 and M30 rows 6897/6950; height-composition H1-H2; axiom-allowance Theorem A: used as audit standard, no change.
- RULINGS 12:54: not read, not reproduced.
