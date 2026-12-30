# Forcing everything, with no adopted law (Dec 28)

Agent-written, 2026-12-28 (UTC). Rewritten the same day after audits M1, M2 and M5. Billy: "what fucking law. what?? force everything with math and logic there are no adopted laws". Checks: `../tools/no_adopted_law_check.py` (argument 3) and `../tools/fibre_count_check.py` (logs beside them).

Nothing below is adopted. Forcing over everything gives three things:
1. **The static algebra is forced** (section 1).
2. **Execution is Free** (section 2). The sources allow a model where nothing happens and models where acts happen. That is the forced verdict. It is a result, not a gap to fill.
3. **Every result about what happens needs ingredients that are supplied, not forced.** Section 3 names them, with the evidence. Section 4 gives the results with their conditions, and section 5 the counts under each counting convention.

`force` (.obl word 20) returns Free when the fibre holds a case where the answer is yes and a case where it is no. The text names both witnesses.

## 1. What is forced: the static algebra

- **The comparison algebra.** F2 states self-silence, symmetry and witnessed positivity as values of the table D, and calls them "the assumptions of the comparison model". F8 extends D bilinearly to the pairing B on profiles.
- **The turn and its laws.** F18: T_a(x) = x + B(a,x)a, with "Laws: `T_a² = I` and `B(T_a x, T_a y) = B(x, y)`". F19: T_a T_x = T_{T_a(x)} T_a. The check confirms F19's identity on every table of 2 to 4 items.
- **.obl's operators, as defined operators:** `turn(p)`, `produce(p)`, `braid(steps)`, `compose(line)`, `enact(...)` (`fundamental-9d56c052/README.md`, invariant 2). Each is defined. None is said to happen.
- **Each operator is fixed by its own laws.** The check takes the 16 rules that output 0, x, y or x + y, depending on whether x and y compare positively, on every table of 2 to 4 items:
  - symmetric, alternating, Jacobi and not zero: `produce` only. Jacobi and "not zero" alone, with no symmetry or alternation filter, already leave only `produce`;
  - symmetric, alternating and not zero, without Jacobi: 3 rules;
  - F18's laws (reversible in the target, B preserved, not the identity): the turn only.
- **So nothing forces one act form over the other.** (corrected Dec 28, audit M1-03, M2-01) Jacobi is the condition that the Blueprint README calls "extra" (`3-studies/whole-picture-and-reviews/blueprint-01a288cc/README.md`, l.165: "The extra cyclic cancellation condition selects positive-only production."). The same study says: "Cyclic cancellation is an added law." (`3-studies/obl-language/word-spectrum-01a288cc/README.md`, l.66). In the catalog's 128-rule family, Jacobi and "not zero" alone also leave only `produce` (audit M2-01, on 16, 64 and 256 profiles). .obl's word 14 states the count "`128 → 56 → 1`". The catalog row goes on: "3 terminal silence tests isolate 1 live-XOR rule" (`3-studies/whole-picture-and-reviews/codex-grand-synthesis/catalog/Theorems.tsv`, l.18), and the README row ends "under the stated panel". (corrected Dec 28, audit M1-04)
- **Jacobi holds for `produce` on every table.** Each cyclic term is x + y + z times B(y, z)·B(x, y + z). Expanded, the three terms give each product of two of B(x, y), B(y, z), B(z, x) twice, so they cancel. (The first version said "tested on every table of 2 to 4 items"; the test went to 3 items. It now goes to 4. corrected Dec 28, audit M2-29)
- **As acts, the two forms differ.** By definition an active turn gives x + a, the same vector as produce(a, x), and a silent turn gives x back. This is the definition, not a check. (corrected Dec 28, audit M5-01, M2-15) But a turn rewrites its target ("it changes by a", F18), and two turns do not always commute: the check finds such a pair on every table of 2 to 4 items. `produce` acts only add items, so they commute. (corrected Dec 28, audit M1-05, M2-14)
- **A silent `produce` is not an error in .obl.** .obl's own code returns the zero profile for a silent pair (`fundamental-9d56c052/rust/src/engine.rs`, l.1446-1447: `let out = if sp.b(x, y) == 1 { x ^ y } else { 0 };`). .obl's `NoIdleState` concerns a line whose two ends coincide: "`p == q` or `a² + bc == 0` ($\lambda_1 = \lambda_2$) reduces to `Err(NoIdleState)`" (`DICTIONARY.md`, l.37). It says nothing about a silent comparison between two distinct items. (corrected Dec 28, audit M1-02, M2-02)

## 2. What is Free: execution

- The register's author amendment, D6 (l.27): "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone."
- The Settlement (`obl-settlement-20261220/Settlement.md`, l.113): "Static comparison admits a model with a supplied menu and no occurrence." And: "Execution requires a law of enactment and a relevant progress obligation."
- The Blueprint (`obl-implementation-edition/Blueprint.md`, l.346): "A service receiving no invocation can remain idle. Invoke it once and it can make an admissible transition. The static premises have the same truth values in both histories." The A1/A2 study (`obl-a1-a2-derivation/Findings.md`, l.7): "A value alone specifies no physical or historical event. ... A rule requiring one of those behaviors is an extra premise."
- **So, with nothing adopted, every question about what happens is Free.** Witness "no": the static model, with the supplied menu and no occurrence (the empty trace). Witness "yes": any model that executes, for example `produce` on F2's minimal pair (one act, (0, 1)). Both have the same menu and the same static facts. The check computes this for every start: "a step happens" is Free in all 1,094. (corrected Dec 28, audit M1-01, M2-03)
- Earlier collection results agree: "force is not a selector", and "selection follows only after declaring the criterion" (`drive:GAMMA-FROM-RETENTION-TO-SELECTION.md`, section 5, l.62).
- **The open research question** is whether the frame forces its own law of enactment. The register already splits it. F22 makes the author's open claim O22.1 precise with two readings: "*Realizability (weak):* for each q there exists a law and an h with `Q_h ≅ q` under an encoding of probes as continuations", and "*Necessity (strong, as stated):* the comparison algebra itself forces such an enactment, with no additional law. This conflicts with the D6 amendment ... unless the law is itself derivable." So the split of O22.1 is the register's, not new here. (corrected Dec 28, audit M1-16, M2-13) The Settlement: "Keep the intrinsic-origin question as a research program. Do not posit a clock or universal scheduler to close it."
- In the machine of section 4, every meaning of the positive closure is made by some run, given enlistment. The queries of the row space (F4: "Distinct queries = row space of D") that lie outside the positive closure are made by no run. In 680 of the 1,094 starts there are such queries (the check). (corrected Dec 28, audit M1-16, M2-13)

## 3. What each dynamic result needs

### 3a. The ingredients

Each ingredient is supplied, not forced, and none is an adopted law. A result that uses one names it.

- **Reading W** (called decision 1 before Dec 28): F2's positivity read as witnessed, meaning a comparison with outcome 1 is performed. Evidence that it is supplied: F2 states a value of the table ("`∃a,b: D(a,b) = 1`", "At least one distinction exists") and calls its rows "the assumptions of the comparison model" (l.9-10). The A1/A2 study: a rule that requires an occurrence "is an extra premise" (Findings.md, l.7). .obl's "There Is Only State" (README, l.7) is a typing rule for line values: a line needs two distinct ends, and `NoIdleState` rejects `line(a, a)`. It does not say that an act happens. (corrected Dec 28, audit M1-01, M2-03)
- **Reading I, with enlistment** (called decision 2): a performed act leaves a new item, a derivation with an old meaning, compared through its profile, and that item may act later ("enlistment"). Evidence: F13 forces only that a new derivation is not silently rewritten, and the same line permits "separate, explicit transformations that report themselves" (l.20). The collection: "A roster supplied by the compiler is not a derivation of enlistment." (`drive:CROSSINGS-CONTINUITY-AND-ADMISSION.md`, l.48); the write rule that adds occurrences "is **additional** to F7-F8" (`drive:GAMMA-FROM-RETENTION-TO-SELECTION.md`, l.74). .obl's checker: "generated profiles are not boundary ports" (`fundamental-9d56c052/rust/src/checker.rs`, l.558). The implementation edition: "A generated profile is a denotation. An admitted actor is an occurrence with permission." (`obl-implementation-edition/Implementation.md`, l.99). This pass's `SYMMETRY-PREMISE.md` (l.39) already says enlistment is not derived. Reading I was stated for an old meaning; `SEQUENTIAL-TRACES.md` ("Premises") marks its use for new meanings as an extension. (corrected Dec 28, audit M1-07, M2-04)
- **P1** (the gloss of decision 4): selection reads only the profiles of the present state. Evidence: F22 defines the state ("the equivalence class of traces with identical observable futures"), so "selection reads the present state" is a definition and restricts nothing. Reading only profiles is a premise wherever it is used. D7 leaves the form of the record open (O7.2). The .obl README's "No `Memory`, `Record`, `keep` ..." lists language words that .obl removed; it is not a rule about what a selection reads. (corrected Dec 28, audit M1-09, M2-21)
- **Premise P2:** no priority. Evidence: neither the register nor .obl states it. D7 asks any admitted selection for "a fixed, specified tie-break" (l.39), which is a priority, so P2 can hold only where no selection is admitted (`../PREMISE-LEDGER.md`, row P2).
- **The act form:** `produce`, which adds an item, or the turn, which rewrites its target. Evidence: section 1. Jacobi, which picks `produce`, is "an added law"; F18's laws pick the turn. The ledger: "Open in the register; both were run." (row S15).
- **A law of enactment (A1):** which acts are admitted. Here: `produce` on a positively comparing pair of present items, with repeats allowed or each pair once. Evidence: D7 lists "**A1 Execution law** (model assumption)" (l.27). F20: "Still open: **which** actions may extend h (execution law A1 ...) ... The free monoid is everything permitted syntactically; the law cuts it down." (l.8). F12 makes the formulation the "**home of A1 (execution law) and A2 (selection)**" (l.10). Whether repeats are admitted is part of A1. (corrected Dec 28, audit M1-10, M2-05, M1-26)
- **A selection with a tie-break (A2):** which admitted act is enacted. Evidence: D7: "Selection must be a total function of the agent's record with a fixed, specified tie-break." (l.39), under "Determinism requirements for A1/A2 (to be imposed when they are admitted)" (l.36). .obl's core invariant 5 orders reported witnesses (collision refutations, forcing splits, decoders, quotients, derive). Reading it as the choice of acts is a reading, and the Settlement says: "This is why ID order is never a hidden universal tie-break." (l.111; `OBL-TIEBREAK.md`).
- **A progress obligation:** an act happens at every step. Evidence: the Settlement names it as a separate requirement (l.113, above). The Blueprint: "A1 gives a conditional transition. Progress needs a further commitment." (l.346). The ledger, row S12.
- **A counting convention:** how runs are weighted. Evidence: the register gives no measure (ledger, row S2). Section 5 shows that conventions give different shares.

### 3b. What each result needs

| Result | Ingredients it needs |
|---|---|
| a step happens | a law of enactment that performs an act, or reading W, which reads F2 as an act performed. Without either: Free (section 2) |
| only a positive comparison acts | the act form `produce`: a silent pair produces 0. It does not follow from `NoIdleState`. What a silent act leaves is a convention (`../PREMISE-LEDGER.md`) |
| never stuck: some act is always admitted | a law that admits `produce` on positive pairs, and either repeats admitted or enlistment |
| never stops: an act at every step | the above, a selection with a fixed tie-break, and a progress obligation |
| every meaning of the positive closure is made by some run | a law that admits `produce` on positive pairs, and enlistment |
| one run makes every meaning of the closure | the above, a fair selection (for example the colexicographic or least-index-sum order, with each pair once), and a progress obligation |
| new meanings end in every run | a law that admits only `produce` on positive pairs, with or without enlistment |
| shares and weights | the act form, a law, enlistment (except where marked) and a counting convention (section 5) |
| the results of `OBL-TIEBREAK.md` | `produce` with reading I, a supplied tie-break, an obligation to act, and enlistment (each pair once) or repetition; its result 2 also needs the next-index convention |
| the round-process results (rounds, the loop theorem, the weights) | the session-built round process, rows S0 to S6 of `../PREMISE-LEDGER.md`. They are theorems about that process |
| the sequential results of `SEQUENTIAL-TRACES.md` | an obligation (its reading 2) or the session's fixed-act rule (its reading 3), with the readings, P2 and the session choices it lists |

## 4. Conditional results

### 4a. The machine, given enlistment

The machine is one supplied law: at each step any `produce` on a positively comparing pair of present items; each act leaves a new item, which may act later (enlistment); repeats are allowed. Nothing here picks a run, so the check looks at every run. F21 says that "∀t" ranges over admitted continuations, and goes on: "Until A1 states which interactions are admitted, `~` is defined relative to the free monoid of F20." So the machine is one candidate set of admitted continuations, not the register's law. (corrected Dec 28, audit M1-10, M2-05, M2-20)

The fibre: every run of 3 acts from every labelled starting table with an edge, 2 to 5 items (1,094 starts). Count of starts for each verdict:

| Question about a run | ForcedTrue | Free | ForcedFalse |
|---|---|---|---|
| every configuration has an admitted act | 1,094 | 0 | 0 |
| some pair is performed twice | 0 | 1,094 | 0 |
| the first act is the least positive pair | 20 | 1,074 | 0 |
| every starting positive pair is performed | 20 | 204 | 870 |
| every meaning of the positive closure is reached | 198 | 58 | 838 |

ForcedTrue on the first-act row means that only one positive pair exists at the start (20 starts, F2's minimal pair among them). In the last two rows, ForcedFalse only means that a run of 3 acts is too short: 870 is the number of starts with 4 or more positive pairs, and 838 the number with 5 or more new meanings. (corrected Dec 28, audit M1-14) With each pair once instead of repeats, the rows keep their counts, except that no pair is performed twice.

On F2's minimal pair (items 0 and 1), the least run that repeats is (0,1),(0,1),(0,1). The least run that does not is (0,1),(0,2),(0,3).

1. **Never stuck: an act is always admitted.** At the start some pair is positive (F2: "At least one distinction exists"). After an act on (i, j), the new item t = i + j compares positively with i, since B(i, i) + B(i, j) = 0 + 1 = 1. So (i, t) is admitted if new items may act. If repeats are admitted, the pair just performed stays admitted. Either one is enough. The check confirms that (i, i + j) is positive after every act in every run, and finds no dead end, with repeats allowed or with each pair once. "Never stuck" makes no act happen: "Even a rule saying a transition exists at every point does not assert its occurrence." (Blueprint, l.346). (corrected Dec 28, audit M1-08, M2-22: this said "steps never run out")
2. **Every meaning of the positive closure is made by some run, given enlistment.** Each closure meaning is the sum of two positive meanings made earlier, and with enlistment the items that hold them can act. The check builds such a run for all 1,094 starts. (corrected Dec 28, audit M2-10)
3. **A repeat adds no new meaning, but it adds an item.** A repeated act makes an item whose meaning is already present, so no meaning and no comparison outcome between meanings changes. With enlistment it still adds an item that can act, new admitted acts and weight in the counts of section 5. F13's O13.1: "In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace. The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)." (corrected Dec 28, audit M1-12, M2-12)

### 4b. Without enlistment

Derived items are kept but never act; only the start items act.
- With repeats allowed, there is still always an admitted act: the starting positive pair stays admitted.
- Every meaning of the closure is made by some run in only 315 of the 1,094 starts. The meanings made are the start meanings and the sums of starting positive pairs; in the other 779 starts, 1 to 6 closure meanings are made by no run.
- One row of the table changes: "some pair is performed twice" is ForcedTrue in 83 starts (those with 1 or 2 starting positive pairs, where 3 acts must repeat) and Free in 1,011. The other rows keep their counts.
- With each pair once, every run stops after exactly its starting positive pairs. So there is a last step.
(corrected Dec 28, audit M1-08, M2-04, M2-10, M2-11, M2-24)

### 4c. "Never stuck" and "never stops"

"No last step" has two senses. This file always says which one.
- **Never stuck:** some act is always admitted. It holds if repetition is admitted (F20's free monoid permits it syntactically) or if derived items are enlisted (the pair (i, i + j) is positive). With no law at all, the free monoid itself is never stuck, which is trivial.
- **Never stops:** an act happens at every step. This needs a law of enactment, a selection (D7: a total function with a fixed tie-break) and a progress obligation (the Settlement; ledger row S12). Given those and "never stuck", there is no last step (`OBL-TIEBREAK.md`, result 1). The sources alone do not force it.
- With no law, nothing about execution is forced either way: not that runs end, and not that they go on. Under particular supplied rules, endless runs occur, for example in 52 of 202 starts under the session rule of `SEQUENTIAL-TRACES.md`.

How the two other files fit (corrected Dec 28, audit M1-18: this said that both files "describe single runs that a supplied selection would pick" and that their "no last step" proof is item 1 above):
- `OBL-TIEBREAK.md` follows single runs under a supplied order, with an obligation to act, and with enlistment or repetition. Its result 1 is "never stops", given those.
- `SEQUENTIAL-TRACES.md` asks what is forced when acts happen one at a time. Read literally, the Blueprint passage forces nothing, because the bare frame has no obligation; with an obligation added, only the 5 one-edge starts (of 202, up to 6 items) force one step. It names both senses of "no last step". Its point that a round of `produce` acts gives the same present state in any order is a stated argument, not a computation.

### 4d. The last new meaning

New meanings end in every run. The positive closure is finite: starts of up to 5 items have at most 10 new meanings. In 76 starts the closure has no new meaning at all, for example the triangle, so their runs make none. So acts can go on, but new meanings stop. This holds with or without enlistment. (corrected Dec 28, audit M1-13, M2-28)

## 5. Counting, under conventions

The register gives no measure on runs (ledger, row S2). So every share rests on a counting convention, and also on the law, the act form and enlistment. Four conventions were run at the same lengths (`../tools/fibre_count_check.py`):
- **counting runs:** every run of item pairs counted once (the statistic used before);
- **runs of meaning pairs:** every sequence of positive pairs of present meanings counted once;
- **last-act share:** counting runs, the share of runs whose last act makes the meaning;
- **per-step uniform choice:** at each configuration, every admitted item pair is equally likely.

The earlier text said "This needs no selection and no weights; the fibre fixes it." That is false: the fibre is a set of runs and fixes no measure. (corrected Dec 28, audit M1-15, M2-06, M5-15)

- **F2's minimal pair and the triangle:** counting runs, meaning pairs and a uniform choice at each state all give exactly 1/3 after every act (by symmetry; checked exactly to 12 acts). The last-act share differs only after the first act on the minimal pair, where the only act makes the third meaning.
- **Path of 3, after 30 acts:** counting runs 0.3343/0.3328/0.3328; runs of meaning pairs 0.3535/0.3232/0.3232; last-act share 0.3322/0.3339/0.3339; per-step uniform choice 0.3352/0.3324/0.3324.
- **Star of 4, after 20 acts** (the largest share): 0.3406 counting runs, 0.3443 with a uniform choice at each state, 0.3889 counting meaning pairs.
- **Square, after 20 acts:** 0.3345/0.3345/0.3310 counting runs; 0.3472/0.3472/0.3056 counting meaning pairs.
- Counting runs, the three 3-meaning starts tried (path of 3, star of 4, square) are within 0.0001 of 1/3 at 400 acts (largest share 0.33334). Other starts with 3 meanings were not run. (corrected Dec 28, audit M5-14)
- **Path of 4, after 14 acts:** counting runs, from 0.0335 to 0.1499; meaning pairs, from 0.0835 to 0.1115 (equal weight is 0.1). Under meaning-pair counting the path of 4 provably tends to equal weight: every one of its 10 meanings is produced by exactly 3 positive meaning pairs and has 6 partners (the check). Proof sketch: once all 10 meanings are present, the same 30 meaning pairs are admitted at every step, and each meaning is made by 3 of them. While a meaning is missing, at most 24 pairs are admitted, so runs that miss a meaning for long are a vanishing fraction. So every meaning gains at the same rate, and each share tends to 1/10. Counting runs of item pairs, the path of 4 is not settled.

**F2's minimal pair across act readings** (a joined result that holds). Counting runs:
- `produce` adding an item: exactly 1/3;
- the F18 turn replacing its target: 1/2, 1/4, 3/8, 5/16, 11/32, 21/64, tending to 1/3 (exactly (1 - (-1/2)^L)/3 after L acts);
- two items per performed pair: 0.5000, 0.4000, 0.3538, 0.3400, then above 1/3 and falling at every act up to 8 (computed; the limit itself is not proved here);
- each pair once: 1/4, 4/15, 13/45 after 2, 3 and 4 acts; 0.3117 after 7; within 0.0001 of 1/3 after 400 (counted by meanings, which is exact there);
- without enlistment: (1, 1, L)/(2 + L) after L acts, tending to 0, 0, 1.

So on one qubit, these tested readings in which derived items act give shares at or approaching 1/3: exactly 1/3 when runs are counted with repeats; by an exact formula with limit 1/3 for the turn; within 0.0001 of 1/3 after 400 acts with each pair once; and above 1/3 but falling through 8 acts with two items per pair. Without enlistment the shares go to 0, 0, 1. K4 (each pair of meanings once, `CONTRACTS.md`) is a tested reading in which derived items act that does not approach 1/3 counting all items: it ends at 2/5, 2/5 and 1/5 (1/3 each counting only the items the acts add) (corrected Dec 30, audit N5-14). It is not forced. (corrected Dec 28, main-session review: the two-items limit is not proved) ("One qubit" names F2's minimal pair after the register's proposed operator reading, F8, which Billy has not adopted.) (corrected Dec 28, audit M1-08, M2-07)

On the path of 3: without enlistment the shares are 2/(3 + L), 1/(3 + L) and L/(3 + L) (0.0606, 0.0303, 0.9091 after 30 acts); with each pair once, 0.3716, 0.3285, 0.2998 after 6 acts, and within 0.0001 of 1/3 after 400.

The session's round run (each pair once, in rounds) is one particular run. On one qubit its shares swing around 1/3 (`MEASURE-FROM-THE-PROCESS.md`). Counting all runs with repeats allowed gives exactly 1/3 at every act; counting all runs with each pair once gives 1/4 after 2 acts and rises toward 1/3. These are facts about different sets of runs and different conventions. (corrected Dec 28, audit M2-07; this said the swing "belongs to that run, not to the machine")

## Withdrawn from version 91

Each line names a claim of version 91 and the audit that withdrew it.
- "The act is `produce` ... It is forced": Jacobi is an added law, and F18's laws pick the turn (M1-03, M1-04, M2-01).
- "Only an active comparison acts", from .obl's invariant 2: `NoIdleState` concerns line states (M1-02, M2-02).
- "Something is performed at all ... It is forced": this is reading W (M1-01, M2-03).
- "The turn adds nothing new ... one act form, not two. Checked on every table of 2 to 4 items": the check could not fail, and a turn rewrites its target (M1-05, M1-06, M2-14, M2-15, M5-01).
- "A performed act leaves a new item ... It is forced": enlistment is supplied (M1-07, M2-04).
- "Only the present state can be read ... It is forced": a definition that restricts nothing; P1 is a premise (M1-09, M2-21).
- "That is the execution law A1, as far as anything forces it" and "So the object is the machine": the machine is one supplied law (M1-10, M2-05, M2-20).
- "Everything they leave open goes into the fibre": the act, enlistment, one act per pair, the finite start and the counting were fixed outside the fibre (M1-11).
- "Steps never run out": that is "never stuck", and it needs enlistment or repeats (M1-08, M2-22).
- "Every run has a last new meaning": 76 starts have no new meaning (M1-13, M2-28).
- "A repeat is invisible to every comparison ... Only the trace grows": with enlistment a repeat adds an item (M1-12, M2-12).
- "they show that one run may or may not do these things": those ForcedFalse counts show that 3 acts are too short (M1-14).
- "So 'repeat or once', 'which order' and 'fair or not' ... are Free", and the check's PASS line "repetition, order, fairness and full reach in one run are Free": repeat or once is part of A1; only repetition is Free in every start; the first act is forced in 20 starts; fairness was not computed (M1-26, M1-30, M2-16, M5-02, M2-25, M5-03).
- "This needs no selection and no weights; the fibre fixes it": counting is a convention (M1-15, M2-06, M5-15).
- "One qubit: exactly 1/3 each", as a fact of the machine: it needs enlistment and the counting convention (M1-08, M2-07).
- "No adopted law is needed anywhere in the bare frame. The three readings once called decisions 1, 2 and 4 are forced" (M1-17).
- The O22.1 split as new, and its "forced" half: the register makes the split, and 680 starts have queries that no run makes (M1-16, M2-13).
- "Their 'no last step' proof is item 1 above", about `OBL-TIEBREAK.md` and `SEQUENTIAL-TRACES.md` (M1-18).

## Limits

Runs of 3 acts for the force table; starting tables of 2 to 5 items; the act-form family is the 16 comparison-dependent rules, on every table of 2 to 4 items (Jacobi included). Counting uses exact counts to 12, 14, 20 or 30 acts (floats for the per-step uniform choice on the larger starts), and floats to 400 acts for the 3-meaning starts and for each pair once by meanings. Proofs: never stuck (4a, item 1), the reach of the closure given enlistment (4a, item 2), the end of new meanings (4d), Jacobi for `produce`, and the path-of-4 limit under meaning-pair counting (section 5). The rest is checked.
