# Audit 3: part 1 (K1 to K7) and part 2 (N1 to N5)

Independent audit, 2026-12-26. Part 2 starts at "PART 2" below. "Checked" means I ran it or proved it here. "Judged" means I reasoned it out.
The files under test and the repository were not changed.

Short names: MR = branch `claude/modest-ramanujan-xt1cwm`, folder `deep-pass-20261222`. CL = branch `claude/charming-lamport-jwhw0a`, folder `beal-pickup-20261223`. FND = `1-obl-language/20261222-repo-obelisk-obl-foundations`.

## Verdicts

| Claim | Verdict | In one line |
|---|---|---|
| K1 | holds with a change | "Two different items" must be "two different meanings". |
| K2 | holds with a change | The algebra is right, and swapping target and actor is an exact mirror of the whole run. But "one bit, used once" is an added premise, and it is not the bit of step 47. |
| K3 | holds with a change | Target or actor can keep every trace and still nothing moves, if the same one of the two keeps both orders. |
| K4 | holds with a change | True for the adding process with decisions 2 and 4. False for the rewriting act (F18, F19) and for some laws. The script does not test "both". |
| K5 | fails as worded | F19 and the `.obl` word `braid` do decide it, by definition: the actor comes out unchanged. What holds: nothing derives it. |
| K6 | holds with a change | The quotes are exact. The strongest evidence, on both sides, is left out. |
| K7 | first sentence holds with a change; the conclusion fails | The premise is the sign rule in other words. I proved both directions. |

## 1. Rerun (checked)

- `Keeper.lean`: exit 0, no `sorry`, no `native_decide`, no axioms of its own. It uses `propext` and `Quot.sound`.
- `keeper.py`: same output as claimed. It rebuilds `keeper_force.obl` byte for byte. Both `.obl` files exit 0 with the same output.
- **`keeper.py` does not test "both" on the same run.** It stores a trace with two owners as two items, and each copy then acts by itself. For {is, isn't} the run has 2, 4, 12, 92 items. Its "both" run has 2, 6, 38, 1702. Its line "the items themselves are the same whoever is said to keep the trace" compares target, actor and nobody only. "Both" is left out without saying so. I redid it with one item and two owners: the result (nothing moves) stands.
- **`keeper_meaning.obl` tests the language's own `turn`**, on six pairs of others and one silent pair. A broken copy fails (exit 2), so the test is real. It is not "any size". The Lean file is.
- **`keeper_force.obl` only reads a table** that Python filled in. Its last judgment proves nothing: `forward` and `is_target` are the same row, typed twice.
- Lean against English:
  - `same_meaning`, `silent_differ`: right, for meanings.
  - `target_turned`, `actor_turned_back`: right. The first needs only the actor's square to be -1, the second only the target's.
  - `only_minus_one`: proves less than K7. It is about whole numbers p, q, s. The link to the turn, (p p + s q q) x + 2 p q (a x), is only in a comment. I checked that link symbolically. It is right.

## 2. The claims

### K1. Holds with a change (checked)
- Smallest counterexample to the second sentence: two items that both mean *is*. They are different and silent, and T_a(x) and T_x(a) mean the same. The run makes such items from round 2 on. Correct wording: "for a silent pair with **different meanings**".
- *Needs:* adding does not depend on order; B is symmetric.
- *Already in the collection:* `framework-20261223/checks/OblBridge.lean:131` (`turn_by_target`) and `:135` (`produce_symm`). Stronger: the Parent Symmetry Theorem, "Any intrinsic decoder must respect this symmetry, so it cannot designate the first parent." (`3-studies/otherness/earlier/forcing/self-reference/README.md:17`, Lean `no_first`).

### K2. Holds with a change
**What holds, and more strongly than claimed (proved in `AuditKeeper.lean`, and checked on 240 random runs):**
- Take any derivation in the run and swap actor and target at every act. The result is also in the run, at the same depth, with the same meaning. Its sign flips once per act. "Follow the target" becomes "follow the actor".
- This holds for any number of pairs, any start, any number of rounds and **any rule for squares**. "Squares to -1" is not needed.
- So the news of a part in round k under "actor" is (-1)^k times the news under "target". The item counts per part are the same.

**What must change:**
- *"Used once" is an extra premise.* Per pair there are four options, not two: forward, backward, one maker keeps both orders, or the other does. A keeper that changes from round to round gives other motions. "The same rule for every act" follows only if the keeper is a law that reads the pair alone (decisions 3 and 4). That was not said.
- *The mirror needs both orders to be performed.* With a law that performs only one order (actor other to an anchor *is*, start {is, isn't, both}), after 3 rounds the parts hold 99, 64, 64 items by target and 1, 113, 113 by actor.
- *It is not step 47's bit.* Step 47: "One bit is always left, which of a and T_x(a) fires, that is, the orientation of the crossing." (`FRAMEWORK.md:829`). That bit says which act happens, and it is one "per crossing" (`CHAIN.md:162`). K2's bit changes nothing that happens. The two have the same shape: a turn that swaps two candidates. "Same kind" is fair only as a likeness (judged).
- *Half of the bit is notation.* Writing the trace x·a instead of a·x **and** swapping the keeper gives the same motion back. So "forward" means nothing until the word order is fixed.
- *A quarter is the least turn, not the only one.* Every angle from 90 to 180 degrees can carry x onto a·x, if the turn may use both makers. Two examples: a 120-degree turn sends a to x and x to a·x. A 180-degree turn about x + a·x sends x to a·x and has no direction at all.
- *Real signs:* the turn exists only when the actor squares to -1. For *is* and *isn't* with real signs, the trace squares to -1 and both makers to +1. So it is neither maker, turned.
- *Needs:* other words anticommute; for the quarter turn, the square of whoever does the turning is -1; the same rule for every act; both orders performed.
- *Already in the collection:* one pair, one act: `signed_turn_classified` in the core (`ConstitutiveDistinctions.lean:865`), a + or - quarter turn of order 4. The two directions: "They are mutual inverses and become each other under reflection. Neither is preferred by the static table." (`3-studies/exchange-and-witnesses/SignArrow-3e80/.../higher-frontier-dec18/encounter/Pair.md:17`). I did not find the mirror of the whole run anywhere.

### K3. Holds with a change (checked)
- *First half, counterexample 1.* Let the same one of the two keep both orders, for example the older one. Every trace is then kept by exactly one of its makers. The two traces a·x and x·a cancel, and parts move in 0 of 24 starts. Smallest: {is, isn't}.
- *Counterexample 2, with "target keeps".* Start {is, isn't, -isn't}. The part *is* has other partners and never moves, because the total is *is*. With {is, -is, isn't, -isn't} no part moves.
- *Second half holds.* If the share does not depend on who was actor and who was target, nothing moves (240 of 240 runs, and one line of proof: the two orders cancel). With share g to the target and h to the actor, the first news is (g - h) times the full news (60 of 60). So "both" stands still by necessity only for equal shares.
- *Correct statement:* a part moves only if the rule treats the role "target" differently from the role "actor", and the total does not commute with that part.
- *Needs:* both orders performed in the same round; other words anticommute.

### K4. Holds with a change
**What holds (checked):** in the adding process with positive pairs only, the items are the same in all four cases. The keeper is only a label.
**Where it fails or needs a premise:**
- *Decision 4 is needed ("Present state only").* A law that reads history can read the keeper. Example: "a trace is not compared with its own part", from {is, isn't}. Target or actor: 2, 4, 8, 24 items. Both: it stops at 4. Nobody: 2, 4, 12, 92.
- *Silent pairs.* The project defines a trace there: "leaves a trace with profile T_u(v)" (MR `open-questions/FORMULATIONS.md:8`). For a silent pair that is a copy of the **target**. With one anchor w and the law "perform (u, v) when u is other to w" on 16 meanings, T_u(v) and T_v(u) leave different items after one round. So outside the bare frame the choice is in the process.
- *Rewriting.* F18 and F19 replace the target. From {is, isn't}, *is* acts: target changed gives {is, both}, actor changed gives {both, isn't}. On four ports, which of the two changes alters the next comparison table in 180 of 192 contacts (I recomputed FND `conversation/main.md:3064-3078`).
- *Reading E.* A trace is the existing item with its meaning. That is a third item, neither maker. K4 has no such case.
- *"The present state alone cannot show motion."* True of meanings. False for the adopted reading I: "a performed trace is a new item, a derivation" (MR `STATE.md:8`). An item that is a derivation carries its makers, so every earlier round can be rebuilt from the last one (checked).
- *"One thing, turned" and "the items are identical" do not fit together.* In the run the target stays, is turned by many actors, and gets many traces. So a part is a family of descendants, not one thing that moves (judged).
- *Word order:* a·x or x·a records who acted. It does not say who continues. K4 is right there.
- *Needs:* decisions 2 and 4; positive pairs only, or a law that treats both orders alike.

### K5. Fails as worded
- F19: "(a, x) ↦ (T_a(x), a)" (`sources/spec/F19/text.md:3`). The actor comes out as itself, so the changed thing is not the actor.
- The language has this as a word. `braid`: "Effect-preserving passage $R(a,x) = (T_a(x), a)$" (FND `fundamental-9d56c052/DICTIONARY.md:125`; Lean `braidStep`, `ForceDictionary.lean:234`).
- An earlier session settled this very question (FND `conversation/main.md:3445-3539`). Keeping the whole act leaves (a, x), (a+x, a) and (x, a+x). "Even if we require the pair to change, two possibilities remain under preservation alone." But `braid(a,x)` "already specifies which factor passes through." I rechecked the three pairs at 4, 16 and 64 meanings: exact.
- *Strongest version that holds:* nothing in the comparison, the signs or the counts of the run **derives** target over actor. The register and the language **name** the target as what changes. The bare adding process does not use that.

### K6. Holds with a change
The quotes are exact (F18 line 6; HOW-A-WITNESS-HAPPENS.md line 13). But step 2 of HOW-A-WITNESS is no evidence for the target. The same formula holds for the actor: B(T_x a, a) = B(x, a). That note is also about one rewriting turn, not about the adding process.

**Case for the target** (strongest):
- F19 and `braid`, above. "For a fixed actor A, a positive target B becomes A+B." (FND `obl-complete-edition/Foundations.md:987`). "The actor is retained." (`3-studies/otherness/repair-lattice/primitive-lift/README.md:17`).
- "the reading-I trace item, the turned target x + y" (MR `ROOTS.md:22`). "the turned-target definition of a trace" (MR `STATE.md:38`), used there to withdraw a result. "`turn(a,x)`, the trace of performing a against x" (CL `ROOTS.md:79`).
- "for each actor, the produced items are exactly its turned targets." (MR `SYMMETRY-PREMISE.md:79`).
- `PairLaw.lean:201`: each step's **target** is the trace of the step before.
- F22: the state [h] goes on, and the action a is added to it.

**Case for the actor** (weak):
- "the witness of a turn by a is a copy of a, or zero." (MR `HOW-A-WITNESS-HAPPENS.md:49`). But ROOTS.md:22 says the witness and the trace item are different objects.
- In F19 the changed item stands in the actor's place. That is place, not identity.

**Case for both makers, or neither** (strong for the adding process):
- Billy's decision 2: "A performed trace is a new item" (CL `NEW-RESULTS.md:988-989`).
- "The process adds new trace items instead of rewriting targets." (MR `SYMMETRY-PREMISE.md:79`).
- F13 line 22: each step names its rule "and its premises". `produce(x, y)` is the same both ways round. "its parents' classes" (MR `FORMULATIONS.md:53`). `parent = {i: (...)}` (`tools/symmetry_premise_check.py:16`).

**Best case (judged):** the sources answer two questions. *What changes in an act?* The target. *What is the trace in the run?* A new item with two makers; actor and target both stay. No source I found says that in the adding process the trace **is** the target going on. `SYMMETRY-PREMISE.md:79` comes nearest, and in the sentence before that it says targets are not rewritten.

### K7. The first sentence holds with a change. The conclusion fails.
**The premise is the conclusion in other words (proved in Lean, both ways).** For other a and x with x·a = -(a·x) and squares +1 or -1:
- If **any** map that keeps products carries x onto a·x, then a squares to -1 (`square_forced`). The reason is one line: (a·x)² = -a²x², and such a map keeps squares.
- If a squares to -1, then (1 + a) · (1 - a) / 2 is such a map and carries x onto a·x (`Converse.lean`).

So "the trace is exactly the target, turned" and "the actor squares to -1" are the same statement. The mix p + q·a adds nothing.

**On labels this is step 23.** "The turn by a conserves q exactly when q(a) = 1" (`CHAIN.md`, all sizes), with q = 1 for "squares to -1".

**"No separate sign assumption is needed" is false:**
- x·a = -(a·x) is used. That is a sign assumption (steps 8 and 26).
- F18 is about unsigned meanings. Both sign rules give the same turn: "The two have the same projective action and differ only in the central sign." (`FRAMEWORK.md:785`). "It determines neither the square nor the sign of a particular lift." (`3-studies/otherness/Reduction-01a28995/Derivations.md:189`).
- F18's own law T_a² = I points the other way. Read T_a(x) as a·x: doing it twice gives back x exactly when a squares to **+1**. With real signs the turns by *is* and *isn't* obey both laws of F18 exactly (Lean, `real_signs_obey_F18`). The quarter turn done twice gives -x.
- No sign rule keeps T_a² = I exactly for all three actors of a pair (Lean, `not_all_three`). So one must choose: keep "twice is nothing", or keep products. K7 chooses products and does not say so.
- Step 8 has X² = Z² = I (`CHAIN.md:24`). K7's rule conflicts with that unless an i is put into the words.

**The first sentence needs "a turn that keeps products".** With two different mixes, (1 + 2a) x (2 + a) = 3 a·x for an actor that squares to +1. Also, p = -q gives x·a, the trace of the other order. For a·x only p = q works.

**Step 25** agrees once i is counted. Its words square to +1, and the thing that turns is i·H(a), which squares to -1. The result is i·H(a)H(x), again squaring to +1 (120 of 120 pairs on two pairs). Renaming W = iH gives K7's rule. So K7 is step 25 with the i hidden in the words. CHAIN.md lists that i as supplied.
**Step 28** gets the same rule on one pair from "no preferred axis". K7's route works for any number of pairs, but it is not weaker.

**Strongest version that holds:** *if* every trace is to be a target moved by a map that keeps signed products, *then* every word that ever acts squares to -1, and the other way round. This is a clear way to say what the sign rule means. It does not remove the rule from the ledger.

## 3. The single most serious problem

**K7.** Its premise is the sign rule in other words. That is the same kind of fault as in one of the two earlier failed audits. If accepted, it would strike a supplied item off the ledger for no reason.
Close second: K5 says nothing decides, but F19 and `braid` name the answer, and an earlier session had already separated "named" from "derived".

## 4. Does anything in Obelisk decide who keeps the trace?

> **By definition, yes: the target.** F18 says the target changes. F19 and `braid` give the actor back unchanged.
> **By derivation, no.** Keeping the whole act leaves two choices. In the signed run, swapping actor and target is an exact mirror, for any squares, any size and any number of rounds, so nothing in the run can tell them apart.
> **In the process as adopted, the trace is a new item.** Actor and target both stay. The bare process never uses a keeper. To say "a part moves" you must add one: the same role keeps the trace in every act. "The target keeps it" carries F18's wording over to the run. It is a natural choice, but it is still a choice.

## 5. Not checked

- The Lean proofs on the two branches and in the 3-studies folders. I read their statements.
- `Admission.lean`, named by the primitive-lift README, is not beside it in the collection.
- That "a keeper law that reads only the pair must be the same for every pair" (judged, from `bare_laws`).
- Zip files and Billy's Drive. "Not found" means keyword searches in `1-obl-language`, the v6 core, `3-studies` and `framework-20261223`.
- Outside literature.
- The language runs on a stand-in for a missing core library.

## 6. Files here

- `AuditKeeper.lean`: mirror of the whole run, squares forced without a mix, F18 with real signs, step 23. Exit 0, no `sorry`; `propext` at most.
- `Converse.lean`: the other direction of K7, on the author's own rules (imports `copy/Keeper.olean`).
- `runs.py`, `mixed.py`, `mixed2.py`, `last.py`: own runs with derivation trees.
- `turns.py`: symbolic turns, and step 25 on two pairs.
- `obl_own.obl`: `turn` and `produce` on an other pair and a silent pair (exit 0).
- `copy/`: rerun of the files under test, with paths changed only, plus two broken copies. `src/`: files read from the two branches.

---

# PART 2: N1 to N5 ("no scheduler, no global clock")

## Verdicts

| Claim | Verdict | In one line |
|---|---|---|
| N1 | holds with a change | True if an item is a derivation **and there are no copies**. That is a premise. "Doing it again needs a clock" is false. |
| N2 | holds | The Lean theorem is right. But for the project's start its condition is the missing premise in other words. |
| N3 | holds for the 8 laws, fails beyond them | Laws that forbid for a while can still give one result in every order. |
| N4 | holds; its scope is misdescribed | It covers more starts than claimed, and fails on others the project does run. |
| N5 | fails as worded | The quotes do not say it, and two premises are missing. The mathematics can be repaired, and the repair is stronger. |

## 7. Rerun (checked)

- `NoClock.lean`: exit 0, no `sorry`, no `native_decide`, no axioms of its own. It uses `propext` only.
- `orders.py`, `pairs.py`: same output as claimed. `noclock_force.obl` is rebuilt byte for byte; exit 0, same output. It only reads a table that Python filled in.
- The Lean statements say what N2 and N4 say. The hypotheses are not empty (`not_empty`).
- *Fair order.* "An act that stays allowed is done some time" is the right notion for N2. For laws that forbid and allow in turn it is the weak form, which is fine here.

## 8. The two quotes, in context (checked)

- **"NO SCHEDULER. ZERO SCHEDULING." is not about the process, and not about software design either.** An AI had written: "I updated the existing hourly task to follow primary sources". Billy answered: "NO. NO SCHEDULER. ZERO SCHEDULING. YOU WORK THIS WHOLE THING END TO END UNTIL I QUIT FOLLOWING UP." The AI: "I deleted the scheduled review." (`7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5`, lines 1320-1324; Dec 20, 00:48 UTC). It is an order about how an AI should work.
- **"PURE MARKOVIAN NO GLOBAL CLOCK" is about Obelisk** (`3-studies/otherness/gamma-logic-01a2913b/Turns.md:847`). It does not say that order cannot matter. In a Markov process the present usually does depend on the order of past steps.
- The project's own reading keeps the two apart: "The language has no global clock and the research house has no scheduler." and "The no-scheduler and no-clock constraints leave room for partial causality" (FND `obl-settlement-20261220/authority/Authority.md:3, 25`).

**Sources against the reading:**
- "Merge orders only under a proved interchange law for the selected observations." (FND `obl-implementation-edition/Blueprint.md:362`). So order-independence has to be proved, not assumed.
- The register makes results definite by **fixing** the order: selection "with a fixed, specified tie-break" (D7, line 39); "two runs agree iff their traces are equal as sequences" (F20, line 7); "the same DAG admits several orders. The trace uses textual (program) order." (F13, line 21).
- For the rewriting act, order does matter: "the order of other actors changes the outcome" (`FRAMEWORK.md:778`); "Two things are other exactly when their order matters." (`FRAMEWORK.md:1006`). So "order cannot matter" is not a general rule of Obelisk. At most it is a rule for the adding process.

**The best support** is a line NOCLOCK.md does not use. It is recorded as Billy's guidance: "there is no clock in Obelisk (order is the order of what each step needs)" (MR `STATE.md:12`). From it one can argue: if neither of two acts needs the other, there is no fact about which came first, so nothing can depend on it. That is a fair argument (judged). It is still an argument, not a source.

## 9. The claims

### N1. Holds with a change
- *What holds:* if an item **is** its derivation, and the collection holds each derivation once, then a repeated act adds nothing.
- *The register does not settle "each once".* For: F14 line 5 ("Same construction") and line 18 ("Syntactic implies every other equality."); "idempotent retry creates no encounter" (FND `obl-settlement-20261220/Settlement.md:98`). Against: "Separate occurrence, extensional value, trace and construction." (FND `obl-implementation-edition/Decisions.md:190`); "F20 already makes each occurrence count separately" (MR `HOW-A-WITNESS-HAPPENS.md:57`). One study names it as open: "The remaining premise is whether each occurrence must contribute separately." (`3-studies/otherness/Otherness-Actuality/Multiplicity/README.md:24`). Decision 2 ("a performed trace is a new item: a derivation") can be read either way.
- *The clock argument fails (Lean).* "Again and again", with no rounds, passes the author's own test. The next time only needs the time before. The law never looks at the company, every fair order makes the same items, and copies pile up for ever (`again_is_order_free`, `copies`). So "no clock" does not exclude repetition.
- Rounds are not a clock here either: "Rounds are ordered by need" (MR `MEASURE-FROM-THE-PROCESS.md:13`).
- *Correct statement:* "once ever" can be traded for "an item is a derivation, and there are no copies". It cannot be dropped.
- *What it does solve:* the worry in AUDIT2 (M6), that a law which sees only the present cannot know what was already done. With no copies it need not know.

### N2. Holds
- *Needs:* more company never forbids; nothing that stays allowed waits for ever; no copies.
- *Is the condition the conclusion in other words?* **Yes, for the project's start.** Take one pair, start {is, isn't}, no names, a first step, and a law that speaks only of positive pairs that are present. Then "more company never forbids" holds **exactly when** the law allows every positive pair in every company (Lean, both directions: `never_forbids_iff_never_reads`). That is the premise the first audit found missing.
- So N2 shows that the missing premise gives order-independence. The useful direction is the other one, which N3 tries.

### N3. Holds for the eight laws. The step to laws in general fails.
- The setting allows laws that read "how many items of each meaning are present". The eight laws read only the total.
- *Counterexample (checked):* "perform every positive pair, except that while exactly four items are present, skip a pair whose two meanings have one item each." It uses no names, it forbids when more company arrives, and it never gets stuck. From five items on it allows everything, so every fair order makes every derivation.
- With laws that read the counts of the three meanings up to four items, 6 of the 8 choices that survive the third item give one result. Five of those six forbid something for a while.
- *But none of them stops.* I tried all laws that read these counts exactly up to four items, and up to five (512 + 512, each with "forbid" and "allow" beyond). None stops and still gives one result in every order. Section 10 shows why.

### N4. Holds; the scope needs correcting (checked)
I tested the smallest law that never forbids, uses no names and allows the first step. If that law performs everything, so does every such law.
- *Covered:* every start of 2 or 3 items on one or two pairs, copies included; {is, isn't}; the start with one item of every meaning.
- *Smallest failure on one pair:* {is, isn't, both, both}, with the law "a positive pair may act when the third meaning has at least two items". Two steps happen, then nothing. It uses no names and more company never forbids (Lean: `two_more`, `two_names`, `two_steps_then_stops`).
- *The author's example* {a, b, c, a+d} is right. Four items is the smallest size, on one pair as on two. But two pairs are not needed.
- *"Only the two starts the project considers" is wrong.* The project also runs every basis on two pairs (MR `MEASURE-FROM-THE-PROCESS.md:51`, `start_memory_check.py`). The author's own example is such a basis. In 720 of the 840 bases some first step does not force the rest. The standard basis {a, b, c, d} is fine.
- *Needs:* no names, meaning that a map which keeps comparisons changes nothing; more company never forbids; a first step; one of the covered starts.

### N5. Fails as worded
Missing or wrong in its list:
1. **"No scheduler" does not give "order cannot matter".** See section 8.
2. **"Nothing allowed waits for ever" is a premise, and a strong one.** It is in the setting but not in N5. Without it, doing nothing for ever is allowed (`idle_is_allowed_without_fairness`). The project says so: "**A next-event guarantee requires a progress contract.**" (FND `obl-settlement-20261220/foundations/FOUNDATIONS.md:17`); "Even a unique allowed act can be left unperformed." (FND `obl-reconciliation-20261220/Blueprint.md:141`). It is also a rule about schedules, so "no scheduler" cannot supply it.
3. **"No copies"** (N1).
4. **The start** (N4), and positive pairs only.

*P1 and P2 are not used as the project states them.* There, P2 is "no anchor beyond the pair it decides", and in Lean that is a law with four leaves (CL `NEW-RESULTS.md:1453`). Such a law cannot look at the company at all: "A law that looks at the whole state would need a binder, which D3 excludes." (CL `NEW-RESULTS.md:1219-1220`). Read that way, there is no gap to close: decisions 1, 3 and 4 already give every positive pair. The gap exists only if decision 4 lets a law read counts, which the other branch says: "decision 4 also allows laws that read item counts" (MR `FORMULATIONS.md:70`). The two branches disagree, and Billy has not ruled on it. That should be put to him.

## 10. The strongest version that holds

> **Statement.** Suppose
> (1) an item is a derivation, with no copies;
> (2) a law of performing reads only the meanings of a positive pair and how many items of each meaning are present, and uses no names;
> (3) nothing that stays allowed waits for ever;
> (4) what gets made does not depend on the order of the acts;
> (5) a step happens;
> (6) the start is {is, isn't}, or one item of every meaning (any number of pairs).
> Then every positive pair is performed, whatever the order, and it never stops.

"More company never forbids" is not needed. This is better than N2 to N4: condition (4) is truly weaker than "the law never reads the company", because the law in N3 above meets it and does read the company.

**Written proof (mine; not in Lean).** Let W be what gets made. By (4) it is the same in every fair order. So *any act allowed at any stage one can reach is in W*, since some fair order does it next.

*Fact A.* If W holds infinitely many traces of a type (u, v), then it holds [i, j] for **all** its items i, j that mean u and v. Reason: once i and j are both there, some trace of that type is still to come. When it is allowed, [i, j] is allowed too, because the law sees only meanings and counts.

*Fact B.* If W holds only finitely many of a type, look at the stage just before the last of them. The type is allowed there. So those traces are exactly U × V, where U and V are all the items present that mean u and v. So U and V are the same sets in every order. No other item with either meaning is made before that stage.

*Start with one item of every meaning.* No names, and equal counts, so the first step allows every positive pair, and W looks the same under every map that keeps comparisons. If W were finite, each meaning would have the same number n of items. The last item made, of type (u, v), would need all n × n traces of that type, plus the start item: n ≥ n² + 1, which is impossible. So W is infinite, every type is infinite, and Fact A gives everything.

*Start {is, isn't}.* Swapping *is* and *isn't* changes nothing, so both orders are allowed and W is unchanged by the swap. At {is, isn't, both} all six types look alike. Either all are allowed or none. If none, doing is·isn't first and doing isn't·is first end differently. So all six are allowed there. Do one act at a time.
- *Type (is, isn't).* Suppose it is finite, U × V. Its mirror is then finite with the swapped sets. In one order, one of the two finishes first, so U and V have the same size, and each holds more than its start item. Take the last item made of U and V together, say it means *is*. It was made from an *isn't* and a *both*, when all of V was there. So U holds the start item and at least one trace for each member of V. So U is larger than V. Contradiction.
- *Types that use both, say (is, both).* Suppose it is finite with *is*-set U. The mirror has *isn't*-set U', of the same size. Take the last item made of U and U' together. The same count makes one of them larger than the other. Contradiction.
- So all six types are infinite, and Fact A gives everything.

*Checked:* no law stops and still gives one result, in the 512 + 512 laws that read counts exactly (`order1.py`, `order3.py`). A random search for a law whose runs all make the same proper part found none in 4,096 laws of another kind (`order4.py`; short runs, so weak evidence).

**What stays supplied:** (1), (3), (4), and the choice of start. (4) has one arguable root, `STATE.md:12`. (3) is the first of the three options in the register's rule, "retain the invariant set" (Blueprint 362). Billy's decisions do not name it.

## 11. Already in the repository, or contradicted there

- *Order-independence for this process:* not found. Near it: the loop theorem (MR `FORMULATIONS.md`) for laws of the pair alone; "endpoint plus one fired bit" fixes the memory effect (`3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md:20`), a different model.
- *N2 is standard mathematics:* rules that never lose permission reach the same result in every fair order (judged, from memory).
- *Contradicted:* the reading of "no scheduler" (section 8) and "again needs a clock" (Lean).

## 12. The single most serious problem in part 2

**N5 rests on "no scheduler means order cannot matter", and neither quote says that.** One is an order to an AI to stop an hourly job. The other is about clocks. "Nothing allowed waits for ever" is a second premise, and N5 does not list it. The mathematics survives in the form of section 10, with those premises named.

## 13. Not checked in part 2

- The statement in section 10 is not in Lean.
- N4's coverage was tested on one and two pairs, up to six and four items. The even start is Lean for any size.
- Laws that also perform silent pairs, or that read signs.
- The raw session files behind the quotes. I read the copies in the collection.

## 14. Files for part 2

- `AuditNoClock.lean` (imports `noclock/NoClock.olean`): repetition passes the test, fairness is needed, the condition of N2 is the missing premise, the one-pair counterexample. Exit 0, no `sorry`.
- `order1.py`, `order3.py`, `order4.py`: laws that read counts. `order2.py`: which starts N4 covers.
- `noclock/`: rerun of the files under test.
