# Comparison of the two current theory texts

**Status: PROPOSAL, not ruled.** This file compares two texts. It does not choose between them and changes neither. Every conflict below is a question for Will.

Order: Will, #hermes [1560166210962722867](https://discord.com/channels/1544765860248555600/1544765940355567696/1560166210962722867), issue [#116](https://github.com/canonicledaddy/canonicle/issues/116), task item 6. Companion files: [PROGRAM-DESIGN.md](PROGRAM-DESIGN.md) and [PROGRAM-DESIGN-SOURCES.md](PROGRAM-DESIGN-SOURCES.md).

## The two texts

| Short name | Path | Status line in the text | Revision read |
|---|---|---|---|
| **CP** | `oversight/obelisk/theory/CURRENT-POSITION.md` ([GitHub](https://github.com/canonicledaddy/canonicle/blob/45d302bb4c3333690eef84bb3091bfb40ef4482c/oversight/research/obelisk/CURRENT-POSITION.md)) | "Approved sections and adopted interior result. Not ratified as a whole." (line 3) | `origin/main` `45d302bb` |
| **TH** | [`theory/THEORY.md`](../theory/THEORY.md) | "This is an editorial explanation, not approval of new definitions." (line 5); "It is not an empirical validation or a proof package." (line 20) | `origin/main` `45d302bb` |

Neither text links to the other. CP binds each statement to source records (`[C..]`, `[S..]`, `[M..]` keys resolved in `current-source/SOURCE-MAP.json`). TH has no source keys; it links to its research companion and bibliography.

## Method

1. Hermes read both texts in full at `45d302bb`.
2. Hermes split both texts into claims and matched each claim by topic. Line numbers are from that revision.
3. Each row has one relation:
   - **Agree**: same meaning, same or near-same words.
   - **Wording**: same meaning in different words. No decision is needed unless Will sees a meaning difference.
   - **Differ**: the words can give different meanings. Listed again under [Conflicts for Will](#conflicts-for-will).
   - **CP only** or **TH only**: the claim is in one text and not in the other.
4. Where the approved formal encoding (`formalization/RULES.md`, approved by Will as S52, "APPROVED, not ratified") or a founder message bears on a row, the note names it. That is context, not a choice.

Limits: this is one reader's comparison. It is not a semantic proof of equivalence. The matching of claims is Hermes's judgment. A row marked Agree can still hide a nuance; Will's reading wins.

## Claim-by-claim table

### A. Status, form and sources

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| A1 | Status of the text | L3: approved sections, adopted interior, not ratified as a whole | L5, L20: editorial explanation; not approval of new definitions; describes "the current theory" | Differ | See K1. |
| A2 | Source binding | Every section carries source keys; SOURCE-MAP binds them (L5) | No source keys | CP only | Traceability exists only in CP. |
| A3 | License | None stated | CC BY 4.0 (L3) | TH only | |
| A4 | Pointer to the closeout register | L7-9 | None | CP only | |

### B. Axiom, local space and L1

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| B1 | What the model represents | L13: "a local space defined with respect to an operative axiom" | L9: "a system relative to a fixed local reference" | Differ | See K13. |
| B2 | The axiom is not an adjustable parameter; the model does not select it | L13 | L28 (adds "does not infer") | Wording | TH adds "infer". |
| B3 | The axiom is "deterministic and invariant with respect to the space it defines" | L15 | Not present | CP only | See K4. |
| B4 | Changing the axiom changes the space | L15: "so too does the interior space, definitionally" | L28: "the space it defines also changes" | Wording | CP says "interior space"; TH says "space". |
| B5 | Holding L1 = 1 while the domain edges vary invalidates the application or shows that the axiom was not operative | L15 | Not present | CP only | See K4. |
| B6 | Invocation: one use, one A's space, ordered moments, names A or none | L19 | L30 | Agree | |
| B7 | The local axiom is not a mathematical assumption; using it does not establish its universal truth | Not present | L32 | TH only | |
| B8 | Different axioms define different spaces with the same cone shape | L67 ("the same for every A") | L26 | Agree | |
| B9 | L1 records operativity; if not operative "the model turns it off rather than modifying it" | L17 | L36-41 (L1 = 1 or 0; no "turns it off" phrase) | Wording | |
| B10 | Identity, identification and operation are distinct; no automatic detector | L17 | L41 | Agree | |
| B11 | No fixed axiom gives Absent, not a measured zero | L183-185 | L43 | Agree | |

### C. Content, expression, state, observation

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| C1 | Expression is the fundamental unit | L23 | L49 | Agree | CP adds the S14 reason: expression suggests a state, not a unit of matter. |
| C2 | Where an expression can sit | L25: "located at a point outside the cone"; L27: "may sit exactly on the surface, except at the apex" | L49: "on or beyond the reference cone's lateral surface"; not the apex | Differ | CP has two wordings (S47, S49). TH matches S49. See K11. |
| C3 | Expression is not only verbal; different domains need different mappings | L231 | L51 | Agree | |
| C4 | No smallest unit of content | L37 | L47 | Agree | |
| C5 | State = expressions present at a moment; agents, L1, L2 are not in it | L31 | L53 | Agree | |
| C6 | Instance = point-in-time observation; also record or snapshot | L29, L138 | L55 (adds: a record can be incomplete or inaccurate) | Agree | |
| C7 | A reading describes a window; one snapshot is not a reading | L138 | L57 | Agree | |
| C8 | Agent definition (attractor wording of S48) | L35 | L59 | Agree | |
| C9 | An agent is not necessarily a mind or software; no automatic agent detector | Not present | L59 | TH only | |
| C10 | Agents can contain agents; persistence is empirical | L31, L37 | L59-61 | Agree | |
| C11 | Each application declares content identity across records | L102 | L61, L296 | Agree | |
| C12 | Moments are ordered, not a fourth axis; discrete or continuous | L33, L140 | L86 | Agree | |

### D. Reference geometry

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| D1 | Three primitive axis pairs | L39-43 | L67-71 | Agree | |
| D2 | Other descriptions are not synonyms or extra axes | L47 | L369 (application vocabulary does not replace primitives) | Wording | |
| D3 | The input pole does not necessarily lean toward constitutive | L45 | L84 | Agree | |
| D4 | Height: material 0 to constitutive 1 at A; true scale | L53-59 | L73, L82 | Agree | |
| D5 | Pole angles; placement is not a claim of independence | L49-51 | L75-84 | Agree | TH adds "statistical or causal". |
| D6 | Cone: unit height, base radius 1, 45° sides | L67 | L92-98 (set formula, apex (0,0,1)) | Agree | |
| D7 | Cone volume π/3 | Not stated in the text | L140 | TH only | Formal rules contain it. |
| D8 | Departure | L49: "Distance beyond the cone's surface is the expression's departure." | L100-104: d(p) = ‖x‖ − (1 − h) | Differ | Approved `RULES.md` D2 uses the TH formula. See K15. |
| D9 | Content fixes a ray; expressions differ only in departure | L61 | L108 (adds: the ray starts on the vertical axis, not at the apex) | Agree | |
| D10 | Departure measures compatibility; zero is full; more is lower; compatible means placeable | L61 | L110 (adds: decreases strictly; no formula selected) | Agree | |
| D11 | Compatibility is not entailment | L207-209 | L112 | Agree | |
| D12 | State space: contains cone and expressions, between base and apex levels, finite volume; drawing rule open | L71, L273 | L116-125 (adds measurability) | Agree | |
| D13 | Gap = vol(state space) − vol(cone) ≥ 0 | L71 | L127-138 | Agree | |
| D14 | The cone is theoretical reference; the observed aggregate is a different object | L65 (also "later enclosing or diagnostic shapes") | L140 | Agree | |
| D15 | No feasible improvement ≠ reaching the surface; gap is not effort | L73, L193 | L142 | Agree | |
| D16 | The reference surface: H1 is a hypothesis | L73 ("approachable, rather than a completion that must actually occur"), L75 | L383-389 | Agree | |

### E. Interior

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| E1 | Pairing, opposition, dual interior, IRV, ι | L81-91 | L258-282 | Agree | Same formulas. |
| E2 | Which object is self-dual | L65: the interior is fixed "through the self-duality of the reference cone" | L284: the full 45° cone is self-dual; the bounded reference solid is a truncation and "is not itself that self-dual cone" | Differ | `RULES.md` line 108 says "the cone's self-duality". See K2. |
| E3 | Core results (zero iff zero departure; at most half; farther out carves more; outermost only; necessary conditions; certificate) | L93-100 | L288-303 | Agree | |
| E4 | Exterior links conditional; hull and shadow are candidates; never-zero equivalence does not prove approach | none since 2026-11-10 (was line 100) | L305-325, L389 | Agree | Archived 2026-11-10 (TC-032, W-086; note agent-written, session `62d1a55c`): CP line 100 moved to `theory/history/CURRENT-POSITION-superseded.md`; THEORY L307 and L389 carry dated archive notes; the row is history. Pointers in this file to CP lines 68–99 were moved by two on the same day (TC-033 inserted line 69); J12–J14 were already off by two since TC-029 and are not moved here. |
| E5 | ι is never a reading, not compatibility; circle-segment excluded; 45° meaning open | L102 | L329, L398, L405 | Agree | |
| E6 | ι can order expressions differently from departure | Not present | L329 | TH only | `RULES.md` line 155 has it. |
| E7 | The no-interior wording and the independent-interior proposal are history | L104 | Not present | CP only | |
| E8 | Resource and other interpretations need their own evidence | L104 | L331 | Wording | |

### F. Activation L2

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| F1 | L2 definition sentence (S24) | L108 | L146 | Agree | |
| F2 | "L2 is how strongly the system takes A as its reference" (earlier approved explanation) | L110 | Not present | CP only | See K3. |
| F3 | Activation is L2's magnitude; not correctness or progress | L110-112 | L146, L166 | Agree | |
| F4 | One system-level scalar; patterns are separate evidence | L114 | L148, L162 | Agree | |
| F5 | Known L2 in [0,1]; operative A gives 0 < L2 ≤ 1 | L118 | L150-160 | Agree | |
| F6 | The theory receives L2 and never computes it, not from agents | L120-122 | L148, L164 (adds: not from coordinates or the gap) | Agree | |
| F7 | Known zero and missing differ; do not invent observations | L116 | L166, L409 | Agree | |
| F8 | "A known positive L2 means the window's A is operative"; with S28, L1 = 1 exactly when L2 > 0 where L2 is known | L142 | L210-217 (mismatch is contradictory data, no verdict) | Differ | See K12. |

### G. Change L3 and the State Law

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| G1 | L3 is normalized signed change; governing dynamics are separate | L126 | L186-190, L335 | Agree | |
| G2 | Normalization: 0 to 0, strictly increasing, in [−1, 1]; no formula selected | L128-132 | L192-198 | Agree | |
| G3 | L3 is not a time derivative and does not divide by elapsed time | Not present | L198 | TH only | See K7. |
| G4 | Window (t′, t]; conditions after t′ through t; record at t′ gives the start gap | L148 | L170-176 | Agree | |
| G5 | L3 from the two endpoint records only; record accuracy is the application's matter | L152, L156 | L200 | Agree | |
| G6 | Zero net change is a valid reading and does not show that nothing happened | L185 | L202 | Agree | |
| G7 | State Law: four conditions, V = L2·L3 in [−1, 1], V = 0 iff L3 = 0 | L162-171 | L219-238 | Agree | |
| G8 | Absent, Inoperative, Unsigned; cut at every L1 change; contradiction checked first | L144, L173-179 | L208-217, L242-252 | Agree | |
| G9 | The State Law is a calculation, not an empirical driving law | L215-217 (S52 quote) | L206 | Agree | |
| G10 | The product gives no cause and no independence | L187 | L254 | Agree | |

### H. Work and residual forms

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| H1 | Distinct quantities | L193: L2, capacity, supplied work, required work, change in residual volume | L337-344: the same plus **energy** | Differ | See K8. |
| H2 | Density definition | L195 | L346 | Agree | |
| H3 | Required-work reduction does not by itself reduce residual | L193 | L348 | Agree | |
| H4 | Residual forms are historical hypotheses, not primitives or an exhaustive list | L197-199 (names blister, boyle, bruise, bomb) | L350 (no names) | Wording | See K16. |

### I. Formal claims, roots and scope

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| I1 | Premises, definitions, assumptions, results and hypotheses stay distinct; proofs hold under their conditions | L205-207 | L375-381 | Agree | |
| I2 | An added analytical law is not general theory; unresolved is not disproved; a pass with no theorem does not show lack of value | L211 | Not present | CP only | |
| I3 | Formal encoding choices (Euclidean coordinates, measurable regions) give no empirical reader, population or mechanism | Not present | L379 | TH only | |
| I4 | S52 approval quote ("APPROVED, not ratified") | L215-221 | Not present | CP only | |
| I5 | Disciplines in the roots | L227: "... neural systems, collective consciousness, quantum mechanics ..." | L407: "... neural and collective systems, quantum mechanics ..." | Differ | See K9. |
| I6 | Connections are not all reduced to analogies because some are unproved | L229 | L407: "These connections have different statuses." | Differ | See K9. |
| I7 | Not restricted to human or social systems; "Consciousness" does not specify what is conscious | L231 | L409 (first part only) | Wording | Second sentence CP only. |
| I8 | Whole-universe example is a scaling discussion | L233 | Not present | CP only | |

### J. Empirical work, applications and open items

| # | Claim | CP | TH | Relation | Note |
|---|---|---|---|---|---|
| J1 | Partial empirical work is allowed when it represents only its part | L239 | L367 | Agree | |
| J2 | "Geometric meaning comes before domain-specific language." | L239 | Not present | CP only | See K5. |
| J3 | Observation, interpretation, coordinates, readings, prediction and validation test different things; extraction does not establish coordinates | L241 | L371 | Agree | |
| J4 | The list of eight things an application must declare | Not present as a list | L356-365 | TH only | |
| J5 | Inverse falsifiability is an interpretation of height, not its general definition; means/ends is a text reading | Not present | L369 | TH only | See K14. |
| J6 | A fixed experiment axiom is a different scope from the model's invariant axiom (C19) | L255 | Not present | CP only | See K6. |
| J7 | Stigmergy is an open conjecture | L257-259 | L399 | Agree | |
| J8 | Internal motion, circulation, endogenous cycles | L263: "strong unproved implications in the source" | L400: "proposed internal motion, directional circulation, and endogenous cycles" | Differ | See K10. |
| J9 | Conscious-receptor and Tenet condition is an open scope question | L267 | L401-403 | Agree | |
| J10 | Open work list | L269 (adds reconstruction of the aggregate expression; correspondence of constructions) | L393-401 (adds drawing-rule evaluation; 45° meaning) | Wording | Each list has items the other names elsewhere. |
| J11 | Open items do not reopen the settled meanings of L2, L3, state, instance, reading | L269 | Not present | CP only | |
| J12 | Separate reading sections do not assert independent mechanisms | L275 | Not present | CP only | |
| J13 | Source coverage has separate limits | L277 | Not present | CP only | |
| J14 | Open research does not authorize invented methods or results | L279 | L409 | Agree | |

## Conflicts for Will

Each item states both readings and the record that bears on it. Hermes does not choose.

**K1. Which text is the current theory.** CP calls itself the approved sections plus the adopted interior (L3). TH calls itself an editorial explanation that "describes the current theory" (L5, L20). Program `README.md` links TH as "Theory". The Hermes memory note names TH as the source of truth; that note is an agent note, not a ruling. Will's checkpoint in `theory/README.md` ("Nothing decided") still stands.

**K2. Which object is self-dual.** CP L65: the interior is fixed "through the self-duality of the reference cone". TH L284: only the full 45° cone is self-dual; the bounded reference solid "is not itself that self-dual cone". `formalization/RULES.md` line 108 uses CP's wording. `docs/RESEARCH-INTEGRATION.md` calls the TH paragraph "the substantive clarification".

**K3. The approved L2 explanation.** CP L110 keeps "L2 is how strongly the system takes A as its reference" as the earlier approved explanation, linked as history to S24. TH omits it.

**K4. The deterministic axiom and the edge-variation rule.** CP L15: the axiom is "deterministic and invariant"; holding L1 = 1 while the local domain edges vary "would either invalidate that application of the model or reveal that the ... axiom was not actually operative." TH has no such sentence. Related founder words: Will, Ideate thread 1555712072325664878, message 1555764581228486727: "the obelisk model is at the first step non machine deterministic"; message 1555765457682960407: "A is the only truly independently replaceable component".

**K5. Geometry before domain language.** CP L239: "Geometric meaning comes before domain-specific language." TH has no such sentence. Related founder words: message 1555770669135036517: "let's stay away from human language as long as possible only until the shapes check out then the language can overlay the geometric meaning."

**K6. Experiment axiom versus model axiom.** CP L255 keeps C19: a particular experiment's locked axiom must not become the model's axiom. TH has no such sentence.

**K7. L3 and elapsed time.** TH L198: L3 "is not a time derivative and does not divide by elapsed time." CP has no such sentence. Both texts define L3 from the two endpoint gaps only (S45), so the TH sentence can be read as a consequence or as an added rule.

**K8. Energy in the list of distinct quantities.** TH L343 adds energy to the quantities that stay distinct. CP L193 does not list energy; both texts define density as energy per unit of residual space.

**K9. The roots and their status.** CP L227 names "collective consciousness"; TH L407 says "neural and collective systems". CP L229 says the connections "are not all reduced to analogies merely because some remain unproved"; TH L407 says only that they "have different statuses". CP L231 adds "'Consciousness' does not specify what is conscious."

**K10. Status of internal motion.** CP L263: "strong unproved implications in the source". TH L400: "proposed internal motion, directional circulation, and endogenous cycles". The strength of the status differs.

**K11. Where an expression sits.** CP L25 says an expression is "located at a point outside the cone"; CP L27 and TH L49 allow zero departure on the surface. The CP lines come from S47 and S49; S49 is the later ruling.

**K12. Inference from L2 to L1.** CP L142: "a known positive L2 means the window's A is operative." TH treats a known positive L2 with L1 = 0 as contradictory data with no verdict (L210-217). CP also has the contradiction rule (L144). The question is whether CP L142 states an inference rule or only the consistency condition.

**K13. What the model represents.** CP L13: "a local space defined with respect to an operative axiom". TH L9: "a system relative to a fixed local reference". The represented object (space or system) and the axiom's qualifier (operative or fixed) differ.

**K14. Height and falsifiability.** TH L369: "inverse falsifiability is a causal-logical interpretation of height, not the general definition of height." CP has no such sentence. Related founder words, Ideate thread 1555876666113269800, message 1555939319540097085: "Keep is/ought as how you *talk* about essays. Keep height as the falsifier set." That message was about the essay application.

**K15. Departure measure.** CP L49: "Distance beyond the cone's surface is the expression's departure." TH L103 gives the horizontal measure d(p) = ‖x‖ − (1 − h). The approved `RULES.md` D2 uses the TH formula. The perpendicular distance to the surface is a different number (research note E7b: departure = √2 times that distance, numerical check only).

**K16. Names of residual forms.** CP L199 names blister, boyle, bruise and bomb as historical hypotheses. TH L350 refers to "historical hypotheses about residual forms" without names.

### Carry-over questions (not conflicts)

These claims are in one text only and contradict nothing in the other. Will can decide whether each belongs in the text of record.

- **CP only:** A2 source binding, A4 closeout pointer, B3/B5 (also K4), E7 history of the interior, F2 (also K3), I2, I4, I8, J2 (also K5), J6 (also K6), J11, J12, J13.
- **TH only:** A3 license, B7, C9, D7, E6, G3 (also K7), I3, J4, J5 (also K14).

## Sources

- CP: `oversight/obelisk/theory/CURRENT-POSITION.md` at `45d302bb`.
- TH: `oversight/obelisk/theory/THEORY.md` at `45d302bb`.
- Approved encoding: `oversight/obelisk/theory/formalization/RULES.md` lines 44 and 108, 155 at `45d302bb`.
- Research note E7b: `oversight/records/obelisk/research-20261012/EXTENSIONS.md` line 227.
- Founder messages: Ideate founder records in the packet catalog (`~/.hermes/profiles/packet-review/packet-catalog/founder-record/`, threads 1555712072325664878 and 1555876666113269800), read 2026-10-15.
