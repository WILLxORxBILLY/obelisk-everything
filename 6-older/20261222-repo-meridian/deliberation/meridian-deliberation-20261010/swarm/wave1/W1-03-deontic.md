# W1-03. Deontic and normative-systems survey for a three-level MERIDIAN

Wave 1, agent 3. Started 14:49:40 CDT 2026-10-10 (date). Everything below is PROPOSED unless tagged otherwise. Nothing here is a ruling. A = the axiom (Will's sentence). V = L2 x L3 = the score. A's word string and SCOPE-04's STIT rendering of the axiom's content are cited, never restated ("RULINGS 12:54", "SCOPE-04 encodings"). What V's inputs measure is "the OS mapping". "Proved" below means conditional coherence only.

The question this file answers: can each family of deontic or normative formalism encode a three-level hierarchy where (L1) the top is a human sentence held outside the system, (L2) a middle level governs a translator (Hermes), and (L3) a bottom level governs three agents (the leads) optimizing a scalar? What survives, what breaks.

---

## 1. Findings

### 1a. Record grounding

- F1 (RULED, WILL-WORDS entry 7, 14:46). Invariants: Will determines A in sentence form; the OS agents see V; MERIDIAN Level 1 is A, plus exactly two more levels whose structure is open.
- F2 (RULED, SYSTEM-BOUNDARY 22:48 items 3-4, lines 486-527). The State Law is a type rule ("a counterexample falls outside the system"). In deontic terms it is a **constitutive** rule: it defines what counts as a state. Any norm on V applies only where a state is defined.
- F3 (RULED, SYSTEM-BOUNDARY 02:47 items 4a, 4b, 5). Agents see V or a report type. Agents never see A's word string; what reaches them from A is "the form of A". MERIDIAN's role is registration. V is never listed beside A in one agent-facing file (restating 22:48 item 1).
- F4 (RULED as Will's approval of encodings, SCOPE-04 lines 35-52). Will said "The encodings seem correct to me": O(V -> V*), O[Leads stit: dV >= 0], the argmax policy form, the control form e = 1 - V, and the von Wright preference (V = a) P (V = b) for feasible a > b. SCOPE-04 notes that "ought implies can" makes O(V = 1) ill-formed when V = 1 is unattainable, and that the regulative form O(V -> 1) is well-formed. SCOPE-04 also contains a STIT rendering of the axiom itself. That rendering repeats A's content in paraphrase. Treat it as covered by 4b, and never let it into an agent-facing file.
- F5 (PROPOSED, deep scan, FINAL-SYNTHESIS 1H, H1-H7). These are conditional results, not record:
  - H1: exit-proofness needs every non-state ranked strictly below every Measured value, with the non-state types tied.
  - H2: a single binary companion norm O(State) does not close the exit. What does is the schema O(sigma | chi) for every chi consistent with a state.
  - H3: Chisholm's configuration is consistent in DDL and fails in every SDL rendering. It arises only if a contrary-to-duty norm on the same party is adopted.
  - H6: a group can have an exit when no member has one, so the check must run on joint choices.
  - H7: whether the mandate is satisfied depends on the bridge; the exit ranking does not.
- F6 (RULED, SYSTEM-BOUNDARY line 291, Q4 m134837). The README line was set aside: "No README line." Will's 14:34 README route (WILL-WORDS entry 6, not a ruling) would reverse this.
- F7 (FACT, obelisk OBLIGATIONS.json:6744, REPORT.html:436). In the model, "registered comparison" means comparing two profiles at the same apex, height and semantic directions. The two profiles are flush if and only if they are congruent (S9). The comparison is defined only under a shared registration. It says nothing about unregistered motions.

### 1b. External literature (FACT about each source)

- F8. **SDL (KD) and Chisholm.** In SDL, the four-sentence contrary-to-duty quartet is either inconsistent or redundant. The usual responses are dyadic operators O(B/A) and the split between factual and deontic detachment. Loewer and Belzer argue that neither dyadic family alone solves it, and add tense ("3-D"). Sources: SEP supplement, https://plato.stanford.edu/archives/Win2018/entries/logic-deontic/chisholm.html ; Loewer and Belzer, https://philosophy.rutgers.edu/images/documents/publications/Dyadic_Deontic_Detachment.pdf
- F9. **Dyadic (preference-model) obligation.** O(phi | chi) holds when the best chi-worlds under a betterness ordering are phi-worlds. The ordering is a primitive of the model. Source: SEP deontic logic entry, same archive as F8.
- F10. **STIT and Horty's dominance ought.** Horty ranks histories, picks the dominance-optimal actions, and defines "ought to do" from them. Murakami gives a sound and complete axiomatization. The book has a section on group agency and ability. Group oughts do not distribute automatically to members (the book's group chapter; I did not get its full text this run). Epistemic variants (Broersen; Lyon and van Berkel) restrict oughts to actions an agent can *knowingly* perform. Sources: https://ndpr.nd.edu/reviews/agency-and-deontic-logic ; https://arxiv.org/pdf/2402.03148 ; https://iccl.inf.tu-dresden.de/w/images/1/16/JAIR24-LyoBer.pdf ; https://arxiv.org/pdf/2404.17053 (agentive permissions in multi-agent systems).
- F11. **Defeasible deontic logic and LegalRuleML.** Governatori (2005) extends defeasible logic with deontic operators and contrary-to-duty chains. Lam and Hashmi (TPLP 2018) map LegalRuleML into modal defeasible logic. LegalRuleML is an interchange format and does no reasoning itself. Its operators are typed: maintenance, punctual and achievement, with preemptive or persistent variants. It carries defeasibility, override (superiority) and temporal-scope metadata. Sources: https://arxiv.org/abs/1711.06128 ; https://interoperable-europe.ec.europa.eu/sites/default/files/news/2024-07/A%20LegalRuleML%20specialisation.pdf ; https://cris.unibo.it/bitstream/11585/961928/1/Deontic%20Ambiguities%20in%20Legal%20Reasoning.pdf
- F12. **Input/output logic** (Makinson and van der Torre). Norms are pairs (a, x) in a generator set G. Output out(G, A) is computed from inputs. Norms carry no truth values, which sidesteps Jørgensen. Constrained output (maximal subsets of G consistent with the input) handles contrary-to-duty. Parent (2011) adds priorities on norms. Sources: https://drops.dagstuhl.de/entities/document/10.4230/DagSemProc.07122.32 ; https://arxiv.org/html/2508.16242v1 (reduction to SAT, so it is mechanically checkable).
- F13. **Normative multi-agent systems.**
  - MOISE+ has structural, functional and deontic specifications. It separates the organisational specification (a blueprint) from the organisational entity (the live agents). It has no formal norm semantics; an LTL formalization found "multiple interpretations of constraints are sometimes possible".
  - OperA has social, interaction, normative and communicative structures. Agents bind to roles by "social contracts".
  - Electronic institutions such as ISLANDER **regiment** norms: violation is impossible.
  - A survey criticises OperA and MOISE+ because norms cannot be violated there and there is no formal model.
  - Sources: https://arxiv.org/pdf/1807.11456 ; https://ceur-ws.org/Vol-223/42.pdf ; https://homepage.lnu.se/staff/daweaa/events/E4MAS/2014/4.pdf
- F14. **Norms plus a learned scalar** (Neufeld, Bartocci, Ciabattoni, Governatori). Two designs:
  - (i) A normative supervisor runs a DDL prover at action time and filters out non-compliant actions, with a "lesser evil" fallback.
  - (ii) Norm-guided RL trains on two objectives: the task and a norm-violation penalty.
  - Their PRIMA 2022 paper notes that fully separating the policy from normative reasoning stops the agent from planning ahead to avoid violations.
  - Sources: https://www.logic.tuwien.ac.at/staff/agata/CADE2021.pdf ; https://arxiv.org/abs/2203.16275v1 ; https://www.logic.tuwien.ac.at/staff/agata/PRIMA2022RL.pdf ; https://www.logic.tuwien.ac.at/staff/agata/Diss_Neufeld_Emeric.pdf
- F15. **Norm hierarchies** (standard jurisprudence; FACT about these sources, cited from general knowledge with no URL fetched this run):
  - Kelsen's Stufenbau: each norm is valid because a higher norm authorizes it. A presupposed basic norm sits at the top and is not itself enacted inside the system.
  - Hart: primary rules impose duties. Secondary rules confer powers (change, adjudication) and fix a rule of recognition, the test for what counts as valid law.
  - Searle; Jones and Sergot: constitutive rules of the form "X counts as Y in context C" versus regulative rules.
  - Lex superior is a priority relation between norm sources. In DDL it is encoded as a superiority relation over rules.

### 1c. Formalism-by-formalism verdict on the three-level shape

| Family | L1 (sentence outside) | L2 (governs Hermes the translator) | L3 (governs three leads on a scalar) | Survives | Breaks |
|---|---|---|---|---|---|
| SDL (KD) | Only as an atom; no levels, no agents | Cannot express "derived from" | O(V -> 1) only (F4) | Single mandate notation | Chisholm (F8, H3); Ross: from O(serve A) infer O(serve A or X), which lets a translator launder orders; no agents or groups. **Unsuitable for a hierarchy.** |
| Dyadic O(phi\|chi) | Not needed inside | Possible with an A-relative ordering | **Strong fit**: V induces the betterness ordering (von Wright form in F4); H2's schema O(sigma\|chi) is the exit-proof rank | CTD (H3), exit-proofness (H1-H2) | Needs two orderings, one A-relative for L2 and one V-relative for L3. Nothing in dyadic logic forces them to agree (see R3). |
| STIT / Horty | Absent (no agent for the axiom) | [Hermes stit: issue order o] with an ought | [lead_i stit] plus group [Leads stit]; dominance on V | Agency, joint choice (H6), ought-implies-can | Group oughts do not distribute (F10). Under withheld inputs, the leads' *epistemic* ought (what they can knowingly do) differs from the *objective* ought (F10). Dominance needs utilities over histories, and V gives none where no state exists, so the H1 rank is needed. |
| Defeasible DL / LegalRuleML | As the top of a superiority relation | Rules for Hermes defeat lower rules | Typed operators: the course mandate (01:50) reads as a **maintenance or persistent achievement obligation over a course**, not a punctual one per window | Lex superior, CTD, typed timing, machine-checkable | Superiority against L1 can only be computed where L1's rules are present, so the hierarchy check must run **outside**. LegalRuleML's source-text references would point at A's word string; strip them or replace them with an opaque reference (4b). |
| I/O logic | A is the *source* of the generator set G_A; it is not a norm inside | **Strong fit**: translation is out(G_A, context) -> orders; "is order o derivable?" is mechanically checkable (SAT, F12) | Leads receive only outputs (orders) plus V | Jørgensen (no truth values), CTD (constrained output), priorities (Parent) | G_A must be written by someone. If Hermes writes it, Hermes grades its own translation unless Will's cases (SCOPE-04 "cases") test it. |
| Normative MAS (MOISE, OperA, EI) | Outside the organisational specification | OperA social contract binds Hermes to the translator role | MOISE deontic spec binds roles: os/, product/, oversight/ | Role-to-agent binding solves group-to-individual distribution | MOISE has no formal semantics and yields multiple interpretations (F13). EI regimentation is out (write guards and hooks-as-law are withdrawn). |
| Norm + RL (F14) | n/a | n/a | Norm-guided RL = Will's "self-learning tied to abiding" (WILL-WORDS 6) | Multi-objective task plus norm | A filter supervisor is regimentation, so it is out. With pure separation the agent cannot plan to avoid violations (F14). That is evidence the leads need the norm *content* in-band, not only V. |
| Kelsen / Hart (F15) | **Basic norm**: presupposed, not enacted inside, which is exactly "held outside" | **Secondary rules**: power to issue orders plus a rule of recognition ("an order counts as valid iff ...") | **Primary rules**: duties of the leads | Natural three-level shape; L1 stays outside by construction | Jurisprudence, not a calculus; it needs I/O or DDL underneath to be checkable. |

### 1d. Known problems, applied

- **Contrary-to-duty (Chisholm).** It appears *between levels*. Suppose Hermes issues an order that fails L2. Do the leads still owe L3 conduct on that order? With factual detachment, yes: they obey the order they actually have. With deontic detachment, no: they act on what L2 ideally demanded, but they cannot know that, because A and G_A are withheld. Factual detachment is the only option the leads can execute. So L2 failures must be caught outside, by checking derivations, and never by the leads. H3: this configuration appears only if a CTD norm on the same party is adopted. Do not adopt one for the leads.
- **Ross.** It applies wherever a level is closed under logical weakening. The risk sits at L2: a translation that satisfies "serve A or do X". I/O logic and DDL are not closed that way by default, so prefer them to SDL.
- **Jørgensen.** The State Law already answers it operationally: a non-reading is "not a reading" (22:48 item 4). I/O logic answers it formally: norms have no truth values, only outputs.
- **Free choice permission.** If a no-human-text README grants any disjunctive permission P(x or y), LLM readers will tend to take it as permitting each disjunct (a known pattern in natural-language reading). Recommendation: the README carries **no permissions**, only the mandate and constitutive rules. Anything not forbidden is outside the formal object.
- **Defeasibility.** It is required at L2: work orders are defeasible under context. It is not wanted at L1 (A is fixed, M1). It is limited at L3: the mandate is not defeasible, but which conduct serves it is.
- **Group agency.** H6 plus non-distribution (F10) means a group-level L3 is incomplete without a role assignment (MOISE or OperA) that fixes individual oughts. Will's 14:23 picture already has per-lead conduct ("how each of the 3 leads should be working").
- **Ought implies can.** Never put O(V = 1) inside. Use O(V -> 1) or the dominance ought (SCOPE-04 note).

---

## 2. What this means for MERIDIAN

**Location.**
- Every family that can check the hierarchy needs L1, or G_A derived from it, present wherever the check runs: the DDL superiority check and I/O derivability both need it.
- Since 4b keeps A's string out of the closed system, the hierarchy check must run outside: Will plus Hermes, or a component behind the barrier.
- This supports Will's 14:34 picture that "all of MERIDIAN stays above the OS". On the deontic side, no level of MERIDIAN needs to be inside. Only the *outputs* need to be: the orders, plus a regulative mandate and constitutive rules.

**Travel.**
- Will -> Hermes: A as sentence. This is the basic norm: interpreted, not derived.
- Hermes -> orders: an I/O derivation from G_A. This is where drift lives. It becomes checkable only if G_A and each derivation are kept as an outer record and tested against Will's cases.
- Orders -> leads: factual detachment.
- Leads -> V: a dyadic or STIT mandate over V on joint choices, judged per course (01:50).
- V -> Will: does V's ordering agree with A's ordering? That agreement is what "registration" can mean deontically (R3).

**Forms.**
- A sentence is not a norm in any calculus. It is the *source* from which a generator set is built.
- The README "with no human text" can be a DDL, LegalRuleML or I/O object. But predicate names are themselves words. A truly language-free README (opaque symbols) has syntax only. Its symbols gain meaning only through V feedback, and that is both Goodhart pressure and a channel for inferring the OS mapping. Formal is not the same as language-free; flag this to wave 2 (agents 3 and 6).

---

## 3. Recommendations (all PROPOSED)

- **R1. Use the Kelsen/Hart shape for levels 2 and 3, with a checkable calculus underneath.**
  - L1 = A, the basic norm, held outside.
  - L2 = the secondary rules for Hermes:
    - (a) power: Hermes may issue work orders;
    - (b) a rule of recognition: an order is valid iff it is in out(G_A, context), with G_A a finite generator set derived from A and versioned outside;
    - (c) a duty to record each derivation.
  - L3 = the primary rules for the leads:
    - (a) the regulative mandate in dyadic form, using H2's schema and the H1 rank, applied to joint choices (H6) and judged per course (01:50);
    - (b) per-lead conduct fixed by role binding (OperA social contract or MOISE deontic spec), so group oughts distribute.
  - This keeps Will's 14:23 reading: L2 = the robustness of Hermes's translation; L3 = the leads' ideal conduct.
- **R2. Make L2 checkable by derivation, not by Hermes's say-so.** Will's frozen cases (SCOPE-04) become test inputs: for case c, out(G_A, c) must match Will's verdict. A mismatch is drift, caught outside. The I/O-to-SAT reduction (F12) makes this mechanical.
- **R3. Define registration deontically as order agreement.**
  - L2 carries an A-relative betterness ordering over outcomes (outside). L3 carries V's ordering (inside, via V).
  - MERIDIAN's registration condition: on feasible outcomes, the V-ordering must not invert the A-ordering. This is a monotone or homomorphic agreement.
  - This parallels S9 (F7): comparison is defined only under a shared registration (same apex = same A). It is an analogy, not an identity.
  - The condition is checkable outside on Will's cases. It is the deontic version of "the bridge is registered against MERIDIAN" (02:47 advisor reading).
- **R4. The README, if Will keeps that route, should carry:**
  - (i) the State Law as constitutive rules;
  - (ii) the mandate as a typed operator: maintenance or persistent achievement over a course, with no punctual per-window obligation;
  - (iii) role bindings;
  - (iv) no permissions (free choice);
  - (v) no O(V = 1);
  - (vi) no G_A, no ordering over A, and no reference that resolves to A's string.
  - Per F14, giving the leads the norm content in-band is what lets them plan to avoid violations. V alone is too thin a signal.
- **R5. Notation choice.**
  - Use DDL (Governatori line), serialized as LegalRuleML or plain DDL rules, for L3 and the README. Reasons: typed time operators, superiority, existing provers, and a direct precedent for supervising learning agents (F14).
  - Use I/O logic for L2, outside.
  - Avoid SDL everywhere except as shorthand for the single mandate.
  - Avoid MOISE as the *semantics* (no formal model); use it only as the role-binding format.
- **R6. No contrary-to-duty norms on the leads.** H3 shows that adopting one creates the Chisholm configuration. Handle L2 failures outside (R2).
- **R7. Separate the objective ought from the epistemic ought explicitly.** The leads are obliged only to what they can knowingly do, given V and the README (F10, epistemic STIT). The objective ought, relative to the OS mapping, is evaluated outside by the producer. This keeps the mandate fair under withheld inputs, and it pairs with H5 (attribution of exogenous non-states).

---

## 4. Risks

- K1. **Translator self-grading.** If Hermes authors G_A and also judges derivability, L2 is circular. Mitigation: Will's cases (R2), or a separate outer checker.
- K2. **Order inversion goes unseen.** If V's ordering inverts A's ordering in some region, the leads optimize correctly against V and wrongly against A. No calculus inside can detect this. Only R3's outer check can.
- K3. **Opaque-symbol README.** Meaning is then learned from V correlations. That is Goodhart pressure, and it lets the leads probe and infer the OS mapping (wave 1 agent 7 and wave 2 agent 6 should price this).
- K4. **Interpretive multiplicity.** MOISE-style specs admit several readings (F13). A formal README in a loose language is not automatically more consistent than prose. Will's hypothesis remains a hypothesis (wave 2 agent 9).
- K5. **Leak through paraphrase.** SCOPE-04's STIT encoding of the axiom (F4) is a paraphrase of A. Putting it in an agent-facing file would breach 4b in spirit. It also breaches 22:48 item 1 if V sits beside it.
- K6. **Group exits** (H6) if role binding is left out.
- K7. **Single uid 502** (02:47 4e). Outer G_A, derivation records and cases are all readable by the leads' processes until a separate user exists. R1 to R3 are design rules until then, not enforced boundaries.

---

## 5. Rulings touched

- **Kept**:
  - 02:47 4a (agents see V or a report type).
  - 02:47 4b (no word string inside). R4(vi) and K5 strengthen it.
  - 02:47 4d (producer records private).
  - 02:47 5 (MERIDIAN = registration). R3 gives it a deontic reading.
  - 22:48 items 3-4 (State Law as constitutive). R4(i).
  - 01:50 course mandate. R1, R4(ii).
  - 23:10 refinements.
  - Q1 (thin clients hold no state). G_A and the derivation records live in an outer record, not in a client.
- **Kept or changed depending on the README's content**: 22:48 item 1 (two formal objects; V never beside A).
  - R4 keeps it if the README carries only the mandate form, the State Law and role bindings, and no form of A.
  - Will's 14:34 wording, "the optimization function and V" in one README, keeps it only if "optimization function" means the mandate over V and not the form of A.
  - If it means the form of A, Will must change 22:48 item 1.
- **Need Will to change**:
  - Q4 m134837 "No README line" (SYSTEM-BOUNDARY line 291), if the README route is taken.
  - The 10-08 root placement of MERIDIAN.md in the new repository (SCOPE-04 line 17), under "all of MERIDIAN above the OS".
  - Possibly the 10-08 "statements Boolean-mutable, exactly one at value 1". It is compatible with R1 only at L1 (several candidate A's with one operative, WILL-WORDS entry 3). It does not apply at L2 and L3, which are derived rules, not switchable statements.
- **Untouched**: Q5's choice of whether the axiom in RULINGS 12:54 becomes L1. Every option here works with either answer.

## 6. Not done in this run

- I did not fetch full texts of Horty's group chapter, Parent 2011, or the OASIS LegalRuleML spec's override elements.
- I did not read MODEL M1, M31, P13 or axiom-allowance in full; wave 1 agent 2 covers them. R3's link to S9 is an analogy until agent 2 confirms it.
- I did not survey BOID or BDI-with-norms conflict resolution, or Jones and Sergot counts-as, beyond naming them.
