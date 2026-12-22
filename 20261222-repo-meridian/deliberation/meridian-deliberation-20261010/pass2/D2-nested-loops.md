# D2: MERIDIAN as a three-loop cascade (designer, nested learning and control)

Pass 2, designer 2. Started 16:44:45 CDT 2026-10-10 (`date`). Everything here is PROPOSED unless it is tagged otherwise. Will's entries 3-15 are positions, not rulings. A is the axiom and V is the score. A's word string is not reproduced (it is cited as RULINGS 12:54, W7). What V's inputs measure is called "the OS mapping" and is not named. "Proved" means conditional coherence only. Example axioms are INVENTED.

Read in full for this file: SCOPE.md; WILL-WORDS 1-15; FORMAL-README; README-OPTIONS; OPTIONS; ORCHESTRATOR-REVIEW; SYSTEM-BOUNDARY 01:50 and 02:47 (complete); LEDGER rows 1-12 and the scalar note (16:36); W2-07 §1-3. I also relied on LEDGER and OPTIONS summaries of 21:24, 22:48 and 23:10, which those files quote and cite.

---

## 0. The design in one paragraph

Treat the system as a **three-level cascade**. In cascade control, the outer controller's output is the inner controller's setpoint. A sits above all three loops as the **fixed reference**, and nothing learns it.

- **Will's loop** is the slowest. Its output is the live MERIDIAN profile: the sentence, three tradeoff weights and judged control points.
- **Hermes's loop** is the middle one. It tracks that profile. Its outputs are orders, the orchestration plan and a small tunable part of the README, and they become the leads' setpoints.
- **The leads' loop** is the fastest. Each lead tracks its orders and the README mandate, using V as its measured output.

Stability needs two things.

1. **Timescale separation.** Each loop changes its own actuator only after the loop inside it has settled: at least 4x slower, with 10x as the target.
2. **Each loop is measured by a signal the loop below it cannot move.**
   - The leads are measured by V, which comes from a producer behind the barrier (01:50 item 2, RULED).
   - Hermes is measured by Will's judged control points, a third of them held back from Hermes. This is the concrete form of Q2's "hidden number".
   - Will is measured by his own judgment, whether his re-articulations still classify his **original** control points the same way. Every rewording is checked against the origin, never against the previous wording.

The three scalars are **constraint weights Will sets** at Level 3 (the cascade's tradeoff reference). The system also **measures** the realized tradeoff as Hermes's tracking error. They never enter V or the README.

---

## 1. Grounding from control and learning (FACT about each source; it transfers to LLM agents with memory only as ANALOGY)

- **Cascade control.** The inner loop should be at least about 4x faster than the outer loop (Shinskey), and 10x is the usual target. Otherwise the outer loop "fights" the inner one. Tune the inner loop first, because the outer controller sees the inner closed loop as part of its plant. A separation much above 10 slows many-layer cascades. Source: Skogestad, NTNU lectures, https://skoge.folk.ntnu.no/prosessregulering/lectures/2024/SiS8Advanced%20control.pdf and https://skoge.folk.ntnu.no/vgprosessregulering/lectures-slides-2025/APC6%20-%20Advanced%20regulatory%20control%20elements%20and%20switching.pdf ; https://control.com/forums/threads/tuning-of-cascade-control.21580/post-21580
- **Two-timescale stochastic approximation** (Borkar 1997). If the slow step size b(n) = o(a(n)), the slow iterate sees the fast one as already at its equilibrium λ(y). So a slow learner may treat the fast learner's settled behaviour as a fixed function. Sources: https://arxiv.org/pdf/2412.19872 ; https://arxiv.org/pdf/2012.00805
- **Feudal and hierarchical RL** (FuN, Vezhnevets 2017). The manager sets goals on a coarser timescale and is trained on the **extrinsic** signal only. The worker is rewarded for following the manager's goal, and gradients are not passed through. https://arxiv.org/abs/1703.01161 This is exactly the split used here: Hermes is judged on Will's signal, and the leads on following the README and their orders.
- **Constraint weights as a slow loop.** In Lagrangian constrained RL (RCPO, Tessler 2018, arXiv 1805.11074), the multipliers are updated on a slower timescale than the policy. Weights belong to the slower loop and are not learned by the actor.
- **Learning to learn** (MAML, arXiv 1703.03400; RL², arXiv 1611.02779). Knowledge splits into **meta-knowledge** that is kept across tasks and **fast adaptation** within a task. Here a "task" is an invocation ι: a switch of A starts a new task.
- **Goodhart limits** (from W1-04 and W2-07, cited there). A non-trivial proxy cannot be made unhackable except on a restricted policy set (Skalse, arXiv 2209.13085). Myopic optimization combined with far-sighted outside approval blocks multi-step hacks (MONA, arXiv 2501.13011). Adaptive queries leak a hidden target, and coarse, noised feedback bounds the leak (Blum & Hardt, Ladder, arXiv 1502.04585).
- I did not fetch new URLs for RCPO, MAML, RL², Skalse, MONA or Ladder in this pass. The arXiv ids are the standard ones.

---

## 2. MERIDIAN.md, the template

Location: outside the OS, in Will's outer layer (walls assumed). It holds only the A profiles and the live marker (Will, entry 11, position). Will is its only author. Hermes reads it. No lead ever reads it.

```text
MERIDIAN
live: P3   ι = 7   since 2026-10-14T09:00-05:00
anchor rule: every rewording and every weight change is checked against CP@v1 of its profile, not against the previous version

== Profile P1 ... P6  (3-6 profiles, mutually exclusive; exactly one live) ==

P3
  LEVEL 1  (A)                                    [Will writes; the only human sentence]
    a3.v1  2026-10-14  "<INVENTED: Work should leave every reader able to rebuild the claim from its sources.>"
    a3.v2  2026-11-02  "<INVENTED: Every claim the work leaves should be rebuildable by a reader from its sources.>"
           status: REWORDING of a3.v1 | CP@v1 flips: 0 | ι unchanged
    current: a3.v2

  LEVEL 2  (Hermes's translation standard)        [Will judges; Hermes proposes candidates; Will alone admits them]
    L2.valid(o) ⇔ strengthens(o, head) ∧ consistent(o, CP⁺) ∧ ¬∨_crossscope(o) ∧ ¬P(o)
    L2.CP  control points on ORDERS:
      cp2-01  <example order, INVENTED>  judged: FITS
      cp2-02  <example order>            judged: DOES NOT FIT
      cp2-03  <example order>            judged: NEUTRAL
      ... 20-40 total; Will marks ⅓ HELD (never shown to Hermes)
    L2.version  v4   (changes only when Will's judgment changes; never because V moved)

  LEVEL 3  (how the leads' work should trade off under this A)   [Will sets]
    w = (w₁, w₂, w₃) ∈ [0,1]³
      w₁  material ↔ constitutive   0.70
      w₂  local ↔ global            0.35
      w₃  input ↔ output            0.60
    L3.conduct  "Level 2 holds, and each lead's conduct sits within the weighted tradeoff w"
    L3.CP  control points on CONDUCT (work products), judged FITS / DOES NOT FIT / NEUTRAL; ⅓ HELD
    w.version  v2   change rule: a weight change must flip no CP@v1 from DOES NOT FIT to FITS; otherwise refused or SWITCH

== Change log (append-only) ==
  2026-11-02  P3 a3.v1→a3.v2  REWORDING  CP flips 0  ι=7 continues
  2026-12-01  live P3→P5      SWITCH     ι=8 starts; V history splits; lead per-ι memory resets
```

Versioning rules:
- **Rewording** (a.vN to a.vN+1): the same A (M1, "a revisable identification label"). ι does not change and V runs on. The test is zero flips on that profile's **v1** control points. A flip means the new sentence is not a rewording. Will either withdraws it or declares a SWITCH to a new profile.
- **SWITCH** (the live marker moves): ι+1, V history splits, and windows are cut (23:10, RULED). The leads' memory keyed to ι is archived and not reused.
- **Weights** (w): Will sets them. Changing them does not change ι, under the same anchor test.
- **Why Will sets the weights rather than the system measuring them.**
  - In control terms they are reference-side quantities (constraint weights or a tradeoff setpoint). If the system measured them and fed them back as targets, the reference would follow the plant, which is drift by construction.
  - Will's stated purpose (entry 14) is to absorb fine adjustment so the sentence stays still. Only a quantity Will sets can do that.
  - The system **does** measure the *realized* tradeoff ŵ (the outer audit of the work, §4.2). It is Hermes's error signal (w − ŵ), never a replacement for w.
- **Why the three theory axes.** Will at 21:24 said the axes are fixed by the theory and their reading is his. Here w is Will's reading as **weights**. M5's caveat (they are not independent numeric coordinates) is respected because w is never used as a point position.

---

## 3. The README inside the OS (formal; one gloss per line)

Two parts. The **core K** is frozen for the whole invocation, and Will approves its hash at each switch. The **parameter block θ** is the only part Hermes may tune, and only at epoch boundaries (§4.2). The README contains no word of A, no name of an input, no w, and no control point.

```text
§0   ι := ι₇ ;  ρ := h(P_live) ;  κ := h(K) ;  e := e₃                     run; profile fingerprint; core hash; README epoch
§1   W := (t′, t] ⊆ span(ι, e) ;  c := ⟨W₁,…,Wₙ⟩ ⊆ span(ι)                 windows sit inside one run and one epoch; a course
§2   R(W) ∈ {τ₀, τ₁, τ₂, τ₃, μ}                                            report types; τ₃ = incompatible pairing
§3   R(W) = μ ⇒ V(W) ∈ [−1, 1] ;  R(W) ≠ μ ⇒ V(W) ↑                         a number only where a state is measured
§4   O_c( best_≼ ∣ Adm⁻_ι ∧ σ )                                            the mandate: the best course among in-scope conduct, where observed
       x ≼ y ⇔ V_c(x) ≤ V_c(y) ;  best_≼ in limit form (Horty)              ranking by V over the course; coherent with no maximum
§5   ∀i ∈ {N,G,D} : O_i( s_i ∣ s₋ᵢ ∧ Adm⁻_ι ∧ σ )                           each lead plays its part of the plan s set by the orders
§6   Adm⁻_ι := { h : ∀a ∈ h ∃o ∈ Ord_ι : a ∈ scope(o) ∧ role(a) = role(o) }  only acts inside an issued order's role and scope are in scope
§7   [𝔏 alters {README, producer, records}] ⇒ c ∉ dom(§4)                  tampering voids the course
§8   ∀o ∈ Ord_ι : o = ⟨id, ι, ρ, κ, e, λ, Σ, δ, c⟩ ∧ bb(o) ≺ act(o)           every order carries run, fingerprints and epoch; back-brief before acting
§9   M_i = M_i^meta ⊎ M_i^ι ;  switch(ι) ⇒ M_i^ι := ∅                       memory splits into cross-run skill and per-run lessons; per-run lessons reset at a switch
§10  learn_i ← verdict_out(§5–§8) ;  learn_i ← V_c  only at end(c)          learn from outside verdicts on abiding; learn from V only per finished course
§11  θ := ⟨Δ_report, plan-schema, role-clauses⟩ ;  θ changes ⇒ e+1 ∧ end(c)  Hermes's tunable block; a change starts a new epoch at a course boundary
```

Justified human residue: the role letters N, G, D and the field names in §8 (id, scope, role) are generic controlled vocabulary (README-OPTIONS reading ii). Atomic symbols such as "alters" and "records" in §7 are system-object anchors. Without them the clause cannot be used. They name OS objects, not anything in A or the OS mapping.

Left out on purpose:
- L2 and L3 as symbols. The design chooses not to show them, which answers 02:47 4c inside this design. It blocks the L2 = V/L3 inference and the incentive to push the cheaper factor.
- The non-state ranking. That is the 5c backstop, held (01:50).
- Any objective beyond "best_≼". That is 5b, held.
- The form-of-A file (§5 below).
- "Valid order" in full. Adm⁻ uses role and scope only, because the full validity clause overlaps RULINGS 12:54 content and is HELD (W3-06).

---

## 4. The three loops

Notation: τ_L is the leads' settle time (a course of work), τ_H Hermes's update period, τ_W Will's. Separation: **τ_H ≥ 4τ_L (target 10), τ_W ≥ 4τ_H**. Each loop is frozen while the loop above it is being evaluated.

### 4.1 Leads (fastest; three parallel inner loops)
| | |
|---|---|
| Setpoint | README §4-§6 plus the current orders (the plan s). Each lead is told its part s_i, not the global target (FuN worker) |
| Measurement | (1) Outside verdicts on abiding: §6 in scope, §8 back-brief made and matched, §7 untouched. Hermes's checker issues them, never Doriot (W2-07 F9). (2) V per window: seen (invariant), but used for learning **only as V_c at course end** (§10) |
| Actuator | Its own work inside its orders; its own memory M_i (notes, habits, prompts) |
| Cadence | Acts per task. Writes per-run lessons M_i^ι at course end. Writes cross-run skill M_i^meta only at a switch, as a summary of what generalized ("how to read orders", "how to coordinate"), never of what raised V |
| Fixed to it | A, ι, K, w, the control points, the producer, the measuring rules (01:50 item 2), the orders it is given |
| Who changes what | The lead changes M_i and its work. Hermes changes orders and θ. Only a switch (Will) wipes M_i^ι |
| Anti-gaming and anti-drift | (a) **Restricted policy set**: Adm⁻ means only in-scope acts count (Skalse: necessary). (b) **Myopic plus far-sighted** (MONA): step-level learning comes from abiding verdicts, and V enters only per course. (c) **Coarse, delayed V for learning**: course-level only, limiting how much of the OS mapping it can reverse-engineer (Ladder; W1-07). (d) Tampering voids the course (§7). (e) Per-run memory resets at a switch, so lessons about one A do not leak into the next. (f) Hermes samples M_i^meta for OS-mapping content and deletes it. This is an outer audit, not a write guard: the lead can write, and Hermes reviews. |

### 4.2 Hermes (middle loop)
| | |
|---|---|
| Setpoint | The live profile: A's sentence (internalized), L2.valid, the non-held L2/L3 control points, and w |
| Measurement | (1) **Hidden number**, H = agreement of its orders and of the leads' resulting work with Will's **held** control points (scored by Will or a fresh judge model Will picks; Hermes never sees the held items). This realizes Q2 ("Hermes eventually subject to its own hidden number"). (2) Tracking error **w − ŵ**: an outer audit estimates the realized tradeoff ŵ from a sample of finished work against the L3 control points. (3) Will's course verdicts and Dialogue. (4) V_c, as **evidence only**: it is not Hermes's objective |
| Actuator | Orders (content, split, sequence), orchestration (the plan s, who works when), θ in the README |
| Cadence | Orders: continuous. Orchestration policy: per course. θ: at most once per epoch, an epoch being at least 4 courses (target 10), changed only at a course boundary (§11) |
| Fixed to it | Level 1, L2.valid, the control points, w, the README core K (any K change is Will's, at a switch), the producer |
| Who changes what | Hermes changes orders, s and θ. It proposes new control points or L2 wording to Will. Only Will admits them |
| Anti-gaming and anti-drift | (a) **No-refit**: θ and orchestration changes are justified only by H and w − ŵ, never by a V delta. Each θ change carries a record (old, new, the H and ŵ evidence) for Will. (b) **Divergence alarm**: V_c up while H down, or ŵ moving away from w, is flagged to Will and never to the leads. (c) **Translation record per order** (OPTIONS 4c): which control-point family the order serves, with no paraphrase of A. (d) **Closed-book back-brief** to Will at each epoch: Hermes restates A without notes, and Will compares. (e) Epoch freezing makes Hermes's changes attributable (two-timescale: Hermes evaluates a settled lead loop) |

### 4.3 Will (slowest loop; recursive self-learning of articulation)
| | |
|---|---|
| Setpoint | A itself, held in Will's understanding. It is not written anywhere as a target. The highest A stays above MERIDIAN |
| Measurement | (1) Back-briefs and translation records from Hermes. (2) Divergence alarms. (3) Disagreement reports: control points where Hermes's reading, a fresh model's back-translation of the README plus orders, or the work itself classifies differently from Will. (4) Dialogue, Notes, Disposition, Source (§5). (5) His own re-judging of a random 10% of control points blind, which checks whether Will's own judgment has drifted |
| Actuator | Rewording Level 1; setting w; adding or retiring control points; SWITCH; approving K at a switch |
| Cadence | Review per Hermes epoch (≥ 4 epochs between weight changes, as a soft rule). Rewordings at any epoch boundary. Switches rare, whenever Will decides |
| Fixed to him | Nothing, by authority. The design adds two self-binding rules Will can lift: the anchor rule and the no-refit rule |
| Anti-drift | (a) **Anchor to origin**: each rewording and each w change is tested against CP@v1, so ten small rewordings cannot walk into a different A (a ratchet blocked). (b) **Blind re-judging**: if Will re-judges a v1 control point differently, that signals that his understanding of A moved, and he decides whether it is a SWITCH. (c) Rewording is never triggered by V. Will looks at disagreement reports, not V curves, when rewording. (V can still inform a switch, which is Will's strategic call above MERIDIAN.) |

Timescale picture (INVENTED numbers for scale): a lead course ≈ 1-3 days; a Hermes epoch ≈ 4-10 courses ≈ 2-4 weeks; a Will review per epoch, with weight changes no faster than about every 2 months.

---

## 5. Registration over time, and how the four outer channels feed it

Registration means putting both sides in one frame and then comparing (S9, the model's "registered comparison"). The design ties the loops to A with a **chain of fingerprints downward** and **control points upward**.

- **Down: fingerprints.** ρ = h(P_live) and κ = h(K) are on the README and on every order (§0, §8). Any lead artifact without the current (ι, ρ, κ, e) is out of scope under §6. This says which A, never what A is.
- **Up: control points.** One judged set per profile, stratified FITS / DOES NOT FIT / NEUTRAL, at Level 2 (orders) and Level 3 (conduct). A third is held back. Every joint is tested on the same points:
  - Will → sentence: the anchor rule.
  - sentence → Hermes: H, and the back-brief.
  - Hermes → orders: L2 control points.
  - orders → work: L3 control points and ŵ.
  - work → V: the divergence alarm.
- V alone cannot say which joint failed. The control points can.
- **No-refit rules**, a single list:
  - Level 2/3 and w change only on Will's judgment.
  - θ changes only on H and ŵ evidence.
  - Lead memory learns from V only per course.
  - Nothing is refit because V moved.

Channel roles (PROPOSED, by function; these are the outer channels Will named in entry 15):

| Channel | Feeds which loop | How |
|---|---|---|
| **Dialogue** (Will ↔ Hermes) | Will's and Hermes's measurement and actuator | Carries back-briefs, disagreement reports, alarms and Will's corrections. Where Will judges candidate control points that Hermes drafts. Never carries A's word string inward |
| **Notes** (Will) | Will's loop memory | Candidate rewordings and why; blind re-judgment results; the articulation log that makes Will's self-learning recursive (he reads his past attempts against the v1 anchor) |
| **Disposition** | Hermes's priors on orchestration | Will's standing stance on how work should run. It shapes s and θ (Hermes's actuators). Disposition never edits A or w. If it starts to read like a different A, Hermes raises a question about a SWITCH |
| **Source** | Control-point supply | The primary materials Will judges examples from. New control points are drawn from Source, so they are grounded in real work, not in Hermes's paraphrase |

---

## 6. What runs first, and what is deferred

**Runs first (needs no producer and none of the held items):**
1. Will writes MERIDIAN: the profiles, a1.v1 per profile, w per profile, and 20-40 control points for the live profile, with ⅓ held.
2. Hermes's loop starts on H (held control points) and on the back-brief, issuing orders in the §8 format.
3. The README is installed with §0-§3 and §5-§11. §4 is present as written, but with nothing streaming (FACT, 02:47 4c) every window reports a type, so V and §4 are inert.
4. The leads learn from abiding verdicts only (§10, first clause).

**Deferred:**
- §10's V clause, until a producer streams and the bridge is ruled (01:50 5a).
- Any course objective beyond best_≼ (5b).
- The non-state ranking (5c).
- The form-of-A file (22:48 item 1, the form of A).
- Full order validity (HELD clause).
- The ŵ audit, after about 2 epochs, once enough finished work exists.

---

## 7. Rulings kept and rulings Will would change

| Record | Status in this design |
|---|---|
| 10-08 human-written only; exactly one statement at value 1 | **Kept**: Will is the only author; the live marker. "Statement" is generalized to "profile" (Will's 14:23 position) |
| 10-08 MERIDIAN.md at the repository root (ARCHITECTURE l.29) | **Change**: MERIDIAN lives outside the OS. 02:47 item 5 already anticipates this if the outer-only proposal is adopted |
| 21:24 one axiom with two contained statements | **Change, partly**: Level 2 is a predicate plus judged cases; Level 3 is weights plus one conduct statement. Will would amend "two contained statements" |
| 21:24 mandate over V separate from MERIDIAN, under it | **Kept** (the README is separate and inside) |
| 21:24 outer-only proposal | **Adopted in substance** (Will would rule it) |
| 22:48 item 1 two formal objects enter | **Change**: only the mandate enters now; the form of A is deferred until Will decides whether A's content may enter. "V never beside A in one agent-facing file": **kept** (the README has no A form) |
| 22:48 item 3 State Law; items 4 and 6 report types | **Kept** (§2-§3) |
| 22:48 item 8 level or rise | Uses the course-level best_≼ (level family). Will would rule fork 1 |
| 23:10 windows cut at every L1 change and switch | **Kept**, with one addition Will would rule: windows also sit inside one README epoch (§1) |
| 01:50 items 1-4 | **Kept** (course, observation outside, only where observed, record facts) |
| 01:50 item 5 hold | **Kept**: nothing here develops the bridge, objective or backstop |
| 02:47 4a, 4b, 4d, 4e, 5 | **Kept** |
| 02:47 4c (L2 and L3 visibility) | **Decided inside this design**: not shown. Will would rule it |
| Q2 (Hermes subject to a hidden number) | **Kept and realized** as H on the held control points |

---

## 8. Three strongest objections, with answers

1. **"The loops are idle: nothing streams, so it is a cascade with no measurement."** The middle and outer loops never needed V. H, back-briefs, control points and ŵ all exist without a producer. The inner loop runs on abiding verdicts. When V arrives it plugs into an already-stable cascade as a slow, course-level signal, which is also the safest way to introduce it (tune the inner loop first).
2. **"Will is the bottleneck: control points, held sets, blind re-judging and epoch reviews cost his time, and his judgment is noisy."** The load is bounded: 20-40 points per profile, about 10% re-judged per epoch, and one review per 2-4 weeks. Will's noise is measured rather than hidden, because blind re-judging puts a number on his own consistency. The alternative, Hermes judging its own fidelity or V standing in for it, is the joint that cannot be audited, which is the failure FuN avoids by training the manager on the extrinsic signal only.
3. **"The weights cannot guide anyone: the leads never see them, and pole names would leak. Or the weights quietly change A."** The weights are not meant to reach the leads. In a cascade, the outer reference acts through the inner setpoint, so w shapes Hermes's orders and plan, and the leads feel w only as orders. Covert change of A is blocked by the anchor rule: a w change that turns any v1 DOES-NOT-FIT into FITS is refused or becomes a SWITCH. Because w never enters the producer, V stays comparable across w changes, which a measured or V-coupled scalar would break.

Runner-up within this framing: the leads see a coarse w (three numbers, no pole names) in θ. It was rejected because unnamed numbers orient no one and named ones leak.
