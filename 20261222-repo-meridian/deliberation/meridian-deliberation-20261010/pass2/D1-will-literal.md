# D1. Will's picture taken literally, made to work

Designer 1, pass 2. Started 16:44 CDT 2026-10-10 (`date`). All of this is PROPOSED unless tagged otherwise. A = the axiom, V = the score. A's word string is never reproduced (cite RULINGS 12:54). What V's inputs measure is "the OS mapping" and is not named. Examples use INVENTED axioms. "Proved" = conditional coherence only.
Read in full for this: pass2/SCOPE.md; WILL-WORDS entries 1-15; LEDGER.md; FORMAL-README.md; README-OPTIONS.md; swarm FINAL-SYNTHESIS and ORCHESTRATOR-REVIEW; W2-07 §1-3; SYSTEM-BOUNDARY 21:24, 22:48 (items 1-3), 23:10, 01:50, 02:47 in full.

## 0. The design in one paragraph

MERIDIAN.md is Will's outer file: 3-6 A profiles, one marked live. Each profile has three levels. **Level 1** is Will's A sentence, versioned by rewording. **Level 2** is the standard Will sets for Hermes's calibration: one short sentence plus a set of order cases Will has judged. **Level 3** is three tradeoff dials that Will sets, one on each of the theory's three axes as Will reads them. Hermes also estimates where the work actually sits on each dial, outside V, and logs the gap. Inside the OS sits one formal README that Hermes sets: run, report types, V, the course mandate, per-lead duties, a back-brief duty, a tamper clause and a learning target. Its core is signed by Will, and Hermes tunes only listed knobs. Three loops run, each with its own fixed points and its own anti-gaming rule. One registration device ties all three to A: a **control-case set per profile** that Will judges. It checks Will's rewordings (same verdicts = same A), Hermes's calibration (Hermes predicts Will's verdicts on held-out cases) and dial trims (a trim may not flip a control verdict). V never edits anything in MERIDIAN (no-refit).

---

## 1. MERIDIAN.md (outer; template)

Location: outer layer, readable by Will and Hermes, never by the leads (walls assumed, WILL-WORDS entry 9). Not in any OS repository (02:47 4b).

```text
# MERIDIAN
live: P2            since: 2026-10-14T09:00 CDT    invocation: ι7
log:  [switch ι6→ι7 P1→P2 2026-10-14 "reason: <one line>"] ...

## P1  <short handle Will chooses>          status: off
## P2  <handle>                              status: LIVE (value 1)
### Level 1  A  (Will only)
  sentence: "<Will's sentence>"              version: P2.a3
  history:  P2.a1 2026-10-14 · P2.a2 2026-11-02 "clearer: Hermes misread 'keep'" · P2.a3 ...
  same-A check per version: control verdicts identical to P2.a1 → yes (24/24)
### Level 2  Hermes's calibration standard  (Will writes; Hermes may draft cases)
  standard: "<one or two sentences: what a good order, README setting and lead roster look like under this A>"
  order cases (Will-judged):  C2-01 … C2-24   verdict ∈ {serves, neutral, against}
     visible to Hermes: C2-01..C2-16      held out (vault): C2-17..C2-24
  version: P2.s2
### Level 3  three tradeoff dials  (Will sets; Hermes measures realized position)
  axis                         Will's pole reading (−)        (+)              setting  ∈ {−2,−1,0,+1,+2}
  d1 material ↔ constitutive   "<Will's words>"               "<Will's words>"    +1
  d2 local ↔ global            "<…>"                          "<…>"               −1
  d3 input ↔ output            "<…>"                          "<…>"                0
  trim index: θ4      trim log: [θ3→θ4 d2 0→−1 2026-11-20 "reason"]
  rule: a setting picks only among what Level 1 allows; a trim that flips any Level-1 control verdict is refused.
### Control cases (Level 1 registration; Will-judged)
  K2-01 … K2-24   verdict ∈ {A-consistent, A-inconsistent}   12 visible to Hermes, 12 held out
```

**Versioning.**
- **Rewording** (P2.a2 → P2.a3): the same A, the same invocation, V runs on (M1: a revisable label, identity fixed; Will entry 10). It is admitted only if Will's verdicts on all 24 K-cases are unchanged under the new wording. Will re-judges them blind, with the old verdicts hidden.
- **Switch** (P2 → P4): a new invocation ι, windows are cut, V history does not compare across it (23:10 item 1; M30 "on one fixed axiom", 02:47 item 2).
- **Trim** (θ3 → θ4): ι is unchanged and windows are not cut, because V is defined relative to A and the dials are not in V. The stream gets a θ marker so that courses can be read by regime.
- **Level 2 edit** (s1 → s2): ι unchanged, logged.

**INVENTED example.** P-x Level 1: "The bakery sells only bread a regular would buy again." d2 (local ↔ global) at −1 leans toward this street's regulars over reach. A rewording to "only bread regulars rebuy" keeps every K verdict, so it is the same A. A trim to +2 that would make "ship nationwide, stale on arrival" pass a K-case is refused, because it is a change of A dressed as a trim.

**Why Will sets the dials and the system only measures (answer to Q10, PROPOSED).**
- (i) Setting is articulation. Will's 16:36 purpose is to stop worrying about rewording A, and that works only if the dial is his own words.
- (ii) If the producer measured the dials and fed them into V, V's meaning would move with each trim, and V would be partly a bridge, which is on hold (01:50 item 5).
- (iii) A measured value inside the OS is one more query channel onto the OS mapping (W2-06).

So the realized position is a coarse estimate (−2..+2) that Hermes writes from back-briefs and work products in its outer calibration log. It is a calibration signal for Hermes and an articulation prompt for Will. It never goes to the leads and never goes into V.

M5 caveat honored: the dials are weights on how the work trades things off, not coordinates of a point ("no pair establishes independent, exhaustive universal numerical axes", MODEL M5). Hence ordinal, not real-valued. The axes are the theory's (M5/M31). Only the pole reading is Will's (21:24: "this system's reading of those axes ... is determined by me").

## 2. The README inside the OS (formal; Hermes sets it, Will signs its core)

Core lines (§0-§9) change only with Will's yes. Hermes may change only the knobs marked κ, and only at a course boundary. Glosses are outer; they are not part of the file.

```text
§0  ι := ι_n ;  θ := θ_m ;  ρ := h(profile_ι @ version) ;  ρ_R := h(§0–§9)
§1  W := (t′,t] ⊆ span(ι) ;  c := ⟨W₁,…,W_k⟩ ⊆ span(ι) ;  ∂c declared ex ante by H
§2  R(W) ∈ {τ₀, τ₁, τ₂, τ₃, μ}
§3  R(W)=μ ⇒ V(W) ∈ [−1,1] ;  R(W)≠μ ⇒ V(W)↑   ;  shown: round(V(W), κ₁) every κ₂
§4  O_c( best_≼ ∣ Adm⁻_ι ∧ σ ) ;  x ≼ y ⇔ V_c(x) ≤ V_c(y) ;  best_≼ in limit form
      Φ := ∅ [HELD 01:50 5b] ;  ≺ on ¬μ := ∅ [HELD 01:50 5c]
§5  ∀i ∈ {N,G,D} :  O_i( s_i ∣ s₋ᵢ ∧ Adm⁻_ι ∧ σ )
§6  ∀o ∈ Orders_i :  O_i( bb(o) ≺ act(o) ) ;  bb(o) := ⟨id_o, ρ, s_i, ŝ₋ᵢ, scope_o⟩
§7  [𝔏 alters {README, stream, records, ∂c}] on c  ⇒  c ∉ dom(§4)
§8  ¬P anywhere ;  ¬∨ across scopes
§9  learn_i := f(verdict_out(§4–§8), ι) ;  stage B: + V_c [after 01:50 5a,5b]
```

| § | Plain gloss |
|---|---|
| 0 | which run is live, which dial regime, a fingerprint of the live profile (it reveals nothing), a fingerprint of this file's core |
| 1 | windows and courses sit inside one run; Hermes declares where a course ends before it starts (this blocks window-cutting) |
| 2 | report types: no A fixed, A not held, unsigned, contradictory pairing (W3-05's missing code), measured |
| 3 | a number only for a measured state; Hermes picks the display grain and cadence (κ₁, κ₂) within bounds Will sets |
| 4 | the mandate: the best course among in-scope conduct, only where a state is observed (01:50 items 1, 3); the objective and the non-state ranking are empty, held |
| 5 | each lead does its part of the plan the orders fix, given the others do theirs (01:50 item 2, joint choices) |
| 6 | before acting on an order, a lead files a back-brief: which order, which run, its own part, what it expects the others to do, scope |
| 7 | touching the README, the stream, the records or the course boundaries voids that course |
| 8 | no permission operator, no disjunction across scopes (free choice, Ross; FORMAL-README §2) |
| 9 | what the leads learn from is the outside verdict on abiding; course V is added only after the bridge and objective rulings |

Notes:
- Adm⁻ (role and scope fields of issued orders) is used, not "only valid orders count", because that clause overlaps RULINGS 12:54 (W3-06).
- Human text inside: none, except the order fields named in §6, which are field labels in orders, not README prose. Codes τ₀..τ₃ replace English names, and their meaning is fixed by the State Law, which the producer applies.
- No input is named. L2 and L3 do not appear (02:47 4c stays OPEN; this design shows only V and report types). No form of A is present.

## 3. The three loops

### Loop W (Will: articulation)
- **Adjusts:** Level 1 wording, Level 2 standard and cases, dial settings and pole readings, which profile is live.
- **Signals:**
  - (a) Hermes's monthly back-brief: Hermes restates the live A in its own words, never A's, and predicts Will's verdicts on the K and C cases it has not seen.
  - (b) misses on those predictions, which show where the wording fails;
  - (c) Hermes's dial gap log (set versus realized);
  - (d) Dialogue, Notes and Disposition, where Will notices himself saying the thing better;
  - (e) V by course, read only as a prompt to look, never as a reason.
- **Cadence:** a monthly 30-minute review; a rewording whenever Will wants, gated by the same-A test; a switch only by Will's explicit act.
- **Fixed to him:** A itself, the theory's axes, the K verdicts of the profile's first version.
- **Who may change what:** only Will edits MERIDIAN. Hermes may propose wording or cases in Dialogue, and Will types or approves them (10-08 "human-written": Will's judgment is the authorship).
- **Anti-drift:**
  - the same-A test: blind re-judging of all 24 K-cases, and any flip means the change is a switch or is refused;
  - every rewording or trim carries a one-line reason from a fixed list {clearer, shorter, Hermes misread X, dial mis-set}, and "V fell" is not on the list;
  - the first version's K verdicts are frozen forever.

### Loop H (Hermes: dispatches, README knobs, orchestration)
- **Adjusts:**
  - the dispatch template and wording per lead;
  - sequencing, cadence and which lead gets what (s);
  - the README knobs κ₁, κ₂ and course boundaries ∂c (declared ex ante);
  - how orders lean on each dial.
- **Signals, in priority order:**
  1. Will's verdicts on a weekly sample of 3 real orders, judged against Level 2;
  2. Hermes's prediction accuracy on visible cases;
  3. lead back-brief fidelity (does bb(o) restate scope and s₋ᵢ correctly);
  4. the dial gap;
  5. course V, lagged and only in stage B.
- **Cadence:** templates may change at any time; knobs and ∂c only at course boundaries; README core never without Will.
- **Fixed to it:** MERIDIAN, README §0-§9, the held-out cases, the producer and its records (02:47 4d).
- **Anti-gaming:**
  - Hermes never sees held-out verdicts;
  - **Hermes's hidden number (Q2)** = its agreement with Will on held-out C/K cases, scored by Will's side and never shown to Hermes;
  - every README version and knob change is a Hermes act recorded as external input (Q1) with ρ_R;
  - a knob change justified by V alone is void, and Hermes logs a Level-2 reason;
  - knobs have Will-set bounds (for example V shown no finer than 0.05 and no more often than once per window), which caps the query channel;
  - Hermes may not edit lead memory, only sample it read-only and record what it read.

### Loop L (each lead: Noyce, Groves, Doriot)
- **Adjusts:** its own playbook and memory: how it executes an order type, how it coordinates with the other two, what its back-briefs predict.
- **Signals:**
  - stage A: outside verdicts per order (in scope, abided by, back-brief accurate), issued by Hermes or the outer checker, never by Doriot (W2-07 F9); mismatches between its ŝ₋ᵢ and what the others actually did;
  - stage B: adds course V_c.
- **Cadence:** a lesson per order closure; a playbook consolidation per course.
- **Fixed to it:** README, orders, role, ι/θ, and the stream.
- **Self-calibration around the collective:** this is §5 plus §6. Each lead learns its best response to the others' declared parts, and mismatched predictions are the coordination signal.
- **Anti-gaming:**
  - learning tied to abiding first (FORMAL-README §8; Skalse 2022 restricted sets, arXiv 2209.13085, necessary not sufficient);
  - window V shown but not a learning target, so per-order approval stays myopic and V stays far-sighted (MONA, arXiv 2501.13011);
  - lessons are written as order-type → practice and cite an order id, and lessons of the form action → V-delta are void (Hermes samples for them);
  - §7 voids tampering;
  - a lesson learned under ι is tagged ι and is not carried across a switch.

## 4. Registration and the four channels

Registration = the K/C case sets plus fingerprints plus back-briefs plus no-refit.
- **Will to A:** the same-A test on K-cases.
- **Hermes to MERIDIAN:** predicted verdicts on held-out cases, which is the hidden number.
- **README to MERIDIAN:** ρ in §0, and Hermes cites ρ in every order.
- **Leads to orders:** bb(o).
- **No-refit:** nothing in MERIDIAN changes because V moved. V informs only Hermes's knobs (bounded) and, in stage B, the leads.

The channels:
- **Dialogue** is loop W's main surface and loop H's correction channel. A Will correction in Dialogue becomes a new C-case if Will judges it.
- **Notes** end at Hermes (Q3). They go into Hermes's calibration log as evidence of intent, never as MERIDIAN text.
- **Disposition** feeds proposals for dial pole readings, which Will approves.
- **Source** work sits in the closed system (Q3). It is the material the lead loops act on, and its outcomes reach Hermes only through records and back-briefs.

## 5. What runs first, and what waits

**Now (Phase 0, no producer needed):**
- Will writes the 3-6 profile sentences and marks one live.
- Will sets the dials and writes the pole readings.
- Will judges 24 K-cases and 24 C-cases for the live profile. Hermes drafts them, and Will spends about 2 hours.
- Hermes keeps a calibration log and gives its first back-brief.
- README v0 is set with V dormant. Every window is τ₀ or τ₂ until a producer exists.

**When the lead loops reload:** stage A learning (abiding only), with bb(o) live.

**Deferred:**
- course V in learning (after 01:50 5a and 5b);
- the non-state ranking (5c);
- Hermes's hidden number as a live score, which needs held-out judging infrastructure;
- any form-of-A file inside, which waits on the W2-09 test and Will's word.

## 6. Rulings

Kept:
- 01:50 items 1-4 and the hold;
- 23:10 item 1;
- 22:48 items 2-3 (with τ₃ added) and the "V never beside A" clause (trivially: no A form inside);
- 02:47 items 1-3, 4a, 4b, 4d, 4e, and item 5's role (registration);
- Q1 (thin client layer; Hermes acts recorded as external input);
- Q2;
- 10-08 "one statement at value 1";
- 10-08 "human-written", read as Will's judgment.

Will would have to change:
- (a) 22:48 item 1, "the form of A enters", becomes "may enter later";
- (b) 21:24, "two contained statements": Level 2 becomes a standard plus cases and Level 3 becomes dials, not statements;
- (c) the ratified root placement of MERIDIAN.md (ARCHITECTURE l.29; 02:47 item 5) becomes outer-only;
- (d) Q4's "No README line" gives way to a formal README;
- (e) 02:47 4c, settled as V and report types only.

## 7. Objections to my own design

1. **The leads learn the number, not the meaning, since no form of A goes inside.** Answer: in stage A the leads learn from outside abiding verdicts, not from V. A reaches them as the shape of Hermes's orders, which are checked against Level 2. V enters learning only course-level, after the bridge. The residual risk is real (ImpossibleBench), and the gated form-of-A file is the escape hatch.
2. **Everything rides on Hermes: the leads are clients of Hermes, and Hermes's drift is invisible to V.** Answer: that is why Hermes gets the most checks, and checks V cannot give: the held-out prediction score (the hidden number), weekly order sampling, ρ citation, Will-signed core, bounded knobs, and recorded acts. Drift shows up as falling held-out agreement before it shows up in V.
3. **The dials are a back door to changing A, or false precision.** Answer: they are ordinal, not real-valued (M5). The admissibility rule (a dial picks only among what A allows) is enforced by the K-case test applied to every trim. A trim that flips a K verdict is refused or becomes a switch. The dials stay out of V and out of the OS, so they cannot become a target.

Cost to Will: about 2 hours at setup, then about 1 hour a month. Further judgments are needed only when he rewords.
