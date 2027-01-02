# Audit 14: `start/START.md` and `own/OWN.md`

Agent-written, Dec 28, 2026, by an independent auditor. Files under test were only read; all runs were on copies in `run/`. My code is in `my/`.
"Verified" = I ran it, proved it in Lean, or checked the quote word for word. "Judged" = my reading of texts.

## In short
- **The Lean and the lists hold.** Every theorem compiles, no `sorry`, and says close to what the English says.
- **Most serious problem, in both notes.** "Go" against "stop" is settled only by the premise that the law acts at every start (or at four). Given the other premises, that premise and the conclusion are **the same statement** [Lean: `premise_is_conclusion`, `four_is_the_conclusion`]. The file the notes cite for decision 1 says, just above the decision: "It says nothing about order, repetition, or a next step after now. Continuation stays open." (`WHY-A-STEP.md` line 51). START.md says that its scope is a reading. It does not give this line, and it cuts F2's sentence in half.
- **START.md leaves out a premise.** Its state counts every other pair as an allowed continuation, before the law is known. F21 says the continuations are the *admitted* ones, and that is the law itself. Taken so, "only the rarest pairs act" meets all five premises and breaks result 4 [Lean].
- **OWN.md premise 1 is not "P2 by its words"** as the collection uses P2.
- **OWN.md's "one plain question" is false by its own table.** Yes at x, y, x + y still leaves four laws. In the bare frame (one pair, nothing silent) it is right.

## 1. Reruns (verified)
| Item | Result |
|---|---|
| `Bit`, `Start`, `State`, `Own` (`State` 94808622..., `Own` 83a942f0...) | Exit 0, no `sorry`. Axioms: `propext`, `Quot.sound`, `Classical.choice` only |
| `laws.py`, `own.py` | Same numbers as claimed |
| `own.obl` | Exit 0, 8 judgments, output identical to `own.out`. I planted a wrong answer in each of the 8: all caught (exit 2) |
| My own listing, one pair | 4 nameless laws, 1 acts at every start. If an item of meaning 0 may be present: 16 laws, still 1 |

## 2. Does the Lean say what the English says?
| Definition | Verdict |
|---|---|
| `Starts` | Says it: at every world with an other pair, the law allows one that is present. It is about **allowed**, not **done** |
| `SameState`, `Can` | **Hidden premise.** `Can` lets every other pair that is present act, whatever the law says. START.md does not mention this |
| `ReadsState` | Says it, for that state |
| `Nameless` | Says it (audit 13). `least` turns by u + v, which is not present there; fine for "names do not matter" |
| `OwnProbes` | Says it. It is on meanings from the start, so decision 4 in P1's form ("not derivations") is built in and not listed |
| `ActsAt` | Says it |
| `four_starts` | Says it, and a little more: also for pairs that are not present |

## 3. START.md, the premises
**Premise 1, decision 1 at every start: a reading, with evidence both ways. Fair only if both sides are shown.**
- *Against (verified quotes).*
  - The decision is in the past and about one act: "at least one comparison with outcome 1 was actually performed" (`WHY-A-STEP.md` line 56). Line 51 is quoted above.
  - F2 in full: "These are the assumptions of the comparison model; **anything below must account for further assumptions.**" START.md stops at the semicolon.
  - The collection counts a law that stops as meeting decision 1. `CHAIN.md` line 268: "With decision 1, any rule on the four counts that fires at the start (0, 1, 1, 0) is allowed." `NEW-RESULTS.md` line 1542: "dropping either one allows a stop that still meets F2 read as witnessed". `LawFork.both_fire_at_start` gives `noCopy` as meeting it. `CHAIN.md` line 357 has the wide scope as something extra: "P2, or decision 1 read for every pair and not only at the start".
- *For (verified, and START.md does not cite it).*
  - The decision's own test worlds are the full worlds: "it fails in the frozen world and only there ... Checked, N = 4 and 16" (line 23). N = 4 **is** x, y, x + y (with 0). If that world is the start and nothing is done, decision 1 fails.
  - `OBELISK-ON-ITSELF.md` line 25: a law that admits "nothing from some starts ... can break decision 1".
- *Is x, y, x + y a start?* Yes. F1 and F2 allow three mutually other items (F4 checks K_3), and the deep pass runs all 202 tables up to 6 items.
- *The missing step (judged).* Even if F2-as-performed holds in every model, a model is a start **with** its law; F12 puts both in one formulation. Then (x, y, x + y; `noCopy`) is just not a model, while (x, y; `noCopy`) is. To rule the law out one also needs: **one law serves every start.** Say so.
- *The law does the first act.* Needed, and said. But it is put on A1, and A1 is "what interactions can happen". What is enacted is A2 (D7 lines 27, 28).

**Premise 2, decision 4 with F22's state: holds with a change.**
- The question put to Billy was about selection, present state against history (14o line 1517). An audit in the collection says the same: "Decision 4 concerns selection." (`audit-20261226/README.md` line 61) Reading it for the law is 14o's own gloss, so it is fair.
- Nothing in the record links the word "state" there to F22. The earlier wording is "The only state available to a policy is the current graph" (`SYMMETRY-PREMISE.md` line 84). F22 is the register's own word for state, so it may be used, but it is a session reading.
- **F21 line 19 is skipped:** ""∀t" ranges over *admitted* continuations. Until A1 states which interactions are admitted, `~` is defined relative to the free monoid of F20." So F22's state comes after the law. START.md uses it to choose the law. (A note in 3-studies quotes the user the same way round: "DERIVE THE MINIMUM SUFFICIENT MARKOV STATE ... FROM THE PERMITTED FUTURE INTERACTIONS", `Obeliskal-Theory/notes/steering.md` line 19, under `otherness/earlier`.)
- **What follows [Lean].** Keep START.md's own clause "can be done from both or from neither", and let the law say what can be done. Then *every* law that says yes only to present other pairs reads its own state only (`every_law_reads_its_state`), so decision 4 excludes nothing. (If a refusal is not counted as something the future shows, this does not follow.)
- **Smallest counterexample [Lean: `one_law_fails_with_own_state`, `reached`].** "Only the rarest pairs act." From x, y it allows (x, y), then (y, x). At counts 1, 1, 2 it refuses x with x + y. It is nameless and acts at every start.
- **Repair:** add "the state is taken over every other pair, before the law is known". That is close to F21's stand-in (the free monoid), and with it results 3 to 5 hold.

**Premise 3, the view: allowed, not derived, and one side is left out.**
- F15 lets a record have any values, and F21 leaves the view to the formulation. So counts are as lawful as "which". F16 asks only "none or some", which fits.
- O13.1 supports "not how made", in the pure fragment. It says nothing on "how many". The cut words matter: "**In the pure fragment** ... The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or **alter permissions** (A1)." A law of acting is A1. `CHAIN.md` quotes it in full.
- "Decision 4 as recorded says the same" is one-sided. `SYMMETRY-PREMISE.md` line 90 reads it as "meanings, **with multiplicities**, not derivations"; also `PREMISE-LEDGER.md` line 84, `FORMULATIONS.md` line 72, `CHAIN.md` line 270, and audit finding L1-41. BIT.md told the reader of this; START.md dropped it.
- Better support for "not how many": `CHAIN.md` line 272 ("copies answer every query alike") and `Otherness-Actuality/Multiplicity/README.md` line 24, which still calls it a premise.
- **It can be weakened [Lean: `no_view_needed`].** With no view at all, what can be done already fixes which meanings with an other partner are present, and nothing about how many. So the hidden `Can` does the work, not the view.

**Premise 4** holds as stated (names). Without it, "the first pair in a fixed list" is a law, and D7 asks selection for just such a tie-break. **Premise 5** holds (decision 2, step 83).

## 4. START.md, the results
| Result | Verdict |
|---|---|
| 1. No last act | **Holds with a change:** no last *permission*. That something is done needs A2 (`SEQUENTIAL-TRACES.md`: "nothing in the bare frame makes it move") |
| 2. `noCopy` breaks decision 1 | **Holds** for the wide scope only |
| 3. State = which meanings | **Theorem holds.** But any view that an act updates by itself comes back as the state; with counts as the view, the state is the counts [Lean: `state_is_the_view`, `counts_state`]. So "not how many" is put in, not found |
| 4. One law | **Theorem holds, claim holds with a change:** name the hidden premise. Also `Hangs` fails as soon as an item of meaning 0, or any other silent item, is present, and START.md does not say so (BIT.md did). Repaired: all other pairs lie in one part [Lean: `one_law_one_part`] |
| 5. From x and y | **Holds**, same change |
| "Steps 79 and 81 close" | **Fails as worded; holds as** "close on one pair, given the wide decision 1 and the state over all other pairs". Step 81 counts 0 as well; the repaired result 4 is needed for that |
| "Rounds are not used" | True of the theorems. "Repeats one act for ever" was checked by rounds (`laws.py`), and only if a pair may act again |
| "Known before: never stops is enough (`Break81`)" | **Fails.** That theorem's premise is "an added item never stops a pair from firing". It is another property: "rarest pairs" always allows some pair, and an added item does stop a pair |

**Outside the claim, but worth saying.** In a closed world with two unlike parts, a nameless law that acts at every start can leave a part out for ever: a triangle beside six meanings, "only the smallest part acts", 6 of 30 pairs allowed (checked).

## 5. OWN.md, the premises
**Premise 1, "This is P2 by its words": fails as a reading of P2. Usable as a new premise.**
- F3 is used correctly: anchors u and v, everything present as probe x.
- But P2's next sentence is: "In `PairLaw.lean` this is the type `Law` with its four leaves." Those leaves are D(u,u), D(u,v), D(v,u), D(v,v). No third item, not even as a probe.
- The collection says it three more times. `CHAIN.md` line 254 on `noCopy`: "it looks at a third item, so it breaks P2." `checks/pending/AUDIT.md` line 59 takes "it does not read what else is present" as part of P2 "as the project defines it". And where the pair law is set up: "A law that looks at the whole state would need a binder, which D3 excludes." (`NEW-RESULTS.md` lines 1219 to 1220)
- By F2 the two are the same bits: D(u, w) = D(w, u). To ask a present w by the pair's queries is to ask the pair by w's query [Lean: `probe_is_anchor`]. So the words "no third anchor" cannot carry the difference.
- It is off in the other direction too. "A pair acts only if neither item holds a firing" reads no third item, and `CHAIN.md` line 357 says of a law of this kind that P2's words do not exclude it. It acts at all four starts and refuses x + y made by x and y. OWN.md needs "meanings, not derivations" (P1, decision 4) and does not list it.
- **What premise 1 really says:** the law may compare each present item with u and with v, and may not compare two other items with each other.

**Premise 2** holds as a premise. F16 does ask "none or some". But F16 is a judgment. START.md keeps `perp` out because judgments are external (D7), and D7's sentence ends "**so it cannot appear inside `q`**". OWN.md puts a judgment inside the law. The two notes should use one rule.
Without premise 2 it fails at x, y, x + y, x + y: a law on the counts of the same four kinds is never frozen (324 starts on one pair, counts up to 6) and allows only x with y there.

**Premise 3** holds. **Premise 4** is the conclusion, one case at a time: four yes/no cases, four yeses [Lean: `four_is_the_conclusion`]. It is not empty: it shows that four starts are enough, and which.

## 6. OWN.md, the results
| Claim | Verdict |
|---|---|
| Four starts decide every world | **Holds** |
| 16 laws, 8, 4, 1; none of the four can go | **Holds** |
| "One plain question: x, y and x + y. Yes gives 'every other pair may act'" | **Fails.** Smallest counterexample: "act unless something silent to both is there". It acts at x, y and at x, y, x + y, on every other pair, and does nothing at x, y, 0, nor with two separate pairs [Lean: `yes_at_three_is_not_enough`; `check.py`]. **True on one pair with nothing silent**, where OWN.md and START.md leave the same 4 laws |
| "No leaves 'stop' (`noCopy`) possible" | **Fails beyond one pair.** `noCopy` breaks premise 1 there: a, b, a+b and a, b, a+b+c look the same to a and b [Lean: `noCopy_is_not_own`]. What is left is "act unless something other to both is there" |
| Limits: a whole-state law can leave an open world open | **Holds** (7 of 10 meanings) |

**Also still open:** the two starts with a bystander; whether the law may count; whether it may look at a third item at all; and O6.1, whether reading a comparison performs it (`CHAIN.md` lines 270, 271). If it does, OWN.md's law has compared the pair with everything present before it can refuse.

## 7. Do the notes fit together?
- **As mathematics, yes.** Every law of OWN.md's kind meets START.md's reading premises, and OWN.md needs four of START.md's starts. On one pair they are one result.
- **As readings, two clashes.** START.md says "P2 is not used", OWN.md rests on a P2-like premise. And judgments are out in one, in the other.
- **Steps 93 and 94:** there the law sees constructions; here it sees meanings. `CHAIN.md` line 372: "the two arguments must not be mixed in one". OWN.md should say which side it is on.
- **Step 97** (already on the branch) is START.md. It gives F2 in the same shortened form and does not name `Can`. The changes here apply to it.
- **`OBL-TIEBREAK.md`:** no contradiction, but "may act" is not "is done". Under `.obl`'s own order, pairs present from the start are never performed in 1,052 of 1,094 starts. START.md's "a run where no pair waits for ever" is not that order. The same file already has "no last step" without P2, from D7's tie-break, if any other pair is viable. START.md does not cite it.

## 8. Already in the collection, or known
- **OWN.md's stopping law** has the condition of `LookIsFire.noCopy` (Dec 26): "compare a pair, unless it has been read that the two are other and that a third item is other to both".
- **One act anywhere gives all, everywhere,** for P2 as the collection means it: `LawReads.every_positive`; and, if to read is to perform, `LookIsFire.every_positive_is_performed`, which reads decision 1 as "performed in **one** world". So under real P2, OWN.md needs one start, not four.
- **All or nothing on the full space:** `Otherness-Actuality/Enact.lean`, `dichotomy` (START.md cites it).
- **The state as futures:** F21 says it is Myhill–Nerode. Result 3 is the easy case where the view updates itself.
- **Not found in what I searched:** the four-case argument for open worlds, and "every start" used to rule `noCopy` out (before step 97).

## 9. The strongest versions that hold
1. **START.md.** Suppose one nameless law serves every start; it reads the present state, and that state is taken over all other pairs before the law is known; and at every world with an other pair it allows one. Then in every closed world whose other pairs lie in one part, silent items allowed, it allows every other pair, both ways round, for ever. The last premise is the conclusion at that world. What is gained: "sometimes some" is impossible, so go or stop is one bit.
2. **OWN.md.** Suppose the law may compare present items with u and with v only, asks whether and not how many, reads meanings and not derivations, and uses one rule for all pairs. Then there are 16 laws. "Every other pair may act" is the only one that acts at x, y; at x, y, x + y; and at each of these with a bystander.
3. **The open point, honestly.** On one pair with nothing silent: if the world starts as x, y, x + y, must something still be done? Decision 1's record does not say. That is Billy's to say. With more pairs, also: may something silent to a pair stop it?

## 10. Not checked
- Billy's own meaning of decisions 1 and 4.
- Step 94 (not on the three branches; read only as described in step 93).
- The author's planted-error files for `own.obl` (not in the folder).
- The branches' Lean files: read, not rebuilt.
- 3-studies was searched by keywords, not read in full. No search outside the collection.

## Files
`my/Audit14.lean` (12 checked statements, no `sorry`; imports the author's four files), `my/check.py`, `my/quotes.py` (the main quotes above, word for word, with their lines).
