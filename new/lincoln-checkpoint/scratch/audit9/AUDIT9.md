# Audit 9: ENACTED.md (N1 to N4 and "Limits")

Independent audit, Dec 26, 2026. I changed nothing in the repository or in `visit/`. Copies are in `audit9/copy/`. The checksums of the files under test matched before and after.

Marks: **Lean** = proved in `audit9/my/A9.lean`, any size, no `sorry`, no own axioms. **checked** = I ran it. **hand** = worked out without a machine. **judged** = my reading of the register.
`SPEC/` = `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`. `BP` = `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/Blueprint.md`.
"Lamport" = branch `claude/charming-lamport-jwhw0a`, `beal-pickup-20261223/NEW-RESULTS.md`. "Ramanujan" = branch `claude/modest-ramanujan-xt1cwm`, `deep-pass-20261222/`.

## Verdicts

| Claim | Verdict | In one line |
|---|---|---|
| N1 the tie | holds | It needs "nothing" to be one of the things present. The note does not point this out. |
| N2 one batch tips one thing | holds with a change | "Every other y" must say "except nothing". Nothing is other to none of the batch, not to half. |
| N3 every query, by a trace of real acts | holds as an existence statement, with a change to the framing | The acts are chosen by the query itself, and they must stop after one round. That does not fit decisions 3 and 4. |
| N4 traces add up | **fails as worded** | Smallest counterexample: one pair, two acts. It holds only for traces made of whole batches. |
| Limit: one visitor, two visitors | holds | Now proved for every size. |
| Limit: "no simple rule", "closed under making is false" | holds, but there is a rule | Closure first fails at 4 visits. An exact rule exists (section 5). |
| Limit: cost | holds for the note's own trace only | It is far from the fewest. Plain "a" on two pairs: 64 acts in the note, 1 act needed. |
| Limit: "a table spread over the things present" | holds with a change | True of the note's trace. A trace can also be built from the readings the query uses. |
| Limit: the nonlinear step is in the view | holds | Said clearly. Its size is not said: 21 `change` for "a and b", which costs 1. |
| Limit: list of what is supplied | **incomplete** | Missing: the stop, "nothing" in the start, and that asking leaves nothing behind. |
| Limit: does not touch the strong reading | holds | More can be said: what decisions 1 to 4 do force answers only "y is not nothing". |

**Most serious problem.** The note cites decision 4 for the view. Decision 4 is about which acts are performed: "Selection reads the present state only" (`CHAIN.md:100`; Lamport 1512: "the law of what is performed reads the meanings (profiles) of the present state, not derivations").
- "Only start things turn start things" is the exact example the earlier work gives of a law that breaks decision 4: "**A history-reading policy stops it** (P1 dropped, P2 kept) ... The law performs positive pairs of underived items only" (Lamport 1543-1544).
- Choosing who acts also breaks decision 3, "No priority in the bare frame" (`CHAIN.md:99`).
- So the setting reads as if it follows the decisions, and it does not. It belongs to a formulation (F12), which may supply such things. The note should say so.

## Strongest version that holds

**Setting.** A formulation (F12), not the bare frame. Supplied: a finite start, the choice of acts, a stop, and the view.

**Theorem.** Let a query q be built with `other` and `change`, without the constant.
1. Let each start thing act exactly when q says yes of it. It turns, once, every start thing that it is other to. Then stop. Now, for every y, "is y other to more than half of what is present?" gives q(y). [their Lean; the premises can be met for **every** number of pairs: Lean, `world_for_every_size`]
2. **Fewer acts.** One more c answers the reading c (1 act). One more c and one more d answer "c and d" (2 acts), on any number of pairs. [Lean, `reading_in_one_act`, `and_in_two_acts`]
   - "All of k independent readings" needs exactly 2^(k-1) acts, on any number of pairs. [hand; complete search on one and two pairs]
   - Any query on k independent readings needs at most 2^(k-1) acts for each yes-pattern of those readings. [hand; 389 random queries on one to three pairs, 0 failures]
3. **A smaller start is enough.** Take "nothing" plus any things from which every meaning can be made. Make the missing meanings first, then do step 1. The fewest things besides "nothing" are 2 on one pair, 5 on two pairs and 7 on three pairs. [checked, real simulation; the lower bound by hand]
4. **Traces.** Balances add. So h then h' remembers both when neither has tipped any meaning the other way. Whole batches never do.

**What it does not show**
- That any law allowed by decisions 1 to 4 performs such a trace. The only one they give answers "y is not nothing" and no other query, apart from "never" at the empty trace. [hand; checked on one, two and three pairs, 4 rounds]
- That y is part of the trace, or that asking is an act.

## 1. Rerun, and the premises (checked)

- `Enacted.lean` compiles in 8 s. No `sorry`, `axiom`, `native_decide`, `extern`, `unsafe`. Axioms: propext, Classical.choice, Quot.sound (`tie`: propext, Quot.sound).
- `enacted_obl.py` rebuilds both `.obl` files byte for byte. `enacted1.obl` and `enacted2.obl`: exit 0, output identical to the stored json. `bad.obl`: exit 2.
- My controls on two pairs, one wanted bit flipped (`ctl_want.obl`) and one act replaced (`ctl_turn.obl`): exit 2 both.
- `obelisk-lang` runs on the stand-in core. Python writes the trace and the wanted answers. The language performs the turns, compares and counts.
- **Lean against English.** `tie`, `added_self`, `added_other`, `every_query_is_enacted` say what the note says. `both` does not: it covers only `traceOf ys`, the note's own batches.
- **`World`.**
  - It can be met for every number of pairs. [Lean, `world_for_every_size`; size 4^r, `size`]
  - `tell` follows from F2, F7 and F8 ("Non-degenerate on V", `SPEC/F8/text.md:22`). [Lean, `Core.world`]
  - The extra premise `h0` is not needed: it follows from `World`. [Lean, `h0_free`]
  - So nothing in it is stronger than "one thing of every meaning, nothing included, finite, and every other meaning is other to something". The note should say those last three.

## 2. Is it a trace in the sense of F20 and F21, and does it fit decisions 1 to 4?

- **Acts.** Yes, each act is an F18 turn, by a present thing on a present thing it is other to. (checked, with presence tested at every act)
- **Order is idle.** Every act uses start things only, so any order gives the same things. The whole trace is one round. (hand)
- **Does it need to know the start things?** The trace: no. It is a list of pairs of meanings, and any copy will do. The rule that makes it: yes, because it has to stop.
  - The rule "u acts exactly when q(u)" reads meanings only. After one round the view is right for every query (8 of 8 on one pair; 400 of 400 random on two pairs).
  - Without a stop, after one more round it is right for 5 of 8 and 7 of 400. Smallest failure: one pair, yes at a and b; c joins. (checked, `t3.py`)
- **The premise is close to the conclusion.** The acts are q itself, evaluated on each start thing. The view reads back who acted. The note says "built from the answers", which is fair.
- **Decisions 1 to 4 together** give "every positive comparison is performed" (`CHAIN.md:102`). From the full start every meaning except nothing then gains equally, so all y except nothing get one answer.
- **F21.** "Its probes are possible continuations" (`SPEC/F21/text.md:6`). Here y is outside the trace. An "ask y" step has to be added, and it must leave nothing behind.
  - If asking is performed and kept (y turns all it is other to), every "no" becomes "yes" when the same y asks again: 183 of 183, 900 of 900, 3,790 of 3,790. Smallest case: one pair, empty trace, ask a twice: no, then yes. (checked, `t5.py`)
  - Under decisions 1 and 2, a performed positive comparison leaves a new thing. So "y is compared. It does not act" needs a word on why this comparison leaves none. (judged)

## 3. The view (checked and hand)

- F21 leaves the view open: "It belongs to the formulation (F12)" (`SPEC/F21/text.md:18`). So "more than half" may be supplied. It is not derived.
- The nonlinear step is moved into the view, and the note says so. What it does not say is how much:
  - In the note's own `.obl` file the view for "a and b" uses 21 `change`; the query uses 1.
  - For the plain reading "a" on two pairs it uses 567; the query uses 0. These are uses in that file, not the fewest possible.
- **Smallest view.**
  - A view made of `other` alone (for example "an odd number") gives only F4 readings.
  - A view that must handle "all of 2r independent readings" needs at least 2r - 1 `change`, so no view with a fixed number of `change` works for every size.
- **View and trace trade off.** With the view "is there a second thing that nothing present tells apart from y?", one act per yes is enough (checked, `t7.py`). So the existence claim alone says little until the view is fixed. The collection has said this: "A reader that can take an arbitrary nonlinear function could simply precompute the answer bits." (`3-studies/memory-and-records/v7-overflow-dec18/boundary-return/Unnamed.md:41`)

## 4. The start and the cost

- **"Nothing" is needed.** With one thing for each meaning except nothing, every y says yes at the start: 3 of 3, 15 of 15, 63 of 63. Then a query with exactly one yes, or none, can never be asked (hand). On one pair, 4 of 8 can. The process can never make "nothing". The earlier notes start with "one item per nonzero meaning" (Ramanujan, `open-questions/FORMULATIONS.md:8`).
- **The full start is a strong premise, but not needed.** Smaller starts work (above). On two pairs or more, 2r things are never enough: their "charge" (section 5) stays 1 on all that is made. The open question is already recorded: "does the bare frame begin with one item for every nonzero meaning, or with fewer (the minimal two items)?" (Ramanujan, `STATE.md:45`).
- **Fewest acts** (complete search, `t4.py`; each act adds one thing, so this covers all traces from the full start):

| Query | Fewest | Note's trace |
|---|---:|---:|
| one pair, a (or b, or a + b) | 1 | 4 |
| one pair, a and b | 2 | 2 |
| one pair, a or b | 3 | 6 |
| two pairs, a | 1 | 64 |
| two pairs, a and c | 2 | 32 |
| two pairs, a or c | 3 | 96 |
| two pairs, a and b and c | 4 | 16 |
| two pairs, a and b and c and d | 8 | 8 |
| two pairs, the nested query in `enacted2.obl` | 7 | 64 |

- On two pairs, 32,192 of the 32,768 queries need 11 acts or fewer. The note's trace uses up to 120.
- **Why 2^(k-1)** (hand). Average the balance over all y with the same k readings. These averages sum to 0, and only the all-yes one may be negative. So all the others except the silent one are 0, and the added things sit equally on the 2^(k-1) odd sums of the readings.
- F9's price is lost, as in F22.md: "all of k" costs k - 1 there and 2^(k-1) acts here.
- **"A table."** After the note's trace, meaning s is present 1 + (number of yes-answers other to s) times. So it is the answer table in another form (its Walsh transform). (checked)

## 5. N4 and the visitors

**N4 fails** [Lean, `traces_do_not_add_up`]. One pair, c = a + b.
- h = "a turns b" remembers a and b. h' = "a turns c" remembers a and c.
- h then h' remembers only a. b and c are lost.
- h is the one-act trace for "c", h' the one for "b". One after the other they answer "c **and** b", not "or".
- Random act lists: the union fails in 1,455 of 4,000 cases on one pair and 3,604 of 4,000 on two.

**One and two visitors** [Lean, `visit_law`, `one_visitor`, `two_visitors`].
- One rule covers everything. Let D(y) = silent minus other. After a visit by z: 2D'(y) = 2D(y) ± (D(y) - D(y + z)), with minus when y is other to z.
- One visitor: exactly the visitor. Two different visitors: those two, plus their sum exactly when they are other.

**More visits.**
- **A rule the note missed.** If no visitor is a sum of the others, the remembered things are exactly the sums y of visitors with q(y) = 1. Here q is the charge that is 1 on every visitor: q(x + y) = q(x) + q(y) + B(x, y). Order does not matter. [hand; 2,716 random histories on one to three pairs, 0 failures]
  - Three visitors silent to each other also mark the sum of all three.
  - This is the "charge" already in `framework-20261223/FRAMEWORK.md:777`.
- With repeated or dependent visitors there is a longer exact rule, a signed sum over all ways to make y from the visits (`t2.py`, 0 failures).
- **"Closed under making" is false**, and four visits are the fewest that break it. [exhaustive: 0 of 3,375 histories of three visits on two pairs, 0 of 250,047 on three pairs, 1,440 of 50,625 with four visits on two pairs; hand for every size]
- **What visits cannot do.** On one pair they reach 5 of 8 queries, and never a plain reading such as "a" (search; by hand: after a visit by z the other two always get one answer, and z always says yes). On two pairs, no list of up to five visits gives a plain reading (759,375 checked). So the version closest to decision 4 is weak, and the choice "start things only" does real work.

## 6. Earlier work

**Missed, and important: "The Query Enactment Theorem".**
- "This is a finite, binary, deterministic answer to the two readings of [O22.1] ... Weak realization is possible, simultaneously for all queries in an XOR-closed space, by one supplied law. Static necessity fails. We determine the exact number of added action types and bits under a specified dynamical contract." (`4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-paper-discovery-20261220/works.csv:8879`)
- It treats F9 as well as F4. Its table for the triangle includes "| F9, clean | 2 | 5 |", that is 2 added actions and 5 state bits (`.../obelisk-results-20261220/passages.csv:7768`; exact minima at line 7767).
- There the probe is the next action, as F21 asks: "q_h(i)=b(hi)⊕b(h)" (LaTeX sign rendered; `.../obelisk-results-20261220/register.csv:5821`, marked "session excerpt · unverified"). The nonlinear part comes from added comparisons, not from the view.
- Also cited in `3-studies/whole-picture-and-reviews/synthesis-29078/four.md:21`: "This gives an enactment model with an explicit update assumption. It does not derive that update from D alone."
- Only excerpts are in the collection. I did not find the full file or its Lean, so I have not checked its proof.

**Also not cited**
- `framework-20261223/FRAMEWORK.md:547`: "**Every query can be enacted by some trace.** ... "This is a concrete query-enactment theorem, not a theorem that an autonomous execution selects h.""
- The same process, from nearly the same start: Ramanujan, `open-questions/MEASURE-FROM-THE-PROCESS.md:11,46-55`, and its laws with one chosen thing, `FORMULATIONS.md:29`: "It shapes the weights instead". N2 is a sharp case of that.
- `3-studies/exchange-and-witnesses/enactment-3e80/Proof.md:45-47` prices `change` too, by "extra comparison vertices". The note calls it "`other` only".

**Cited correctly**
- `BP:290`: "One fixed machine for a finite ordered case space X can realize every generated Boolean query on X". `BP:296`: "It fails as a general solution for a private black box, a restricted probe budget or a coherent state that cannot be read jointly."
- `3-studies/memory-and-records/continuation-readout/imprint/README.md:31`: "Now the answer is "yes" precisely at slots with at most three links." So that study already reads a memory by counting present comparisons. Its mark also lasts through every later run, which the note's does not.

**Not found** (keyword search of the named folders): the tie plus "more than half" as a view, N3 in this form, the 2^(k-1) count, the charge rule for visitors.

## 7. Premises

| Premise | In the note? | Needed? |
|---|---|---|
| Comparison laws F2, F8 | in Lean | yes |
| Finite; every meaning except nothing is other to something | in Lean only | yes |
| One thing of every meaning | yes | no: a start that can make them all is enough |
| "Nothing" is among the things present | only visible in the example | yes, for this view |
| Results are kept (decision 2) | yes | yes |
| Which things act | yes | yes; breaks decision 3 |
| Acts stop after one round | not named as a stop | yes; needs history, a count, or another chosen thing |
| Asking y leaves nothing behind | "It does not act" | yes |
| The view, nonlinear and growing with size | the view yes, its growth no | yes |
| No constant | yes | yes |

## 8. My files (`audit9/my/`)

`A9.lean` (needs `Enacted.olean`, built beside it), `t1.py` to `t7.py`, `base.py`, `ctl_want.obl`, `ctl_turn.obl`. The `.md` files there are copies from the two branches, for quoting.

## 9. Not checked

- The Query Enactment Theorem itself: only excerpts are here.
- The Lean files behind `history_stops`, `priority_stops`, `no_last_step`: quoted, not rerun.
- The charge rule for visitors, 2^(k-1), and the smallest starts: hand proofs with checks, not Lean. The start of 7 things on three pairs is an example found by random search. That 6 are not enough is by hand (0 of 3,000 random tries).
- The real `obelisk-core`.
- Whether Billy means decision 4 to cover views as well. I read it as the branch notes do.
- Earlier work: keyword search, not a full read. Other branches only for the files quoted.
