# Premise ledger: what the deep pass's results rest on, and who supplied it (Dec 26)

Agent-written, 2026-12-26 (UTC). Billy: "Make sure everything being done is actually in adherence to obelisk and that some of these new clause sessions aren't sneaking in their own ... rules and paradigms".

Every premise the current results use is listed here, with its source:
- **R**: the register (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`), with its own tags kept;
- **B**: Billy's typed words (decisions and guidance);
- **S**: supplied by a session (an agent's choice or reading; not authoritative).

Billy's own rule: "my rule for you is that no rules unless i say there is a rule explicitly" (CLAUDE.md). So every S item is an assumption to be shown, not a rule.

## From the register (R)

| Premise | Where |
|---|---|
| U is the collection of available items | F1 |
| otherness is a symmetric yes/no table, nothing other to itself, some pair other | F2 |
| `other` is XOR; queries are trees of `other` | D2, D3 |
| four distinctions from a positive pair | F5 |
| meanings are the items' rows, a space of even rank; finite rank "must be assumed" unless U is finite | F7 |
| comparison extended bilinearly, alternating, nondegenerate | F8 |
| profile is meaning, derivation is trace | F13 |
| the turn T_a(x) = x + B(a,x)a | F18 |
| the execution law (A1) and selection (A2), all of them, belong to a formulation | F12 ("home of A1 (execution law) and A2 (selection)"); not only history-reading ones, as an earlier session note put it |
| the Pauli table | F8 and F4 OF.3 only *propose* it ("background knowledge, not yet source-checked") |

## From Billy (B)

> **Dec 28:** rows 1, 2 and 4 are now forced by the register and .obl (`open-questions/NO-ADOPTED-LAW.md`, section 1). None of them rests on adoption. Billy: "force everything with math and logic there are no adopted laws".

| Decision or guidance | His words |
|---|---|
| 1. F2's positivity is witnessed: a comparison with outcome 1 was performed | "Adopt that reading" |
| 2. Reading I: a performed trace is a new item with an old meaning | "Adopt reading I" |
| (3. withdrawn as a decision) | "No priority in the bare frame" (P2) is not Billy's decision. It is moved to the S table as P2, with his conditional words. The numbers 1, 2 and 4 are kept so that other files still match. (corrected Dec 28, audit L3-24) |
| 4. Selection reads the present state (P1) | "Present state only" |
| no clock | "there is no fucking clock" |
| method | "Follow the math and logic and theory and obelisk foundations, that is how we answer all questions" |
| authorship has no bearing; no rules unless he says so | CLAUDE.md |

## Correction (same day): the register defines no process at all

The first version of this ledger said the forced bare-frame results "rest on R and B alone", and called the rounds "a choice of bookkeeping". Both are wrong. The register's own texts:
- **F18:** the turn "is a candidate *ingredient* of the execution law (A1), but not yet a law: nothing so far says which turns may occur, when, or what record they leave."
- **F20:** "A trace is an ordered collection of enacted interactions: `h = a₁a₂⋯aₙ`", forming "the free monoid over admitted actions". "Still open: **which** actions may extend h (execution law A1, presumably `𝒜` as a function of h) and **which** one is enacted (selection A2)."
- **F12:** the formulation's 𝒜 is the "home of A1 (execution law) and A2 (selection)"; finiteness is an assumption (OF.2, "Finite U").
- **F13:** "A derivation is a sequence; the same DAG admits several orders. The trace uses textual (program) order." So the register allows a set of independent steps with several possible orders, linearized canonically. Whether a round can be such a layer depends on a canonical order, which anonymous present-state selection does not give. (corrected Dec 28, audit L3-03: the middle clause was cut before)
- **F19:** turns, as maps that rewrite a target, do not commute in general (T_a T_x = T_{T_a(x)} T_a), and "Executing the rewrite requires an admitted interaction." This is about rewriting turns. It does not bear on the adding process, where a performance rewrites nothing (corrected Dec 28, audit L3-02).

So, in the register:
1. There is no execution law (A1) and no selection (A2). Both belong to a formulation (F12), not to the bare frame.
2. Interactions are enacted one at a time, in order. The free monoid, which F20 gives as a "Reading.", permits the same action to recur syntactically: "The free monoid is everything permitted syntactically; the law cuts it down." (corrected Dec 28, audit L3-08)
3. Order matters for turns that rewrite a target (F19). For the adding process it does not change the present state: the acts of a round of `produce` commute (`open-questions/SEQUENTIAL-TRACES.md`). (corrected Dec 28, audit L3-02)

**What this does to the deep pass's "process" (my reading).** Everything called "the bare process" since Dec 24 is a session-built execution law, not the register's:
- **"Every positive comparison is performed"** is a law A1. Sessions derived it from Billy's decision 1 plus the symmetry premise P2, inside a frame where the register leaves A1 open.
- **Performing them together in rounds** has no direct counterpart in F20, whose traces are ordered sequences. Read sequentially, it needs an order. Under anonymous selection reading the present state (decision 4 and the premise P2), nothing picks which of several symmetric positive comparisons is enacted first. (corrected Dec 28, audit L3-25) For the adding process the order does not change the present state: a round's acts commute, so the Blueprint's interchange condition is met there. The objection "the order matters (F19)" holds only for rewriting turns. (corrected Dec 28, audit L3-02) What the rounds really add is an obligation to progress and performing, rather than retaining, the whole set of positive comparisons. And D7 (line 39) requires any admitted selection to have "a fixed, specified tie-break", which is a priority. So "perform every positive comparison" is not something the register or the decisions supply.
- **"Each pair is performed once"** contradicts nothing in the register only because the register has no law; the free monoid (F20) allows repetition.
- **"Each performance leaves a new item with profile u + v"** combines reading I (Billy) with `produce` (.obl). Applying the turn and rewriting theorems to that adding picture was already flagged as a reading (audit F-01).

So Billy's decisions 1, 2 and 4, with the premise P2, constrain a law the register leaves open. (corrected Dec 28, audit L3-25) They answer questions that sessions posed about a process sessions built. They do not turn that process into the register's.

## Supplied by sessions (S): the process itself, and the weights



| # | Premise | Where used | Status |
|---|---|---|---|
| P2 | No priority in the bare frame | the "no last step" result; the sequential result | A premise sessions use, not Billy's decision. His words were conditional: "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". The condition was not met (audit, Dec 25), and his later "Idk, just follow the math..." is not an adoption. D7 line 39 asks any admitted selection to have "a fixed, specified tie-break", which is in tension with P2. (moved from the B table, corrected Dec 28, audit L3-24) |
| S0 | There is a process at all: an execution law (A1) and selection (A2) for the bare frame | every process result | Not register: A1 and A2 are open and belong to a formulation (F12, F18, F20). Built by sessions; Billy's decisions 1, 2 and 4, with the premise P2, constrain it. (corrected Dec 28, audit L3-25) |
| S1 | The process runs in rounds: each round performs every positive pair not yet performed, all at once | all process scripts | Not register: traces are ordered sequences of enacted interactions (F20, F13). For `produce` a round's acts commute, so the grouping meets the Blueprint's interchange condition, and F13 allows a DAG with several orders. For rewriting turns order matters (F19). What S1 adds beyond the register is an obligation to progress and performing the whole set. (corrected Dec 28, audit L3-02) |
| S2 | Weights are counts of items per meaning | all weight results | A session's choice (earlier "my reading of Q316"). The register gives no measure. |
| S3 | One trace per performed pair (not two) | v66 on | A session's choice. It changes the one-qubit swing, not the equal-weight limits. |
| S4 | Each pair of items is performed once | all process scripts | A session's choice; the register's free monoid of actions (F20) permits repetition syntactically, and nothing in B rules it out. (corrected Dec 28, audit L3-08) |
| S5 | A finite start | all | The register lists it as an open assumption (F4 OF.2 "Finite U"; F12); no B decision. |
| S6 | Shares follow the "newest items" map in the limit | v66 on | A session-supplied approximation: heuristic, checked against the exact process on only two 4-item starts, not proved (audit ADH-22). The weight limits, the contraction ratios and the reading law all run on it. (corrected Dec 28, audit L3-26) |
| S7 | Items read as Pauli operators; families as Lie algebras | v73 on | Interpretation only: the register proposes it, the Core builds it, and the .obl dictionary has signed words as a reserved word (`word`, i^p X^x Z^z) and says `braid` generates Q8 (corrected Dec 28, audit L3-15). Not adopted by Billy. As a proof tool it always exists (`lens_check.py`), so the bare-process theorems do not depend on it. Physics words (qubit, Casimir, free fermions) are names from outside mathematics, not Obelisk premises. |
| S8 | "Order of steps = order of what each step needs" | memory note on no clock; STATE | A session's reading added to Billy's "no clock"; the note's "how to apply" turns it into a rule he did not state. |
| S9 | "Records sit beside the comparison space" | memory note written by another session | A finding from a search of the sources, with a session-written "how to apply" rule. Not Billy's rule. |
| S10 | The record of a comparison composes with `other` (bilinearly) | v78 to v80 | Withdrawn after audit K. |
| S11 | Bare-process weight limits are asked from a "full start" or "every start" | weights work | The question is a session's; the register does not say weights should be asked about. |
| S12 | An accepted obligation to progress | sequential result, reading 2 | The Blueprint (collection guidance) forces a choice only with "An accepted obligation"; it calls creating one "a design decision" (l.348). Nothing in R or B supplies it. (added Dec 28, audit L3-27) |
| S13 | A viable act is any positive comparison of two items | sequential result | A session choice. In the Blueprint a viable act lies in "the successful menus" for an obligation (l.352). (added Dec 28, audit L3-27) |
| S14 | One act is one pairwise comparison, not a block | sequential result | A session choice; F20 does not say what one action is. It changes the counts: a block "perform every positive pair" is fixed by every symmetry. (added Dec 28, audit L3-27) |
| S15 | The act's form: `produce` on an unordered pair, or a directed turn | sequential result | Open in the register; both were run. (added Dec 28, audit L3-27) |
| S16 | The fixed-act rule: forced when exactly one viable act is fixed by every symmetry, even among several viable acts | sequential result, reading 3 | A session reading of the Blueprint, not the passage, which says "Several viable acts leave a set". Symmetries act on meanings with multiplicities (a reading of decision 4); using only linear symmetries gives the same counts. (added Dec 28, audit L3-01, L3-27) |

## Outside paradigms named in the work

The Born rule, qubits, the Casimir, the Killing form, free fermions, thermalization (withdrawn), Pauli and Clifford groups. Each enters only as a mathematical tool or as a name for a structure that is already there in (V, B). None is a premise. Where the text says "my reading", it is a session's interpretation.

## What follows from this (my reading)

- **Rests on the register plus standard mathematics:** the algebra. That means the meaning space and its comparison (F7, F8); the turn and its laws (F18); the crossing (F19); preservation and force (F15, F16); positive closure; the five families as sets of meanings (a study derivation using Seven's theorem, `3-studies/otherness/Otherness-Actuality/Zoom/Classification.md`, which calls itself "not a Lean formalization"); the operator lens as a proof tool (standard; the collection's obelisk-local notes already give it). (corrected Dec 28, audit L3-28)
- **Rests on the register plus Billy's decisions, given a session-built law:** that a step happens, for the law "every positive comparison is performed" (decision 1, reading I, decision 4, the premise P2). (corrected Dec 28, audit L3-29)
- **Rests also on session premises:** "no last step" (decisions 1, 2 and 4, P2, the rounds S1, and the stretched Blueprint line); the loop theorem (for laws of the session's round form); and, on S0 to S6, every weight result, namely equal weight, the Casimir as limit, convergence, the one-qubit swing, the far region and the reading law. Under the register's ordered traces "no last step" fails (below). (corrected Dec 28, audit L3-26, L3-29)
- **Open in the register itself, and so open here:** A1 and A2. The deep pass did not derive them; it assumed a form for them.

## Further corrections from the adherence scan (`audit-20261226/ADH.jsonl`, 48 findings)

- **"No last step" rests on a stretched non-register line.** The pass calls "retain the invariant set" the register's first option and reads it as "perform the whole invariant set". The line is in the Blueprint (`obl-implementation-edition/Blueprint.md`), not the register. It says "If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict." Its own neighbour says "Merge orders only under a proved interchange law for the selected observations." No decision of Billy's picks the first option, and "retain" is not "perform". The other branch reads the same line the opposite way.
- **Decision 3 is not a decision** (above). With it gone, the "no last step" result rests on decisions 1, 2 and 4, the premise P2, and that stretched line.
- **"Items are operators" is not adopted by Billy.** The register proposes it (F8 "not yet source-checked", F4 OF.3) and the Core builds it.
- **Three conventions for what a silent pair's performance leaves** are used in different places: nothing (`ROOTS.md`), a copy (`FORMULATIONS.md`), the sum (the other branch's Lean setting). The choice changes how many laws stop (1 or 8 of 120). It is a session choice in each place.
- **Session readings in memory notes, shown as Billy's:**
  - "order is the order of what each step needs" (no-clock note);
  - "identity of indiscernibles holds for meanings" (reading-I note);
  - "a policy that reads history belongs to a formulation" (present-state note; F12 puts all selection there);
  - the whole "how to apply" of the record-beside-comparison note (Billy, asked to adopt it, said to search the theory instead).
- **"A comparison acts by a turn" is called derived** in places. F18 says the turn is "not yet a law".
- **The newest-items shortcut** behind the weight limits was checked against the exact process on only two 4-item starts.
- **The other branch calls the continuation question "settled"** (NEW-RESULTS 14o). That depends on decision 3 as standing and on applying rewriting theorems to an adding process (audit F-01); neither holds as stated.

**What stands after all corrections (my reading).** Resting on the register plus standard mathematics: the algebra, meaning the meaning space and comparison, the turn's laws, the crossing, preservation and force, positive closure, the families as sets of meanings (a study derivation via Seven's theorem), and the operator lens as a proof tool (standard; already in obelisk-local). (corrected Dec 28, audit L3-28) Resting on Billy's decisions 1, 2 and 4: the readings of F2, of traces and of selection. Everything about a running process, including a step happening repeatedly, "no last step", rounds, the loop theorem and all weights, rests in addition on session-built premises: an execution law and selection the register leaves open, rounds, P2, the stretched Blueprint line, and the counting choices S2 to S6. (corrected Dec 28, audit L3-26)

## With the register's own traces (`open-questions/SEQUENTIAL-TRACES.md`)

With ordered single acts (F20), decisions 1, 2 and 4, and premise P2, over all 202 starting tables up to 6 items (corrected Dec 28, audit L3-01, L3-06):
- read literally, the Blueprint forces a choice only with "an accepted obligation" (l.362), and "Progress needs a further commitment" (l.346). The bare frame has none, so nothing is forced;
- with an obligation added (S12), a step is forced only when exactly one act is viable: only the 5 one-edge starts force one step, and 197 force nothing;
- under the session's fixed-act rule (S13, S14, S16; a session reading): a directed turn is never forced, because an act and its reverse are always fixed together; produce forces nothing from 136 starts (73 of them with several acts fixed, where only a priority could choose) and exactly one step from 14 (F2's minimal pair among them); from the other 52, produce repeats one act for ever from its second step.

No start forces more than one new meaning (the first version said two). D7 line 39 asks any admitted selection to have "a fixed, specified tie-break", so the "no tie-break" setting above is itself outside the register. So the endless, growing process rests on the session-built rounds or on a priority. It does not rest on the register's traces. For `produce`, the rounds' grouping of orders is not the problem: a round's acts commute. What the rounds add is an obligation and performing the whole set. (corrected Dec 28, audit L3-02)

## With .obl's own tie-break (Dec 28, `open-questions/OBL-TIEBREAK.md`)

D7 requires a fixed, specified tie-break, and .obl supplies one (core invariant 5: the case order, least first). With it, plus decisions 1, 2 and 4, and without P2 or the rounds:
- **A step happens, and there is no last step** (proved; `force` gives ForcedTrue over 1,094 labelled starts). This holds under both readings of the execution law A1, REPEAT and ONCE.
- **The round process is exactly** the ONCE execution with the colexicographic tie-break ("older pairs first"), item by item (728 of 728 cases). So S0 and S1 are not outside the register: they are one D7-compliant choice of A1 and tie-break.
- **What stays open:** A1 (REPEAT or ONCE) and the fairness of the tie-break. .obl's stated lexicographic order is not fair: under ONCE the lowest item with a positive partner leads every step, and positive pairs present from the start go unperformed in 1,052 of 1,094 starts. Any fair ONCE order makes the same items as the rounds.

## With no adopted law (Dec 28, `open-questions/NO-ADOPTED-LAW.md`)

- **Forced:** the act is `produce` (.obl word 14), and only an active comparison acts (.obl word 08, invariant 2). An active turn kept as a derivation makes the same item. A performed act leaves a new item (F13). Only the present state can be read (.obl: no stored record; F22).
- **The S rows that build a process (S0, S1, S3 and the selection rows) are not needed.** No law picks a run, so the object is the machine: every run (F20, F21; .obl `compile`). There is always an admitted act (proved).
- **Free over the machine:** repeat or once, order, fairness, and which act comes first. A repeat changes no meaning and no comparison outcome.
- **The weight rows (S4 to S6) describe the round run.** Counting every run once gives exactly 1/3 on one qubit (no swing). Larger families are open.
