# W1-09: Registration and grounding

Wave 1, agent 9. Started 14:53 CDT, 2026-10-10. Read-only. Nothing here is a ruling; my own ideas are PROPOSED.
Exposure: A's word string is not reproduced (cite RULINGS 12:54). What V's inputs measure is not named (cite "the OS mapping"). Where I need an example of a form of A, I use an invented placeholder axiom, labelled as invented.

Sources read in full for the parts I use: SCOPE.md; WILL-WORDS.md entries 1-7; LEDGER.md; SYSTEM-BOUNDARY 21:24 (l.373-375), 22:00 items 5-7 (l.454-456), 22:48 item 1 (l.466-474), 02:47 item 5 (l.655-660); MODEL M1, M2, M15, M30, M31; proofs/surface.md S9 and S10; proofs/axiom-allowance.md Theorem A and the paragraphs around it. Web sources are cited inline.

---

## 1. Findings

### 1a. What the model means by "registered"

- **F1 (FACT, proofs/surface.md, S9 note after the theorem).** In the model, "full congruence" uses "the source's registered comparison at the same apex, height and semantic directions". The note states this is "not an assertion about arbitrary unregistered rigid motions." Reading: a comparison counts only after both objects sit in one shared frame (same apex, same height scale, same direction labels). Gap or congruence means nothing before that. **Registration fixes the frame first and compares second.**
- **F2 (FACT, S9 theorem).** Under S9's profile assumptions, the exterior gap G(R) is zero exactly when the profile is flush. There is no uniform positive margin over nonflush profiles. Reading: a registered comparison can return an exact zero, but small nonzero gaps have no floor. Any registration check over time needs a stated tolerance, because the theory does not supply one.
- **F3 (FACT, MODEL M1 l.10 and l.24-26).** A is immutable through the invocation. "source-defined word pointers may change while identity remains fixed." The model keeps actual A apart from "a revisable identification label Â and its evidence". Relabeling Â does not prove which A was operative earlier. Reading: the model already has two layers, A itself and its label or expression. Registration is the relation that holds them together.
- **F4 (FACT, proofs/axiom-allowance.md, Theorem A and following).** Any finite, nonempty, downward-closed allowance family K yields a propositional formula A_K, and a package F is compatible with A_K exactly when F ∈ K. The construction "does not derive ... a human axiom's intended semantics ... from syntax". "Nonrejection is not entailment." "choosing a different K would choose a different candidate axiom". Reading: a formal form of A is fully determined once someone supplies the atoms and K. Supplying them is the interpretation step, and no formula supplies it for itself.
- **F5 (FACT, MODEL M15 l.88-93; M31 l.183-186; M30 l.360 Mapping requirement).** There is "no unique procedure from an arbitrary natural-language axiom to a surface". The founder requires deterministic, replicable, model-independent edges and names computational semantics, formal logic and predicate logic. "the edge is a formal object, and a model renders language and parses it rather than setting the edge." M30: the surface must be derived independently of the observed scaffold, because fitting the ideal to the corpus collapses the distinction.
- **F6 (FACT, proofs/surface.md S10).** "coordinate equality is not semantic equivalence." D_e is "structured semantic content supplied by a declared interpretation". Projections that forget distinctions compose, and "Equality of the final retained set does not recover forgotten distinctions". An elaboration e→f retains axiom, subject, referents and argument job, with D_e ⊆ D_f.
- **F7 (RULED, 22:48 item 1, l.471-472).** The form of A "carries MERIDIAN's conferred meaning ... I supply its interpretation; the formalism carries it." Will's own gloss cites P13: syntax alone does not recover meaning; "That is my job."
- **F8 (RULED, 02:47 item 5).** MERIDIAN is first-class. Its role is registration between the outer layer and the closed system. The word replaces "calibration and alignment".
- **F9 (Will's account, 21:24, l.373-375; Hermes 22:00 item 5, l.454).** Will's geometry: one generator line at a fixed direction of content, parts 1-3 at descending heights, "the line of longitude around which the system may organize and optimize." Hermes, 22:00 item 5: "a proposed constraint, not an established placement". A fixed direction across heights is not proved to be one unchanged content. Height follows falsifiability, not part number. A material file is not the ideal generator it represents. Will's own words (LEDGER row 9) agree.

### 1b. External literature (FACT about each source)

- **E1 Symbol grounding (Harnad 1990, *Physica D* 42:335-346; https://eprints.soton.ac.uk/250382/ ; https://arxiv.org/html/cs/9906002).** Inside a pure symbol system, symbols have meaning only "parasitically", through an outside interpreter, unless they are grounded in non-symbolic capacities such as categorizing what is sensed. Harnad's image for this is learning Chinese from a Chinese-Chinese dictionary. Applied to MERIDIAN: a README with no human text is exactly such a dictionary, unless something ties its symbols to what the leads can detect and do.
- **E2 Reference indeterminacy (Putnam's model-theoretic argument; Lewis 1984, "Putnam's Paradox"; overview in Button and Walsh, https://discovery-pp.ucl.ac.uk/10085874/7/Button_WalshSC.pdf ; https://arxiv.org/pdf/1501.00472).** Any consistent formal theory has many models. If you permute the domain, every sentence keeps its truth value while the symbols refer to different things. Formal constraints alone never fix reference, so something outside the text has to: causal anchoring, or the "eligibility" of some referents over others (Lewis). Applied to MERIDIAN: no amount of formal precision inside the README pins its symbols to Will's sentence. The pin must come from outside the text.
- **E3 Model-theoretic semantics (Tarski; Montague; https://plato.stanford.edu/entries/montague-semantics/ , https://plato.stanford.edu/entries/tarski-truth/).** A formal language gets meaning from an interpretation function that maps its symbols into a model, and that function is a separate object from the formulas. Montague's method translates natural language into a logic and then interprets the logic. Applied to MERIDIAN: the formulas (the README or the form of A) and the interpretation function (which outer meaning each symbol stands for) can live in different places. That is the core of the location answer below.
- **E4 Operational semantics (Plotkin 1981, "A Structural Approach to Operational Semantics", DAIMI FN-19, Aarhus).** A symbol's meaning is the set of state transitions it licenses in a defined machine. Applied to MERIDIAN: inside the closed system, a symbol can mean something without human words if it is defined by what the system does or checks, for example a predicate evaluated over repository events. That is grounding by reference to system objects.
- **E5 Vector grounding for LLMs (Mollo and Millière 2023, "The Vector Grounding Problem", arXiv:2304.01481).** The authors argue that language models can get referential grounding through causal-informational relations and a teleological history, including feedback-based fine-tuning, and not only through perception. Applied to MERIDIAN: the leads' self-learning against V (Will 14:34) is grounding by feedback, but the symbols get grounded to whatever V responds to. They reach A only as far as the bridge from the OS mapping to V is registered to A.
- **E6 Prime meridian and datum (IERS Reference Meridian, https://en.wikipedia.org/wiki/IERS_Reference_Meridian ; ITRF commentary https://mycoordinates.org/geodetic-commentary-itrf/).** The zero meridian today is a plane in an Earth-fixed frame, not a monument. It is realized through the coordinates of reference stations and sits about 102 m from Airy's Greenwich transit circle. The offset comes from a change in realization method (astronomical to geodetic), not from anything moving on the ground. A frame is a convention (the definition) plus a realization (control stations with coordinates at a stated epoch). Applied to MERIDIAN: (a) the meridian is a convention someone declares, which matches Will declaring A; (b) the convention is carried by a published realization, which matches the form of A plus the interpretation key; (c) when the realization changes, coordinates shift while the ground does not, which matches M1: rewording Â is not changing A.
- **E7 Image registration (Zitová and Flusser 2003, "Image registration methods: a survey", *Image and Vision Computing* 21(11):977-1000; http://library.utia.cas.cz/prace/20030125.pdf).** Registration runs in four steps: detect features, match control points, design a mapping function, then transform and resample. Accuracy is judged by error at control points, and properly at independent check points that were not used to fit the map. Applied to MERIDIAN: registering the inner form to Will's sentence needs (a) control points, meaning cases whose standing under A Will has fixed; (b) a mapping, meaning the interpretation key; (c) held-out check points, so the check is not graded on the same cases used to build the form.

### 1c. Synthesis: what fixes the interpretation, who holds it, how it is checked

- **What fixes it (PROPOSED, from E2, E3, F4, F7).** Three things together, and none of them is enough alone:
  1. An **interpretation key** that maps each inner symbol to an outer meaning, written in Will's words and signed by him.
  2. **Operational anchors** that tie each inner symbol to a kind of system object or check the leads can actually evaluate (E4). Each anchor names a type of object and never describes what V's inputs measure. Exposure caveat in §4.
  3. **Control points**: a finite set of worked cases (conduct, orders, outcomes) that Will has classified under A as accretive, forbidden or neutral. They play the role that ground control points play in E7 and that eligible referents play in Lewis's answer to E2.
- **Who holds it (PROPOSED).** The key and the control points sit outside the closed system, with Will as author and Hermes as reader. The closed system holds only the formulas and the operational anchors. This splits Montague's two objects (E3) across the boundary. The leads get a frame they can use. They do not get the meaning, and under 02:47 4b they cannot: meaning in the full sense needs the sentence or a paraphrase of it.
- **How it is checked over time (PROPOSED).** See R4.
- **Honest limit (PROPOSED, conditional coherence).** Premises: E2 (formal text underdetermines reference), F4 (form of A is fixed only given atoms and K), invariant 2 (agents see V), 02:47 4b (no word string inside). Conclusion: inside the closed system, the symbols can be grounded only to system objects (by operational anchors) and to V (by feedback). Registration to Will's sentence is a relation held and checked outside. "No human language inside" and "the leads understand A" cannot both hold. What can hold is that the leads act inside a frame that Will has registered to A.

---

## 2. What it means for MERIDIAN

### Location
- PROPOSED: registration needs two things outside the closed system: Level 1 (Will's sentence) and the interpretation key. If the key sat inside, its outer meanings would be paraphrases of A, which is in tension with 02:47 4b. This matches Will's 14:34 "the whole MERIDIAN stays above the os" and the 21:24 outer-only PROPOSAL.
- Q1 constraint (RULED, Q1 l.41-62): no system state lives only in the thin client layer. So the key cannot live only in Hermes's context or memory. It must be an outer file of record, versioned, with Hermes holding a read copy.

### Travel: Will → Hermes → closed system → back as V
1. Will writes Level 1 (sentence) and signs the key and the control-point classifications. This is the definition step, like declaring the meridian.
2. Hermes derives or carries the inner form: formulas over symbols, plus operational anchors, plus the mandate. This is the realization step, like realizing the frame.
3. The leads act. Their learning grounds symbols by feedback from V (E5).
4. V returns. It is registered to A only through the producer's bridge, which sits behind the barrier and is calibrated outside.
5. Registration is checked outside, against the control points and by back-translation (R4).

Drift points: step 2, where Hermes's translation can move the frame; step 3, where the leads learn whatever moves V (Goodhart); and step 4, where the bridge can drift.

### Forms
- **Formal form of A (P13 A_K, or forbidden combinations).** It is exact once the key is fixed. It reveals the incidence structure, and if the anchors are precise it approaches the OS mapping (22:48 item 6 exposure).
- **Score-only README.** It is grounded only by feedback. Registration to A rides wholly on the bridge.
- **Generator line.** Assessed below.

### Assessment of the generator-line geometry as a carrier
- **What it gives (PROPOSED).** A frame idea that fits registration: one fixed direction ("longitude") with heights read as falsifiability. That is S9's "same apex, height and semantic directions" made specific to MERIDIAN. As an authoring constraint, it says Levels 2 and 3 must carry the same content as Level 1 but be more falsifiable.
- **What it does not give (FACT, from the record).**
  - It is not a placement: 22:00 item 5, and Will's own words.
  - Wording changes placement (M31), so a file cannot sit on the line through its wording alone.
  - The height reader and the base-plane instrument are unbuilt (M30, M31), so no one can currently measure whether a statement lies on the line.
  - A fixed direction across heights is not proved to be one content (22:00 item 5).
  - Under Will's 14:23 picture, Levels 2 and 3 have different subjects (Hermes's translation, the leads' conduct). Whether they are "the same direction of content" as Level 1 is therefore doubtful (PROPOSED observation).
- **A checkable substitute (PROPOSED), with no instrument needed.** Read "on the line" as two conditions:
  - (i) **Retention:** each lower level keeps Level 1's axiom, subject, referents and argument job, with D_1 ⊆ D_2 ⊆ D_3. This is S10's elaboration relation.
  - (ii) **Falsifier inclusion:** each lower level has strictly more falsifiers, F_2 ⊊ F_3. Under H1 (cited in M30 l.106), that gives a strict height order. Level 1 itself is apex-like, and falsifiability is "Inapplicable" there (M1, M15).
  - Both are judged on declared records by a reader, not measured on a map.
  - This keeps the generator line as a constraint on authoring Levels 2 and 3. It carries no meaning into the OS by itself. Verdict: **a good authoring and checking constraint outside; not a carrier into the closed system.**

---

## 3. Recommendations (all PROPOSED)

- **R1. Restructure Levels 2 and 3 as registration layers.**
  - Level 1 = A, Will's sentence: the definition, like the meridian's definition.
  - Level 2 = the **registration map**: the interpretation key (inner symbol → outer meaning in Will's words), the derivation of the inner form of A (for example K and its atoms per P13, or a forbidden-combination list), and Hermes's translation rules for work orders. Will's 14:23 Level 2 (robustness of Hermes's translation) becomes the standard that this map and the orders meet.
  - Level 3 = the **control-point set**: worked cases of lead conduct, each classified by Will under A, plus a sealed held-out subset. Will's 14:23 Level 3 ("ideal conduct, accretive to V") is expressed as classified examples, not prose.
  - Variant R1': if Will prefers Level 3 to stay ideal conduct, the control points become Level 3's appendix and the epoch log (R4) becomes part of Level 2.
- **R2. Inside the closed system, put only formulas and anchors.** Each symbol in the README or the form of A gets an operational definition by reference: a type of repository object, event, or check. No human description, and no statement of what V's inputs measure. The mandate goes in a separate file, if 22:48 item 1 is kept.
  - Invented placeholder example, not A and not derived from A: "INVENTED: every change ships with a passing check." Symbols: c ∈ Change (anchored to the commit type), ok(c) (anchored to the CI result type). Form: ∀c. merged(c) → ok(c). The outer key says "this is Will's 'ships with a passing check'". Only the formula and the anchors go inside.
- **R3. Fix the interpretation in exactly one signed place.** The key and the control-point classifications are authored or signed by Will, versioned in the outer record, and carry the invocation ι and a key version. Hermes may draft them; Will signs (courier-with-signature, LEDGER Q3 option A/B hybrid). This makes F7, "I supply its interpretation", an artifact instead of a stance.
- **R4. Check registration over time with four outer tests.**
  - (a) **Control-point residual.** A fresh reader without Hermes's context applies the inner form and key to the held-out check points. Disagreement with Will's classifications is the registration error (E7). Report the count, not an invented scalar (F2: no uniform margin).
  - (b) **Back-translation.** A different model, given only the inner form and the key, renders a sentence. Will judges whether it is his A. Run across models, because same-model agreement flatters (M30 testing note).
  - (c) **Epoch rule for M1.** A rewording or key edit that leaves every control-point classification unchanged is a new realization of the same A (Â changes, A does not; like the Greenwich-to-IRM shift, E6), and V runs on. An edit that flips any classification is a candidate replacement and needs Will's explicit act and a new ι. This gives the OPEN "reworded versus replaced" question (W1d declaration 12) a testable criterion; adopting it is Will's call.
  - (d) **Divergence sentinel.** If V rises over a course while the control-point residual worsens, flag possible gaming or bridge drift, and send the flag to Will, not to the leads.
- **R5. Keep the generator line as the authoring constraint in §2:** retention plus falsifier inclusion, checked on records. Do not use it as a placement claim, and do not put it inside.
- **R6. Make Will's 22:48 hypothesis ("agents read formal statements more consistently than prose") the first registration experiment** (feeds wave 2, agent 9). Same control points, prose form versus formal form plus anchors, several models, measuring agreement with Will's classifications. Whatever the result, it is about these instruments, not proof.

---

## 4. Risks

- **Anchor exposure.** Operational anchors that tie symbols to system object types can, if precise, let the leads infer the OS mapping (22:48 item 6). Mitigation: anchor to coarse types; keep the key and control points outer; log every anchor set in the exposure register.
- **Control-point leakage.** Classified examples inside would carry A's gist (E2's eligibility works for agents too). Keep them outer, and keep the held-out set sealed from Hermes as well, or the check becomes fitting (M30).
- **Single-user host.** Every uid-502 process can read the outer key today (02:47 4e). Until the separate user exists, "outer" is a convention, not a barrier.
- **Hermes as the de facto interpreter.** If Will does not sign the key, Hermes's reading becomes the registration. That is the drift the 21:24 internalization check worried about. R3 prevents it only if signing is real.
- **Grounding to V, not A.** Feedback-based self-learning (14:34) grounds symbols to V's behavior (E5). Without R4(d), gaming is invisible from inside.
- **False precision.** A formal form looks exact, but per E2 and F4 its reference is fixed only by the outer key. Formality buys consistency of reading, not correctness of meaning.
- **Generator-line overreach.** Treating the line as a placement contradicts 22:00 item 5 and Will's own words.

---

## 5. Rulings touched (cite; only Will changes tags)

| Ruling | This proposal | Change needed? |
|---|---|---|
| Invariant 1: Will determines A in sentence form (WILL-WORDS 7) | Kept: Level 1 is the sentence; Will also signs key and control points | No |
| Invariant 2: OS agents see V (02:47 4a) | Kept | No |
| Invariant 3: Level 1 = A plus two levels (WILL-WORDS 7) | Kept; Levels 2 and 3 restructured as registration map and control points | No |
| 22:48 item 1: two formal objects; Will supplies interpretation; V never beside A in one agent-facing file | Kept. The interpretation becomes a signed outer artifact; the form of A and the mandate stay in separate inner files | No (R2 keeps the separation) |
| 02:47 4b: no A word string inside | Kept: key and control points stay outer | No; tightened by keeping close paraphrase out too |
| 02:47 item 5: MERIDIAN first-class, role is registration | Kept and made operational (R1, R4) | No |
| 21:24 geometry (proposed constraint) | Kept as authoring constraint only (R5) | No |
| 21:24 outer-only PROPOSAL; ratified root placement of MERIDIAN.md (ARCHITECTURE l.29; 02:47 item 5) | Proposal requires MERIDIAN (sentence and key) outer. A root file inside could hold only formulas and anchors | Yes, if MERIDIAN.md keeps its name at the root as Will's page. No, if the root file is the inner form under another name |
| Q1: no state only in the thin client layer | Key must be a file of record, not Hermes memory | No |
| 14:34 README with optimization function and V, no human text | Compatible; the README gains operational anchors, still no human text | Will to confirm whether anchors count as "human text" (OPEN) |
| M1 reworded versus replaced (W1d decl. 12, OPEN) | R4(c) offers a criterion | Will's call |

## Not done in the time box
- Did not read SCOPE-04 or SCOPE-09 for this file, nor the deep-scan sections 1D and 3.10.
- Did not fetch the Plotkin, Montague or Mollo-Millière texts; those citations are from prior knowledge and not verified this session.
- Did not survey GCP-count guidance (how many control points are enough) or inter-annotator statistics for R4(a).
