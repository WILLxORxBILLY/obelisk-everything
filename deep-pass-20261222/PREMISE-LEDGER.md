# Premise ledger: what the deep pass's results rest on, and who supplied it (Dec 26)

Agent-written, 2026-12-26 (UTC). Billy: "Make sure everything being done is actually in adherence to obelisk and that some of these new clause sessions aren't sneaking in their own ... rules and paradigms".

Every premise the current results use is listed here, with its source:
- **R**: the register (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`), with its own tags kept;
- **Readings W, I and P1**: readings of the register that results use. None is forced, and none is adopted. Billy's earlier typed answers about them are kept as history (corrected Dec 28, audit M3-23);
- **S**: supplied by a session (an agent's choice or reading; not authoritative). Premise P2 is here.

Billy's own rule: "my rule for you is that no rules unless i say there is a rule explicitly" (CLAUDE.md). So every S item is an assumption to be shown, not a rule. And on Dec 28: "what fucking law. what?? force everything with math and logic there are no adopted laws". So no result rests on something he adopted or decided, and a result that uses W, I, P1 or P2 names it (corrected Dec 28, audit M3-24).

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

## Readings (W, I, P1), with Billy's earlier answers as history

> **Dec 28:** Billy: "force everything with math and logic there are no adopted laws". Nothing in this ledger rests on adoption. Version 91 said that W, I and present-state selection are forced by the register and .obl (`open-questions/NO-ADOPTED-LAW.md`, section 1). That is withdrawn: each is a reading, and the same file says P1 is not forced. Older files call W, I and P1 "decisions 1, 2 and 4"; the numbers are kept so that they still match. (corrected Dec 28, audit M3-23)

| Reading | What it says | Status | Billy's earlier typed words (history only) |
|---|---|---|---|
| W (was "decision 1") | F2's positivity is witnessed: a comparison with outcome 1 is performed | A reading, not forced. .obl's "There Is Only State" and invariant 2 are typing rules for line values: a line needs two distinct ends, and NoIdleState is the collapse p = q. They do not say an act happens. The register's D6 amendment: "Neither is a consequence of static comparison alone." | "Adopt that reading" (Dec 24) |
| I (was "decision 2") | A performed act leaves a new item, a derivation with an old meaning, compared through its profile, and that item may act later ("enlistment") | A reading, not forced. F13 forces only that a new derivation is not silently rewritten; it permits "separate, explicit transformations that report themselves". Enlistment is supplied: "A roster supplied by the compiler is not a derivation of enlistment." (write-up Q360: `CROSSINGS-CONTINUITY-AND-ADMISSION.md` on the Drive, l.48) | "Adopt reading I" |
| (3, withdrawn) | "No priority in the bare frame" | A premise, not a reading: it is in the S table as P2 (corrected Dec 28, audit L3-24) | his conditional words are in the S table, row P2 |
| P1 (was "decision 4") | Selection reads only the profiles of the present state | A premise wherever a result uses it. F22 defines the state as the histories with the same futures, so "selection reads the present state" alone restricts nothing | "Present state only" (Dec 26) |

Billy's guidance on the work (not premises of any result):

| Guidance | His words |
|---|---|
| no adopted laws | "what fucking law. what?? force everything with math and logic there are no adopted laws" (Dec 28) |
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
- **"Every positive comparison is performed"** is a law A1. Sessions derived it from reading W plus premises P1 and P2, inside a frame where the register leaves A1 open (corrected Dec 28, audit M3-24).
- **Performing them together in rounds** has no direct counterpart in F20, whose traces are ordered sequences. Read sequentially, it needs an order. Under anonymous selection reading the present state (premise P1 and anonymity, no names and no positions; anonymity is weaker than premise P2, since a law can single out nothing and still look at a third item, reader record R53-22, so this holds under P1 and P2 as well; corrected Jan 2, audit N22-01: this said premises P1 and P2), nothing picks which of several symmetric positive comparisons is enacted first. (corrected Dec 28, audits L3-25, M3-24) For the adding process the order does not change the present state: a round's acts commute, so the Blueprint's interchange condition is met there. The objection "the order matters (F19)" holds only for rewriting turns. (corrected Dec 28, audit L3-02) What the rounds really add is an obligation to progress and performing, rather than retaining, the whole set of positive comparisons. And D7 (line 39) requires any admitted selection to have "a fixed, specified tie-break", which is a priority. So "perform every positive comparison" is not something the register or the readings supply (corrected Dec 28, audit M3-24).
- **"Each pair is performed once"** contradicts nothing in the register only because the register has no law; the free monoid (F20) allows repetition.
- **"Each performance leaves a new item with profile u + v"** combines reading I with `produce` (.obl), one of the act forms the register leaves open (corrected Dec 28, audit M3-24). Applying the turn and rewriting theorems to that adding picture was already flagged as a reading (audit F-01).

So readings W and I, with premises P1 and P2, constrain a law the register leaves open (corrected Dec 28, audits L3-25, M3-24). They answer questions that sessions posed about a process sessions built. They do not turn that process into the register's.

## Supplied by sessions (S): the process itself, and the weights



| # | Premise | Where used | Status |
|---|---|---|---|
| P2 | No priority in the bare frame | the round-process "no last step" result (it never stops); the sequential result | A premise sessions use, not Billy's decision. His words were conditional: "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". The condition was not met (audit, Dec 25), and his later "Idk, just follow the math..." is not an adoption. D7 line 39 asks any admitted selection to have "a fixed, specified tie-break", which is in tension with P2. (moved from the B table, corrected Dec 28, audit L3-24) |
| S0 | There is a process at all: an execution law (A1) and selection (A2) for the bare frame | every process result | Not register: A1 and A2 are open and belong to a formulation (F12, F18, F20). Built by sessions; readings W and I, with premises P1 and P2, constrain it. With nothing adopted, execution is Free: the register's D6 amendment says "Neither is a consequence of static comparison alone." (corrected Dec 28, audits L3-25, M3-24) |
| S1 | The process runs in rounds: each round performs every positive pair not yet performed, all at once | all process scripts | Not register: traces are ordered sequences of enacted interactions (F20, F13). For `produce` a round's acts commute, so the grouping meets the Blueprint's interchange condition, and F13 allows a DAG with several orders. For rewriting turns order matters (F19). What S1 adds beyond the register is an obligation to progress and performing the whole set. (corrected Dec 28, audit L3-02) |
| S2 | Weights are counts of items per meaning | all weight results | A session's choice (earlier "my reading of Q316"). The register gives no measure. |
| S3 | One trace per performed pair (not two) | v66 on; the machine (S18) | A session's choice. It changes the one-qubit swing, not the equal-weight limits. In the machine, two items per performed pair give the produced meaning on one qubit the shares 0.5000, 0.4000, 0.3538, 0.3400 over the first acts, tending to 1/3, not exactly 1/3 (corrected Dec 28, audit M2-23). |
| S4 | Each pair of items is performed once | all process scripts | A session's choice; the register's free monoid of actions (F20) permits repetition syntactically, and no reading rules it out. (corrected Dec 28, audits L3-08, M3-24) |
| S5 | A finite start | all | The register lists it as an open assumption (F4 OF.2 "Finite U"; F12); no reading fixes it (corrected Dec 28, audit M3-24). |
| S6 | Shares follow the "newest items" map in the limit | v66 on | A session-supplied approximation: heuristic, checked against the exact process on only two 4-item starts, not proved (audit ADH-22). The weight limits, the contraction ratios and the reading law all run on it. (Dec 31: convergence from every census start whose reach hangs together and has more than 3 meanings is proved without it, `open-questions/CONVERGENCE.md` §6.) (Dec 31, night: derived in the connected regime with more than 3 meanings by Report 37, A.3, written; `EveryRound.any_beat` (Lean) covers it once the processes' relative error is shown summable, which A.3 does in writing; `BACKFILL-20261231.md` §8.) (corrected Dec 28, audit L3-26) |
| S7 | Items read as Pauli operators; families as Lie algebras | v73 on | Interpretation only: the register proposes it, the Core builds it, and the .obl dictionary has signed words as a reserved word (`word`, i^p X^x Z^z) and says `braid` generates Q8 (corrected Dec 28, audit L3-15). Not adopted by Billy. As a proof tool it always exists (`lens_check.py`), so the bare-process theorems do not depend on it. Physics words (qubit, Casimir, free fermions) are names from outside mathematics, not Obelisk premises. |
| S8 | "Order of steps = order of what each step needs" | memory note on no clock; STATE | A session's reading added to Billy's "no clock"; the note's "how to apply" turns it into a rule he did not state. |
| S9 | "Records sit beside the comparison space" | memory note written by another session | A finding from a search of the sources, with a session-written "how to apply" rule. Not Billy's rule. |
| S10 | The record of a comparison composes with `other` (bilinearly) | v78 to v80 | Withdrawn after audit K. |
| S11 | Bare-process weight limits are asked from a "full start" or "every start" | weights work | The question is a session's; the register does not say weights should be asked about. |
| S12 | An accepted obligation to progress | sequential result, reading 2 | The Blueprint (collection guidance) forces a choice only with "An accepted obligation"; it calls creating one "a design decision" (l.348). Nothing in R or in the readings supplies it (corrected Dec 28, audit M3-24). The Settlement (l.113): "Execution requires a law of enactment and a relevant progress obligation." (added Dec 28, audit L3-27) |
| S13 | A viable act is any positive comparison of two items | sequential result | A session choice. In the Blueprint a viable act lies in "the successful menus" for an obligation (l.352). (added Dec 28, audit L3-27) |
| S14 | One act is one pairwise comparison, not a block | sequential result | A session choice; F20 does not say what one action is. It changes the counts: a block "perform every positive pair" is fixed by every symmetry. (added Dec 28, audit L3-27) |
| S15 | The act's form: `produce` on an unordered pair, or a directed turn | sequential result; the machine (S18) | Open in the register; both were run. Among the 16 rules that output 0, x, y or x + y depending on the comparison, `produce` is the only nonzero rule that meets Jacobi, an added law ("Cyclic cancellation is an added law."); F18's laws give the turn alone. Nothing forces one form over the other (corrected Dec 28, audit M3-32). (added Dec 28, audit L3-27) |
| S16 | The fixed-act rule: forced when exactly one viable act is fixed by every symmetry, even among several viable acts | sequential result, reading 3 | A session reading of the Blueprint, not the passage, which says "Several viable acts leave a set". Symmetries act on meanings with multiplicities (a reading of P1; corrected Dec 28, audit M3-24); using only linear symmetries gives the same counts. (added Dec 28, audit L3-01, L3-27) |
| S17 | Shares are counted over all runs, each run counted once, repeats allowed | the count over the machine (`fibre_count_check.py`) | A counting convention, a session's choice. Other conventions give other shares. On one qubit (F2's minimal pair): each run once, repeats allowed, exactly 1/3; each pair once, the produced meaning's share is 1/4, 4/15, 13/45 over the first acts; without enlistment, 0, 0, 1 in the limit. On the star of 4 after 20 acts: 0.3406 counting runs, 0.3443 with a uniform choice at each state, 0.3889 counting meaning pairs. (added Dec 28, audits M3-29, M3-30) |
| S18 | The object is the machine: every run of `produce` on positive pairs, repeats admitted, derived items enlisted | the machine results (`no_adopted_law_check.py`) | A framing, not a consequence: it uses the act form (S15) and readings W and I. It also uses S2, S3 and S5. (added Dec 28, audits M3-10, M3-29, M2-23) |

## Outside paradigms named in the work

The Born rule, qubits, the Casimir, the Killing form, free fermions, thermalization (withdrawn), Pauli and Clifford groups. Each enters only as a mathematical tool or as a name for a structure that is already there in (V, B). None is a premise. Where the text says "my reading", it is a session's interpretation.

## What follows from this (my reading)

- **Rests on the register plus standard mathematics:** the algebra. That means the meaning space and its comparison (F7, F8); the turn and its laws (F18); the crossing (F19); preservation and force (F15, F16); positive closure; the five families as sets of meanings (a study derivation using Seven's theorem, `3-studies/otherness/Otherness-Actuality/Zoom/Classification.md`, which calls itself "not a Lean formalization"); the operator lens as a proof tool (standard; the collection's obelisk-local notes already give it). (corrected Dec 28, audit L3-28)
- **Rests on the register plus readings, given a session-built law:** that a step happens, for the law "every positive comparison is performed" (reading W, reading I, premises P1 and P2). (corrected Dec 28, audits L3-29, M3-24)
- **Rests also on session premises:** "no last step" in the round process, in the sense "never stops" (readings W and I, premise P2, the rounds S1, which read history against P1 (`open-questions/ENLISTMENT.md` §4; corrected Dec 30, audit N4-09), and the stretched Blueprint line); the loop theorem (for laws of the session's round form); and, on S0 to S6, every weight result, namely equal weight, the Casimir as limit, convergence, the one-qubit swing, the far region and the reading law. Under the register's ordered traces, with nothing adopted, "no last step" in the sense "never stops" is not forced (below). (corrected Dec 28, audits L3-26, L3-29, M3-24)
- **Open in the register itself, and so open here:** A1 and A2. The deep pass did not derive them; it assumed a form for them. Version 91 called the admitted acts "every produce on an actively comparing pair" the execution law A1 "as far as anything forces it". That rests on the act form (S15) and readings W and I, so it is a reading, not forced (corrected Dec 28, audit M3-33).

## Further corrections from the adherence scan (`audit-20261226/ADH.jsonl`, 48 findings)

- **The round-process "no last step" (it never stops) rests on a stretched non-register line.** The pass calls "retain the invariant set" the register's first option and reads it as "perform the whole invariant set". The line is in the Blueprint (`obl-implementation-edition/Blueprint.md`), not the register. It says "If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict." Its own neighbour says "Merge orders only under a proved interchange law for the selected observations." Nothing in the register or the readings picks the first option, and "retain" is not "perform" (corrected Dec 28, audit M3-24). The other branch reads the same line the opposite way.
- **Decision 3 is not a decision** (above). With it gone, the round-process "no last step" (it never stops) rests on readings W and I, premise P2, the round law's own record of performed pairs, and that stretched line (corrected Dec 28, audit M3-24; Dec 30, audit N6-03: it listed P1, but the round process reads history).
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

**What stands after all corrections (my reading).** Resting on the register plus standard mathematics: the algebra, meaning the meaning space and comparison, the turn's laws, the crossing, preservation and force, positive closure, the families as sets of meanings (a study derivation via Seven's theorem), and the operator lens as a proof tool (standard; already in obelisk-local). (corrected Dec 28, audit L3-28) Nothing rests on adoption. The readings of F2 (W), of traces (I) and of selection (P1) are readings, named wherever a result uses them; version 91's claim that the sources force them is withdrawn (corrected Dec 28, audit M3-24). With nothing adopted, every question about what happens is Free (the register's D6 amendment; the Settlement, l.113). Everything about a running process, including a step happening repeatedly, "no last step" in the sense "never stops", rounds, the loop theorem and all weights, rests in addition on session-built premises: an execution law and selection the register leaves open, rounds, P2, the stretched Blueprint line, and the counting choices S2 to S6 (S17 for counts over all runs; corrected Dec 28, audit M3-29). (corrected Dec 28, audit L3-26)

## With the register's own traces (`open-questions/SEQUENTIAL-TRACES.md`)

With ordered single acts (F20), readings W and I, and premises P1 and P2, over all 202 starting tables up to 6 items (corrected Dec 28, audits L3-01, L3-06, M3-24):
- read literally, the Blueprint forces a choice only with "an accepted obligation" (l.362), and "Progress needs a further commitment" (l.346). The bare frame has none, so nothing is forced;
- with an obligation added (S12), a step is forced only when exactly one act is viable: only the 5 one-edge starts force one step, and 197 force nothing;
- under the session's fixed-act rule (S13, S14, S16; a session reading): a directed turn is never forced, because an act and its reverse are always fixed together; produce forces nothing from 136 starts (73 of them with several acts fixed, where only a priority could choose) and exactly one step from 14 (F2's minimal pair among them); from the other 52, produce repeats one act for ever from its second step.

No start forces more than one new meaning (the first version said two). D7 line 39 asks any admitted selection to have "a fixed, specified tie-break", so the "no tie-break" setting above is itself outside the register. So the endless, growing process rests on the session-built rounds or on a priority (such as a supplied tie-break), with an obligation to act at every step (S12) (corrected Dec 28, audit M3-27). It does not rest on the register's traces. For `produce`, the rounds' grouping of orders is not the problem: a round's acts commute. What the rounds add is an obligation and performing the whole set. (corrected Dec 28, audit L3-02)

## With a supplied tie-break (Dec 28, `open-questions/OBL-TIEBREAK.md`)

D7 asks any admitted selection for a fixed, specified tie-break; its requirements are "to be imposed when they are admitted" (D7, l.36). Reading .obl's case order (core invariant 5, stated for collision refutations, forcing splits, decoders, quotients and derive) as that tie-break is a reading. The collection says the opposite: "This is why ID order is never a hidden universal tie-break." (Settlement, l.111). (corrected Dec 28, audit M3-26) Given a supplied tie-break, an admitted selection that acts whenever an act is viable (an obligation to act at every step, S12), readings W and I, and without P2 or the rounds:
- **A step happens, and there is no last step in the sense "never stops"** (proved, OBL-TIEBREAK result 1; `force` gives ForcedTrue over 1,094 labelled starts, 80 steps each). This holds under both readings of the execution law A1, REPEAT and ONCE. Under REPEAT, with the two orders tried, one act repeats for ever, with at most one new meaning. (corrected Dec 28, audit M3-27)
- **The round process and the ONCE execution with "older pairs first"** have the same items per round, as multisets, for any order inside a round; item by item only when each round's acts are taken in the same order (728 starts tested; 366 skipped, over 400 items) (corrected Dec 28, audit M5-06). So S0 and S1 are one choice of A1 and tie-break that meets D7's determinism requirements. They stay a formulation's choice (F12), and they also need an obligation to act (S12). (corrected Dec 28, audit M3-25)
- **Free, not open for anyone to choose:** with nothing adopted, repeat or once and fairness are properties of particular runs (corrected Dec 28, audit M2-30). .obl's stated lexicographic order is not fair: under ONCE the lowest item with a positive partner leads every step, and positive pairs present from the start go unperformed in 1,052 of 1,094 starts. Any fair ONCE order makes the same set of derivations as the rounds in the limit; at any finite cut the counts and shares differ (corrected Dec 28, audits M3-34, M2-30).
- **Withdrawn:** "reaching every meaning needs an order that does older pairs first" (the least-index-sum order is fair, is not older-first, and reaches every meaning in all 1,094 starts) and "growth needs A1 = once" (repeating with a newest-pairs-first order grows in 204 of 1,094 starts) (audit M5-05).

## With no adopted law (Dec 28, `open-questions/NO-ADOPTED-LAW.md`)

- **Withdrawn as "forced" (corrected Dec 28, audit M3-28).** Version 91 listed the following as forced. Each rests on a reading:
  - the act is `produce`: it is the one nonzero rule of the chosen 16-rule family that meets Jacobi, an added law; without Jacobi 3 rules remain, and F18's laws give the turn (S15);
  - only an active comparison acts: true if the act is produce, since a silent pair produces 0. It does not follow from .obl's NoIdleState, which is the collapse p = q of a line. .obl's own engine returns the zero profile for a silent produce, with no error;
  - an active turn kept as a derivation makes the same item as produce: this already assumes reading I;
  - a performed act leaves a new item that later acts: reading I. F13 forbids only silent rewriting of a derivation; enlistment is supplied;
  - only the present state can be read: F22 defines the state, so this restricts nothing. P1 (profiles only) is a premise wherever it is used.
- **What forcing over everything gives:** with nothing adopted, every question about what happens is Free. One witness is the static model ("Static comparison admits a model with a supplied menu and no occurrence.", Settlement, l.113); the other is any model that executes. (corrected Dec 28, audit M3-28)
- **The machine is a framing (S18).** It uses S15, W and I, and also S2, S3 and S5 and, for shares, a counting convention (S17). It needs no selection (A2) and does not use S1, S4 or S6. Its admitted acts, every produce on a positive pair, are themselves a choice of execution law of the S0 kind. Over it there is always an admitted act (proved): this is "never stuck". (corrected Dec 28, audits M3-29, M2-23)
- **Over the machine:** repetition is Free. Which act comes first is Free, except from the 20 starts with one positive pair, F2's minimal pair among them, where it is forced (corrected Dec 28, audits M3-31, M5-02). Fairness is a property of endless runs: some are fair and some are not, so it is Free; the check does not compute it. A repeat changes no meaning and no comparison outcome.
- **The round-run weight results use S2 to S6** (corrected Dec 28, audits M3-30, M2-23). Over all runs, shares depend on the counting convention (S17): counting every run once, repeats allowed, gives exactly 1/3 on one qubit; with each pair performed once it does not (1/4, 4/15, 13/45). Larger families are open.

## Enlistment, and what the per-pair rule gives (Dec 28, `open-questions/ENLISTMENT.md`, corrected after audit N1)

- **Enlistment, given the new item.** If a performed act leaves an item the admission rule is asked about (the new-item half of reading I, still a reading), a rule that reads only profiles (P1) and no anchor beyond the pair (P2) admits it once one positive pair is admitted (W). This is the Palomar internal admission theorem (`7-background/.../Grand150/src/17` l.14275, Lean; `reports/S-sessions-018.md`). So enlistment adds nothing beyond W, P1, P2 and the new-item half of I. A rule can refuse by reading origin (not P1), by reading a third anchor such as the original frame (not P2; the Palomar Law 2), or by typing (.obl ports). (Version 93 said "P2 carried over"; corrected, audits N1-01, N1-02, N1-25.)
- **S1 and S4 read history, against P1.** "Every positive pair not yet performed" is not a function of the present profiles: 160 configurations in 25 of 71 starts (check (b)).
- **Repeat rounds, with every ingredient named.** Given W, a law of enactment and an obligation (S0, S12), deterministic seedless selection, a whole-block step in global rounds, and P1 read pair by pair, the per-pair rule performs every positive pair each round, repeats included. With counts per meaning (S2), every connected start up to 6 items with more than 3 meanings reaches equal weight (126 of 126). 3-meaning starts reach exactly 1/3 when their counts become equal (6 of 16) and otherwise swing for ever (10 of 16). (corrected, audits N1-17, N1-26)

## Reading N: an attempt, refuted (Dec 28, `open-questions/NOTHING-SUPPLIED.md`, audit N2)

- Version 94 read "no adopted laws" as "nothing supplied" (reading N) and claimed the dynamics forced up to one bit. Withdrawn:
  - P1 and P2 were written into reading N's definition (N2-02);
  - first-order conditions with no names or constants pick part of the block (N2-05);
  - one act per step is the register's own A2 (S14; N2-06);
  - all-at-once in-place turns are order-free and cycle (N2-07);
  - enlistment still needs the new-item half of reading I (N2-08);
  - repeats come only from P1, against D7 l.38 and F20 (N2-09).
- With nothing supplied, execution is Free in many directions. Supply-free witnesses: the per-pair law; the shared-partner law; single acts; all-at-once turns; repeat rounds; once per pair of meanings.
- Results that hold with their conditions: repeat rounds, equal weight on 126 of 126 connected starts with more than 3 meanings; once per pair of meanings, equal weight on 142 of 142 connected starts (`nothing_supplied_check.py`).

## Symmetry along runs (Dec 29, `open-questions/CURIE.md`, corrected after audit N3)

- **Withdrawn:**
  - that "commutes with isomorphisms" is what "no adopted laws" forces (it is a reading, and a class of laws);
  - that nothing beyond symmetry is forced;
  - that it is new (the collection's Two-Matching Rigidity Theorem; the Settlement's sufficiency by transport);
  - that single acts need a total order.
- **Holds:**
  - the finite-model-theory fact;
  - symmetry is kept along runs when the record keeps every item and its derivation, acts need no order, and the rule commutes with isomorphisms;
  - symmetry alone forces full equal weight in only 6 of 202 starts (`curie_check.py`).
