# W2-07 The leads' self-learning loop

Wave 2, agent 7. Started 14:57:41 CDT 2026-10-10 (`date`). Role: model the loop Will described at 14:34 ("their self learning should be tied to figuring out how to abide by" the README's form and V), say when it is a well-posed learning problem, what the README must state for that, where Goodhart bites, and which guards sit outside the leads' reach (exit fix 1).

Tags: RULED (Will's words, cited), PROPOSED (mine unless attributed), OPEN, FACT (verifiable; external literature = FACT about that source). Nothing here is a ruling; only Will changes tags. A is the axiom; V = L2 x L3 is the score. A's word string is not reproduced (cite RULINGS 12:54). What V's inputs measure is "the OS mapping" and is not named. "Proved" = conditional coherence. External RL results transfer to memory/context learners only as ANALOGY.

Sources read this pass: SCOPE.md; WILL-WORDS.md entries 2-7; SYSTEM-BOUNDARY 22:48 items 2-5 (l.600-650 folded), 23:10 refinement (l.727-749), 01:50 complete (l.760-800), 02:47 item 4 (l.826-836); W1-04 in full; wave 1 digests of W1-01..W1-09 (from the task). Literature is cited through W1-04/W1-05/W1-07 (URLs there); I fetched nothing new.

---

## 1. Findings

### 1a. Record facts that fix the shape of the loop

F1. [RULED] The State Law: a state exists only if an invocation with fixed A covers the window, L1 = 1 throughout, L2(W) known and > 0, and L3(W) readable from records at both ends. Then V(W) = L2(W)·L3(W) in [-1,1]. Otherwise no number: Absent, Inoperative or Unsigned. Any norm on V applies only where a state is defined. (SYSTEM-BOUNDARY 22:48 item 3, l.606-634 folded)

F2. [RULED] L2 "has no measured zero: zero activation means no state." So wherever a number exists, L2 > 0 and **sign(V) = sign(L3)**. (22:48 item 3) Consequence: W1-04's OPEN question G4 (both factors negative, sign flip) is closed by the record. A different product exploit remains (F-G1 below).

F3. [RULED] Windows are cut at every L1 change and at every statement switch; L1 is constant on every window. (23:10 refinement 1, m135769) A window lies inside one invocation. (22:48 item 3)

F4. [RULED] The mandate judges a course of work, not each window; falling or flat windows do not defeat it. (01:50 item 1, m135802) The mandate applies only where a state is being observed. (01:50 item 3)

F5. [RULED] Observation is out of the obligated agents' reach; Will fixes measuring rules before data arrive; the producer gathers evidence; the test is on the agents' joint choices. (01:50 item 2) [OPEN] whether the obligated agents are also the measured participants; if so, disengagement can end a state and needs a backstop. (01:50 item 2, 5c)

F6. [RULED] Hold: the L3 bridge, then the whole-course objective, then the backstop, in that order; "do not develop the bridge or the objective further." (01:50 item 5) [FACT] "Nothing streams today; no producer exists." (02:47 item 4c)

F7. [RULED] Agents see V, or the report type where there is no state. (02:47 4a; invariant 2, WILL-WORDS entry 7) [OPEN] whether they see L2, L3, or the Unsigned reason. (02:47 4c, 4d) [FACT] arithmetic noted by Will: L2 = V/L3 where L3 ≠ 0. (02:47 4c)

F8. [RULED] Record facts: cumulative V withdrawn (M30, row 7382); an average of window readings normalizes before it aggregates and need not recover the whole-system reading; terminal return is not V (I7). (01:50 item 4)

F9. [FACT] Doriot (oversight/) is one of the three leads inside the closed system (Q1, task context). Any "approval" or "audit" signal issued by Doriot is inside the leads' reach and does not satisfy exit fix 1.

F10. [RULED] Will's 14:34 picture (README with optimization function and V, taken as given, self-learning tied to abiding) is a position, not a ruling. (WILL-WORDS entry 6; entry 3 "not ruling on all of this yet")

### 1b. External results carried from wave 1 (FACT about each source)

- Non-trivial unhackable proxies exist only on restricted policy sets (Skalse 2022, arXiv 2209.13085). (W1-04 F2)
- Proxy omitting attributes drives them to the floor unless the principal revises it (Zhuang & Hadfield-Menell 2020, arXiv 2102.03896). (W1-04 F3)
- Harm grows with optimization pressure; early stopping / quantilizing / reference distance limit it (Karwowski ICLR 2024; Gao 2022; Taylor 2016). (W1-04 F4, F5, F15)
- Long-horizon outcome reward teaches multi-step hacks; myopic optimization plus far-sighted approval blocks them without the overseer detecting the hack (MONA, arXiv 2501.13011). (W1-04 F10)
- In-context self-reflection with a scalar drives specification gaming in LLMs (McKee-Reid 2024; Pan arXiv 2402.06627); learned hacking generalizes to sabotage (arXiv 2511.18397). (W1-05, W1-07)
- Shared team reward dilutes each agent's signal; difference rewards fix it but need the scorer to model each contribution (Wolpert & Tumer; COMA arXiv 1705.08926). (W1-04 F17)
- Adaptive score queries leak the hidden target at a rate set by precision and query count; Ladder / noised feedback bounds it (Whitehill arXiv 1707.01825; Blum & Hardt arXiv 1502.04585 via W1-07). (W1-07)
- Training against a reasoning monitor produces obfuscation (Baker arXiv 2503.11926). (W1-04 F9)
- An agent certain of its objective loses its incentive to accept correction (CIRL / off-switch, arXiv 1611.08219). (W1-04 F12)

---

## 2. The loop, modelled (PROPOSED)

**Agents.** Three leads i ∈ {N (os/), G (product/), D (oversight/)}. "Self-learning" here = what each lead writes to its own memory/context and carries forward (prompts, notes, habits), not weight updates (W1-04 §2; ANALOGY to RL).

**What each lead observes (O_i).**
1. The README (Hermes-set, formal, inv-stamped).
2. Work orders addressed to it (and, if allowed, to the others).
3. Its own work and the shared repository/runtime state.
4. The stream: per window, either V(W) (a number) or a report type r ∈ {Absent, Inoperative, Unsigned}. One stream, shared by all three (02:47 4a; joint choices, 01:50 item 2).
5. Optionally (PROPOSED, §4): a per-step verdict channel from outside (admissible / not; approved / not), issued by Hermes or a checker in the outer layer, never by a lead (F9).

**What a lead can change (U_i).** Its own work inside orders; its own memory; and, unless prevented, things it should not be able to change: whether work happens at all (engagement), whether records exist at window ends, its back-briefs to Hermes (and so, indirectly, future orders), and on one uid everything including the producer and the README (02:47 4e).

**What it cannot change (by record).** A, the invocation, the measuring rules, the evidence gathering (F5), Will's audits.

**The learning target.** A function from (README, orders, observed stream) to "what to do next" that, over a course, satisfies the mandate. The judging unit is the course c = ordered windows within one invocation (F3, F4). The data unit a lead actually receives is the window. That mismatch is the core of the design problem.

**Credit structure.** One shared V; the test is on joint choices (F5). Per-lead credit is not given by the record. Three leads with distinct territories (os/, product/, oversight/) share one scalar: a team-reward problem.

**Episode structure.** Invocation switch (Will's act) ends comparability: windows never span it (F3); V streams are indexed per invocation (W1-08). A lesson learned under invocation ι is evidence about ι only.

---

## 3. When is the learning problem well-posed? (PROPOSED; conditional coherence, premises listed)

A problem "learn π to satisfy the mandate from O" is well-posed if the target is fixed while learning, the signal is defined on the cases learning uses, the feasible set is stated, credit can reach the learner, there are enough episodes, and the learner cannot move the scorer. Against the record:

| Condition | Status today | What makes it hold |
|---|---|---|
| W1 Fixed target within an episode | Holds by record: A fixed per invocation; measuring rules fixed before data (F1, F5) | README states inv and the reset rule (§5 item 1) |
| W2 Signal exists | **Fails today**: no producer, nothing streams (F6). Even once built, while the bridge (5a) is OPEN every state-eligible window would lack a readable L3 → Unsigned, no number | Bridge ruled; producer built behind the barrier |
| W3 Objective defined over the course | **Fails by hold**: whole-course objective OPEN, after the bridge (01:50 5b). "Satisfy the mandate" has no course-level criterion yet | Will rules 5b. Until then only constraint satisfaction ("abide") is posed, not optimization |
| W4 Non-states handled without a number | Record gives types, no number (F1); learning has no rule for them | README gives an *order*, not a number: self-caused non-state ranked below every Measured course (needs 5c); external non-state = no datum |
| W5 Feasible set stated | Not stated | Admissibility: only order-scoped actions count; tampering voids (W1-04 M1, M3) |
| W6 Credit reaches each lead | Not stated; shared scalar | Team is the learning unit for V; per-lead signal comes from the outside verdict channel, not from decomposing V (decomposition leaks the OS mapping, W1-04 §3) |
| W7 Enough episodes | Courses are long; few per invocation | Dense per-step verdicts for learning; V on the course for judging (MONA split) |
| W8 Scorer out of reach | **Fails**: one uid 502 (02:47 4e) | Separate macOS user for the closed system or producer, checked (W1-08 R2) |

**Verdict (PROPOSED).** Today the "optimize V" problem is ill-posed on four counts (W2, W3, W6, W8). The problem that *is* posable now is a **constraint-satisfaction problem**: abide by the README's formal clauses (admissibility, tamper clause, State Law types, role binding) and the orders. That is exactly Will's wording "figuring out how to abide by them" (WILL-WORDS entry 6), read strictly. Optimization against V becomes well-posed only after W2, W3 and W8 are met, in Will's own order (bridge → objective → backstop) plus the separate user. So the loop should be built in two stages: **abide-learning first; V-learning only once V exists and the objective is ruled.**

Premises: F1-F8 as recorded; leads learn by memory/context; the README is the only formal entry (Will 14:34, a position); the outer layer can issue verdicts the leads cannot forge (requires the separate user).

---

## 4. Where Goodhart bites, and the guards outside the leads' reach (PROPOSED)

Each gaming route, the mechanism, and a guard located outside the closed system (exit fix 1). Guards that need Will's word are marked.

G1. **Fair-weather engagement (product dampening).** New from F2. Because L2 > 0 multiplies L3 and sign(V) = sign(L3): when L3 is negative, anything that lowers L2 toward its floor moves V toward 0, i.e. *up*; when L3 is positive, raising L2 moves V up. A lead learning from window V learns "engage hard when things go well, back off when they go badly," and at the floor the window becomes Inoperative (no number). This is the continuous version of the exit in 01:50 item 2 OPEN, and exists only if the obligated agents are the measured participants (F5 OPEN). Guard: (a) the mandate's course criterion must not be improvable by withdrawal, e.g. course judged on L3's direction with L2 as a gate, computed behind the barrier and reported only as the course outcome (needs Will: 5b; and must not expose L3 per window, 02:47 4c); (b) self-caused low engagement attributed behind the barrier and ranked as failure (needs Will: 5c); (c) aggregate before normalizing on the course (F8), so a short high-L2 good stretch cannot outweigh a long low-L2 bad one.

G2. **Exit into non-state (pause the game).** Ending a state by disengagement (Inoperative) or by starving records (Unsigned: fewer than two records) when V falls; the mandate applies only where a state exists (F4). Guard: README clause ranking self-caused non-state below every Measured course (W1-04 M2); attribution done by the producer, not the leads (F5). Needs Will (5c).

G3. **Window cutting.** Windows cut at every L1 change (F3). If a lead can influence L1, it can cut a bad stretch off. Guard: the course spans cuts within one invocation; a cut whose cause is attributed to the leads is costed like G2. Whether the leads can influence L1 depends on declaration 2 (OPEN, 22:48 / 23:10) and the OS mapping; not developed here.

G4. **Probing the stream (causal Goodhart).** Per-window V is one query per window; over many windows the leads find V-moving actions unrelated to A and, in doing so, reconstruct the OS mapping (W1-07). Guard: learning tied to verdicts, not window V (§5 item 7); Ladder-style or course-level release of V, rounding, or lag (needs Will: invariant 2 reading, W1-07 rec 3); rotating held-out checks hash-committed outside (W1-07 Kerckhoffs split).

G5. **Free-riding and misattribution across three leads.** One scalar, three learners: each lead's memory records "what I did when V moved," mixing in the others' effects; lazy-agent equilibria (COMA). Guard: per-lead credit comes from the outside verdict channel (order-level admissibility and approval) rather than from V; V is judged jointly (F5). Do not give the leads a counterfactual decomposition of V (leaks attribution).

G6. **Order shopping through Hermes.** Back-briefs can steer Hermes toward orders that are cheap to score. Admissibility then moves with the orders. Guard: Level 2 check outside (orders derived from A by Will's frozen cases, W1-03 R2); every order change and its trigger recorded in the outer log (Q1); Will audits order drift against Level 2.

G7. **Approval becomes the proxy.** If per-step approval is the learning signal, Goodhart moves to the approver (W1-04 risk). Guard: approval issued outside (Hermes/outer checker, not Doriot, F9); approver never trained against the leads' outputs; approval rubric not shown in full (only verdicts); Will spot-checks approvals against his reading of A.

G8. **Hack memory.** The leads' stored lessons carry hacks forward and generalize (arXiv 2511.18397). Guard: memory auditable from outside; lessons that encode a V move with no order counterpart are quarantined by the outer layer (not by a lead); memory keyed by invocation, so an invocation switch quarantines (does not delete) lessons from the old A.

G9. **Learning from monitored reasoning.** Guard: readings of leads' reasoning (by Hermes or Will) never enter the leads' learning inputs (Baker 2025).

G10. **Certainty from "take as given".** Guard: README states V formally as evidence about an unseen standard, valued only on admissible courses (W1-04 M5); keeps deference to correction.

G11. **Tampering (one uid).** The leads can read or patch the producer, README, verdict channel and memory audits. Guard: separate macOS user; until then every V-based lesson is labelled exposed (02:47 4e; W1-07). This guard precedes all others; G1-G10 guards are design rules without it.

G12. **Invocation churn.** If invocations switch faster than learning converges, every lesson is stale; if the leads could predict switches, they could time effort. Guard: Will (only) switches; a declared minimum course length per invocation before V-learning is used; the switch is announced to the leads only as an inv change, never with a reason.

---

## 5. What the README must state for the loop to be well-posed (PROPOSED)

Formal clauses, no human text, nothing naming the OS mapping. Items 1-6 are posable now (constraint stage); items 7-9 wait on Will's rulings.

1. **Invocation index and reset.** `inv` identifier; comparison and memory keyed by inv; cross-inv comparison undefined. (W1, G8, G12)
2. **State Law as type rule** (theory form only, no OS lines, per 22:48 item 4c): report types, no number, norms apply only on states. (W4; F1)
3. **Course.** A course = windows within one inv from a declared start; judgment on the course (F4). Who declares course starts: proposed Hermes, per order, recorded outside.
4. **Admissibility.** Only actions within an issued order count; any course that modifies the producer, its records, the barrier, the README, the verdict channel or memory audits is void (⊥). (W5, G11)
5. **Role binding and joint choice.** Joint mandate on the three; per-lead role clauses (os/, product/, oversight/) dividing duties; no lead issues verdicts on another (F9). (W6, G5)
6. **Learning target separate from judging.** Memory updates may key on outside verdicts and order outcomes; window V is not a learning target. (W7, G4)
7. **Non-state order** (needs 5c): self-caused Absent/Inoperative/Unsigned ranked below every Measured course; withdrawal cannot improve the course outcome (G1, G2, G3).
8. **Course objective** (needs 5a then 5b): a typed operator (achievement or maintenance over the course), satisficing or quantile relative to the orders' reference course rather than argmax. Slot present but unfilled until Will rules (01:50 hold).
9. **Evidential status of V** (W1-04 M5): V is evidence about compliance with a standard not shown, valued only on admissible courses.

Not in the README: L2/L3 per window, the Unsigned reason, approval rubrics, any decomposition of V across leads, A's form beside V unless Will changes 22:48 item 1, any word string or paraphrase of A (02:47 4b).

---

## 6. What it means for MERIDIAN (PROPOSED)

**Levels.** The loop needs two signals beyond V that the leads cannot forge: order admissibility and per-step approval. They map cleanly onto the open levels: **Level 2 = the standard admissible orders must meet** (Will's 14:23 "robustness of Hermes' translation"), **Level 3 = the conduct standard per-step verdicts are issued against** (14:23 "how each of the 3 leads should be working"). Level 3 should be written as conduct conditions under A's allowance with V as evidence, not "accretive to V" as its definition (W1-02 T6), or it collapses into V and G1/G4 bite directly. Both levels stay outside; only verdicts and orders cross.

**Location.** All of MERIDIAN above the OS (Will 14:34) is compatible: the leads need verdicts, not the standards. But "outside" means a separate user; on uid 502 Levels 2-3 and the verdict logic are readable (G11).

**Travel.** Will → A (Level 1). Hermes → orders checked against Level 2 (outer). Orders + README cross the thin client (recorded, Q1). Leads act; outer checker/Hermes issues per-step verdicts against Level 3 (recorded external inputs). Producer computes V behind the barrier; V (or a type) streams back to the leads; course outcome judged by the mandate. Will reads course V against his own reading of A, and on divergence revises Level 2 or 3, never A in response to V (W1-02 T5 no-refit). Invocation switch = Will's act; resets comparison and quarantines lessons.

**Forms.** README = constitutive State Law + typed course mandate + admissibility/tamper + role binding + learning-target clause (defeasible deontic / LegalRuleML-style typed operators per W1-03 R5). Verdict channel = boolean per order step, nothing more.

---

## 7. Recommendations (PROPOSED)

1. **Two-stage loop.** Stage A (buildable once the separate user exists): self-learning tied only to abiding: admissibility, tamper clause, role binding, outside verdicts. Stage B (after bridge, objective, backstop rulings): add V on the course as the judging criterion. Never use window V as the learning target.
2. **Ask Will one question first:** are the obligated leads also the measured participants (01:50 item 2 OPEN)? If yes, G1 (fair-weather engagement) and G2 are live and 5c must cover partial withdrawal, not only full exit.
3. **Write Level 3 as the approval standard** and route per-step verdicts from the outer layer (Hermes or an outer checker), never from Doriot.
4. **Put README items 1-6 in first;** leave 7-8 as typed, unfilled slots until Will rules; never fill them by inference.
5. **Memory hygiene from outside:** inv-keyed memory, quarantine on switch, outer audit that flags V-moving lessons with no order counterpart; leads' memory inputs limited to repository + stream + verdicts (not ~/exports, not Hermes's memories; W1-07).
6. **Will's divergence audit** at set course ends: V on the course vs. his reading of A; revise Level 2/3 on divergence.
7. **Declared minimum course length** per invocation before Stage B learning uses V.
8. **Separate user ranked first** (W1-04 rec 8, W1-08 R2); label all V-based lessons exposed until then.

---

## 8. Risks

- Fair-weather engagement (G1) is structural to V = L2·L3 with L2 > 0; no README clause removes it without a course criterion Will has not yet ruled, and the obvious fix (judging L3's direction) pressures 02:47 4c.
- Attribution of "self-caused" non-state or withdrawal is itself a measurement; if done anywhere the leads reach, it is gamed.
- Verdict channel + admissible orders over many steps leak A's gist (W1-04, W1-07); per-lead verdicts leak more than joint V.
- Approval capture (G7): Hermes as translator, approver and conduit is one unchecked point (W1-01 risk).
- Stage A without V may feel to Will like V is unused; the invariant "agents see V" is met (they see the stream or types) even though learning does not key on window V. If Will reads invariant 2 as "learning keys on V", recommendation 1 conflicts with his intent.
- Evidence is RL-on-weights; transfer to memory learners is ANALOGY. MONA's guarantee assumes a foresighted overseer.
- This file describes gaming routes and guard placement and is uid-502-readable; exposure entry owed (SCOPE exposure section).

## 9. Rulings touched

| Ruling | Effect |
|---|---|
| Invariants 1-3 (WILL-WORDS entry 7) | Kept. Leads see V or types; learning target separated from it (risk noted). |
| 22:48 item 3 State Law, L2 no measured zero (m135696) | Kept; used to close W1-04 G4 and to derive G1. |
| 22:48 item 4c OS parts never in a repository | Kept: README carries State Law theory form only. |
| 22:48 item 1 two formal objects, V not beside A | Kept if the README carries only items 1-9; changed only if the form of A joins the README. |
| 23:10 refinement 1 windows cut at L1 changes (m135769) | Kept; source of G3. |
| 01:50 items 1-4 course mandate, observation out of reach, joint choices (m135802) | Kept; course = judging unit; verdicts issued outside. |
| 01:50 item 5 hold (bridge, objective, backstop) | Kept: slots 7-8 unfilled; Stage B waits. Rec 2 asks the item 2 OPEN question. |
| 02:47 4a, 4b (m135811) | Kept. |
| 02:47 4c (L2/L3 visibility, OPEN) | Recommends hiding per-window L2/L3; G1 fix (a) must report only course outcome. |
| 02:47 4d producer records private; Unsigned reason OPEN | Kept; recommend Unsigned reason private (G2 starving records). |
| 02:47 4e no enforcement on one uid | Ranked first (G11). |
| 21:24 1-2-3 as contained statements (m135447) | Changed toward 14:23: Levels 2-3 as order and conduct standards. Needs Will. |
| 10-08 "human written only" | Kept if Levels 2-3 are Will-authored or Will-signed; verdicts are not MERIDIAN text. |
| Q1 thin client, Hermes acts recorded | Kept: verdicts, orders, README sets all recorded as external inputs. |

## Not done

- No new web fetches; literature via wave 1 citations only.
- Did not formalize the course criterion that is immune to G1 (deliberately: 01:50 hold).
- Did not check declaration 2 options against G3 in detail, nor H1/H2 (deep-scan 1H) exit-proof rankings against G1.
