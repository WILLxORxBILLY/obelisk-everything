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

| Decision or guidance | His words |
|---|---|
| 1. F2's positivity is witnessed: a comparison with outcome 1 was performed | "Adopt that reading" |
| 2. Reading I: a performed trace is a new item with an old meaning | "Adopt reading I" |
| 3. No priority in the bare frame (P2) | "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". The condition was not met (audit, Dec 25), and his later "Idk, just follow the math..." is not an adoption. So P2 is **not** a decision of his; it is a premise sessions use. |
| 4. Selection reads the present state (P1) | "Present state only" |
| no clock | "there is no fucking clock" |
| method | "Follow the math and logic and theory and obelisk foundations, that is how we answer all questions" |
| authorship has no bearing; no rules unless he says so | CLAUDE.md |

## Correction (same day): the register defines no process at all

The first version of this ledger said the forced bare-frame results "rest on R and B alone", and called the rounds "a choice of bookkeeping". Both are wrong. The register's own texts:
- **F18:** the turn "is a candidate *ingredient* of the execution law (A1), but not yet a law: nothing so far says which turns may occur, when, or what record they leave."
- **F20:** "A trace is an ordered collection of enacted interactions: `h = a₁a₂⋯aₙ`", forming "the free monoid over admitted actions". "Still open: **which** actions may extend h (execution law A1, presumably `𝒜` as a function of h) and **which** one is enacted (selection A2)."
- **F12:** the formulation's 𝒜 is the "home of A1 (execution law) and A2 (selection)"; finiteness is an assumption (OF.2, "Finite U").
- **F13:** "A derivation is a sequence ... The trace uses textual (program) order."
- **F19:** turns do not commute in general (T_a T_x = T_{T_a(x)} T_a), and "Executing the rewrite requires an admitted interaction."

So, in the register:
1. There is no execution law (A1) and no selection (A2). Both belong to a formulation (F12), not to the bare frame.
2. Interactions are enacted one at a time, in order, and the same action may recur (free monoid, F20).
3. Order matters, since turns do not commute (F19).

**What this does to the deep pass's "process" (my reading).** Everything called "the bare process" since Dec 24 is a session-built execution law, not the register's:
- **"Every positive comparison is performed"** is a law A1. Sessions derived it from Billy's decision 1 plus the symmetry premise P2, inside a frame where the register leaves A1 open.
- **Performing them together in rounds** has no counterpart in F20, whose traces are ordered sequences. Read sequentially, it needs an order. But under anonymous selection reading the present state (decisions 3 and 4), nothing picks which of several symmetric positive comparisons is enacted first, and the order matters (F19). So "perform every positive comparison" has no sequential meaning under the register without a selection that the decisions do not supply. This tension was not raised before.
- **"Each pair is performed once"** contradicts nothing in the register only because the register has no law; the free monoid (F20) allows repetition.
- **"Each performance leaves a new item with profile u + v"** combines reading I (Billy) with `produce` (.obl). Applying the turn and rewriting theorems to that adding picture was already flagged as a reading (audit F-01).

So Billy's decisions 1 to 4 constrain a law the register leaves open. They answer questions that sessions posed about a process sessions built. They do not turn that process into the register's.

## Supplied by sessions (S): the process itself, and the weights



| # | Premise | Where used | Status |
|---|---|---|---|
| S0 | There is a process at all: an execution law (A1) and selection (A2) for the bare frame | every process result | Not register: A1 and A2 are open and belong to a formulation (F12, F18, F20). Built by sessions; Billy's decisions 1 to 4 constrain it. |
| S1 | The process runs in rounds: each round performs every positive pair not yet performed, all at once | all process scripts | Not register, and in tension with it: traces are ordered sequences of single enacted interactions (F20, F13), and order matters (F19). |
| S2 | Weights are counts of items per meaning | all weight results | A session's choice (earlier "my reading of Q316"). The register gives no measure. |
| S3 | One trace per performed pair (not two) | v66 on | A session's choice. It changes the one-qubit swing, not the equal-weight limits. |
| S4 | Each pair of items is performed once | all process scripts | A session's choice; the register's free monoid of actions (F20) allows repetition, and nothing in B rules it out. |
| S5 | A finite start | all | The register lists it as an open assumption (F4 OF.2 "Finite U"; F12); no B decision. |
| S6 | Shares follow the "newest items" map in the limit | v66 on | A derived method (valid asymptotically, audit I), not a premise, given S1 to S4. |
| S7 | Items read as Pauli operators; families as Lie algebras | v73 on | Interpretation only: the register proposes it, the Core builds it. As a proof tool it always exists (`lens_check.py`), so the bare-process theorems do not depend on it. Physics words (qubit, Casimir, free fermions) are names from outside mathematics, not Obelisk premises. |
| S8 | "Order of steps = order of what each step needs" | memory note on no clock; STATE | A session's reading added to Billy's "no clock"; the note's "how to apply" turns it into a rule he did not state. |
| S9 | "Records sit beside the comparison space" | memory note written by another session | A finding from a search of the sources, with a session-written "how to apply" rule. Not Billy's rule. |
| S10 | The record of a comparison composes with `other` (bilinearly) | v78 to v80 | Withdrawn after audit K. |
| S11 | Bare-process weight limits are asked from a "full start" or "every start" | weights work | The question is a session's; the register does not say weights should be asked about. |

## Outside paradigms named in the work

The Born rule, qubits, the Casimir, the Killing form, free fermions, thermalization (withdrawn), Pauli and Clifford groups. Each enters only as a mathematical tool or as a name for a structure that is already there in (V, B). None is a premise. Where the text says "my reading", it is a session's interpretation.

## What follows from this (my reading)

- **Rests on the register alone:** the algebra. That means the meaning space and its comparison (F7, F8); the turn and its laws (F18); the crossing (F19); preservation and force (F15, F16); positive closure and the five families as sets of meanings; the operator lens as a proof tool.
- **Rests on the register plus Billy's decisions, given a session-built law:** that a step happens and there is no last step (decision 1, reading I, P1, P2, for the law "every positive comparison is performed", P2's grounding not met); and the loop theorem (for laws of the session's round form).
- **Rests also on session choices S0 to S5:** every weight result, namely equal weight, the Casimir as limit, convergence, the one-qubit swing, the far region and the reading law.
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

**What stands after all corrections (my reading).** Resting on the register alone: the algebra, meaning the meaning space and comparison, the turn's laws, the crossing, preservation and force, positive closure and the families as sets of meanings, and the operator lens as a proof tool. Resting on Billy's decisions 1, 2 and 4: the readings of F2, of traces and of selection. Everything about a running process, including a step happening repeatedly, "no last step", rounds, the loop theorem and all weights, rests in addition on session-built premises: an execution law and selection the register leaves open, rounds, P2, the stretched Blueprint line, and the counting choices S2 to S5.

## With the register's own traces (`open-questions/SEQUENTIAL-TRACES.md`)

With ordered single acts (F20), decisions 1, 2 and 4, premise P2, and the Blueprint's rule for choice under symmetry (read as: forced exactly when one viable act alone is fixed by every symmetry), over all 202 starting tables up to 6 items:
- a directed turn is never forced;
- produce forces nothing from 136 starts and exactly one step from 14 (F2's minimal pair among them);
- from the other 52, produce settles within one step into repeating one act for ever.

No start forces more than two new meanings. So the endless, growing process rests on the session-built rounds or on a priority. It does not rest on the register's traces.
