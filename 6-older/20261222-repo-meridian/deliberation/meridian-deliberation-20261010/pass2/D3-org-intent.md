# D3: Intent fixed, execution learns (designer, organizational-intent angle)

Pass 2, advisor session 72eae556, 2026-10-10, written 16:45-16:57 CDT. Everything here is PROPOSED unless tagged. A is the axiom; V = L2 x L3 is the score. A's word string is not reproduced (it is cited as RULINGS 12:54, ~/exports/ideate-batch-report-20261008/RULINGS.md). What V's inputs measure is called "the OS mapping" and is not named. Examples use INVENTED axioms only. Walls are assumed (WILL-WORDS 9).

Read in full for this file: pass2/SCOPE.md; WILL-WORDS 1-15; LEDGER.md; OPTIONS.md; README-OPTIONS.md; FORMAL-README.md; swarm FINAL-SYNTHESIS (section a and options 1-4); ORCHESTRATOR-REVIEW; W2-07 sections 2-7.

## 0. In plain English (for Will)

- Armies and lean companies have the same problem you do. They keep the purpose fixed and let the people doing the work get better at it.
- They do it with three habits:
  - The person who gives an order says why, not only what.
  - The person who receives it repeats it back in their own words before acting.
  - After each piece of work, everyone asks: what did we mean to happen, what happened, and why.
- This design gives you, Hermes and each lead one learning loop each, all built on those habits:
  - **Your loop** improves how you word A. It also tunes three dials, which are your reading of the theory's three axes for the live A.
  - **Hermes's loop** improves its orders and how it runs the leads.
  - **Each lead's loop** improves how it works inside the orders.
- **What no loop can touch.** No loop may change A. Your rewordings may not quietly turn A into a different A. Hermes may not rewrite the README toward a higher number. The leads may not learn the number in place of the work.
- **The safeguard is a fixed set of 20-30 example situations you judge once.** Each is judged "fits A", "does not fit A" or "neutral". A third of them are held back.
  - A rewording that changes any of your judgments is not the same A. It is a switch.
  - Hermes's understanding is tested against the same examples.
- **You set the three dials. The system does not measure them.** A measured dial would be a second score that the leads could chase.

## 1. What the organizational traditions contribute (FACT about each source; applied by ANALOGY)

| Tradition | Mechanism used here | Source |
|---|---|---|
| Mission command / commander's intent | Intent (purpose, end state) is passed down with orders, so subordinates can act on their own initiative inside it. Intent is judged by how subordinates act in ambiguous cases. | ADP 6-0 (2019), https://irp.fas.org/doddir/army/adp6_0.pdf ; https://www.army.mil/article/225414/ ; https://www.army.mil/article/157259/ |
| Back-brief and after-action review (AAR) | The receiver restates the order before acting. At the end: intended / happened / why / sustain-improve. (The AAR material is in FM 6-0; I did not read the back-brief text in this pass.) | https://www.thelightningpress.com/fm-6-0-commander-staff-organization-operations/ |
| Hoshin Kanri catchball + PDCA | The level above owns the what and the why; the level below owns the how and the how much. Proposals go back and forth until both commit. Plan-do-check-act at every level. | https://www.fabrico.io/blog/catchball-hoshin-kanri/ ; https://www.isixsigma.com/dictionary/hoshin-kanri/ |
| Double-loop learning (Argyris) | Single loop adjusts actions toward a fixed setpoint. Double loop questions the governing variables. Here the governing variable (A) is not open to any loop; the second loop is limited to *articulation*, and to *which profile is live*, which is Will's switch. | https://en.wikipedia.org/wiki/Double-loop_learning |
| OKR cadence (background, not fetched) | Fixed objective; key results reviewed on a short cadence and reset on a long one. Used only for the cadence pattern. | none cited |

Design lesson (PROPOSED). Every tradition puts a human-legible check at every joint: order, back-brief, AAR. V checks only outcomes and cannot say which joint failed (FINAL-SYNTHESIS (a), W2-05). So each loop's learning signal is the check at its own joint. V is shared evidence, not any loop's sole target.

## 2. MERIDIAN.md: the template (outside the OS; Will authors)

Location: outer layer only (Will 14:34, entry 6, a position). It holds only the A profiles and which one is live (entry 11). The highest A is not in it.

```text
MERIDIAN.md
live: P2            invocation: ι7 (opened 2026-__-__)      articulation: P2.α3      dials epoch: P2.e2

PROFILE P1  [off]  ... (same shape as P2)
PROFILE P2  [LIVE] ─────────────────────────────────────────────────────────
  LEVEL 1  A (Will's sentence, current articulation)
    α3: "<Will's sentence>"                     ← e.g. INVENTED: "Every release can be undone within a day."
    articulation log (outer, append-only):
      α1 2026-__ "<old wording>"   gate: passed 24/24   trigger: Dialogue 2026-__
      α2 ...                       gate: passed         trigger: Notes 2026-__
  LEVEL 2  Translation standard (what a good Hermes order under this A is)
    2.1 Order form (fixed across profiles): ω = ⟨id, ι, ρ, λ, scope, deliverable, course⟩; one lead, closed scope,
        no disjunction across scopes, no permission grant, no paraphrase of Level 1, no expected effect on V.
    2.2 Control points (A-specific): 24 situations Will has judged ∈ {fits, breaks, neutral}
        C01 ... C16  visible to Hermes
        C17 ... C24  HELD (outer, Will-only folder; never shown to Hermes or the leads)
        e.g. INVENTED: "C03 a migration that needs a week of downtime to revert → breaks"
    2.3 Back-brief rule: Hermes restates Level 1 closed-book at each weekly review; the leads back-brief each order.
  LEVEL 3  Tradeoff dials (Will sets; ordinal −2..+2; Will's reading of the theory's three axes for THIS A)
    d1 material ↔ constitutive   = +1   pole glosses in Will's words for P2: "<...>" ↔ "<...>"
    d2 local ↔ global            = −1   "<...>" ↔ "<...>"
    d3 input ↔ output            =  0   "<...>" ↔ "<...>"
    dial log: e1 2026-__ (0,0,0) → e2 2026-__ (+1,−1,0)   gate: passed   trigger: Disposition 2026-__
```

Rules (PROPOSED):
- **R-1 Profiles.** There are 3-6 profiles, mutually exclusive, and exactly one is LIVE. A profile is a whole Level 1+2+3. This is consistent with 10-08 ID 1557695662693417013: one statement at value 1, as RULED (ORCHESTRATOR-REVIEW correction 1).
- **R-2 Switch versus rewording.** Selecting another profile is a switch: a new invocation ι, V does not compare across it, and the leads' lessons are quarantined (Will 15:54, entry 10; M1). A new articulation α keeps the same ι. It is valid only if it passes the **no-flip gate**: a fresh reader from another model family, given only the new sentence, classifies all 24 control points, held ones included, as Will did. Any flip means Will decides between three things:
  - reject the rewording;
  - correct a case, as a separate logged act stating that the earlier judgment was an error about the same A;
  - declare a switch.
- **R-3 Dials.**
  - **Will sets them.** Three reasons:
    1. A measured dial is a second score. The leads would chase it, and its definition would leak the OS mapping (W2-06).
    2. Will 14:36 framed the dials as mediators that spare him from rewording A. That is an articulation act, so it is his.
    3. Will at 21:24 said the theory fixes the axes, and "this system's reading of those axes" is determined by him (SYSTEM-BOUNDARY 21:24, quoted in LEDGER).
  - **The system measures only drift.** Hermes's AAR reports, outside only, where the orders actually landed on each dial. Will compares that with his setting. The measurement never enters V or the README.
  - **Ordinal, not coordinates.** The dials are weights in a 5-step order, not coordinates of a point. M5 says the axes are not independent numerical coordinates.
  - **The gate.** A dial change also passes the no-flip gate. A dial chooses only among what A allows (M1: no replacing A to excuse contradictions).
  - **V is untouched.** A dial change keeps ι, and V stays comparable, because the producer never reads the dials.
- **R-4 Why these three axes and not generic tradeoffs** such as speed/depth or explore/exploit:
  - They are the only three-way set already in the theory and already Will's to read.
  - Generic tradeoffs would be an invented fourth vocabulary.
  - The cost is that Will must write a pole gloss per profile, about 6 short phrases.
  - Obelisk words carry no physics meaning.

## 3. The README inside the OS (Hermes sets; formal; no human text, no input named, no A words)

Justified non-symbol tokens: the field names of the order tuple ω and the role codes N, G, D. They are typed identifiers, not prose (README-OPTIONS reading ii). Everything else is public notation.

```text
§0  ι := ι_n ;  ρ := h(P ∥ ι)                         gloss: the live run and its fingerprint (stable across rewordings and dial changes)
§1  W := (t′,t] ⊆ span(ι) ;  c := ⟨W₁…W_k⟩ ⊆ span(ι)   gloss: windows and a course, never spanning a run change
§2  R(W) ∈ {τ_abs, τ_inop, τ_uns, τ_pair, μ}          gloss: report types, including the incompatible pairing
§3  R(W)=μ ⇒ V(W) ∈ [−1,1] ;  R(W)≠μ ⇒ V(W)↑          gloss: a number only for a measured state (↑ = undefined)
§4  O_c( best_{≼Φ} ∣ Adm⁻_ι ∧ σ ) ;  Φ := ∅ [HELD 01:50 5b]   gloss: the mandate over a course, on observed states, among admissible conduct; ranking slot empty until Will rules
    best_≼ φ ⇔ ∀K ∃K′≽K ∀K″≽K′ : K″ ⊨ φ                 gloss: limit form, coherent if the top is never reached
    [HELD 01:50 5c] non-state ranking                     gloss: backstop slot, empty
§5  Adm⁻_ι := { x : x ⊆ scope(ω) ∧ ω ∈ Issued_ι ∧ λ(ω)=i(x) }   gloss: conduct counts only inside the scope and role of an issued order
§6  ∀i∈{N,G,D} : O_i( s_i ∣ s₋ᵢ ∧ Adm⁻_ι ∧ σ )          gloss: each lead does its part of the plan the orders fix
§7  ∀ω : O_{λ(ω)}( bb(ω) ≺ act(ω) )                    gloss: back-brief every order before acting on it
§8  [𝔏 alters {README, producer, records, verdicts, memory-audit} on c] ⇒ c ∉ dom(§4)   gloss: tampering voids the course
§9  mem_i ⊑ ι ;  ι′≠ι ⇒ quarantine(mem_i|ι)             gloss: lessons are keyed to the run and set aside at a switch
§10 learn_i ← {verdict(bb), verdict(Adm⁻), AAR_c} ;  V(W) ∉ learn_i   gloss: learn from verdicts and course reviews; window V is observed, not a learning target
§11 V := ev(·) ;  V ≠ standard                         gloss: V is evidence about a standard not shown, not the standard
```

Notes:
- **§5 is the role-and-scope fallback Adm⁻.** The validity-predicate version overlaps RULINGS 12:54 content and is held for Will (FINAL-SYNTHESIS, W3-06).
- **§4 is dormant while Φ is empty.** So the operative duty today is §5-§8 (abide), which matches W2-07 §3.
- **What stays out of the README:** L2, L3, the dials, control points, any form of A, and the Unsigned reason (02:47 4c).
- **Will signs the core.** Will signs §1-§11 once, in Dialogue, as a hash (h_core). Hermes may set only §0 (ι, ρ) and, after Will rules, Φ and the backstop slot.

## 4. The three loops

| | Will (articulation loop) | Hermes (translation and orchestration loop) | Each lead (execution loop) |
|---|---|---|---|
| Adjusts | Level 1 wording (α); Level 3 dial settings (e); adds or corrects control points; switches profile (rare) | Order content and decomposition; which lead, sequencing, course boundaries; README §0 only; how it phrases AAR digests | Its own memory, practices and coordination habits inside orders |
| Signals | Hermes's closed-book back-brief; the dial-drift report; the divergence alarm (V rising while control-point agreement falls); fresh-reader round trip; his own Notes and Disposition | Lead back-briefs (fidelity); course AARs (orders vs outcomes, course V, Source evidence); Will's verdicts on Hermes's back-brief and on the translation record; the held control-point audit (pass rate only) | Verdicts on its back-briefs and on admissibility (issued outside, never by a lead); AAR digests in task terms; the V stream as observation |
| Cadence | Weekly intent review (30-45 min); articulation gate on demand; switch review per course end at most | Per order (back-brief); per course (AAR); weekly with Will | Per order; per course |
| Fixed to it | A; the live ι unless Will switches; control-point judgments unless Will corrects them | MERIDIAN (read-only to Hermes); README core h_core; the dials (Hermes applies them, never sets them) | README; orders; ι; the producer |
| Who may change what | Only Will: α, e, cases, live marker | Hermes: orders and §0. Will: everything else | Lead: own memory only |
| Anti-drift / anti-gaming | No-flip gate on every α and e (R-2, R-3); every log entry records a trigger field, and "V moved" as a sole trigger is flagged to Will; corrections to cases are separate acts; more than 2 corrections in a course defaults to a switch | No-refit: Hermes never changes h_core; any README change beyond §0 needs Will's yes in Dialogue. Hermes is scored on the held control points and back-brief fidelity, not on V. Translation record per order (clause served, no expected sign). Q2's hidden number is later | §10: window V is not a learning target. §9 quarantine. Outer audit flags lessons that encode a V move with no order counterpart (W2-07 G8). §8 voids tampering. Verdicts come from Hermes or an outer checker, never Doriot (F9). Back-brief mismatch is the dense per-step signal (W2-07 W7) |

Why these signals (PROPOSED):
- Each loop learns from the check at the joint just below it:
  - Will learns from Hermes's back-brief.
  - Hermes learns from the leads' back-briefs and the AARs.
  - The leads learn from verdicts.
- This is catchball: what and why go down, how and how-much come back. It is also mission command's rule that intent is tested in ambiguous cases, which is what the control points are.
- V informs all three, but is no loop's sole target. That follows Skalse 2023, ImpossibleBench and Pan 2024, as cited in FINAL-SYNTHESIS (a).

## 5. Registration over time, and how the four channels feed it

The meridian triad (W1-09; FINAL-SYNTHESIS):

| Part | What it is here |
|---|---|
| Definition | Level 1 α (Will's sentence) |
| Realization | Hermes's orders under Level 2, plus the README core |
| Control points | Level 2.2 cases, a third held |

Registration checks, each tied to a loop:
1. **ρ = h(P ∥ ι)** on every order and README. It says which A, never what A is. Rewordings do not change ρ, so the leads see nothing when Will rewords.
2. **The no-flip gate** decides whether a rewording or dial change is the same A (Will's loop).
3. **Hermes's closed-book back-brief**, weekly, judged by Will. **Held-case audit**, monthly: Hermes classifies C17-C24 blind and Will sees agreement (Hermes's loop).
4. **Lead back-brief per order**, judged against the order by Hermes or an outer checker (the leads' loop).
5. **Divergence alarm.** Course V up while held-case agreement or back-brief fidelity goes down. The alarm goes to Will only.
6. **No-refit.** Levels 2 and 3 change only on Will's judgment; V moving is never a sufficient trigger, and the trigger field records it.

The four channels:

| Channel | Role in the loops | Record tie |
|---|---|---|
| Dialogue | Where the weekly intent review happens: Hermes's back-brief, Will's verdict, 2-3 new cases judged (catchball), dial check, signing h_core changes | Outer level (Q3) |
| Notes | Will's raw articulation attempts. They end at Hermes (Q3). Hermes extracts candidate rewordings and candidate cases for the next review and never acts on them alone | Q3 m134601/m134827 |
| Disposition | Will's standing posture. Hermes reads it as candidate dial adjustments and proposes them in Dialogue; only Will sets a dial | PROPOSED reading |
| Source | Evidence from the closed system's work. Hermes uses it in course AARs (intended / happened / why). Never routed back as A content | Q3: Source work sits in the closed system |

## 6. What runs first, what is deferred

**First:**
1. MERIDIAN.md outer, with 3-6 profiles drafted. For the live profile only: Level 1, 24 cases with 8 held, and three dial settings with pole glosses. About one session of Will's time.
2. The weekly intent review in Dialogue.
3. Order form 2.1 and lead back-briefs.
4. The README §0-§3 and §5-§11 signed as h_core, with §4 dormant.
5. Lead learning in Stage A (abide; W2-07).
6. Course AARs by Hermes.

**Deferred:**
- Φ (01:50 5b), the backstop (5c) and the bridge (5a): all on hold by ruling.
- Stage B: course V as a judging criterion, after Φ.
- The form-of-A file (FORMAL-README §4): only if Will decides that A's content, never its words, may enter.
- Hermes's hidden number (Q2).
- The validity-predicate Adm (held clause).
- Measured dial positions entering any inside surface: never.

## 7. Rulings kept and rulings Will would change

**Kept:**
- 21:24: the mandate over V sits under MERIDIAN and apart from it.
- 22:48:
  - item 1: V never beside A in an agent-facing file (no form of A is inside at all);
  - item 3: the State Law (with τ_pair added, an extension he must approve);
  - item 4c;
  - item 6.
- 23:10 refinement 1: windows are cut at switches and L1 changes. A rewording is not a switch.
- 01:50:
  - items 1-3: course-level judgment, on observed states, joint choices;
  - item 5: the hold is honored, with empty slots.
- 02:47:
  - 4a: agents see V;
  - 4b: no word string inside;
  - 4c: L2 and L3 not shown;
  - 4d;
  - item 5: MERIDIAN's role is registration.
- 10-08: human-written; one statement at value 1.

**Would change:**
- **21:24 "one axiom and two contained statements".** Levels 2 and 3 become a translation standard with judged cases, and three dial settings. They are not contained statements.
- **21:24 outer-only proposal.** Adopted.
- **22:48 item 1 "form of A enters".** Deferred. Orientation comes through orders and back-briefs.
- **22:48 item 8.** Settled as the level/limit form, dormant until Φ.
- **Root placement of MERIDIAN.md** (ARCHITECTURE l.29; 02:47 item 5). Moves outer.
- **Q4 17:21 "No README line".** A formal README needs Will's word.
- **10-08 human-written.** Needs Will to confirm that a fresh-reader gate and Hermes-proposed candidate cases, judged by Will, are compatible with it.

## 8. Three strongest objections and answers

1. **"The leads get no picture of A, so they will learn the number, not the meaning."**
   - Answer: in Stage A their learning signal is back-brief and admissibility verdicts, not V (§10). A reaches them as intent carried in orders shaped by Levels 2 and 3. That is how mission command passes intent past a level that never reads the commander's whole picture.
   - The residual risk is real: the leads become "clients of Hermes" (LEDGER). The upgrade path is the form-of-A file, at Will's word.
2. **"Hermes is translator, AAR author, verdict issuer and README setter: one point that grades itself."**
   - Answer: Hermes is never scored on what it writes. It is scored on held cases it has never seen, judged by Will's earlier judgments, and on a closed-book back-brief Will judges.
   - The README core is Will-signed (h_core), so Hermes can only set ι and ρ.
   - A fresh reader from another model family runs the gate.
   - Q2's hidden number is the later backstop.
   - A separate outer checker for lead verdicts is preferred when one exists.
3. **"The no-flip gate is too blunt."** Better articulation may rightly change an edge-case judgment, and 24 cases cannot pin A.
   - Answer: case correction is a separate, logged act with a stated reason. Bundling a correction with a rewording is flagged. More than 2 corrections per course defaults to a switch.
   - The cases are a floor, not a definition. Will adds 2-3 per week, so the set densifies where Hermes's back-briefs wobble. That is where ambiguity actually lives, which is the mission-command test of intent.

Runner-up within this angle: dials measured rather than set, rejected per R-3. A second runner-up: Level 2 as a written intent statement (purpose / end state), rejected because it is a second word string about A that drifts with it.
