# Formal companion pages: passages moved out on 14 November 2026

> **History, not current.** As these pages stood on 2026-11-14 at `5ad45be9`; moved out by TC-047 (tracker #233) under W-105 and Will's direction of 2026-11-14 (ledger `dec-20261114-b7231f99-msg-9637`). The current statement is [theory/current.md](../current.md) and the approved text, [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md).

Agent-written header (alpha-trion subagent of the head session `b7231f99`). Each passage below is copied word for word from the page named, under the heading it came from; only links to files in the same folder as that page were given the folder (`../formalization/`) so that they still resolve from here, and headings inside a passage were moved two levels down so that they sit under its heading. Formulas stand as they stood; this file is not a carrier of the formula guard. The change record is [TC-047](../changes/TC-047-formal-pages-state-the-current-model.md); the script that moved them is `records/runs/20261114-formal-pages/tools/apply.py`.

## GAPS.md

### Everything above "Open in the approved text": the status paragraph, the table and every gap's section, as they stood

**Status (2026-11-14, [TC-045](../changes/TC-045-carriers-restate-the-approved-text.md)): every gap in the table below is RULED, not ratified (G26 by its install, G29 by Will's placement), or closed without a choice (G28), as its Answer column says.** Later rulings that change an answer are noted in the gap's section, with the ruling cited; questions the approved text leaves open today are listed in the last section, "Open in the approved text". *History:* this line read "G01–G03, G05, G06, G11, G12, G14, G04, G13, G16 and G27 RULED; G28 closed without a choice (Will, 2026-10-11). All others OPEN.", written before the other answers were in. Each gap is a point where formalizing needs a choice that no ruling supplies. Each goes to Will as one plain-English question, one at a time, with a recommendation. A recommendation is PROPOSED. It becomes a ruling only on Will's words. Nothing is filled silently. Until a gap is answered, the formal files carry the recommended option labelled ADDED, or carry both options.

**Order:** the State Law first, because the central theorem ("every window gets exactly one verdict") cannot be proved without it. Then the quantities, then the geometry.

| ID | Gap | Recommendation | Asked | Answer |
|---|---|---|---|---|
| G01 | A fixed, L1 = 0 on the window, but L2 known and positive: no report type fits. | Make it the mirror incompatible pairing. | **2026-10-11 (Q1)** | Will: "If L2 is known and positive, then there must exist a corresponding A such that L1 = 1. I'm not sure what the question is here?" Q1a reading confirmed: "yes". **RULED.** |
| G02 | The incompatible pairing has no report type. Is it invalid input, or a fourth report? | Invalid input, rejected before any verdict. | **2026-10-11 (Q2)** | Will asked back (verbatim): "if L1 = 1 and L2 = 0, then definitionally, the prerequisite for L1 being operative is not met. is this true?" Answered; Q2 re-put. Will: "yes, 'If L1 = 1 and L2 = 0 are both reported, they can't both be true, so one of the two observations is wrong.' i suppose that means option 1". **RULED (option 1; qualification "i suppose" preserved).** |
| G03 | V ∈ [−1, 1] needs L2 ≤ 1, and no ruling bounds L2 above. | L2 ∈ (0, 1] while operative. | **2026-10-11 (Q3)** | Will: "your recommendation is correct." **RULED.** |
| G12 | Sign: is L3 positive when the residual volume shrinks or when it grows? | Positive when it shrinks (the gap closes). | **2026-10-11 (Q4)** | Will (verbatim): "alright. i'm still unsure why this is up for discussion. the only way for L3 to literally have a reading under this definition is for time to not be still. is this true?" "alright" is not taken as a ruling; answered and re-put as Q4a. Will then asked: "in the simplest terms, it is the difference in volume between the state space and the axiomatic domain space. true?" Answered; Q4a re-put in those terms. Will: "if the space has shrunk, that would imply a positive reading of L3." **RULED.** |
| G11 | Required properties of the normalization. | Zero only at zero change, sign-preserving, monotone. Formula still open. | **2026-10-11 (Q5)** | Will proposed a cylinder boundary (verbatim under G11). Reading and status question sent as Q5a. Will: "your recommendation is correct". **RULED.** |
| G16 | Which records make L3 readable? | Exactly the records at t′ and at t. | **2026-10-11 (Q6)** | Will: "recommended". **RULED.** |
| G05 | Do "A fixed" and "L1 = 1 throughout" include the start time t′? | As written: over (t′, t]. The record at t′ is the starting record. | **2026-10-11 (Q7)** | Will: "1". **RULED.** |
| G06 | What is an invocation? | A stretch of time with at most one fixed A. | **2026-10-11 (Q8)** | Will: "yes, 1". **RULED.** |
| G14 | What is L2 a function of? | The window, supplied as a value per window. Each application declares how. | **2026-10-11 (Q9)** | Will clarified L2's meaning and proposed "agents" (see G27); asked what needs deciding. Q9 narrowed and re-put. Will: "Yeah, receive." **RULED.** |
| G13 | Is a record's residual volume the true one? | Readings use the records. Accuracy is the application's matter. | **2026-10-11 (Q11)** | Will: "yeah 1 is correct". **RULED.** |
| G04 | What time is mathematically. | Any ordered line of instants; the real line as the standard example. | **2026-10-11 (Q12)** | Will: "i think the general theory should be independent of \"time\" itself. it should be moments, so yes, 1 is correct." **RULED.** |
| G07 | What an expression is mathematically. | A point outside the cone, with coordinates on the three axes. | **2026-10-11 (Q13)** | Will reframed: content occupies, expression is "how" (verbatim under G07). Assessed; re-put as Q13a. Will then reconsidered agents (G27). Q10b answered "yes"; Q13a re-put without "an agent's". Will: "yes". **RULED.** |
| G08 | How the residual space is fixed by the aggregate expression. | Residual space = state space minus the cone; how the state space is built from the points stays open (§12). | **2026-10-11 (Q14)** | Will: "yes". **RULED.** |
| G09 | How local/global and input/output sit in the cone's geometry. | Direction around the axis carries the local/global and input/output meaning; distance from the axis carries departure from the surface. | **2026-10-11 (Q15)** | Will: "1 is correct". **RULED.** |
| G10 | The cone's dimensions. | Unit height, 45° sides, the same for every A (older record M5). | **2026-10-11 (Q16)** | Will: "yes, the perfect angles have some meaning. i don't know what that meaning is yet. Maybe Pythagorus knew. so, yes, your rec is correct". **RULED.** |
| G18 | Is height a number or only an order? | A geometric number in the reference cone; only its order carries the axis meaning. | **2026-10-11 (Q17)** | Will challenged: "i think in order for it to scale, the scale needs to carry meaning and be a true scale. it is a separate matter of where the expressions end up mapping to that scale. prove me wrong". Recommendation withdrawn; Will is right (see G18). Re-put as Q17a. Will: "yes". **RULED.** |
| G21 | What a state contains. | The expressions present at that moment, each with its point. | **2026-10-11 (Q19)** | Will: "yes. whether the agents can be thought of as present across moments is sort of an empirical question, right?" **RULED.** Follow-up answered: yes, empirical. |
| G24 | Should "compatibility is not entailment" be stated inside the logic? | Revised: keep S31 as a discipline outside the logic (see G24). | **2026-10-11 (Q20)** | Will: "what is a \"statement\"???" Explained; recommendation changed; re-put as Q20a. Will then proposed a geometric criterion for compatibility (verbatim under G24); phrasing drafted; structure question Q20b put. Will checked L2 consistency, then answered Q20b "yes" (**RULED**). The full phrasing was put as Q20c. Will: "yes". **RULED** (six lines). |
| G25 | Can the residual volume reach zero? | Leave it open. No axiom either way; record "approached, never reached" as a named open hypothesis. | **2026-10-11 (Q21)** | Will: "1, no rule either way. my hypothesis is that the surface is an asymptotic limit". **RULED.** |
| G26 | Install Lean (a download). | Install elan + Lean + Mathlib, user-local, pinned to the older project's versions. | **2026-10-11 (Q22)** | Will: "yes". **APPROVED**: user-local install of elan, Lean 4 v4.34.0 and the matching Mathlib. |
| G29 | Are direction around the axis and distance from it also true scales? | Yes, by the same argument as G18: both enter volumes. The four poles sit a quarter-turn apart. | **2026-10-11 (Q18)** | Will: "yes". **RULED** (the quarter-turn placement is Will's choice; no claim of independence). |
| G28 | Can L1 switch infinitely often in a finite stretch? "Cut at every change" needs switches to be separable. | No choice needed: the State Law works window by window. Only the theorem "windows cover every moment" needs finitely many switches, so it is stated with that as its condition. | — | **Closed without a ruling** (reported to Will 2026-10-11; reopen on objection). |
| G27 | Will's proposal: "agents" as the general word for the units of content. | Add a node for units of content, provisionally named "agent". | **2026-10-11 (Q10)** | Will: "yeah this checks out. and yes i believe there should be an agent node. can you think of a better word…" **Node RULED.** Q10a: "agent it is". **Name RULED.** Revised by Q10b ("yes"): agents are clusters of content. **RULED.** *History since W-054 and W-105:* an agent is whatever drives what is expressed across cells toward a target pattern, not a cluster (see the G27 section). |

---

#### G01: one State Law case gets no report (RULED 2026-10-11)

**The case.** A is fixed and the window is cut so that L1 is constant on it. L1 = 0 throughout the window, yet L2(W) is known and positive.

**Why no report fits:**
- A reading needs L1 = 1.
- Unsigned needs L1 = 1.
- Inoperative needs "L2(W) not known to be positive", and here it is known positive.
- Absent needs no A.

**Why it matters.** Without a verdict for this case, "every window gets exactly one verdict" is false, so it cannot be proved in Lean.

**Sources.**
- S28 item 3 rules one direction: "While A is operative, L2 > 0. L1 = 1 with a known L2 = 0 is an incompatible pairing: no reading."
- Will, 2026-09-22 (row L2R2872, message 1552013991704928371), older record: "for L1 to be nonzero L2 also must be nonzero. and vice versa." The "vice versa" is this case.

**Options.**
1. **Recommended.** L1 = 0 with a known positive L2 is also an incompatible pairing, with no reading. Together with S28: wherever L2 is known, L1 = 1 exactly when L2 > 0. The Inoperative line then needs no change, since its L2 clause is automatically met.
2. Count it as Inoperative. This drops "L2(W) not known to be positive" from Inoperative, which changes S42's wording.
3. Add a fifth report type.

**Will's answer (2026-10-11, verbatim):** "If L2 is known and positive, then there must exist a corresponding A such that L1 = 1. I'm not sure what the question is here?"

**Reading sent back as Q1a; Will answered "yes" (2026-10-11). RULED, not ratified:** L2 is always L2 *of* an A, because it is the expression of the state of the content filling the space that A defines. So a known positive L2 means its A is operative. If a window's A has L1 = 0 while a positive L2 is attached to that window, the L2 belongs to some other A: it was attributed to the wrong space. For this window the pairing is incompatible, with no reading. Formally: ∀ W, L2(W) = some x ∧ x > 0 → L1 = 1 on W, for the window's A. This is option 1, with Will's reason. "Corresponding A" means the window's own A.

**Effect on the formal files:** Incompatible(W) ⇔ (L1 = 1 on W ∧ L2(W) = 0) ∨ (L1 = 0 on W ∧ L2(W) > 0). Wherever L2 is known, L1 = 1 exactly when L2 > 0. The State Law's wording is unchanged; this adds the missing direction.

#### G02: what the incompatible pairing is

**The gap.** S42 names "L1 = 1 with known L2 = 0" an incompatible pairing but gives it none of the report types. Unsigned's own wording would also catch some of these cases ("L2 or L3 evidence missing"), so the order of checks matters.

**Options.**
1. **Recommended.** It is invalid input. The State Law first rejects incompatible data, and only well-formed windows get a verdict. "Incompatible" then means "not admissible". The older record says the same: "an incompatible interface, not a valid report" (M4).
2. A fourth report, "Incompatible", with no number.

**Will's answer (2026-10-11, verbatim):** first he asked: "if L1 = 1 and L2 = 0, then definitionally, the prerequisite for L1 being operative is not met. is this true?" The reply: yes by S28, and with G01 the tie runs both ways wherever L2 is known; but it is a consequence of the rules, not L1's definition, since L1 exists when L2 is unknown. Then he said: "yes, 'If L1 = 1 and L2 = 0 are both reported, they can't both be true, so one of the two observations is wrong.' i suppose that means option 1".

**RULED, not ratified (qualification "i suppose" preserved):** an incompatible pairing is contradictory data. One of the two observations is wrong. The window gets no verdict until it is corrected, and it is flagged. Incompatibility is checked first. Formally: WellFormed(W) ⇔ ¬Incompatible(W), and outcome is defined on well-formed windows only.

#### G03: the upper bound on L2

S42 says V(W) ∈ [−1, 1]. With L3 anywhere in [−1, 1], that holds for every L3 only if L2 ≤ 1. The rulings say L2 > 0 but never L2 ≤ 1. Will, 2026-09-22 (same row): "L2 is always positive. it's continuous from zero to one."

**Recommendation:** while A is operative, L2 ∈ (0, 1]. The alternative is to treat V ∈ [−1, 1] as a separate requirement on applications.

**Will's answer (2026-10-11, verbatim):** "your recommendation is correct." **RULED, not ratified:** L1 = 1 on W and L2(W) known ⇒ 0 < L2(W) ≤ 1. Known L2 values lie in [0, 1]. Each application declares how its measurement maps onto that scale (S28 item 3). Then V ∈ [−1, 1] is provable.

**Correction to the question as sent:** its gloss said "Known 0 remains possible only as half of the incompatible pairing." That was wrong. A known L2 = 0 with L1 = 0 is consistent, and is Inoperative. A known 0 is incompatible only with L1 = 1. The ruled formula is unaffected. The correction was reported to Will with Q4.

#### G12: the sign of L3

S26's limits select no sign convention. "Signed change" needs one, or Lean cannot state "L3 > 0 means …".

**Recommendation:** positive when the residual volume shrinks, i.e. when the aggregate expression approaches the reference surface. This matches the older record (M3, r = −dg/dt) and the advisor compilation (Q3). Neither is a ruling. The alternative is positive when it grows.

**Evidence added 2026-10-11, after Will's follow-up:**
- "Change" read alone, as in plain arithmetic, means later minus earlier. That would make growth positive.
- The approved §3 sentence (S34, S41) reads: "High activation can occur without work output and with negative L3." §5 (S30) has work reducing residual space: "the energy required to reduce a unit of residual space". So negative L3 pairs naturally with the gap not being reduced, i.e. growing.
- Taken together, the approved text implies shrink-positive, the opposite of the arithmetic default. That is why the point is asked, not assumed.

**Will's answer (2026-10-11, verbatim):** "if the space has shrunk, that would imply a positive reading of L3." **RULED, not ratified:** the raw change is the residual volume at t′ minus the residual volume at t, and L3(W) = n(gap at t′ − gap at t). This is the approved text's form (S45). *Record note 2026-11-14 (TC-045; agent-written):* the session's wording of 2026-10-11 wrote the formula through rawChange; it is restated here for the formula guard and kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md). A shrinking gap is positive, a growing gap negative. The sign is a direction, not an evaluation (§3).

#### G11: what any normalization must do

The formula stays open (S20). The theorems need some properties:
- **zero exactly at zero change**, so that "zero net change is a reading" gives L3 = 0, and V = 0 ⇔ L3 = 0 matches "measured zero";
- **sign-preserving**, so that "signed" means something;
- **monotone (optional)**, so that a bigger change never gives a smaller L3.

**Recommendation:** require the first two and ask about the third.

**Will's proposal (2026-10-11, in reply to Q5, verbatim):** "this is why i think perhaps the circumference of the cone base should be a cyllindrical boundary that extends up the height of the apex. this could give a relativistic reading to the cyllinder boundary"

**Reading sent back as Q5a (PROPOSED, not confirmed):**
- A fixed cylinder whose base is the cone's base circle and whose height is the apex height.
- The room for residual is volume(cylinder) − volume(cone) = 2/3 of the cylinder; for the unit cone that is 2π/3.
- The candidate normalization divided the change in gap, the gap at t′ minus the gap at t, by the cylinder's volume minus the cone's volume. *History: there is no cylinder (W-092).* *Record note 2026-11-14 (TC-045; agent-written):* this is the reading as put to Will in Q5a, before his "your recommendation is correct"; its formula is restated in words for the formula guard, and the line as put is kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md).
- It is linear, so it meets all three Q5 properties. It lands in [−1, 1] provided the state space stays inside the cylinder.
- **Consequence:** a new constraint that no expression lies farther from the axis than the base radius. The room for gap grows with height: π(1 − (1 − h)²) per cross-section, 0 at the base and π at the apex height.
- **History:** the older record (M26) discusses a cylinder whose radius is the state's own maximum distance from the axis (message 1555012785740710030). Message 1555026741880295484 keeps the cylinder "as a possible applied bolt-on, not the model itself." Will's new proposal is a fixed radius.
- **Question put:** does the cylinder enter the general theory now, or stand as the first candidate normalization, with the theory requiring only the three Q5 properties? Recommendation: the latter.

**Will's answer to Q5a (2026-10-11, verbatim):** "your recommendation is correct". **RULED, not ratified:**
- Every normalization n must satisfy n(0) = 0, be strictly increasing, and take values in [−1, 1].
- No formula is selected (S20 stands).
- Will's fixed cylinder (base = the cone's base circle, height = the apex height; L3 = change in gap / (cylinder − cone volume), valid while the state space stays inside the cylinder) is recorded as the first **candidate** normalization, credited to Will. It is not part of the general theory. It stays consistent with message 1555026741880295484 ("bolt-on, not the model itself"). Lean is to prove that it meets the three properties.
- *Note 2026-11-11 ([TC-037](../changes/TC-037-no-cylinder.md), W-092; tracker #135):* Will: "No cylinder. No need for it" (W-092), replacing W-088 (TC-033). The cylinder is not part of the model; the record above is kept as history. (note by the Claude Code session `62d1a55c`, agent-written.) *Note 2026-11-14 (TC-045; agent-written):* the candidate above is history: with no cylinder in the model, no normalization built on it is a candidate. No formula is selected (S45). `cylinderNorm` stays in Lean as mathematics. *History:* the earlier note said whether it stays a candidate was not decided by W-092's words.

#### G16: which records

"L3(W) is readable from records at t′ and t." **Recommendation:** exactly one usable record at t′ and one at t. Fewer than two means Unsigned (S42). The alternative is any two records inside the window, which would weaken the endpoint wording.

**Will's answer (2026-10-11, verbatim):** "recommended". **RULED, not ratified:** a window runs from one record to a later one. L3(W) = n(gap at t′ − gap at t), each gap read from the record at that end (the session's wording of 2026-10-11, restated for the formula guard, is kept in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)). Records in between do not enter L3, though they remain available to applications and to the governing dynamics. A missing or unreadable end record means Unsigned.

#### G05: the window's start time

W = (t′, t] excludes t′, but a record at t′ is required. If L1 changed exactly at t′, the starting record was taken when A was not operative. **Recommendation:** keep S42 as written. The conditions hold over (t′, t], and the record at t′ only supplies the starting volume.

**Will's answer (2026-10-11, verbatim):** "1". **RULED, not ratified:**
- The conditions hold at every s with t′ < s ≤ t; the record at t′ supplies only the starting gap.
- Windows chain end to end: each moment lies in exactly one window, and a shared end record closes one window and opens the next.

#### G06: what an invocation is

The theory uses "invocation" (S42; S39) but never defines it. **Recommendation:** an invocation is a stretch of time with at most one fixed A. Every window lies inside one, so A cannot change inside a window (I08). "No A fixed" is Absent. This adds no "setting" of A: the invocation just carries which A, if any, is fixed (Will 10-10).

**Will's answer (2026-10-11, verbatim):** "yes, 1". **RULED, not ratified:**
- An invocation is one use of the model on one local space over a stretch of time. It names the A that defines that space, or none.
- Every window lies inside one invocation, so A cannot change inside a window. A different A means a different invocation and a different space.
- Absent means the invocation names no A. Whether the named A is observed remains L1's job.

#### G14: what L2 depends on

**Will's answer (2026-10-11, verbatim):** "Yeah, receive. L2 is essentially the degree of possible expression, so it scales from zero to one." **RULED, not ratified:** L2 : Window → value in [0, 1] or missing. The theory receives it and never computes it; each application declares the measurement. The explanation "degree of possible expression" is recorded as Will's explanation, not as theory wording.

**Recommendation (as asked):** the theory takes L2 as one value per window, known or missing. How it is obtained from the state or the expressions is each application's declaration (S28 item 3). The alternative is to define L2 from the state, which would select a measurement.

**Note 2026-10-22 (TC-020, W-019, W-027):** Will: "activation is what L2 is measuring." and "L2 is a degree", confirming the degree reading of his explanation above in cell vocabulary. Asked whether L2 is supplied or computed from cells, Will: "Unsure" (D5); the ruling above stands until he decides. The rationale for G01/S44 in this file speaks of expressed content; the ruling is unchanged, the wording rests on units that are no longer the theory's. **Note 2026-10-29 (TC-027, W-055):** Will, "Keep it given from outside": the ruling above stands, and D5 is answered in its sense.

#### G13: are records exact?

**Recommendation:** L3 is defined from what the records give, since a reading is a representation of state (THEORY-4a). Whether the records match the true residual volumes is the application's measurement question. Lean then proves results "if the records are faithful, then …".

**Will's answer (2026-10-11, verbatim):** "yeah 1 is correct". **RULED, not ratified:** L3(W) = n(gap at t′ − gap at t), each gap as the record at that end shows it (the session's wording of 2026-10-11, restated for the formula guard, is kept in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)). Record accuracy is each application's measurement matter. Theorem form: if the records are accurate, L3 equals the normalized true change.

#### G04: time

**Recommendation:** time is any ordered line of instants. Each instant has a before and an after, and there is no other structure. The real line is the standard example. "Time is the medium, not a coordinate" (older M31) is kept: time is not a fourth axis.

**Will's answer (2026-10-11, verbatim):** "i think the general theory should be independent of \"time\" itself. it should be moments, so yes, 1 is correct." **RULED, not ratified:**
- The theory's sort is **Moment**, a linear order of moments with no other structure.
- Each application chooses continuous or step-by-step.
- Moments are not a fourth axis.
- The identifier `Time` is renamed `Moment`, following Will's words.

**G28 (closed without a choice):**
- The State Law applies window by window, so it needs no assumption about how often L1 switches.
- Only the coverage theorem ("the cut windows cover every moment") needs finitely many switches in any bounded stretch. It is stated with that as its condition, so nothing is added to the theory.
- A consequence of the existing rulings: if L1 switches at a moment s that has no record, the piece (t′, s] has no end record and is Unsigned (if L1 = 1 on it). The piece (s, t] with L1 = 0 is Inoperative.

#### G07: an expression mathematically

**Will's reframing (2026-10-11, in reply to Q13, verbatim):** "well i suppose the content is what actually occupies the \"space\", while expression represents some sort of \"how\" that content manifests in the context of A? what do you think of this?"

**Assessment given:** it fits the rulings and sharpens Q13.
- S24 and S26 already say "the content filling the space".
- S14 contrasts expression (state-like) with content (matter-like).
- It reconciles with S13 ("Expression is the fundamental unit") this way: expression is the unit the model can *map*. Unexpressed content is stateless (S24), so it has no position the model can read.
- Because coordinates are relative to A's space, the same content under a different A has a different expression and a different place (S10, S23).

**Q13a, as finally put (without "an agent's" after Q10b), answered "yes" (Will, 2026-10-11). RULED, not ratified:** an expression is how content manifests relative to A at a moment, located at a point outside the cone, with coordinates on the three axes. Content occupies the space through its expressions; unexpressed content has no readable place (S24). **Earlier wording of Q13a:** an expression is how an agent's content manifests relative to A at a moment, and it is given as a point outside the cone. Content occupies the space through its expressions.

**Recommendation:** an expression is a unit that has a place in the space outside the cone and expresses some content. Whether that place is a point or a small region is left open, because the aggregate's construction is open (§12).

*Note 2026-11-14 (TC-045; W-018, W-093, W-105; agent-written):* the ruling above is history. The unit is the cell, one fixed spot, the same point at every moment (W-018, W-090, W-093); expression is what sits at a cell, not a unit (W-093: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space."); there is no content (W-105: "there is no more "content""), so "how content manifests" has no object.

#### G08: the residual space

**Will's words bearing on this (2026-10-11, during Q4, verbatim):** "in the simplest terms, it is the difference in volume between the state space and the axiomatic domain space. true?"

Answer given: true for the residual volume, provided the state space contains the cone. S13 supplies that condition, since expressions lie outside the cone. L3 is the normalized change in that difference between t′ and t. **Q14 answered "yes" (Will, 2026-10-11). RULED, not ratified:**
- stateSpace σ is the region the aggregate expression encloses. It contains the cone and every expression point of σ.
- It lies between the base level and the apex level (S40), and has finite volume.
- residual σ = stateSpace σ \\ cone, and residualVolume σ = vol(stateSpace σ) − vol(cone).
- The drawing rule stays open (§12). Lean states results for any rule meeting these conditions and proves that at least one rule exists.

**Note 2026-10-22 (TC-020, W-029):** asked "must the envelope contain every cell?", Will: "Idk yet". The containment condition above (A6) is reopened, not unruled; it stays as his Q14 answer and is not settled while this stands. The unit is now the cell (W-018).

**Candidate formal reading as first recorded:** residualVolume σ = vol(S σ) − vol(cone), where S σ is the region enclosed by the aggregate expression and cone ⊆ S σ; equivalently residual σ = S σ \ cone. This would settle most of G08. It is to be put to Will as its own question when G08 comes up. It is not taken as a ruling now.

**Recommendation:** the residual space of each state is taken as given, with three constraints:
- it lies outside the cone;
- it has finite volume;
- its residual volume is that volume.

How it is built from the aggregate expression stays open (§12). Lean then shows that at least one concrete construction satisfies the constraints, e.g. the older radial-boundary formula. That construction would be a demonstration, not the definition.

#### G09: the two horizontal axes

**Q15 answered "1 is correct" (Will, 2026-10-11). RULED, not ratified:**
- Direction around the central axis gives the local/global and input/output mix.
- Distance from the axis minus the cone radius at that height gives the expression's departure from the reference surface.
- The aggregate residual volume stays distinct from any single expression's departure (S26).
- Which compass direction is labelled "global" or "output" is a labelling convention with no effect. It is marked ADDED.
- Older source: M24, "two points on one ray from the center: direction for content, radial separation for the departure".

**Recommendation:** treat the three axes as a coordinate frame, with height vertical and local/global and input/output across. Which side of each horizontal axis is "global" or "output" is a labelling convention with no effect. Whether direction alone or also distance carries the horizontal meaning is left open. The older ray rule is application history (S34).

#### G10: cone dimensions

**Recommendation:** unit height with 45° sides, the same reference for every A (older M5, from Will's messages). This is only a normalization: it does not compare one A with another.

#### G10 answer

**Q16 answered (Will, 2026-10-11, verbatim):** "yes, the perfect angles have some meaning. i don't know what that meaning is yet. Maybe Pythagorus knew. so, yes, your rec is correct". **RULED, not ratified:**
- The cone is {0 ≤ height ≤ 1, axisDist ≤ 1 − height}: unit height, base radius 1, 45° sides, the same for every A.
- Cross-axiom comparison stays deferred.
- Will's remark that the angles carry an as-yet-unknown meaning is recorded as an **open remark**, not theory.
- Geometric facts noted for it: the axial cross-section is an isosceles right triangle, so the apex angle is exactly 90°, and the slant length is √2.

#### G18: height as a number

S15's limits: "No numerical scale." **Will's challenge (2026-10-11, verbatim):** "i think in order for it to scale, the scale needs to carry meaning and be a true scale. it is a separate matter of where the expressions end up mapping to that scale. prove me wrong"

**The original recommendation is withdrawn. Will is right, and the mathematics requires it:**
1. L3 is computed from residual volumes. Volume weights each height by its cross-section area. If height were only an order, any order-preserving relabelling of heights would be equally valid, but it would change the residual volumes. It could even flip the sign of a net change that is a shrink at one height and a growth at another. L3 would then not be well-defined.
2. The cone's 45° side (radius 1 − h) is itself a statement that radius changes evenly with height. That is a metric statement.
3. "Continuum" (S15, S39) supports a scale with two fixed ends: 0 at the material end and 1 at A.
4. S15's "No numerical scale" is a LIMITS note on what that answer supplied, not a prohibition. Will can supply the scale now.
5. Will's split is the standard one, as with temperature: the scale (theory) versus where a given expression lands on it (application mapping and calibration, §8).

**Q17a answered "yes" (Will, 2026-10-11). RULED, not ratified:** height is a true scale from 0 (material end) to 1 (A, the constitutive end). Equal steps are equal amounts of constitutiveness, and where expressions land on it is each application's mapping.

**Original recommendation, withdrawn:** height is a geometric coordinate, needed for volume. Only its order (more material lower, more constitutive higher) carries axis meaning. Equal height steps are not claimed to be equal amounts of constitutiveness.

#### G21: what a state contains

**Q19 answered (Will, 2026-10-11, verbatim):** "yes. whether the agents can be thought of as present across moments is sort of an empirical question, right?" **RULED, not ratified:**
- A state is the set of expressions present at that moment, each at its point.
- State space, residual space and residual volume are fixed by that set.
- Agents, L1 and L2 are not inside a single state.

**Follow-up answered:** yes. The theory supplies only the concept: an agent is a cluster of content recognized by a goal-directed pattern of expression, possibly across moments. Whether a given cluster shows such a pattern, and how long it persists, is the empirical "which phenomena" question (S14, §8), declared by each application. As with operativity (§1), no detector is supplied.

**Recommendation:** the expressions present and where they are. Nothing else is assumed.

*Note 2026-11-14 (TC-045; W-054, W-105; agent-written):* the follow-up's "an agent is a cluster of content recognized by a goal-directed pattern of expression" is history: an agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not a cluster of cells (W-054; TC-044's words under W-105). The ruling's first lines stand in the approved text's words: configuration is the expressions present at the moment, each at its position.

#### G24: compatibility is not entailment

**Will (2026-10-11, verbatim):** "what is a \"statement\"???"

**Explanation given and recommendation changed:**
- In logic, a statement is anything that is either true or false. "Statement" is S31's own word.
- In general-system terms the closer word is "condition": something that holds or does not, such as "this expression sits above height 0.5".
- To say a condition *follows from* A, the theory must know what A says, i.e. A's content. No ruling gives A a content. A is fixed, operative or not, and defines its space.
- Building that in would be a large ADDED structure, like the older edition's editor-proposed Ω_A sets (M8).
- The recommendation is therefore changed to option 2: keep S31 as a discipline. Proved, hypothesized and ADDED material sit in separate, labelled parts of the Lean project, and nothing about compatibility is proved inside the logic. Σ-S19 and Σ-P11 are to be dropped if Will agrees.
- S31's approved wording is not touched.

**Will's proposal (2026-10-11, in reply to Q20a, verbatim):** "I think what the criteria should be is something like whether any potential expression of some content could be applicable to the given A. the cone surface becomes the most pure and true-to-A mapping of an expression along a radial trajectory. the further out means further departure means lower degree of compatibility across all potential expressions of that content. how would this be phrased in a consistent way with the theoretical primitive language?"

**Drafted phrasing (PROPOSED, not ruled):**
- P1. Each content has a radial trajectory in the local space of A: a ray at a fixed height and direction, running outward from the reference surface.
- P2. The potential expressions of that content lie along its trajectory.
- P3. The point where the trajectory meets the reference surface is the expression of that content most true to A.
- P4. An expression's departure along its trajectory measures its compatibility with A. Zero departure is full compatibility; greater departure is lower compatibility.
- P5. Content is compatible with A when some potential expression of it is applicable to A, i.e. has a place on a trajectory in A's local space.
- P6. Compatibility is not entailment (S31). The expression most true to A is not thereby a consequence of A.

Formal: trajectory(c) = {(h_c, θ_c, r) : r ≥ 1 − h_c}; expression e of c has place (h_c, θ_c, r_e); compat(e) is strictly decreasing in departure(e) = r_e − (1 − h_c), with full compatibility at 0 (no formula selected).

**Implications flagged:**
- (i) Height and direction would belong to the content and departure to the expression. That refines G07, under which an expression has all three coordinates.
- (ii) Every ray below the apex meets the surface, so on P5 all content placed in A's space has some compatible expression. What would make content incompatible needs Will's word.
- (iii) The aggregate gap would read as aggregate departure from A. S26 still keeps the aggregate distinct from any single expression's departure.

**Will (2026-10-11, verbatim), before answering Q20b:** "before your q20b, does this jive with how the theory treats L2 and what that means?"

**Check given:** yes, with three conditions.
- (a) L2 is *how much* content is expressed, i.e. how strongly A is taken as reference. Departure is *how true to A* an expression is. They stay distinct. §3 already says L2 does not mean correctness or progress; high L2 with large departure matches §3's "high activation … with negative L3". V reads as activation × change in aggregate departure toward A.
- (b) No link between L2 and departure is assumed. Any such relation needs stated assumptions (§4, S29) or belongs to the governing dynamics (S27).
- (c) Two wording fixes:
  - Will's L2 explanation "degree of possible expression" collides with P2's "potential expressions". P2 becomes "the alternative expressions of that content".
  - P1 giving every content a ray would give unexpressed content a place, against S24 and Q13a. P1 is rephrased as "every expression of a content lies on that content's trajectory", so the ray is read only through expressions.

**Q20b put:** does content fix the ray (height and direction), with each expression of it a point along that ray?

**Recommendation:** state "compatible with A" and "follows from A" as two separate relations. Prove only that following implies compatible, when A is consistent, and give a small example of compatible-but-not-following.

#### G25: can the residual volume be zero?

The surface is approachable, but reaching it is not required (§2). **Recommendation:** no axiom either way. A residual volume of 0 is neither ruled out nor assumed.

#### G26: installing Lean

Lean 4 is not installed. Installing it is a download of about 1–2 GB with Mathlib. It will be asked as its own question once the rules are drafted.

#### G27: "agents" as the units of content (Will's proposal, pending)

**Will's words (2026-10-11, in reply to Q9, verbatim):** "L2 is the activation (expression) of content about the operative A. \"Content\" here is comprised of one or more agents. I do think \"agents\" is the right general word for the units of content -- that word says nothing of the nature of the domain itself."

**Status: PROPOSED by Will, not yet ruled.** It is a new theory term, to be asked as its own question. The points to put to him with it:
- **S28 item 5 language test:** does "agent" extend to any system? It does in chemistry ("reducing agent") and in physics and modelling usage. In everyday usage it often suggests an actor with intentions.
- **Collision with the OS vocabulary:** "agents" is also the operating system's word for its workers. Earlier guidance kept OS terms out of theory statements, so the two uses would need to stay distinguishable.
- **S28 item 3:** units of content must not become a measured population in L2's definition.
- **S14:** expression stays the fundamental unit in the space. Agents would be the units of what fills it, and expression would be their expressed state.

**Will's explanation (2026-10-11, verbatim), given with the Q9 answer:** "and on \"agents\" yes, things across all domains express some sort of intention or goal directedness. this says nothing of consciousness or what we typically consider human qualities. it speaks to the potential impact on the space determined by the patterns of behavior of such an agent or expression of content. L2 is the collective expression of the collective content. Agent is only to speak to units within that framework. I'm not saying any of this is the exact language that should go into the theory, i'm just explaining it here to you"

**Not a ruling on wording:** Will says explicitly that this is explanation, not theory language.

**Question put (Q10):** should the ontology have a node for the units of content, provisionally named "agent"? It would sit in the ontology this way:
- content consists of one or more such units;
- L2 is the collective expression of the collective content;
- L2 stays received (G14), so no unit is ever summed or counted inside the theory.

Recommendation: yes, with "agent" as a provisional name and the final wording left to Will.

**Will's clarification on Q9 (2026-10-11, verbatim):** "just one more clarification on 9: another way to think about \"agent\" or the unitization of content is that it provides a substrate for disaggregation and measurement of L2. does this make sense and check out? if so, then i'll move on to 10."

**Check given, as an explanation, not a new ruling:** it fits G14 and the rulings, with one boundary.
- Agents are where an application *may* break L2 down and measure it. The theory still receives L2.
- It does not require disaggregation, and it does not pick which units, how many, or how they are combined.
- S19: patterns, distributions and associations remain separate evidence, and different patterns can produce the same L2.
- S28 item 3: the definition names no measured population. So the theory must not say "L2 is measured over agents". That would restore, in new words, the removed line "L2 is over participants, not expressions".
- Formal shape: an application may declare L2(W) = agg(per-agent values over W), with agg its own declared choice.

**Will's answer to Q10 (2026-10-11, verbatim):** "yeah this checks out. and yes i believe there should be an agent node. can you think of a better word that is commonly used in generalized theoretical terms?"

**RULED, not ratified:** the ontology gets a node for the units of content.
- Content consists of one or more of these units.
- L2 is the collective expression of the collective content.
- L2 is received, never computed from the units.
- Applications may break L2 down by unit.

**The name is pending (Q10a).** Candidates were put to Will.

**Will's answer to Q10a (2026-10-11, verbatim):** "agent it is". **RULED, not ratified:** the unit of content is named **agent**.
- It carries the weak sense of behaviour with an impact on the space, and implies no consciousness or mind (Will's explanation).
- The OS's use of "agents" stays labelled as application vocabulary wherever it appears.
- Candidates that were offered: agent, constituent, element, subsystem, body, actor.

**Will reopens G27 (2026-10-11, verbatim):** "well i'm starting to think of \"agents\" as sort of clusters of goal directed content, or patterns of content expression, not being the most fundamental unit of content. is this right?"

**Assessment given:** yes, it is coherent, and it fixes a weakness of the earlier ruling.
- Goal-directedness belongs to patterns at some scale, not to every finest bit. A cell is goal-directed; a molecule in it is not.
- Agents can nest, which matches standard complex-systems usage.
- The theory then need not name a most-fundamental unit of content.
- "A cluster of content" (what) and "a pattern of content expression" (how) are different things, given Will's own content/expression split. They are combined as: an agent is a cluster of content whose expressions together show a goal-directed pattern.

**Revision of G27: Q10b answered "yes" (Will, 2026-10-11). RULED, not ratified:**
- An agent is a cluster of content whose expressions together show a goal-directed pattern.
- Agents may contain smaller agents.
- The theory names no most-fundamental unit of content.
- Agents remain an allowed substrate for breaking down and measuring L2. L2 is still received.
- This replaces "content consists of one or more agents", which was ruled earlier today. The earlier ruling stays in the record as history.
- With this revision, Q13a's expression becomes "how content manifests relative to A at a moment", without "an agent's".

**Note 2026-10-22 (TC-020, W-018):** "The theory names no smallest unit of content" is reversed: Will, "it's "cells" and those are the fundamental units." The agent node and its name are not superseded, but the live definition (W-008, "what works on content such that ... that content is expressed") has no referent now that content and expression are not units. Asked "agent = cluster of cells, or retired?", Will: "Unsure" (D4). Asked whether an agent is what works on cells, a cluster of cells, a graded predicate with faction as the noun, or retired: "i don't know these things." (D15). Open then. *Answered 2026-10-29 (TC-026, W-054; note 2026-11-14, TC-045, agent-written):* Will answered "3", choosing the reading that an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell; TC-044 rewords it under W-105: an agent drives what is expressed across cells. Not open.

**Q20b answered "yes" (Will, 2026-10-11). RULED, not ratified:** content fixes the ray (its height and direction relative to A). Each expression of that content is a point along the ray, and only departure varies between expressions of the same content. This refines G07: height and direction belong to the content, departure to the expression. The ray is readable only through an expression (S24).

**Q20c put: the full revised phrasing for approval.**
- P1. Every expression of a content lies on that content's radial trajectory in A's local space: a ray at the content's height and direction, running outward from the reference surface.
- P2. The alternative expressions of that content differ only in their departure along the ray.
- P3. The point where the trajectory meets the reference surface is the expression of that content most true to A.
- P4. An expression's departure measures its compatibility with A. Zero departure is full compatibility; greater departure is lower compatibility. No formula is selected; compatibility strictly decreases with departure.
- P5. Content is compatible with A when some alternative expression of it is applicable to A, i.e. it can be placed on a trajectory in A's local space at all. Content that cannot be placed in A's space is not applicable to A.
- P6. Compatibility is not entailment (S31). The expression most true to A is not thereby a consequence of A, and the geometry supplies no entailment relation.

**Q20c answered (Will, 2026-10-11, verbatim):** "yes. and the cylinder itself is a chosen cutoff. and the reason it converges on the cone at the base is because that base is maximally material meaning observable. these aren't words for the theory, i'm just explaining it to you"

**RULED, not ratified:** lines P1–P6 as put in Q20c.
- Line 5 is all-or-nothing placeability in A's space.
- Line 4 is the degree: compatibility strictly decreasing in departure, with no formula selected.
- Line 6: the geometry supplies no entailment.
- G24 is thereby resolved geometrically. The `Statement` sort (Σ-S19) and the Compatible/Follows predicates (Σ-P11) are dropped.

**Note 2026-10-22 (TC-020, W-017, W-018, W-024, W-025):** Q20b and lines P1–P3 above are superseded. Will: "we're ditching the fixity of the height when measuring the departure ray." (read as "Different heights at different moments"), azimuth "Can change", and "it's "cells" and those are the fundamental units." A cell's height and direction may differ between moments; departure stays measured from the surface at the current height. P4 (compatibility strictly decreasing in departure) and P6 (not entailment) stand for cells; P5 stands as "a cell can be placed in A's space at all". Implication (i) above (height and direction belong to the content, departure to the expression) is dissolved: the cell carries all three. The check's wording "L2 is how much content is expressed" is overridden by "L2 is a degree" (W-027). Will's answers above are unchanged as history. *Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090) *Note 2026-11-14 (TC-045; agent-written):* the sentence of this note "A cell's height and direction may differ between moments" is history since W-090; a cell is the same point at every moment, and departure is measured from the surface at the cell's height.

**Will's explanation (not theory wording):**
- The cylinder is itself a chosen cutoff. This is consistent with its candidate status under G11, and it is also a candidate cutoff for compatibility. *History: there is no cylinder (W-092: "No cylinder. No need for it"), so it is neither a candidate normalization nor a candidate cutoff.*
- It converges on the cone at the base because the base is maximally material, meaning observable.
- Recorded as explanation only.

**G25 answered (Will, 2026-10-11, verbatim):** "1, no rule either way. my hypothesis is that the surface is an asymptotic limit".

**RULED, not ratified:**
- residualVolume ≥ 0. Zero is neither excluded nor assumed.
- **Hypothesis H1 (Will):** "the surface is an asymptotic limit." It is recorded as a named hypothesis and used only in results that state it as an assumption.

**Will's formal wording for agent (2026-10-11, verbatim):** "Agent definition, formal wording: an agent is a cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed. This replaces \"goal-directed pattern\"; \"goal-directed\" means the same thing. Do not use \"feedback\": it borrows the input/output axis words. Apply it in SIGNATURE, ONTOLOGY, SYNTAX and the Lean comments, and log my words in GAPS under G27."

**RULED, not ratified, and applied:**
- **Applied in:** SIGNATURE (Σ-S8a, Σ-P14), ONTOLOGY.json (the Agent node and the recognizedBy edge), ONTOLOGY.md (diagram and walk-through), SYNTAX (the gloss for `GoalDirected`), and the Lean comments in `Core.lean`.
- **Identifier:** `GoalDirected` is kept, since "goal-directed" means the same thing.
- **"feedback"** appears nowhere in the formal files.
- **History:** the earlier wording above in this section stays as history.

#### G33: the interior adoption, note of 2026-10-22

This file carries no G33 section; the interior adoption of 2026-10-12 is recorded in APPROVALS.jsonl (INTERIOR, INTERIOR-SCOPE), RULES.md §E and Interior.lean's header. **Note 2026-10-22 (TC-020, W-017, W-024, W-025):** the adoption's items that rest on A10 across moments (only the outermost expression per content counts, T23; appear/cease/move routes, T24; the outside two-routes and mixed-window links, T27, T28) are inapplicable to cells once height and azimuth are free. The pairing, the dual interior, the share, zero exactly at the surface, the half bound, the certificate and the zero-set agreements stand as positional facts; ray dominance is replaced by tilt dominance for cells. Will's words of 2026-10-12 are unchanged; no Lean theorem is falsified.

*Note 2026-11-11 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; tracker #132; agent-written by a subagent of the Claude Code session `62d1a55c`):* Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). The pairing, the dual interior, the share and the certificate named in the 2026-10-22 note above are the angle test from A or rest on it; they are no longer part of the theory and no longer stand as positional facts of it. The interior adoption's rows are archived in place in RULES.md §E (TC-036), and its prose moved to `history/CURRENT-POSITION-superseded.md`. The Lean results stand as mathematics. The note above is kept as written, as history.

*Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); W-090, W-103; agent-written):* the 2026-10-22 note's "once height and azimuth are free" is history since W-090. One condition built on the pairing is back in the approved text among the proved results: the cone, continued without end below A, is its own dual under it exactly at 45° (W-103: "yes with the fourth 45° equivalence added too"); for that one point W-103 sets aside W-091, and no meaning is given to the pairing.

## ONTOLOGY.json

### node_types Normalization: `candidates` as it stood (raw JSON)

```json
      "candidates": [
        {
          "name": "fixedCylinder",
          "by": "Will 2026-10-11",
          "definition": "n(x) = x / (vol(cylinder) − vol(cone)); cylinder base = cone base circle, height = apex height; valid while the state space stays inside the cylinder",
          "status": "candidate, not theory",
          "status_note": "History. There is no cylinder: Will, \"No cylinder. No need for it\" (W-092), replacing W-088; so the cylinder is not a rule or normalization of the model and this is no longer a candidate. No formula is selected (S45). cylinderNorm stays in Lean as mathematics. (TC-045, 2026-11-14; agent-written, tracker #223.)"
        }
      ]
```

### node_types Compatibility: `plain` as it stood

"An expression's compatibility with A: full at zero departure, strictly decreasing with departure; no formula selected. Content is compatible iff it can be placed in A's space at all."

### edge_types locatedIn: `status_note` as it stood

"Superseded by TC-020: the content ray is withdrawn (W-017). For cells see placedAt."

### edge_types mayDisaggregate: `status_note` as it stood

"TC-020: the agent's referent is open (D4); whether L2 may be computed from cells is open (D5, \"Unsure\"). TC-026 (W-054): the agent's referent is answered; L2 is still never computed from agents in the theory. TC-027 (W-055): D5 answered; the theory never computes L2, from cells, agents or anything else; an application may break activation down as it declares."

### edge_types compatibilityOf: `plain` as it stood

"Read from the expression's departure along its content's ray."

### edge_types compatibilityOf: `status_note` as it stood

"For cells (TC-020): read from the cell's departure at the cell's height; the content ray is withdrawn."

### invariants I20: `status_note` as it stood

"TC-020 (W-029): the clause 'every expression (cell) ∈ stateSpace σ' is reopened (\"Idk yet\"); the other clauses stand."

### invariants I23: `formal` as it stood

"L3 W = n(rv(record at start W) − rv(record at stop W))"

### invariants I24: `status_note` as it stood

"TC-020 (W-019, W-027): L2 is activation and a degree. Whether L2 may be computed from cells is open (D5, \"Unsure\"); the received form stands. The agent's referent is open (D4). TC-026 (W-054): the agent's referent is answered; L2 is still never computed from agents in the theory. TC-027 (W-055): D5 answered; the theory never computes L2, from cells, agents or anything else; an application may break activation down as it declares."

### node_types ReferenceCone: `status_note` as it stood (round 2)

"There is no outer wall and no cylinder: Will, \"No cylinder. No need for it\" (W-092). History: from 2026-11-10 to 2026-11-11 the cylinder was an invariant of the model (W-088, TC-033); no node or edge of this file encoded it. (TC-045, 2026-11-14; agent-written, tracker #223.)"

### node_types Exterior: `plain` as it stood (round 2)

"The space outside the cone: the expressionspace, with its own dynamics (W-105: \"the exterior is the expressionspace with its own dynamics.\"). History: \"being filled\" (nothing fills a cell, W-090, W-105)."

### node_types Expression: `plain` as it stood (round 2)

"What sits at a cell (W-093); not a unit. History: \"How content manifests relative to A at a moment; the unit the model maps; located at a point outside the cone.\" (no content, W-105)."

### node_types Expression: `status_note` as it stood (round 2)

"Superseded as a unit by TC-020 (W-018, 2026-10-22): \"expression shouldn't be considered a unit\". Kept as history; Lean identifiers are not renamed."

### node_types Cell: `plain` as it stood (round 2)

"The unit of space: one fixed spot, the same as a pixel or voxel (W-093), at a point on or beyond the lateral surface, below A's level, the same point at every moment at which it is present (W-018, W-090; Will, W-101: \"i want to err on the side of caution calling cells \"fixed\". in the physics sense yes we are doing coordinate transformation which i want to make clear.\"). Expression is what sits at a cell (W-093). History: from 2026-10-22 to W-090 a cell had a label and one point per moment whose height, direction and departure might differ between moments, a turned cell being the same cell."

### node_types AggregateExpression: `plain` as it stood (round 2)

"The aggregate expression of a state; it encloses the state space (cone plus every expression point, between base and apex levels)."

### node_types L2: `plain` as it stood (round 2)

"The system-level scalar; activation is what L2 is measuring (W-019), and L2 is a degree (W-027); activation is its magnitude. Given from outside (W-055). History: the S24 gloss \"The expression of the state of the content filling the space\" (no content, W-105)."

### node_types L2: `status_note` as it stood (round 2)

"TC-020 (W-019, W-027): \"activation is what L2 is measuring.\"; \"L2 is a degree\". W-055: \"Keep it given from outside\"; received per window, never computed by the theory. W-082, W-083: what activation is, in his words, is in the approved text section 3. History: D5 (\"Unsure\") was open from 2026-10-22 to 2026-10-29. (TC-045, 2026-11-14; agent-written, tracker #223.)"

### node_types Agent: `referent_note` as it stood (round 2)

"History: W-008's definition (\"what works on content such that, to some varying degree, that content is expressed\") had no referent after TC-020 (D4: \"Unsure\"; D15: \"i don't know these things.\"). W-054 (\"3\") answered it with the reading put to him, an agent \"is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell\", reworded by TC-044 under W-105 to \"drives what is expressed across cells\". The earlier note's exact words are in theory/history/CARRIERS-superseded-20261114.md. (TC-045, 2026-11-14; agent-written, tracker #223.)"

### edge_types locatedIn: `status_note` as it stood (round 2)

"History: TC-020 withdrew the content ray (W-017), and since W-105 there is no content. Expression is what sits at a cell (W-093); for the cell's point see placedAt."

### edge_types placedAt: `plain` as it stood (round 2)

"Each cell sits at one fixed point on or outside the cone's surface, below A's level, the same point at every moment at which it is present (W-090, W-093). History: \"Height, direction and departure may differ between moments.\""

### edge_types presentAt: `plain` as it stood (round 2)

"The moments at which a cell is present. Each application declares cell identity across records (approved section 2). History: \"identity across moments is by label (\"same cell\")\" (W-026, withdrawn by W-090)."

### invariants I20: `plain` as it stood (round 2)

"The state space surrounds the cone and every expression, stays between base and apex levels, and the gap is the state space minus the cone."

### top level: `status_rule` as it stood (round 2)

"Only Will's words change a status. Every node, edge and invariant here is PROPOSED. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where an entry here restates a RULES.md item, that item's status is RULES.md's. 'basis' says where its content comes from: R = ruling or approved text; O = older record edition, agrees but unruled; ADDED = no ruling supplies it; G# = gap in GAPS.md. Since W-090, W-093 and W-105 a cell is one fixed spot, the same point at every moment at which it is present; expression is what sits at a cell; there is no content. Entries that say otherwise are marked as history. History: the earlier wording of this rule is in theory/history/CARRIERS-superseded-20261114.md. (TC-045, 2026-11-14; agent-written, tracker #223.)"

## ONTOLOGY.md

### Header (the status note, the JSON note and the 2026-10-22 note)

**Status: every item on this page is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where an item here restates a RULES.md item, that item's status is RULES.md's. *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written, tracker #223):* this page restates the approved text and adds no theory. Since W-090, W-093 and W-105: a cell is one fixed spot, the same point at every moment at which it is present; expression is what sits at a cell; there is no content; the inside, the outside and the boundary are what Will says they are, with no law of either field or of the boundary chosen.

The machine-readable version is `ONTOLOGY.json`: 42 node types, 54 edge types and 34 invariants, each with its source and basis. *Note 2026-11-14 (TC-045; agent-written):* the diagram below has three nodes (IF, ES, QB: the interior field, the expressionspace, the quasi boundary of W-105) and four edges (sitsAt, insideOf, boundaryOf, "is the exterior") that `ONTOLOGY.json` does not hold. This page is the diagram and a plain-English walk-through.

**Cell rulings applied, 2026-10-22 ([TC-020](../changes/TC-020-cells-are-the-fundamental-units.md); history where W-090, W-093 and W-105 ended it):** the unit is the cell (node `Cell`); `Content` and `Expression` stay as superseded units (since W-093 expression is again what sits at a cell, and since W-105 there is no content); `locatedIn`'s "on its content's ray" is withdrawn; the apex note gains the exclusion of A's level from the occupant domain; invariants I25 (withdrawn), I30 and I31 (inapplicable to cells), I20 (containment reopened), I24 (L2 from cells open) and I07 (cell domain) carry dated notes; I33 and I34 are added. Nothing TC-020 lists as open is decided here.

### Diagram: the history nodes and edges, and the interior layer (mermaid lines, in their order)

```mermaid
  CT[Content<br/>history: there is no content, W-105]
  CT -. "fills (history: no content, W-105; nothing fills a cell, W-090)" .-> X
  AGT -. "associated content (history: W-008; answered by W-054)" .-> CT
  E -. "locatedIn (history: the content ray is withdrawn)" .-> X
  E -. "expresses (G07; history: no content)" .-> CT

  %% interior layer (G32, G33); archived 2026-11-10 (TC-036, W-091): the nodes and edges of this layer are history, not theory (agent-written note, session 62d1a55c); 2026-11-14 (TC-045, W-103): the cone's self-duality under the pairing is back among the proved results for that one point only; the inside is now the interior field above (W-105)
  PR[Pairing<br/>dot product measured from A<br/>archived 2026-11-10, TC-036: history, not theory]
  DI[Dual interior<br/>the cone part no expression opposes<br/>archived 2026-11-10, TC-036: history, not theory]
  IR[Interior residual<br/>archived 2026-11-10, TC-036: history, not theory]
  IRV((IRV<br/>archived 2026-11-10, TC-036: history, not theory))
  IO((ι = IRV / vol cone<br/>never a reading<br/>archived 2026-11-10, TC-036: history, not theory))
  AP -- "originOf" --> PR
  DI -- dualInteriorOf --> ST
  DI -- insideOf --> C
  DI -- "accountedBy: fixed by the cells (outermost-per-content is vacuous for cells)" --> CL
  CL -- "opposes (> right angle at A)" --> C
  IR -- interiorResidualOf --> ST
  IRV -- volume --> IR
  IO -- shareOf --> IRV
  DRC[Drawing rule candidates<br/>shadow · sector · Minkowski · fin<br/>hull dropped as L3 candidate, D16; fan excluded, R6<br/>not selected<br/>archived 2026-11-10, TC-032: history, not theory<br/>agent-written note, session 62d1a55c]
  DRC -. "condition for inside–outside links" .-> R
```

### Walk-through: the opening of the filling layer as it stood

**Filling layer.** (The name is kept for the layer; nothing fills a cell.)

### Diagram: the note beneath it

*Note 2026-11-14 (TC-045; agent-written):* this replaces a note of 2026-11-13 (agent-written; tracker #137, #212), kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md). The diagram's edge "placedAt" read until today "one point outside the cone per moment present; height and direction may change between moments"; that wording is history since W-090 (Will: "cell is "a fixed place"."). The nodes IF, ES and QB restate W-105's sentences in the approved text; the edges between them name only what those sentences say (the interior field and its quasi boundary, "what you had been referring to as surface"; "the exterior is the expressionspace"). No law is drawn.



### Walk-through: the history clause of the filling layer

 *History (TC-020, W-008, W-024, W-026; ended by W-090, W-054, W-105; the paragraph and its note of 2026-11-13, agent-written, tracker #137, #212, are kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)):* from 2026-10-22 a cell had a label and one point per moment whose height and direction might differ between moments, a turned cell being the same cell; content and expression were no longer units; the agent was W-008's "works on content such that, to some varying degree, it is expressed", with no referent until W-054.

### Walk-through: "Interior layer (G32, G33, research session, 2026-10-12)" (the paragraph and its bullets)

**Interior layer (G32, G33, research session, 2026-10-12).** The cone's inside is accounted for without any new primitive: *Archived 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); W-091):* Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Note by the Claude Code session `62d1a55c` (agent-written): the first five bullets below (opposing measured from A, the dual interior, the interior residual and ι, and what is said of them) state the angle test from A and are kept as history, not theory; their counterpart in `CURRENT-POSITION.md` §2a moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). The sixth bullet was archived by TC-032. The last bullet, Will's own working ontology, is his explanation and stays as recorded.
- Measured from A, an expression **opposes** every place of the cone more than a right angle away from it.
- The **dual interior** is what no expression opposes. The **interior residual** is the rest, and its share ι runs from 0 to 1.
- ι is zero exactly when every cell sits on the surface. "Only each content's outermost expression counts" is vacuous for cells (TC-020).
- "It can rise only if some content appeared or moved out, and fall only if some content ceased or moved in" is inapplicable to cells once height and azimuth are free (TC-020, W-017, W-024); the direction-containment certificate is the ordering that survives.
- ι is never a reading and never compatibility. ι is blind to motion along a ray from A, which does change L3 (W-021).
- The links to the outside gap hold only under a dominance-respecting drawing rule in the fixed-height sense; for cells the two-routes and mixed-window links fail under hull and shadow, the zero-set agreement stands. The hull is dropped as an L3 candidate (W-028). No rule is selected. *Archived 2026-11-10 (TC-032; W-085, W-086, W-087):* Will: "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact" (W-086). The drawing rules and the links that hold only under them are kept as history, not theory (note by the Claude Code session `62d1a55c`, agent-written).
- Will's working ontology, "reality (interior) / representation (surface) / expression (outside)", is recorded as his explanation. Its wording is open (WILL-REMARKS.md). *Note 2026-11-14 (TC-045; agent-written):* the clause that stood here, "since TC-020 the outside is filled by cells", is history: nothing fills a cell (W-090, W-105). His sentences of 13 and 14 November in the approved text (W-105, the filling layer above) now say what the inside, the outside and the boundary are.

### Walk-through: the cell layer's sentence on the `contains` edge as it stood

The `contains` edge denotes the configuration projection, not all parts of state.

### Walk-through: the cell layer's sentence on the constructions as it stood

Geometric aggregate, residual and interior constructions use configuration only;

### Walk-through: the verdict layer's first words as they stood

**Verdict layer.** Every window gets one verdict:

### Walk-through: the verdict layer's sentence on T1 as it stood

"Exactly one verdict per window" is the target theorem T1;

## TRACE.md

### Header (the two reading notes)

Current reading note (TC-020, 2026-10-22): the unit is the cell; rows below that encode content, expression, the content ray (A10) or the appear/cease/move routes are historical coverage of the old units and are marked where they stand. No Lean check is retracted; the A10-based theorems are inapplicable to cells, and the cell encoding is `Obelisk/Cells.lean`.

Current reading note (TC-016; S54): the rows below retain the historical encoding/check scope. State/configuration identities and reference-state glosses are superseded in the live SIGNATURE and ONTOLOGY. The existing Lean checks do not prove predictive sufficiency, target adaptation or a new trace mechanism. No historical verification result is promoted by this prose clarification. Trace power is additionally ruled at one scope (TC-018; W-014): the trace enters the governing transition law only, while at fixed endpoints geometry and L3 remain functions of configuration under a common measurement functional and normalization, with no trace-sensitive drawing rule.

### Part 1 A: row 5 as it stood

| 5 | The cone is a right cone, theoretical reference geometry; no modeled interior | §2 (C05) | `Geometry.cone`; nothing is defined on the interior | Lean ✓. *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)):* `CURRENT-POSITION.md` line 65 keeps "The cone and its interior are theoretical reference geometry."; the 12 October sentence that the interior is not modelled independently, with its clause on the accounted part, was archived by TC-036, and the earlier sentence that no additional modeled interior is required was not restored (TC-036 settlement). `Geometry.cone` still defines nothing on the interior; the constructions of `Interior.lean` are mathematics, not theory |

### Part 1 A: row 11 as it stood

| 11 | Expression is the fundamental unit in the space outside the cone | S13, S14 | `Placement.outside`; `Configurations` | Lean ✓ (old unit). **Superseded 2026-10-22 (TC-020, W-018): the cell is the unit; `Cells` (Obelisk/Cells.lean), with height < 1 (W-020).** |

### Part 1 A: row 12 as it stood

| 12 | State is the configuration at a moment | S28 item 2 | `Configurations.config` | Lean ✓ |

### Part 1 A: row 15 as it stood

| 15 | L2: system-level scalar; activation is its magnitude; > 0 while A operative; each application declares the measurement; no population named | S19, S24, S28 item 3, S34; TC-020 W-019, W-027 (activation is what L2 is measuring; a degree) | `WindowData.L2 : Option L2Val` (received); `Incompatible`; no agent computation | Lean ✓ (D5 open) **TC-027 (W-055):** D5 answered in the received sense; the Lean encoding (input data) already is that sense. |

### Part 1 B: row G07 as it stood

| G07 | An expression is how content manifests relative to A at a moment, at a point outside the cone | `Placement`, `Configurations.moment` | Lean ✓ |

### Part 1 B: row G11 as it stood

| G11 | Normalization: n(0)=0, strictly increasing, bounded; the cylinder is a candidate (*note 2026-11-11, TC-037, W-092: the cylinder is not part of the model; the normalization candidate is not decided by W-092; note by the Claude Code session `62d1a55c`, agent-written*) | `Normalization`; `cylinderNorm_props`, `change_within_room`, `volume_room` = 2π/3 | Lean ✓ |

### Part 1 B: row G24 and its TC-030 line as they stood

| G24 | Content fixes the ray; compatibility falls with departure; placeability is all-or-nothing; no entailment | `Placement.on_ray`, `same_content_place_eq_iff`, `CompatFn`, `more_compatible` (T12), `Applicable`, `applicable_of_height` | Lean ✓ for the old unit. **TC-020: the ray is withdrawn (W-017); `on_ray`, `same_content_place_eq_iff`, `Applicable` are inapplicable to cells; compatibility falling with departure and no entailment stand.** |
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` now encodes W-054 (an agent moves cells toward a target; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`; this line is left as written until the carrier refresh.*

### Part 1 B: row G27 and its TC-030 line as they stood

| G27 | Agent: a cluster of content whose expressions form a pattern with a reference state as an attractor; may nest; L2 never computed from agents | `Agents` (cluster, nestedIn, GoalDirected); no function from agents to L2 | Lean ✓ (old unit). **TC-020: the agent's referent is open (D4); `Agents` is left as is.** **TC-026 (W-054, "3"):** an agent is not a cluster of cells, so the cluster reading that `Agents` encodes (Will's wording of 2026-10-11, revised by W-008 on 2026-10-15) does not carry over to cells; `Agents` is kept as preserved bytes and no cell-form agent is encoded. |
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` now encodes W-054 (an agent moves cells toward a target; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`; this line is left as written until the carrier refresh.*

### Part 1 C: "The interior (G32, G33: research session, 2026-10-12)" (the whole section)

##### C. The interior (G32, G33: research session, 2026-10-12)
**Archived 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); W-091).** Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Note by the Claude Code session `62d1a55c` (agent-written): the ruled items W1 to W11, the section-6 answer and the ι limits traced below are the angle test from A or results proved from it; they are no longer part of the theory and are kept as history, with their counterpart in `CURRENT-POSITION.md` §2a moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). The Lean items they trace to stay as mathematics. W12–W17 were archived by TC-032. The 45° row stays in its first part: the meaning of the 45° angles is open (`CURRENT-POSITION.md` line 102), while `restingInterior_iff` and `mirror_iff` are results under the archived pairing. The §2 sentence-replacement row belonged to the archived adoption: `CURRENT-POSITION.md` now contains neither the sentence nor its 12 October replacement, and TC-036 did not restore the sentence. The coordinates measured from A (W1's `fromA`) stay as quantities only: on the measures along lines from A he said: "what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?" (ledger `dec-20261110-measures-from-a-kept-no-meaning`).
| Ruled item | Formal item | Coverage |
|---|---|---|
| W1 pairing measured from A, one unit | D11, D12; `fromA`, `pair` | Lean ✓ |
| W2 "opposes" = more than a right angle at A | D13; `Opp`, `opp_symm` | Lean ✓ |
| W3 dual interior | D14; `exprInterior`, `exprInterior_eq_dualIn` | Lean ✓ |
| W4 IRV and ι ∈ [0,1] | D15; `irv`, `iotaE`, `iota_mem` (T19) | Lean ✓ |
| W5 Cdir, a closure respecting ray dominance | D16; `Cdir`, `exprInterior_Cdir`, `cdir_domResp` (T18) | Lean ✓ |
| W6 IRV = 0 ⇔ all departures 0 | `irv_eq_zero_iff` (T20) | Lean ✓ |
| W7 one-expression bound ½, height-independence | `carved_single_le_half`, `exprInterior_towardA_iff` (T21) | Lean ✓. The formula f is **not** included (limit). |
| W8 ray dominance | `exprInterior_rayDom` (T22); for cells `exprInterior_tiltDom` (Obelisk/Cells.lean) | Lean ✓ |
| W9 outermost only | `exprInterior_outermost` (T23) | Lean ✓ (finite states; inapplicable to cells, TC-020) |
| W10 two routes, no drawing rule | `interior_two_routes`, `interior_growth_routes` (T24) | Lean ✓ (inapplicable to cells, TC-020; witnesses `cell_departure_bookkeeping_fails`, `cell_turn_raises_irv`) |
| W11 certificate | `interior_certificate`, `irv_certificate` (T25) | Lean ✓ |
| Section-6 answer yes | T26 (from T20, T22) | Lean ✓ via T20 and T22 |
| W12–W17, conditional | T27–T32 | Lean ✓, each with its condition stated (T27, T28 inapplicable to cells, TC-020; witness `cell_move_share_rises_hull_gap_falls`). *Archived 2026-11-10 (TC-032, W-086; note agent-written, session `62d1a55c`):* T27–T32 are kept in RULES §E3 as history, not theory |
| ι never a reading; never compatibility | T-Iota (SYNTAX); I28, I29 | ✓ (the Lean module never refers to L3, V or `outcome`) |
| 45° meaning stays open | `restingInterior_iff`, `mirror_iff`, labelled as not settling it | ✓ |
| §2 sentence replacement | [TC-012](../changes/TC-012-candidate-interior-prose-section2-draft.md) (SECTION2-DRAFT) | **Pending Will's yes on the exact wording** |
| Relation to G30 (Q30.1–Q30.5) | GAPS.md G32/G33 note | **Open: Will to say whether G32/G33 close G30** |


### Part 2: the TC-030 line under the Core.lean row


*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` now encodes W-054 (an agent moves cells toward a target; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`; this line is left as written until the carrier refresh.*

## SIGNATURE.md

### Header (the status paragraph as it stood)

**Status: every item in this file is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a row here restates a RULES.md item, that item's status is RULES.md's. *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written, tracker #223):* items marked **ADDED** stay added: no ruling supplies them. This file restates the approved text ([CURRENT-POSITION.md](../CURRENT-POSITION.md)) and adds precision, not theory. Since W-090, W-093 and W-105: a cell is one fixed spot of space, the same point at every moment at which it is present; expression is what sits at a cell; there is no content. Rows that say otherwise are marked as history where they stand.

### 1. Sorts: the history clause of Σ-S8a `Agent`

 *History:* W-008's "What works on content such that, to some varying degree, that content is expressed" (no referent after TC-020; D4 answered by W-054, whose reading said "moves cells"; reworded by TC-044 under W-105).

### 1. Sorts: the history clause of Σ-S9 `Expression`

 *History:* from 2026-10-22 to W-090, a cell was a label whose height and direction might differ between moments (W-017, W-024, W-025), a turned cell the same cell (W-026); expression was then read as "cell" (TC-020).

### 1. Sorts: the history clause of Σ-S15 `Normalization`

 *History:* Will's fixed cylinder was recorded on 2026-10-11 as the first candidate normalization (GAPS G11); `cylinderNorm` stays in Lean as mathematics. The TC-037 note that stood here (agent-written by the Claude Code session `62d1a55c`) is kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md).

### 2. Constants: the history clause of Σ-C1 `cone`

 *History:* from 2026-11-10 to 2026-11-11 the cylinder was an invariant of the model (W-088); no symbol of this file encoded it. The two dated notes that stood here (agent-written by the Claude Code session `62d1a55c`) are kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md).

### 2. Constants: the Σ-C5 row as it stood

| Σ-C5 | `exterior : Region := Point \ interior(cone)` | The space outside the theoretical cone. | S13 ("being filled outside of the theoretical cone") | R |

### 3. Function symbols: Σ-F28, Σ-F26 (with Σ-F27, Σ-P14) and their TC-030 lines

(Σ-F28 `ray : Content → Height × Direction`: the content's height and direction relative to A. It is readable only through an expression. Rule: expresses e = c → height(place e) = (ray c).1 ∧ direction(place e) = (ray c).2. Source G24 Q20b, Will 2026-10-11; basis R. **WITHDRAWN 2026-10-22 (TC-020, W-017, W-024, W-025). History: there is no content (W-105) and no fixed ray; the 2026-10-22 reason, that a cell's height and direction may differ between moments, is itself history since W-090 (a cell is the same point at every moment).**)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` encodes W-054 as it was put to him ("moves cells"; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. The carrier refresh is TC-045: this line is history.*

(Σ-F26 `cluster : Agent → Set Content`, nonempty: the associated content an agent works on; this relation is not the agent's identity (W-008; S54). Σ-F27 `subAgent : Agent → Agent → Prop`: one agent lies within another. Σ-P14 `GoalDirected : Agent → Prop`: its expressions together form a pattern with a reference configuration as an attractor, which the pattern tends toward and returns to when disturbed ("goal-directed" means the same thing, per Will). It is primitive and has no criterion; no detector is supplied. Source G27, revised by Q10b; basis R. L2 is never computed from agents: G14.) (History: these encode the old unit and do not carry over to cells. An agent drives what is expressed across cells (W-054, W-105); it is not a cluster of cells. No cell-form field is encoded.)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed: `Agents` encodes W-054 as it was put to him ("moves cells"; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. The carrier refresh is TC-045: this line is history.*

### 3. Function symbols: the history clause of Σ-F7 `config`

 *History:* TC-020's "the cells present, one point each" (`Cells.present`, `Cells.placesAt`) read cells as the things present.

### 3. Function symbols: the Σ-F8 row as it stood (with `expresses`)

| Σ-F8 | `expresses : Expression → Content`; `exprMoment : Expression → Moment` | *History* for `expresses`: the content an expression manifests; there is no content (W-018, W-105). `exprMoment`: the moment at which an expression is present. | S24; G07 (Will, 2026-10-11); W-105 | `expresses` history; `exprMoment` R |

### 3. Function symbols: the history clause of Σ-F18 `L2`

 *History:* from 2026-10-22 to 2026-10-29 whether it might be computed from cells was open (D5, "Unsure").

### 4. Predicates: history clauses of Σ-P11 (1 of 2)

 *History:* "Content is compatible with A iff Applicable" (no content, W-105).

### 4. Predicates: history clauses of Σ-P11 (2 of 2)

 *History:* "Candidate cutoff: Will's cylinder (explanation, not theory)"; there is no cylinder (W-092).

### 5. What the signature leaves out: the history clause of "No interior quantity"

 *History:* "No modeled interior is required (§2)". *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)):* `CURRENT-POSITION.md` §2 no longer says this: the 12 October wording that had replaced the sentence this item paraphrases was itself archived by TC-036, and TC-036 did not restore the earlier sentence (its settlement of line 65). The symbols of §6 below are history since TC-036, not theory.

### 6. The interior accounted from outside (the whole section)

#### 6. The interior accounted from outside (G32, G33: RULED, not ratified)
**Archived 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); W-091).** Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Note by the Claude Code session `62d1a55c` (agent-written): Σ-F30 to Σ-F33 and Σ-P15 (the pairing measured from A, "opposes", the dual interior, the interior residual and its share ι, and `Cdir`) are the angle test from A; they are no longer part of the theory and are kept below as history, with their counterpart in `CURRENT-POSITION.md` §2a moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). The Lean names stay as mathematics. Σ-F29 (`fromA`: a place measured from A, across and depth below A) stays as a quantity only: on the measures along lines from A he said: "what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?" (ledger `dec-20261110-measures-from-a-kept-no-meaning`); no meaning and no constraint is attached to it here. Σ-F34 was archived by TC-032. *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md), W-103; agent-written):* one condition built on the pairing is back in the approved text among the proved results: the cone, continued without end below A, is its own dual under the pairing that weights depth by one, exactly at 45°; for that one point W-103 sets aside W-091, and no meaning is given to the pairing. The rows below that picture expressions or cells moving in, out or along rays are history since W-090.
| ID | Symbol : type | Plain reading | Source | Basis |
|---|---|---|---|---|
| Σ-F29 | `fromA : Place → Plane × ℝ` | A place measured from A: horizontal position, and depth below A (1 − height), in one unit. | G33 (common unit, formerly ADDED; G10) | R; archived 2026-11-10 (TC-036) as theory; kept as a quantity only |
| Σ-F30 | `pair : (Plane × ℝ) → (Plane × ℝ) → ℝ`; ⟨⟨q,p⟩⟩ := pair (fromA q) (fromA p) | The dot product measured from A. | G33 (W1) | R; archived 2026-11-10 (TC-036) |
| Σ-P15 | `Opp p q :⇔ ⟨⟨q,p⟩⟩ < 0` | p and q oppose: more than a right angle apart at A. | G33 (W2) | R; archived 2026-11-10 (TC-036) |
| Σ-F31 | `exprInterior : Set Place → Set Point` (I(σ) for the places of σ) | The dual interior: the part of the cone no expression opposes. | G33 (W3) | R; archived 2026-11-10 (TC-036) |
| Σ-F32 | `irv : Set Place → ℝ≥0∞` (IRV); `iotaE`, `iota` (ι ∈ [0,1]) | The interior residual and its share of the cone's volume. ι is never a reading and never compatibility. | G33 (W4; limits) | R; archived 2026-11-10 (TC-036) |
| Σ-F33 | `Cdir : ClosureOperator (Set (Plane × ℝ))` | The directions at A spanned by the cone and the expression places. | G33 (W5) | R; archived 2026-11-10 (TC-036) |
| Σ-F34 | `convexHull`, `shadowCl`, `reach` as drawing rules; `DomResp` | Candidate drawing rules and the dominance-respecting class. **Candidates, not selected** (§12; G08/S50). Used only as conditions of T27–T32. **TC-020 (2026-10-22): the hull is dropped as a candidate for the rule L3 is built on (W-028); a rule constant along rays from A is excluded (W-021); the field is shadow, sector, Minkowski, fin. `DomResp` is the fixed-height sense; for cells T27–T28 fail as claims (Obelisk/Cells.lean).** **TC-025 (2026-10-27, W-040, "The four"): `reach` is no longer a candidate; it stays as a witness (`reach_not_domResp`), and for places in the slab its drawing lies inside the sweep drawing (`drawn_reach_subset_sweep`, Obelisk/ReachInSweep.lean). The candidates are shadow (`shadowCl`, `shadowOf`), sector (`Sec`), Minkowski sweep (`sweep`) and fin (not encoded in Lean). None is selected (W-031).** **Archived 2026-11-10 (TC-032; W-085, W-086, W-087): Will: "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact" (W-086); "[...] i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed." (W-087, from his second sentence; full words in theory/APPROVALS.jsonl). The drawing rules of this row, the tent (`shadowCl`, `shadowOf`) among them, are no longer candidates, defaults or part of the theory; the row is kept as history, and the Lean names stay as mathematics (note by the Claude Code session `62d1a55c`, agent-written).** | G33 (W12–W17); TC-020; TC-032 | R as conditions; rules not selected; archived 2026-11-10 |
| Σ-P16 | `Ceased`, `Appeared`, `Persists`, `Inward`, `Outward`, `ShrinkEvent`, `GrowthEvent`, `Outermost`, `OuterLE` | *History:* bookkeeping for content events between two records (no content, W-105; cells do not move, W-090). | deep pass | **ADDED** (names only); history |

**Unchanged:**
- **A** is only the origin of the pairing; no symbol computes A (§5). *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)): "the origin of the pairing" has no object since TC-036, because the pairing is archived; "no symbol computes A" stays.*
- **Codomain of `iota`:** it does not feed any argument of `L3`, `V` or `outcome`. This is enforced in the Lean module, which never refers to them. *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)): `iota` is archived with §6; the Lean fact stated here stays true of the module as mathematics.*


## SYNTAX.md

### Header (the status paragraph as it stood)

**Status: every item on this page is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a rule here restates a RULES.md item, that item's status is RULES.md's. *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written, tracker #223):* this page adds no theory. Since W-090, W-093 and W-105: a cell is one fixed spot, the same point at every moment at which it is present; expression is what sits at a cell; there is no content. Rules that say otherwise are marked as history where they stand.

### 1. Sorts (types): the history clause of the sort list

 *History:* `Content` (no content, W-018, W-105); TC-020's reading of `Expression` as a superseded unit and D4's open referent.

### 2. Terms: the history clause of T-Pl

 *History:* TC-020's form `place c s`, with a moment argument, let a cell's point vary between moments; the Lean `Cells` structure still has that form (LEAN.md §8).

### 2. Terms: the T-Ray row

| T-Ray | `Γ ⊢ e : Expression`, `expresses e = c` ⟹ `height (place e) = (ray c).1 ∧ direction (place e) = (ray c).2` | Content fixes the ray (G24 Q20b). This is an equation carried by the type of `Expression`. **WITHDRAWN 2026-10-22 (TC-020, W-017, W-024, W-025). History: there is no content (W-105) and no ray; the 2026-10-22 reason, that height and direction may differ between moments, is itself history since W-090.** |


### 2. Terms: "Interior terms (G32, G33)" and its table

**Interior terms (G32, G33):** **Archived 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); W-091).** Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Note by the Claude Code session `62d1a55c` (agent-written): the four rules below type the angle test from A (the pairing, "opposes", the dual interior, the interior residual and its share ι, and the rule that ι is never a reading); they are no longer part of the theory and are kept as history, with their counterpart in `CURRENT-POSITION.md` §2a moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). The Lean names stay as mathematics. *Note 2026-11-14 (TC-045, W-103; agent-written):* one condition built on the pairing is back in the approved text among the proved results (the cone, continued without end below A, is its own dual under it exactly at 45°); for that one point W-103 sets aside W-091, and no meaning is given to the pairing. No rule below is restored.

| Rule | Form | Effect |
|---|---|---|
| T-Pair | `Γ ⊢ p q : Place` ⟹ `Γ ⊢ ⟨⟨q,p⟩⟩ : ℝ` (`pair (fromA q) (fromA p)`) | The dot product measured from A. |
| T-Opp | `Opp p q :⇔ ⟨⟨q,p⟩⟩ < 0` | "Opposes" is more than a right angle at A. |
| T-Int | `Γ ⊢ X : Set Place` ⟹ `Γ ⊢ exprInterior X : Set Point`, `irv X : ℝ≥0∞`, `iota X : [0,1]` | The dual interior, the interior residual, and its share. |
| T-Iota | No typing rule takes ι into `L2`, `L3`, `V` or `outcome` | **ι is never a reading** (G33 limits). Writing ι into a verdict is ill-typed. |

### 3. Formulas: the history clause of the `GoalDirected` gloss

 *History:* G27's reading, "the expressions of agent g's content together form a pattern" (no content, W-105), and TC-026's "agent g moves cells" (reworded by TC-044).

## REVIEW.md

### Item 3 notes (the whole section)

#### Item 3 notes

- **Alternative weighed (strictly beyond the surface):** it would make every material-end expression fall outside Will's cylinder, and it would not deliver H1. It was rejected.
- **Apex:** the apex is A (S39), so no expression may sit there. Reasons: A is not an expression (S41); direction is undefined at the apex; content at height 1 approaches A without occupying it.
- **Lean:** `Place.Outside` now excludes the apex point; the new theorem `Place.not_apex` says no expression sits at A.


### Items 3 and 4 reopened in part (2026-10-22) (the whole section)

#### Items 3 and 4 reopened in part (2026-10-22)

Will's cell rulings ([TC-020](../changes/TC-020-cells-are-the-fundamental-units.md)) touch two of the five items. Item 3 (the geometry): A10 is withdrawn ("we're ditching the fixity of the height when measuring the departure ray.", W-017; "Different heights at different moments", W-025; azimuth "Can change", W-024), D10 has no referent, and A13 is narrowed for cells to height < 1 ("sliding straight out would constitute another A altogether", W-020). Item 4 (states and the gap): A6 is reopened ("Idk yet", W-029) and D9 has no referent (W-018, W-019). The approvals above stand as history; the affected encodings are marked in RULES.md and are not re-approved by this note. Items 1, 2 and 5 are untouched.

### Items 3 and 4 now: its first sentence as round 1 wrote it

Items 1, 2 and 5 are untouched by later rulings. In items 3 and 4, as the approved text now has them:

## STATUS.md

### The whole page as it stood (title included)

### Formalization status — October 12, 2026

Frozen original formalization bytes are preserved in `../proofs/upstream/` and the bound source snapshots. The live files in this folder include later authorized clarifications and proof-status corrections; they are not all byte-identical to the originals. See [the current reconciliation](../RECONCILIATION-20261020.md).

#### Current status

> **Note, 2026-11-11 (agent-written; Claude Code session `e13cf057`, tracker #148).** The title and the list below describe 12 October 2026, with dated notes where a later ruling overtook a line. For what is proved today and what each proof rests on, read [the claim map](../proofs/CLAIM-MAP.md) and [the seal's summary of what is proved](../../records/runs/20261111-seal/PROVED-SUMMARY.md). This note changes no status and no line below.

- Will approved the five-part encoding on October 11. S52 records that approval. The encoding is approved, not ratified as a whole.
- Will later adopted the interior core and the conditional outside links in the Claude research session. The current theory incorporates that result. The earlier blanket PROPOSED headers do not reverse the approval. *Overtaken 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); W-091):* Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). The interior core is no longer part of the current theory; its text moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md), and the conditional outside links were archived earlier the same day by TC-032 (note by the Claude Code session `62d1a55c` (agent-written)).
- The first relay reached the Hermes record as S44–S52. S53 applied the nine text changes. The later draft relay is not evidence of a completed delivery.
- The second request for a wording selection and administrative closure does not block the adopted result. The current theory uses the replacement sentence supplied with the original approved proposal. It does not claim Will selected the later alternative sentence. *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); note by the Claude Code session `62d1a55c` (agent-written)):* that replacement sentence (the interior not modelled independently, its accounted part fixed by the expressions) was archived by TC-036; the earlier sentence it replaced was not restored.
- The old statement that nothing is defined on the interior is historical. Section E of `RULES.md` and `Obelisk/Interior.lean` contain the adopted construction. *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); note by the Claude Code session `62d1a55c` (agent-written)):* Section E of `RULES.md` and `Obelisk/Interior.lean` now hold that construction as history and as mathematics, not as current theory.
- The State Law gives a verdict only for a well-formed window. Contradictory input receives no verdict. An early blanket statement about every window must be read with that condition.

#### Proof verification

Hermes ran `/Users/founder/.elan/bin/lake build` in the supplied formalization project during this closeout. It exited 0 and reported `Build completed successfully (8932 jobs)`. It replayed the existing Interior build with deprecation and linter warnings. This was an incremental build, not a cold dependency rebuild.

The copied source files have the same hashes as that project. `current-source/PRESERVATION.json` binds them. A passing Lean build proves the supplied formal statements under their encoded assumptions. It does not establish empirical validity, source completeness, a selected drawing rule, or whole-theory ratification.

The circle-segment formula is proved for one expression at height below 1 with positive departure, and its sharp Lipschitz bound in relative departure ρ ≥ 0 is proved; both remain outside the adopted theory. The meaning of 45° remains open. H1 remains a hypothesis. The interior share never enters L3, V or the State Law. *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); note by the Claude Code session `62d1a55c` (agent-written)):* the circle-segment formula, its Lipschitz bound and the interior share rest on the archived angle test; the formula and bound stay proved as mathematics, and the sentences of the approved text about them moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). The meaning of 45° stays open and H1 stays a hypothesis.

#### Sources

- Hermes `20261010_193414_91c09d`, m137251: apply the already ruled text without another approval.
- Claude research `0a7ed6aa-0643-4fcc-b4f4-937bbd926c3a`: adoption `153d770d-fc38-444d-aede-a007802c5638`; scope assent `4cf7e979-0943-4604-bd4e-2d3397c38ab5`.
- Closeout order: `hermes:20261012_141006_46a372/m137958`.
