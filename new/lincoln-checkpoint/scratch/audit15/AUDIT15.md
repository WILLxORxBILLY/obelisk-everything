# Audit 15: `end/FINAL.md`, `miss/MISSING.md`, and START premise 1 (D7)

Agent-written, Dec 28, 2026, by an independent auditor. The files under test were only read. All runs were on copies in `run/`.
"Verified" = I ran it, proved it in Lean, or checked the quote word for word. "Judged" = my reading of texts.

## In short
- **The Lean, the `.obl` and the Python hold.** All of it reruns, no `sorry`, same numbers.
- **Most serious problem (FINAL).** The line "all | needs nothing | new things without end", with "Nothing picks". It fails three ways:
  1. *Two yardsticks.* A wait is a stop because the **present state** does not change. By that same state, "all" also stands still after one act. "New things" are new only by how they were made, and premise 1 says the state does not show that.
  2. *An order is needed.* FINAL says the acts come one after another. By FINAL's own two theorems, no picker of the kind in its section 2 ever does them all.
  3. *Allowed is not done.* The register and the Blueprint both ask for something more. D6, which says so, is not mentioned.
- **Most serious problem (MISSING).** "One premise with five names" does not follow. Only two laws are left there, so **any** statement true of one and false of the other is equivalent to "all" [Lean: `any_separator`]. With two pairs the five come apart.
- **START premise 1:** D7's "total" is not a source for "go". Read one way it asks nothing of the law. Read the other way it is premise 1 itself [Lean: `total_where_permitted`, `totalOn_is_starts`].

## Verdicts
| # | Claim | Verdict |
|---|---|---|
| F1 | A wait is a stop | **Holds with a change:** nothing else acts, and nothing calls from outside |
| F1b | A silent act is a wait | **Holds with a change:** only if a silent act leaves nothing. That is a choice |
| F2 | One at a time makes finitely many new things | **Holds** for the least view. **Fails** if the present state holds counts |
| F3 | Without names, one act cannot be picked in a complete world | **Holds** for the least view. **Fails** with counts. "So a picker needs a name" **fails** |
| F4 | All together never runs dry | **Holds** as "some other pair has not been made yet", with things told apart by how they were made |
| F5 | "All" needs nothing; "Nothing picks" | **Fails** |
| F6 | The order does not change what is made | **Holds with a change:** every pair must get its turn |
| F7 | "What this corrects" | **Holds** |
| F8 | "Ways out" | **Holds**, and can be made sharper. The sentence "must read more than the present state" **fails** as worded |
| F9 | Step 54 splits | **Holds**, but the chain had already split it another way |
| F10 | Two reasons for "all, not none" | (a) **fails** as argued. (b) **holds** only for the wide reading of decision 1, as FINAL says |
| M1 | "All" cannot be proved from the premises | **Holds** (one pair, least view). It was already in step 81 |
| M2 | Five routes are one and the same premise | **Fails.** On one pair they are equivalent, for a trivial reason, and the fifth is proved one way only |
| M3 | The one-line question | **Holds** on one pair with nothing silent. Step 81 already asks it |
| S1 | D7's "total function" as a source for "go" | **Fails** as a source. **Holds** as an "if" |

## 1. Reruns (verified)
| Item | Result |
|---|---|
| `Bit`, `Start`, `State`, `Own`, `Total`, `Final` (c716c8be...), `Missing` (78bf765b...) | Exit 0, no `sorry`. Axioms: `propext`, `Quot.sound`, `Classical.choice` only |
| `final.obl`, `missing.obl` | Exit 0, output identical to the author's |
| `final.py`, `escape.py`, `missing.py` | Same numbers as claimed |
| Mine: `run/Audit15.lean` (17 theorems), `run/Tiny.lean`, `my/check15.py`, `my/silent.obl` | All pass, no `sorry` |

## 2. Does the Lean say what the English says? (verified, by reading)
| Statement | Verdict |
|---|---|
| `wait_is_stop` | Says it. The hypothesis `idle` ("no pick, then the next world is the same") carries the whole claim |
| `Run` | Three things are built in: the picker names **two meanings**; the same two things always give the **same** result (`made` is a function); an act needs an other pair. FINAL gives the second in premise 3. The first is only in START.md |
| `settles` | Says it, for the least view. It asks that there are finitely many meanings in all. The English needs only a finite start (that is enough, by a short argument) |
| `no_nameless_pick` | Says it, for ordered pairs and the least view. Unordered pairs too [Lean: `no_nameless_unordered`] |
| `always_new` | Says that some pair is **not yet made**. It does not say that anything is done |
| `one_missing_thing` | Says it, for four of the five routes |
| `pair_only` | **One direction only.** MISSING cites it for "equivalent". As written there, the other direction is false (section 5) |
| `independent` | Says it |
| `TotalOn` | "Total" means: an answer wherever an other pair is **present**. A2 speaks of **permitted** interactions (section 6) |

## 3. FINAL, claims 1 to 3
**Claim 1, a wait is a stop.**
- As mathematics it is the plain fact that a rule with no memory stays at a point it does not leave.
- *Hidden premise: nothing else moves.* The Blueprint has the counterexample: "A service receiving no invocation can remain idle. Invoke it once and it can make an admissible transition. The static premises have the same truth values in both histories." (`Blueprint.md` line 346). Two pickers in one world are another: one waits, the other acts.
- *"There is no clock" is sourced.* It follows from decision 4, and `NEW-RESULTS.md` line 1001 says: "There is no clock in the frame, and none is missing." An agent's note also reports it from Billy: "no global clock" (`obl-settlement-20261220/authority/Authority.md` line 16; the transcript it cites is not in the collection).
- *A silent act.* FINAL tests this with the turn (F18), but everywhere else its act is "add the sum". `produce(x, x)` returns the zero profile. If that is kept as a thing, a meaning is present that was not there before: 3 kinds become 4 (`my/silent.obl`). So the state did change. The collection knows this is open: reading it as "nothing is left" is "a session convention (others use a copy or the sum)" (`ROOTS.md` line 18). F19's silent crossing also swaps the two slots (Blueprint line 342).

**Is decision 4 fairly applied? Yes, with two gaps (judged).**
- The question put to Billy was about selection, so this use is closer to it than a use on the law.
- The words in FINAL's quote marks are an agent's (`CHAIN.md` line 116). Billy's words are "Present state only" (`NEW-RESULTS.md` line 1518).
- *Gap 1: counts.* The collection reads decision 4 as "meanings, with multiplicities, not derivations" (`SYMMETRY-PREMISE.md` line 90). FINAL uses the least view and says so in premise 1 and in its limits. But then it says that a picker that goes on for ever "must read more than the present state: ... how many things there are". With counts in the state, that is false.
- *Gap 2: D7.* A selection reads "the agent's record". FINAL says this, but only under "What this corrects". It belongs beside premise 1. F12 puts **every** selection in a formulation (line 10), so claim 2 is about a kind of selection the register does not name.

**Claim 2, what happens with counts (verified).**
- *Smallest counterexample:* start x, y. The number of things names the pair, and the newest thing of each meaning is used. 60 new things in 60 acts. (This is FINAL's own picker A.)
- *The least view is more than is needed.* What counts is that **what the picker reads comes to rest** [Lean: `settles_when_view_rests`]. Counting up to any fixed number still runs dry (such counts only grow and are bounded). Checked: at most 2, 8, 16, 37 new things for caps 1, 2, 3, 5.
- *The item rule matters as much as the view.* If each meaning is always served by the same thing, for example the oldest, then **every** picker runs dry, even one that reads everything [Lean: `settles_with_fixed_items`]. On one pair: at most 6.
- *Needed as well:* a finite start (with endlessly many x's, one pair of meanings is enough for ever), and "a repeat adds nothing". The chain calls the second "a reading of the wording, not a separate choice Billy made" (line 304). FINAL lists it, but not under its limits.

**Claim 3 (verified).**
- It needs the least view too. The limits say this for claim 2 only.
- *Smallest counterexample:* x, y, x + y, x + y with counts seen. "The rarest pair" is {x, y}. Every relabelling that keeps the counts keeps that pair. At counts 1, 2, 3 any ordered pair can be picked without a name.
- "So a picker needs a name" is too strong. It needs **something outside the least view**: a name, or counts, or history. The collection says so: "one bit of history per candidate breaks the tie (Q341), with no name (Q342)" (`SYMMETRY-PREMISE.md` line 85).
- "D7 says the same from its side" (judged): no. D7 asks for a tie-break so that two runs agree. It says nothing about names.

## 4. FINAL, "all"
**Two yardsticks (verified).**
- In a complete world, a whole round of "every other pair acts" gives back the same present state [`all_changes_nothing_there`; it is the author's own `closed_stays`]. From x, y the two laws "all" and "none" have the same present state at **every** moment [`alike_from_the_start`].
- So by premise 1 both rest after the first act. "Frozen for ever" is measured on the state, and "new things without end" on how things were made. "All" therefore needs a premise the table does not list: things are told apart by how they were made (decision 2, reading I).
- The chain already has this: "From one x and one y, exactly one step ever happens, the first comparison, however long the run." (`CHAIN.md` line 328, `one_step_only`).

**One after another needs an order (verified).**
- FINAL says that the acts are not all at once. Then something orders them. By `settles` and `always_new` together: under any picker of section 2's kind, some other pair that is present is **never** done [Lean: `one_at_a_time_never_does_all`]. So "all" needs an order that reads counts without a cap, or how things were made, which FINAL itself puts in a formulation. Or it needs rounds, and "A round is not in the register" (`CHAIN.md` line 342).
- D7 asks for "no unspecified choice" (line 38), and F20 makes the order part of the trace. So "nothing picks" leaves the trace open.
- *Does the order change what is made?* Not if (1) acts only add, (2) every pair gets its turn, and (3) things are compared, not traces or moments. FINAL says "none is left out", which can mean (2), but it does not say that an order can fail it. `.obl`'s own order does: from x, y it never makes (y, x), though it makes a new thing at every act (300 of 300 checked; `OBL-TIEBREAK.md` line 39 has the general case).

**Allowed is not done.**
- Skipped (verified quote): D6 line 27, "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone."
- Blueprint line 346: "Even a rule saying a transition exists at every point does not assert its occurrence. ... Progress needs a further commitment."
- `SEQUENTIAL-TRACES.md` line 47 says what rounds add: "They add an obligation to progress, and they perform the whole invariant set, where the Blueprint says "retain" it." This contradicts "needs: nothing", and FINAL does not cite it.
- FINAL's three options mix two questions (judged). "All or none" is about what **may** act (A1). "Pick one" is about what **is** enacted (A2). "All may" and "one is picked" can both be true.

**So the question has not gone away (judged).** FINAL opens with "It goes away". At the end what is left is "all or none", and by FINAL's own table "none" **is** the wait. MISSING then shows that this bit is free. The question was renamed.

**The two reasons.**
- *(a) fails as argued.* The quote is cut. In full: "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." (D7 line 17). Ten lines later D7 lists the execution law itself among what is still to be admitted, as a "(model assumption)". So the line asks "all" to justify itself as well. "`noCopy` asks one more question" is a fair ranking, no more.
- *(b)* holds for the wide reading only. The evidence against that reading is in audit 14.

## 5. MISSING
**M1, it cannot be proved: holds.** The register says it already: the law is not "a consequence of static comparison alone" (D6 line 27). What the note should add:
- *P2 would decide it, and some record it as decision 3.* `CHAIN.md` line 115 and `NEW-RESULTS.md` line 1525 do. `SYMMETRY-PREMISE.md` line 68 says: "So there is no decision: P2 is a premise sessions use." MISSING lists P2 as a route but does not say that its standing is disputed.
- *Decision 2 is not in "What we have".* Alone it does not decide: `noCopy` can live with it. With step 94's reading it does, for laws of one form (`CHAIN.md` line 358). That law sees constructions, so it is outside MISSING's kind of law.
- D7 line 17, F2 and the Blueprint do not decide it (judged).

**M2, "one premise with five names": fails.**
- *The equivalence is trivial (verified).* On other pairs only `every` and `noCopy` are left [`two_left`]. So **any** property that one has and the other lacks is equivalent to "all" [`any_separator`]. This says nothing about what the five mean.
- "They are not five supports" does not follow (judged). Each has its own source. If one of them stood by itself, it would settle the bit.
- *The fifth is one way as written (verified).* "Every other pair acts, and a silent pair too once x + y is there" is nameless and says "all", but does not read the pair's comparison only [`fifth_route_is_one_way`]. Repair: ask only about other pairs.
- *With two pairs they fall into three groups (verified).* Smallest world: x, y, x + y, w, with w other to x and x + w not there.

| Law (all nameless) | acts at x, y, x + y | acts at every start = total | never stopped = pair only = all |
|---|---|---|---|
| every other pair | yes | yes | yes |
| "if some sum is there, act only on such pairs; otherwise on all" | yes | yes | **no** |
| "act unless something silent to both is there" | yes | **no** | **no** |

[Lean: `closedFirst_starts`, `closedFirst_not_all`, `never_stopped_any_size`; `my/check15.py`] MISSING's limits say "One pair". The heading and "not five supports" do not.
- *"Every route that was tried" is not so (verified).* Three routes in the chain are missing: step 93 (a stop needs a supplied selection), step 94 (one sameness for law and record), and O6.1 ("Then every positive comparison gets made, with neither P2 nor the never-stops premise", line 271). The last is no name for the same bit: under it even a `noCopy` that reads its own record performs all (`LookIsFire.noCopy_performs_all`).
- *Same content as in the sources?* Mostly. Step 81's premise is about added **items**, copies and silent things included. Here it is about added meanings.

**M3, the question: right on one pair.** Step 81 already has it: "So on other pairs the fork is one question: may an added item stop a pair from firing?", and "on records that hold the pair this premise and the conclusion are the same statement" (line 269). MISSING cites step 81 as one route, not as the earlier result.

## 6. START premise 1: D7's "total"
- *Total over what? (verified)* A2 is "which **permitted** interaction is enacted". If total means "an answer wherever something is permitted", every law has such a selection, also `noCopy` and "never" [`total_where_permitted`]. `Total.lean` takes "wherever an other pair is **present**". On all worlds that is the same statement as "at every start something may act" [`totalOn_is_starts`]. So the source is the premise in other words.
- *What "total" means in the register:* "a query is total: every argument gets an outcome" (D1 line 13), and 0 is an outcome. F16 gives the empty case its own answer, "Infeasible". So a total selection may answer "none".
- *Purpose (judged):* the heading is "Determinism requirements". It asks for the same answer each time, not for an act.
- *Skipped:* A2 "is **not** a theory of what causes endogenous enactment. ... If abstention is allowed, define it separately from refusal" (`Authority.md` line 23), and Blueprint line 346.
- START does say that this holds only once a selection is admitted, and that waiting is left out. FINAL then says that the bare frame has no selection, so there D7 gives nothing.
- *What holds:* **if** a selection is admitted, **and** it must return a permitted pair wherever an other pair is present, **then** the law permits every other pair in a closed world that hangs together.

## 7. Already in the collection, or known
| Claim | Earlier |
|---|---|
| F1 | `FOUNDATIONS.md` line 17 (`obl-settlement-20261220/foundations`): "A next-event guarantee requires a progress contract. ... representing an idle termination by a silent self-loop" |
| F2 and "Ways out" | `3-studies/exchange-and-witnesses/gamma-growth-01a2913b/Report.md`, section 3, "An absolute bound and its exact escape" (lines 36 to 38): with finite kept state "A single deterministic trajectory eventually repeats"; the escape is a new occurrence, and "Deduplicating before evaluating the guard removes this mechanism." Also `SEQUENTIAL-TRACES.md` line 39: "No start forces more than one new meaning." |
| F3 | The general theorem is `FOUNDATIONS.md` line 39 (a nameless choice exists exactly when some permitted act is fixed by every symmetry) and Blueprint line 362. The very case is `SEQUENTIAL-TRACES.md` line 36: after x + y "the three pairs are perfectly symmetric, no act is fixed, and symmetry defeats choice." FINAL cites steps 46 and 48 only |
| F4 | `OBL-TIEBREAK.md` line 34; steps 54 and 58 (2, 4, 12, 92 are step 58's counts) |
| F9 | `CHAIN.md` lines 122 and 330 |
| M1, M3 | Steps 79 and 81 |

Not found: `settles` in this exact form (every least-view picker, any item rule).
Known mathematics (my knowledge, not looked up): a memoryless rule stays at a fixed point; a rule on finitely many states ends in a cycle; a symmetric choice needs a fixed point; things made by pairing earlier things never run out.

## 8. The strongest versions that hold
1. **Runs dry.** An act takes two things of the two meanings that a picker names, and adds a thing meaning their sum. The same two things give nothing new a second time. The start is finite. If what the picker reads comes to rest (which meanings are there, or counts up to a cap), only finitely many new things are made, whatever chooses among things of one meaning. If each meaning is always served by the same thing, this holds for every picker.
2. **So:** one act at a time, by such a picker, leaves some other pair undone for ever. A run that leaves none out needs an order that reads counts without a cap, or how things were made. That it happens at all is a further commitment.
3. **No nameless pick:** in a complete world, by a picker that sees only which meanings are there, for ordered and unordered pairs. Counts or history can break the tie without a name.
4. **All or none:** on one pair the bit cannot be proved from the premises, and it cannot be seen in which meanings are present. It matters only if things are told apart by how they were made, or counted.
5. **The five routes:** each is enough, and none follows from the premises. "Never stopped" and "pair only" give "all" for any number of pairs. "Every start" and "total" do so in closed worlds that hang together.

## 9. Not checked
- Billy's own meaning of decision 4: counts or not.
- Step 94 itself (not on the three branches; read only as described in `CHAIN.md`).
- The branches' Lean files: read, not rebuilt.
- 3-studies: searched by keywords, not read in full. No search outside the collection.
- "Counts up to a cap come to rest" is a short argument and a check, not Lean.
- That F2 needs only a finite start, for endlessly many meanings, is also a short argument.

## Files
`run/Audit15.lean`, `run/Tiny.lean` (import the author's files), `my/check15.py`, `my/silent.obl`.
