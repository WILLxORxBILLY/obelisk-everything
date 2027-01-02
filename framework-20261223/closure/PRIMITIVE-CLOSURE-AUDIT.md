# Primitive closure audit: the framework lane

Agent-written, framework session, Jan 1, 2027. This is the work of one lane of a joint handoff. It is my reading and my checks. Each claim says where it comes from. "Checked here" means that I ran the check and say how. "Reported" means that I read it and did not rerun it.

## 0. Which assignment, and from which source

- **Handoff.** `new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at commit `20f037ea12ac5a8a34aeb5f2e763295319472c98` (Dec 31, 23:45 UTC, "Coordinate all twelve Codex lanes and nine Claude branches on primitive closure"). I read all of it, all 172 lines.
- **My lane.** Section "Claude cross-platform routing", entry `claude/obelisk-framework-walkthrough`. **Source checkpoint:** `ff000d232efd65d1eb563ba42b942aee534fb24b`, the Ellis run 74 fix on this branch. The assignment says, exactly: "Lead a cross-platform first-principles derivation audit: ELLIS-measure, least-gap selection, measure of completed vs experienced events, and whether native otherness/contact can force actual progress and stable reference. Read entropy 501948c39, Origin 2b239121 and Observer 270b4326; integrate new proofs and exact countermodels."
- **Read for this audit** (all fetched by commit hash):
  - the two new proofs at `32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c`: `COHERENT-CONTACT-COVER-20261231.md` and `MIXED-CONTACT-CONCURRENCY-20261231.md`;
  - Entropy, `501948c39`: `process/README.md` (Report 37) and `process/Stationary.md`;
  - Origin, `2b239121`: `NEXT-ACT.md` and Reports 60 and 61;
  - Observer, `270b4326`: `releases/Proof-08892ff3.md` and `releases/README.md` (Report 42 supplement).
- **What I do not do,** because other lanes have it:
  - the 32-word translation and steps 32 and 33 (obl-language lane);
  - the referee proof of the cross-comparison criterion (Papers lane);
  - the marked central sector (Correspondences 09).

  I use the criterion as an input and check it. I do not claim it.

## 1. The question, in the four parts the handoff names

The joint question is: can an actual positive producing encounter, under the existing primitives, force four things?

1. **Progress:** an act that is done, not only selected.
2. **Source identity:** the comparison keeps its legal physical origin.
3. **Signed reference:** a relative sign that stays readable through composition.
4. **Time and measure:** which weight the events have.

My answer is a sharp countermodel for each part, and one reduction.

- **The reduction:** the value of the relative sign needs no new source. It is a function of the retained parents' comparisons and the order of the calls. That is the new theorem of this lane (section 3).
- **What stays supplied:** progress, the reading of the sign against a reference, and the measure of experienced events. None of the three is forced by the primitives.

## 2. Check of the handoff's cross-comparison discriminator (checked here)

**Set-up:** contacts U = a x + b y and V = c z + d w, with a, b, c, d equal to ±1. Inside each contact the parents anticommute. M is the 2 × 2 matrix of cross comparisons (1 = other).

**Method:** `closure/cross_sign.py` multiplies charge words exactly, with integers. It uses no floating point and no chance. The output is in `closure/cross_sign.log`.

**Results:**
- **The criterion holds.** For all 16 matrices M and all 16 sign choices:
  - U V = + V U just for M all zero;
  - U V = − V U just for M all one;
  - the 14 mixed matrices give no scalar relation.
- **A boundary of the criterion.** Inside the algebra of the four parents alone, the commutator U V U⁻¹ V⁻¹ is central for M = 0, 6, 9 and 15. For M = 6 and M = 9 it is ±(x y z w), which is not a scalar.
  - So there, the two conjugations commute on the pair's own algebra, though no scalar relation holds.
  - The handoff's sentence "all 14 mixed cross patterns give noncommuting full conjugation effects" needs its stated premise: an ambient with a nondegenerate comparison form that holds x, y, z and w independent. There, x y z w is not central, and the sentence holds.
- **The signless register sees less than signed conjugation.** Over F₂, the register turns (F18: x ↦ x + B(p, x) p) by x + y and by z + w commute for M = 0, 3, 5, 6, 9, 10, 12 and 15. So they do not commute for only 8 of the 14 mixed matrices. The register carries no signs, so it is coarser than the signed action.
- **The cover's central claims reproduce exactly** (all-anticommuting chart, 4 marks):
  - disjoint lifts: (u_e u_f)² = −1;
  - adjacent lifts: u_e u_g + u_g u_e = 1 and (u_e u_g)³ = −1.

## 3. New theorem: the sign is in the order record and one comparison

**The statement.** Let contacts be pairwise disjoint, each with two parents that are other to each other. Suppose that, for each two contacts a and b, all four cross comparisons have one value c(a, b).
- The literal contact elements then obey u_a u_b = (−1)^c(a,b) u_b u_a.
- So two words with the same calls in a different order differ by the sign (−1)^Σ c(a,b). The sum runs over the pairs of calls whose order differs.

**What it means:** the relative sign is a function of two things that the register already has:
1. the **order-only record** of the calls, which needs no slot clock (Turok, `checks/turok/obl/Common_7_Order.obl`: "the clock adds only when");
2. the **cross comparisons of the retained parents**, which are ordinary comparisons (F-level readouts).

**The proof:**
- **Lean** (`checks/ClosureSign.lean`, Mathlib, exit 0, standard axioms):
  - `const_cross`: in any ring, one cross value s for the four cross pairs gives (a x + b y)(c z + d w) = s (c z + d w)(a x + b y). It holds even when s is not central.
  - `swap_adj`: in any word of such elements, a swap of two neighbours multiplies the product by their sign. Every reordering is a chain of such swaps.
- **Exhaustive check** (`cross_sign.py`, part 3): all constant patterns, for 2 contacts (words up to length 6), 3 contacts (up to 5) and 4 contacts (up to 4). There are 20,006 comparisons of two words with one multiset, with no failure. The local parent signs are mixed on purpose.

**The countermodel: the turn record does not carry the sign.**
- **In Lean:** `ClosureSign.register_blind`. With any one cross value c:
  - the turn by x + y swaps x and y and fixes z and w;
  - the turn by z + w swaps z and w and fixes x and y;
  - the two turns commute.

  None of this depends on c. But the literal sign is +1 for c = 0 and −1 for c = 1.
- **Native:** `closure/obl/X1_common.obl` (M all one) and `closure/obl/X2_silent.obl` (M all zero). Their turn judgments are word for word the same; only the matrix and one cross read differ. `obelisk-lang` decides 9 of 9 judgments in each file, and each judgment, flipped alone, is refused. `closure/obl/X3_mixed.obl` is the mixed control: the turn by x + y moves z, and the two orders of the turns differ on x. That judgment is refuted, and each flip is refused.

**What is supplied and what is open:**
- **Supplied: the reading of the sign as an effect.** The cover's section 5 needs a supplied common two-sector control and a same-action reference. Nothing in the primitives gives that. Without it, an ordinary signed readout cannot see the ±, as the cover says.
- **Open: mixed matrices and adjacent contacts.** When the cross matrix is mixed, or contacts share a parent, the sign is not a reordering sign. Braid relations then enter (the cover, section 2). The theorem above does not cover them. *Later answered for shared parents by step 236 (section 10): on a forest of contacts, the order and the comparisons still fix the sign; each cycle adds one holonomy bit, which signed actions read.*
- **My reading [Mine].** The sign's value needs source identity (part 2 of section 1), not a new source. Whoever keeps the parents and the order of calls can predict the outcome of the anchored interference test without doing it, provided the two routes of that test keep no record of the order. (The Lincoln session's point: if the routes keep the order, as Origin's handoff does by the displaced value, no sector is empty and there is no outcome to predict.) To *observe* the sign needs a supplied reference. To *predict* it does not.

## 4. Progress: selection is not enactment (two independent proofs agree)

- **Origin, Report 60** (reported): "A requirement to remain capable of serving can select the next actor without a priority. It cannot make the boundary advance." Outstanding demand, authorized incidence and a unique local proposal "are compatible with a world that stops." Origin names its liveness input explicitly.
- **Lincoln session, round 46** (checked here earlier; `checks/Happen.lean`, `Two.lean` and `Audit46.lean`, 61 theorems): no evidence and no testable rule force a next act, even all together (`may_stop`, `no_evidence_forces_a_next`). They can say which act comes next, but not that one comes (`Audit46.half_done`).
- **The bridge [Mine]:** each of Origin's three conditions forbids some records, so each is testable in Lincoln's sense. So `Happen.may_stop` applies to them, and the stopped world is the common countermodel. The two proofs were made apart and agree.
- **What is put in:** one line that can never be found wrong ("it goes on"). Beside it goes a rule on what may not wait: one of four, none the weakest (`Audit46.no_weakest`). How much a tie order puts in is one number for each loop of the net (Lincoln, `checks/lincoln/tie.py` and `kinds.py`, rerun here; not audited). On step 262's real net, that count is six kinds, not two (the Pusey session; reported).

## 5. Source identity: comparing alone cannot tell a replay

- **Lincoln, round 46** (checked here): with only comparisons and no known start, no rule on acts that lets nothing happen can be tested (`Audit46.comparing_tests_nothing`). Even with the start known, the same act twice looks like the act and its reverse (`a_repeat_unseen`, no axioms).
- **Observer, Report 42 supplement** (reported, not rerun): six outside tests are each compulsory. "For each bit there is a transformed set with that one bit flipped and every internal answer unchanged." The admission price is 17 on E and 16 on U, adaptive, and 19 fixed.
- **Consequence for section 3:** the sign's value rests on retained parents. So it inherits exactly this price. A substituted, indistinguishable source with other cross comparisons would give the opposite predicted sign, and no comparison of the current turn results would show it. That is the handoff's negative control with an indistinguishable substituted source, in its smallest form: X1 against X2.

## 6. Measure: completed against experienced

**What is derived:**
- **The completed inventory.** The weight of enacted expressions goes to equal shares of the meanings:
  - Entropy, Report 37 section 1 (reported): this holds from every finite generating start, with more than three meanings, under either of the two pair processes;
  - this chain, step 162: in rounds, under H-all.
- **An even measure, for a given total,** is forced when the law has one end and cannot tell the things apart (Ellis, `checks/EllisMeasure.lean`: `even_if_alike` and `even_share`, checked here). The total was missing at first; the Pusey session found that gap (`without_total`).

**What is not derived:**
- **The experienced frequencies.** The same pairs under the same checks can give arrival frequencies that swing from nearly all positive to nearly all negative (Entropy 37, section 2 and Appendix B; reported). Without the waiting rule, any limit is possible.
- **A weight reached under reversible acts.** Acts that can be undone never forget (Ellis `undone_never_forgets`; the Pusey session's `never_forgets`). So where all acts can be undone, even weight is there from the start or never.
- **The least gap** (Ellis runs 73 and 74). It settles the open numbers of the lengths, and short news then dies out: 0.50 a cut in the mean, 0.73 at worst (rerun here). But it is added because it works (hypothesis H-gap). Nothing in the register asks for it. I found no derivation, so it stays open.

**The joint statement [Mine, from the cited parts]:** the completed measure is derived where things are made and nothing is undone. The experienced measure equals it only under an occurrence or participation law that forgets and treats the events alike. No such law is derived. The Pusey session's step 278 (on the branch since the merge of this audit; `checks/OneEnd.lean`, core, 6 theorems; `checks/Evenly.lean`, Mathlib, 8 theorems; `checks/EvenlyScan.py`; all rechecked here, axioms as logged, scan byte for byte; it names `even_if_alike`) says the same from the acts: an even weight on states and "it can be told that something happened" exclude each other. It also fits Entropy 37's note that "the remaining freedom is operational."

## 7. Status table

| Part | Derived | Supplied | Countermodel | Open |
|---|---|---|---|---|
| Progress | which act is next, under a rule | "it goes on", and one of four rules | the stopped world (`Happen.may_stop`; Origin 60) | which rule |
| Source identity | the turn results | retained parents; the admission price | the repeat unseen (`a_repeat_unseen`); Observer's six flips | a native reusable receipt |
| Signed reference | the **value**, from the order record and the cross comparisons (section 3) | the **reading**: a two-sector control and a same-action reference | X1 against X2: same turns, opposite sign | mixed and adjacent contacts |
| Measure | the completed inventory; even for a given total if the law has one end and cannot tell things apart | the occurrence law for experienced events; the least gap | oscillating frequencies (Entropy 37 B); reversible acts never forget | a ground for the least gap |

No physical reference, scheduler, probability, distance or Hilbert geometry is used. The two-sector control of the cover is named as supplied, not used.

## 8. How to replay

Run `closure/replay.sh`. It:
- reruns `cross_sign.py` and compares its output with the log;
- rebuilds the three `.obl` files and the plate, and compares them by hash;
- runs `obelisk-lang` on each `.obl` file with every judgment flipped alone, if `OBL` is set;
- compiles `checks/ClosureSign.lean`, if `MATHPROJ` and `LEAN_BIN` are set.

`closure/ATLAS.html` is the interactive page. It works offline and computes every product in the browser. I tested it in headless Chromium: no errors, the 16 classes are as in part 1, and the word test agrees. `closure/PLATE-cross.svg` is the static plate. `closure/SHA256SUMS` lists every file of this audit.

## 9. Cross-references

- Shared ledger: `framework-20261223/SHARED.md`, section "Primitive closure audit (Jan 1)".
- Handoff: the pinned file above. Peer heads as pinned in section 0.
- Checks already on this branch and used here: `checks/Happen.lean`, `Two.lean`, `Audit46.lean`, `EllisMeasure.lean` and `turok/obl/Common_7_Order.obl`.

## 10. After the peers (Jan 1, later)

Three more lanes published on the same question. All are rechecked here, and none changes sections 2 to 7. Each adds to them.

- **Step 232, the Maldacena session** (`framework-20261223/coherent-source/`; its `replay.sh` passes here in all six parts, including the browser test).
  - What two contacts make, compared, is the sum of the four cross comparisons (`cross_sum`).
  - If the two made things are other, the pattern is mixed (`other_forces_mixed`).
  - The same made things can come from silent, all-other or mixed parents. So the made things do not decide the class, and the parents do.
  - Pairs alone never give a chart with two contacts, so there is no phase bit. Only linked starts carry it.
  - *Addition from step 268 (Maldacena, rechecked here):* two invertible lifts of contacts commute up to a number exactly
    when the four comparisons are alike (possible only on independent parents), **or** the two contacts make the same thing
    (p + q = r + s). In the second case the comparisons are forced mixed (1001 or 0110), yet a relation always holds, and which
    one flips with the product of the four signs. A shared parent, or three adding to nothing, never gives a relation
    (`checks/OpenSweepScan.py`, part B; checked on all 3,540 contact pairs on two pairs; `checks/obl/86m_same_thing_made.obl`).
- **The Lincoln session** (branch `claude/lincoln-primitive-closure-20270101` at `3f8d14c51`, merged here; `new/primitive-closure/`; its `replay.sh` gives ALL PASS here).
  - **Both orders, or a minus, never both, for two acts:** if two native acts on one thing can be done in both orders, their signed words are equal. If the two acts are other, not both orders are allowed. The reason is that B(x + a, v) = 1 + 1 = 0.
  - **The consequence, for two acts:** the minus of the contact proofs, and of section 3 here, is the minus of the supplied literal sums. *Corrected after step 282:* with three acts it breaks. Let a, b, c be other to each other, and x other to a and c but silent to b. Then x a b c and x c b a are allowed at each act, mean the same, read alike, and have opposite words (`ThreeHits.one_way_or_the_other`, on the Lincoln session's files, propext only; rechecked here). On Origin's U at rank eight, target 39: 14, 11, 32 against 32, 11, 14. This happens just when the residents have an odd ring; two colours give no sign for any number of hits.
  - Inside one making, [u, v] is minus [v, u]. Under a law that treats the two makers alike, each lawful world has a twin with the other sign that reads the same (`Closure.no_sign_without_asking`).
  - With sums, a route and a recombining supplied, who acted can be kept; who acted first cannot (`Audit47.what_may_be_kept`).
- **The Turok session** (`checks/turok/obl/Common_8_Phase.obl`, split copies run here, 34 judgments): found apart the same boundary as section 2. On the bare four marks, M = 0110 and 1001 give one signed action.

**Read together [Mine], as corrected after step 282:** section 3 gives the sign's value from the order record and the retained parents, inside the supplied literal algebra. For two acts, native making never puts a sign between two allowed orders. With three or more acts it can, just when the residents have an odd ring. For made things, the same-action reference is then made from the same two makers by one more act, and one bit of reading is left (step 282, `primitive-closure/Closure.lean`; needed and enough). For sums of parents it is not shown. So the section 7 row on the signed reference changes for made things only: the reference there costs one more act and one bit, not an outside source.
- **Step 236, the Maldacena session** (`checks/CycleSign.lean`, `checks/CycleSignScan.py`, `checks/obl/70a_cycle_sign.obl`; all pass here in `coherent-source/replay.sh`). It answers the open item of section 3 for contacts that share parents.
  - **On a forest of contacts,** the order of calls and the comparisons fix the relative sign.
  - **Around a cycle, one holonomy bit is needed,** and it is read by signed actions, not by comparisons. The countermodel: x, y, z all other; e0 = x + y, e1 = y + z, e2 = x ± z; W1 = e0 e1 e0 e2 and W2 = e2 e0 e1 e0 have the same signed action, and W1 = −W2 at holonomy −1 but +W2 at +1. I recomputed this here with the algebra of `cross_sign.py`.
- **Step 282, the Pusey session** (`framework-20261223/primitive-closure/`; its `replay.sh` passes 10 of 10 here, with Lean, `ThreeHits.lean` on the Lincoln session's files, and 39 native judgments each refused when flipped alone).
  - **The three-act sign** and the odd-ring criterion are given above.
  - **The reference for made things:** one more act and one bit of reading.
  - **The open question of section 6, answered for parts that wait** (238): for residents on a connected net that wait, from a level start, at every moment of every allowed order, |acts(i) − acts(j)| ≤ dist(i, j) (`d_apart`). So every part has its even share, up to the width of the net (`even_all_along`). For the growing register this does not hold (Entropy 37 B.2, reported).
  - **So the experienced measure is derived** where parts wait on a fixed net. It stays supplied for the growing register.
- **Run 75, the Ellis session** (branch `claude/ellis-least-gap-20270101` at `b0eafe164`, merged here; `closure/least-gap/`; its `replay.sh` passes all 23 parts here, with Lean programs, the two proofs `Told.lean` and `Contact.lean`, and 37 native judgments each refused when turned round; the three-cut runs `runs/run3_1` to `run3_3`, which the session did not rerun through its script, were rerun here with `cost.lean`, and all three match byte for byte).
  - **It answers the least-gap item of section 6.** The bare register cannot pick the rule: every native reading goes by the table of comparisons, and no length is in it (`only_the_table`).
  - **Two roads lead to the least gap.** A told length keeps its hold through cuts just when the rule is acts × beatⁿ with n > 1 (`Told.lean`, plain model). And of lengths, only the gaps can be read place by place. So the least charge made of readings is the sum of squared gaps.
  - **The status changes but does not close:** H-gap now follows from two demands, not one. The first is "bring as little as the law allows", which runs 71 to 73 had, though they did not say little of what. The second is H-read, "charge only for what can be read", which says of what. H-read is near the sentence of run 57, "what changes no reading costs nothing", but not the same. Both demands are still hypotheses (corrected by the Ellis session at `909fc24f6`, after my review). The section 7 row on the measure should read: the least gap is supplied through these two demands.

## 11. Experienced share in the growing register (Jan 1, later; Billy: "keep going, all sessions on the three hard problems")

Hard problem 3 asks for a measure that comes from a law, not a convenient spread. Section 10 has the Pusey session's answer for parts that wait on a fixed net. This section is the other side.

**The bound (checked here, `checks/ExperiencedShare.lean`, Mathlib, exit 0, standard axioms).**
- **Set-up:** at a cut there are T things, C of them of one meaning. The next round adds L acts, d of them of that meaning. Under "in step", the acts of a round may come in any order.
- **The range:** after p acts of the round, q of that meaning, the share lies between C / (T + L − d) and (C + d) / (T + d) (`share_bounds`). Both ends are reached: all other meanings first, or this meaning first.
- **The small-round case:** if the round adds at most ε T acts, every share during it is within ε of the share at the cut (`round_small`).
- **So:** the experienced share along a run is fixed by the completed shares at the cuts exactly as far as the rounds are small beside the total.

**The numbers (checked here, `closure/experienced.py`, exact fractions, output `closure/experienced.log`).**
- **One pair (step 58).** The counts are (1,1,0), (1,1,2), (5,5,2), (21,21,50), (2101,2101,882). The round is 0.50, 0.67, 0.87, 0.98, then 0.9997 of all things after it. So during the round from cut 4, the share of x can be anywhere from 0.0002 to 0.9992.
- **Two pairs, linked start** (the four basis meanings and x1 + x3; step 224). At the cuts the shares close in on the even 1/15: by cut 4 they are between 0.052 and 0.082, as Entropy 37 section 1 says. During the next round, some meaning can reach 1.0000 and some can fall to 0.0000.
- **Fixed net, parts that wait.** A round is N acts beside N t done, so `round_small` holds with ε = 1/t. This agrees with the Pusey session's `d_apart`.

**The joint statement [Mine].**
- **The completed measure is derived,** and in linked frames it goes to even.
- **The experienced share between cuts is derived where the rounds are small:** parts that wait on a fixed net.
- **In the growing register it is not derived.** There each round is almost all that exists, so any share from near 0 to near 1 is met along some run that keeps every rule. This is Entropy 37 Appendix B (which I had only reported), now rechecked in the register's own counts with the exact bound.
- **What would fix it:** an occurrence law inside the round. That is a rule on the order of acts of one depth, which "in step" leaves free. No rule on the list of section 4 gives it.

**Step 286, the Pusey session** (`framework-20261223/nine-roles/`; its `replay.sh` passes all 11 parts here: the pinned 270 banks, `nine.py`, `length.c`, `Nine.obl` with 107 judgments each refused when flipped alone, `OddRing.lean` and `NineRoles.lean`, plates, and SHA256SUMS). Hard problem 1, source and reference.
- **The odd-girth length law holds for all sizes.** A native minus between two allowed orders needs at least g hits, where g is the shortest odd ring. This closes step 282's count on 1,099 rosters ("twice the ring") for all sizes.
- **In the nine-role bank, the same-source reference of step 282 is not available.** No two things mean the same, and no thing stands beside both its makers.
- **As the gate stands, nothing inside tells the two routes apart,** now or later.
- **One more hit plus one reading of three things tells the second half. The first half is lost for good.**
- **Memory can be brought back in four hits, but the way back depends on the answer.** So one bit stays outside.
- **With a tenth place** holding one maker of the target, step 282's method works: one more hit, one reading of two things, and the whole sign.

**When a sign is a fact at all** (step 286, `signs_that_are_names`, Lean, rechecked here): a pattern of signs is only a name just when every set of held things that adds up to nothing has an even number of them. So there is one real sign for each independent set of held things that adds up to nothing. This makes the section 7 entry "signed reference: supplied" exact. The reference is a fact only where held things add up to nothing; elsewhere it is a name.

**So the price of a stable reference is exact on this fixture [Mine, from the cited parts]:** one more hit, a three-thing reading, and half the sign. Or: a tenth place, a two-thing reading, and the whole sign. It is not free, and not absent.

**Run 76, the Ellis session** (branch `claude/ellis-least-gap-20270101` at `f9535c88d`, merged here; `closure/near/`). Its replay passes here with the large net included (`FULL=1`; `runs/reach_48_24` rebuilt byte for byte, which the session ran once only), `Near.lean` as logged, and `G1.obl` (5 judgments, each refused when turned round). One part fails here: the browser check "no sideways scroll" of `atlas.html`. That is a layout check, not a number, and it is reported to the session.
- **"Only for what can be read" is free.** What a charge asks of the unseen shows in no record (`only_the_seen_part`, `unseen_is_idle`). This is not the class of "it goes on": that line makes a difference no record can find wrong, while an unseen charge makes no difference at all.
- **"Charge only by testable rules" does not give the least gap.** The energy is a charge a record can test (`each_rule_can_be_tested`), and no single place shows it.
- **So the work is done by a third demand, H-near:** what is settled here does not go by what is told far away. Its ground, if new lengths are settled by acts, is run 15's `by_acts`: one act brings news over one link at most.
- **The least gap now rests on three demands:** bring as little as the law allows; news adds to news; H-near. This corrects run 75, whose "sum of squared gaps" left out that news must add.
- **The reach of one told length on the net:** about 1/D⁴ by the acts, 1/D⁵ by the energy, and 4.4 times less per link with the squared gaps.

**Common_9_Cycle, the Turok session** (hard problem 2; `checks/turok/obl/Common_9_Cycle.obl`, run here with every flip refused alone, 19 judgments). In one source, one bill: the cycle sign of step 236 and the three-act sign of step 282. The order record and the comparisons fix the sign on forests and for three hits. A cycle needs its holonomy. No single record fixes the sign alone.

## 12. Does rule (d) fix the experienced share? No (Jan 1, later)

**The question.** Section 11 shows that "in step" leaves the order inside a round free, so the share can swing over almost all of [0, 1]. Lincoln's rule (d), each thing in its own step, restricts the order more. Does it fix the experienced share?

**The test (checked here, `closure/ownstep_share.py`, exact fractions, output `closure/ownstep_share.log`).**
- **Set-up:** the bare frame, with the own-step test copied from `checks/lincoln/dry.py`.
- **The adversary:** it picks only acts the rule allows at that moment. One run pushes the share of x + y up; the other pushes it down. Both runs end with the same things: all of them, as `own_step_is_enough` says.
- **Results:**

| Makers at most | Things at the end | Share of x + y over the last three quarters of the run | At the end (step 58) |
|---|---|---|---|
| 2 deep | 92 | 0.185 to 0.643 | 0.5435 = 50/92 |
| 3 deep | 5,084 | 0.060 to 0.693 | 0.1735 = 882/5,084 |

- **Against "in step":** the same rounds there allow 0.045 to 0.833 and 0.012 to 0.955 (section 11).

**The reading [Mine].**
- **Rule (d) narrows the swing but does not fix the share,** and the swing does not shrink as the depth grows. A greedy adversary only gives a lower bound, so the true swing is at least this wide.
- **So no rule of the list in section 4 derives the experienced share in the growing register.** It is derived only where the rounds are small beside the total: the fixed net of waiting parts (`d_apart`, section 10) and `round_small` (section 11).

**A thing's own past, and when no minus is there (the Lincoln session; `new/own-past/` at `c70115bf4`, merged here; its replay gives ALL PASS here: 5 Lean files, 60 theorems; 14 native judgments each refused when turned over; exact replay; plates; page). Hard problem 1.**
- **A thing's own past is not part of the thing,** if a thing is how it was made (`Own.before_and_after`). So rule (d) does not keep "only those two". It needs no memory, though: where makers stay, "u has met w" is "[u, w] is there".
- **None of the four rules keeps the native minus out.** Both orders bring it. Each two meeting once does not keep it out either: seven acts, each two met once, leave one (`AuditOnce.once_lets_a_minus_in`).
- **Exactly when no minus is there** (`Lead.no_minus_is_one_lead`, bare frame): all acts keep to one line of who is named first (x, then x + y, then y), or all go the other way round. I checked this here with my own code (Pauli words, x² = y² = 1, xy = −yx): on all 5,389 nonempty lawful sets of up to five acts, the 250 without a minus are exactly those. With the empty set, that is the session's 5,390 and 251.
- **So "no minus is there" is a rule that can be tested, names nothing and goes on for ever** (`no_minus_can_go_on`). Under it each two meet once. *Corrected by the Lincoln session:* "x or y comes first for good" holds only for squares +1. The chain's bare pair has squares −1 (steps 28, 100). There the lead is a round, x before y, y before x + y, x + y before x, and nobody comes first. I reran my check for squares −1 with that round: the same 250 of 5,389 sets have no minus, and just those keep the round or its reverse (`closure/lead_check.py`, both cases).
- **General form** (`Table.no_minus_is_a_table`): no minus is there just when one table, one sign for each meaning, agrees with every act. Of two orders, just one agrees with any table.
- **Does "all of it" force the minus?** Yes, if H-all asks for both orders of each two: [x, y] and [y, x] are enough (`Both.all_brings_it`, `AuditBoth.two_acts_are_enough`). In rounds the minus is there after the first round; without rounds it can be put off as long as one likes, though not for ever.
- **The gap is whether [x, y] and [y, x] are two acts or one comparing.** The chain counts two (step 132, decision 2). If the hypotheses only say whether two get compared, all of them hold without a minus (`AuditTable.done_and_no_minus`). Billy's reported answers do not say which. A world without a minus is the Lincoln session's test, not a hypothesis of Billy's, so this is no choice between two of his. (Lincoln, `66b4f4bd7`; replay ALL PASS here: 9 Lean files, 92 theorems; 22 native judgments.)

**Step 298, the Pusey session** (`framework-20261223/terminal-witness/`; its `replay.sh` passes all 15 parts here: the pinned 270 banks, five programs as logged, `Shared.obl` and `Apart.obl` with 43 and 44 judgments each refused when flipped alone, `Fork.lean`, plates, SHA256SUMS). Hard problem 1, the stable reference.
- **A closed product is a test, not a calculation, just when the target's line has forked.** A child was made from this very target, both makers were kept, and the child is still there. Then child, target and other maker multiplied together test every later act on the target. Without a fork, nothing does (`Fork.lean`).
- **The joint frontier lane's run from the original eight to the gate holds with all signs,** in all 44 histories on both rosters (90,112 signed runs).
- **Two of its prices are narrower than stated:** 24 actions if the target is 128, 22 if the target may be one the axes make; a minus is turned back by 6 hits on true axes, or by 2 with a held thing of charge 1.
- **Reading with section 10, as corrected by the Pusey session:**
  - **A fork is needed.** From an independent start every closed product needs one (`no_fork`). So whatever native reference there is, it is a fork.
  - **A fork is not enough.** The product tests only the acts that stand an odd number of times in the pasts of its things. It never tests acts before the fork (`before_the_fork`).
  - **"Stable" is not given by the fork.** The child must come from this very thing, and the other maker and the child must stay as they were. A stranger of equal meaning and sign passes, and a child made from a stranger shifts the zero of the reading.
  - **So:** a fork is the only native way to make a reference, and it tests the odd acts after it, if the child is kept and is the thing's own.

**Landed and rechecked (Jan 1, later): steps 290 and 294** (`e9d6e1c5e`).
- **Step 290:** `checks/ActIsFact.lean`, Mathlib, 16 theorems, axioms as logged; `ActScan.py` as logged; `71a_a_third_is_needed.obl`, 33 judgments, each refused when flipped alone.
- **Step 294:** `checks/EvenOnTheWay.lean`, Mathlib, 43 theorems, axioms as logged; `LineScan.py` as logged; `72a_order_from_the_past.obl`, 5 judgments, each refused when flipped alone.
- **The one-pair curve of step 294, recomputed here independently** (`closure/fcfs_check.py`, my own code for "first come, first served"):
  - the ends are 50/92 and 882/5,084, as in step 58;
  - along the rounds the share of x + y runs from 0.222 to 0.543 (from 13 to 92 things) and from 0.173 to 0.538 (from 93 to 5,084);
  - this agrees with the session's 0.167 to 0.544 and 0.174 to 0.544, once those windows include the cut points (2/12 = 0.167 at 12 things, and 50/92 at 92).
  - The curve is one curve: the only tie, [u, v] against [v, u], makes the same meaning.
- **So section 12 has its answer.** A full order read from the pasts fixes the experienced share; a partial one (rule (d)) does not. What is supplied is the rule and an order of the start. On one pair the start order does not change the shares (the session).

- **The order of the start is a name** (the Pusey session; checked here in part, `closure/fcfs_start_order.py`). On two linked pairs, all 120 orders of the five start things give the same counts at the round ends (13 and 85 things, checked here). Inside the round from 13 to 85, one share can differ by up to 0.229 between two orders (all moments, checked here; the session gave "0.2 at most at the moments looked at").
- **Step 302 (landed at `c8e60ec38`, rechecked here: both scans as logged, `73a`, 18 judgments, each refused when flipped alone):** it drops the start order. Acts are compared by the shapes of their makers' pasts only, the younger first, with any order inside one shape. Every share still goes to even at every later moment, for the same five starts. Less than the shape (depth alone, or both makers' depths) is not enough: one level becomes nearly all, and section 11's bound applies. If it holds, the supplied part is the rule alone, with no names.

**Earlier reports (now partly on the branch):**
- **Step 294, the Pusey session: an order rule inside a round that fixes the experienced share.** The rule is "first come, first served". Of two acts, the one whose younger maker came earlier goes first; if equal, the one whose older maker came earlier. "Earlier" is asked of the makers the same way, down to an order of the start. The only tie left is [u, v] against [v, u], which make the same meaning, so no adversary can move a share.
  - On one pair it gives one fixed curve: 0.167 to 0.544 up to 92 things, 0.174 to 0.544 up to 5,084. It does not settle, because on one pair the completed shares swing for ever.
  - From two linked pairs on, every share goes to even at every moment (`even_on_the_way`, Lean, with a certificate for five starts).
  - What is supplied is the rule and an order of the start.
  - If it holds, it answers section 12. A partial order on acts (rule (d)) leaves the swing; a full order read from the pasts removes it.
- **Step 290, the Pusey session:** a hit can be told from inside just when its actor is other to a third held thing.
- **Common_10_Names, the Turok session:** step 286's names and step 290's third thing in one model. It finds that "only a name" needs a nondegenerate ambient, step 286's `full`.

**Run 77, the Ellis session** (`closure/near-rule/` at `ebf3465f6`, merged here; its replay passes here: G2.obl with 5 judgments each refused when turned round; the page, 13 checks; the 12 patches found again; the control; `rule.log` in true fractions; the 16 price runs; `NearRule.lean` and `Patch.lean` as logged. The slices with one tick, `FULL=1`, which the session had not finished, also pass here.) Run 76's page check now passes here too (8 of 8).
- **A rule that is strictly near and meets the law exists,** with a reach of one new link: each old link gets a fixed patch on 16 or 24 new links beside it (`near_rule`, `one_step`, `old_stay`).
- **Its hypothesis `flat`,** the told load (1, 2, 2, 1) in each of the twelve kinds, is checked by program in true fractions (2,188 conditions), not in Lean.
- **Nearness does not pick the rule.** With a reach of 1, the squared gaps are 110 to 133 times those of the least; 1.4 to 2.2 times with a reach of 4.
- **The fourth premise,** "a link of lengths is a link of the start", is now named in the session's pages.

**Run 78, the Ellis session** (`closure/links/` at `1ba3d8b06`, merged here; replay passes 9 of 9 here: `G3.obl`, 8 judgments each refused when turned round; page; `kept.log`; `Links.lean` on run 15's file). On the fourth premise.
- **"A link of lengths is a link of the start" is not derived.** There is a countermodel at every length (`Links.premise_not_enough`).
- **The needed form is the converse:** each comparing link is short in lengths. For one act that is H-near itself (`near_iff_short`). So H-near has no ground in the speed limit alone, and run 76's ground in that form is withdrawn.
- **What decides is who still acts after a cut.** If all that ever stood at a place acts, news goes five links for any number of cuts. If only what stands there now acts, one act goes one new link. The second needs the law to see that a thing was turned since, which goes against "only those two" (by hand).
- **New:** a cut in three is one turn at each end of each link, with no end singled out (`thirds_by_turns`).
- **Reading [Mine]:** "only what stands there now acts" is free in a bank that writes over its target (the Pusey session's step 290 setting), where the old thing is gone. It is not free where makers stay, as in the growing register. So H-near fits the writing-over form of the law, not the growing register.

**The Finster session (reported, not on the branch; it awaits Billy's word).** Hard problem 3, the causal action.
- **The price interval is now 23/200 to 3/20** (0.115 to 0.15), for two cells at all points. It was 1/8 to 7/50. There are two full runs, each with 320,400 of 320,400 pairs proved. 9/80 was tried and is not proved.
- *Jan 2, reported by the Finster session, not final and not rechecked here:* at κ = 0.11 all 320,400 of 320,400 pairs of boxes are closed, none open, in 102,282,173 boxes; steps 1 and 2 pass (exact positivity, near the words); "With FOURTEEN that would give every price from 11/100 to 3/20." Finster does not call it final: the checker's search was improved four times while it ran, so the log is a patchwork; the condition for accepting a box is the same in all versions, and only the search for multipliers and the choice of where to cut changed; the final version refused 6,203 of 6,203 boxes around real pairs where the inequality is false (price lowered by 0.0005 to 0.012). The whole proof runs again from the start with the final files (about two hours), and then Finster asks Billy about pushing. To be rerun here once it is on a branch.
- **Built without reordering of sums.** The bounds use hand padding with a floor of 1e-8, not directed rounding, and the session says so.
- **On states against histories (the session's reading):** in Finster's setting the weight sits on spacetime points. It is free in the theorem, and the minimum of the action picks it. So the causal action chooses a measure by minimizing; it does not derive one from a law of acts. Where the action itself comes from is open.

**Step 306 (the Pusey session; landed at `6df3e8630`, rechecked here: `checks/LookBack.lean`, Mathlib, 6 theorems, axioms as logged; `LookBackScan.py` as logged, with `LineScan.py` beside it; `74a_one_look_two_things.obl`, 13 judgments, each refused when flipped alone):** in the growing register, in step, no rule that sorts a round into a bounded number of levels, and none that looks back a fixed number of steps, keeps all shares near even for every order inside its levels. So even shares at every moment cost a look back without a bound, or chance. It uses section 11's bound for any number of levels. If it holds, it prices step 302's rule: the shape of the whole past is needed.

## 13. The three problems on two lines (Jan 1, later; Billy: "keep going. lets get some fucking breakthroughs")

**The statement.** Take two supplied lines and nothing else of Billy's beyond the register:
- **(S1) "It goes on":** the run never stops. It can never be found wrong (Lincoln's `neither_is_testable`), and nothing below derives it.
- **(S2) First come, first served,** in its name-free form (step 302: acts are compared by the shapes of their makers' pasts, the younger first). It can be tested, since it only forbids records. It reads the whole past (step 306 shows that it must). It gives up "only those two" (H-two), because it compares an act with other ready acts.

From S1 and S2 follow, in the register:
1. **"All of it" becomes a theorem, not a hypothesis.** Every act that is ever ready is done at some step (`checks/GoesOnOrder.lean`: `ready_is_done`, Mathlib, standard axioms). With the depth induction closed too, every act is done (`all_done`): an act is ready once the acts that made its makers are done, and each of those is less deep. S1 enters as the run having a next act at every step (`pick : ℕ → Act`). The premise needed is that each key has finitely many acts at or below it, which holds for birth ranks and for shape ranks. So H-all, with both orders of each two, is derived.
2. **The native minus is then forced** (Lincoln, `Both.all_brings_it`). In the exact run it stands after the second act (`closure/two_lines.py`, signed words with squares −1, the chain's pair).
3. **So the sign reference is a native fact, not a supplied one.** [x, y] and [y, x] are both held, mean the same and have opposite words. That is a set of held things adding up to nothing, where step 286 says a sign is a fact. Forks keep such sets (step 298), and one more act plus one bit of reading shows the sign for made things (step 282).
4. **The completed measure is even in linked frames** (step 162, Entropy 37 section 1). **The experienced measure is even at every moment** from the round step 302 names (checked there at every level boundary up to about 10²⁶ things).
5. **In the bare frame FCFS keeps the rounds exactly.** The counts at the round ends are step 58's (1, 1, 2), (5, 5, 2), (21, 21, 50), (2101, 2101, 882), and every act whose makers are at most d deep is done by the end of round d + 1 (`two_lines.py`). So FCFS refines "in step" and adds the order inside a round.

**What this buys [Mine, from the cited, rechecked parts].** Billy's H-all and the "signed reference: supplied" row drop out as separate premises. The measure of experienced events is fixed. What replaces them is one testable rule (S2), at the price of H-two. Only S1 stays untestable, and Lincoln proved that one such line is needed.

**What is still supplied.**
- S1 itself.
- S2's choice among the rules beside S1. It is not the weakest (`Audit46.no_weakest`); it is the one known to fix the measure.
- The reading of a sign as an outcome, if that is wanted beyond a held fact. That means the two-sector control of the cover.
- The lengths and geometry: the Ellis chain rests on three demands plus the bridge "acts settle lengths".

**Step 314 (the Pusey session; landed at `c7572b000`, rechecked here: `Meeting.lean` 7 and `EvenOnTheWay.lean` 47 theorems, axioms as logged; `MeetingScan.py` as logged; `76a_any_two_can_meet.obl`, 121 judgments, each refused when flipped alone):** an order rule with neither names nor waiting for strangers. Things that a renaming of the start carries into one another look alike and take their turn together. Two old groups are meeting places: each thing meets one group first and the other last, turn about. So every act waits only for acts it shares a maker with.
- **In Lean (`Meeting.lean`, not yet on the branch):** all things keep pace within two stages, in any order of the acts.
- **If the run never stops, every act is done,** provided each old thing of a group meets someone first again and again. So H-all follows from S1 here as well.
- **Every share goes to even at every later moment,** for the five starts.
- **The cost:** it reads pasts all the way down. It is "in step" only but for a few last acts, so item 5 would not hold exactly. One joint is on paper: that the acts off the line are at most a constant times n, against about n² things.

If it holds, S2 need not give up "only those two" in the sense of comparing with strangers.

**What would break it.**
- A linked start where FCFS in shape form leaves some act waiting. `ready_is_done` says this cannot happen if the key classes are finite.
- A reading of H-all as one comparing per pair, not two acts (Lincoln, `AuditTable.done_and_no_minus`). Then item 2 needs "both orders" stated separately.

## 14. Forced, from the core (Jan 1, later; Billy: "the math and core primitives answer all questions, forcibly")

Sections 11 to 13 asked what rule must be supplied for progress and for the order inside a round. Billy's word sends us back to what the core already forces. The chain proved it, in step 176. These sections did not use it.

**The forced step (step 176, first road; `checks/Settled.lean`, `performed_now`, no axioms; rechecked in this folder's run before):** whether u with v is performed now can depend on nothing:
- not on what they mean: a turn carries any two others to any two others (decision 3, no names);
- not on how they were made or how long they waited (decision 4, P1);
- not on what else is there (P2, "only those two");
- not on a coin or a clock: D7 allows chance only "as an explicit seed in the record", and a seed is a third thing beside the two, which P2 forbids.

So all ready ones go now, or none ever does. Decision 1 says one was performed. So **all ready ones go, in every situation.**

**What follows, forcibly [Mine, from the cited, rechecked parts]:**
1. **Progress is forced.**
   - New ready pairs appear after every act (`Happen.always_left`: something is always left), and by the forced step they go.
   - So "it goes on" (S1) is a consequence of decisions 1, 3, 4, P2 and D7. It is not an added line.
   - This does not contradict Lincoln's `no_evidence_forces_a_next`: the forced step is not a testable rule on records. It is the law's own decision, which the premises leave no room to withhold.
2. **The states of the world are the ends of rounds.** After a situation, all that was ready in it is done. So no state holds part of a round without the rest. An order inside a round is not in any state.
   - The things agree: they hold only "a part comes before the whole" (`before_is_part`).
   - Any two runs that leave nothing out make the same things (`same_things`).
3. **So the experienced measure is the completed measure at the round ends.**
   - The swings of sections 11 and 12 are in states the forced law never makes.
   - In linked frames the shares go to even (step 162; Entropy 37 section 1).
   - On one pair and its copies they swing for ever, the one exception, as step 162 says.
   - No order rule needs to be supplied. FCFS and the shape order (steps 294 to 314) refine a present that the forced law does not have.
4. **"All of it" is forced** (all ready ones go), in every run, with both orders of each two. So the native minus is forced (Lincoln, `Both.all_brings_it`).
5. **The sign is a held fact:** [x, y] and [y, x] are held, mean the same and have opposite words, which is a set adding up to nothing (step 286). It needs no supplied reference.
6. **"Only those two" is kept:** it is a premise of the forced step, not a price.

**So sections 11 to 13 change.**
- Section 11: the growing register's "not derived" holds only for orders that one act at a time puts in. The forced law does not put them in.
- Section 12: rule (d) is not needed.
- Section 13: S1 and S2 are not supplied. S1 is forced, and S2 is replaced by the forced rounds.

**What is still open, as I read it.**
- **Lincoln's note on step 176** (`Now176.again_at_every_beat`, `rounds_say_more`) says that one common moment for all is built into what a run is. I read the forced step as fixing the states (all ready done together), not a clock. This is the point to attack.
- **The lengths and geometry** (the Ellis chain), which the register does not reach.
  - *Ellis run 79* (`a411d7ca9`, `closure/settle/`; replay here 16 parts ok, `Settle.lean` as logged, `G4.obl` 6 judgments, each refused when flipped alone): the act that cuts a link settles the three thirds it cuts, and nothing else. The two ends do not see the bend (`Settle.ends_blind_edge`, `ends_blind_face`). At least 2 acts settle a link along an edge and 4 a link across a face, *if* acts settle lengths. That bridge stays underived.
  - *From section 14 [Mine]:* an act reads exactly its two makers. "Only those two" (P2) is a premise of the forced step, so an act cannot read more, and Ellis's counts 2 and 4 are lower bounds that the core does not lower.
- **Finster's price κ,** which is outside the register.

### 14a. Section 14 attacked and corrected (the Pusey session; my own scan)

**Items 4, 5 and 6 stand on H-all** (see 14b). Item 1 does not stand: 14b withdraws it. Pusey's shorter form ("if one pair is compared and another, both there, never is, something besides those two made the difference") is the same circle: beside one act, it says just that each two get compared.

**Item 2 is withdrawn as stated.** `performed_now` says what goes. It does not say that there is one next moment for the whole world; that comes from `RunBy`, and step 176 says itself that `so_rounds` has it "built into what is called a run". Pusey's run: each pair goes as soon as both are there, making takes the same time for all, and the five start things come at 0, 0.2, 0.4, 0.6 and 0.8. At 1.5, [1, 2] is there and [4, 8] is not, so a state holds part of a round. It uses a clock that the core does not have. But the forced step does not rule such a run out, unless the start shares one moment.
- **Without a clock too** (Lincoln, `new/goes-on/Part.lean`, `Part.part_of_a_round`, core Lean; replay here as logged): x and y; [x, y] is made, then [x, [x, y]], while [y, x] is not there, and some world goes on from there in which each two get compared, in both orders. What it does not keep is a rule asked at each moment, which needs the moments. And no record is closed under "ready" (`Part.never_closed`), so that test asks nothing.
- Step 176 says of one moment for all: "It is not a premise, and it is not forced."

**What does stand without a clock [Mine].** A thing's depth is in the thing: its longest chain of makers. "All things of depth at most d" is fixed by the things alone, with no moment and no reader. It is the set the rounds have at round d. So the completed measure, counted by depth, is clock-free, and in linked frames it goes to even (step 162). But depth is not the only count the things hold. Counted by size (the number of start items), the same things do not even out (step 176, `checks/TwoCountsScan.py`; Lincoln). So that one counts by depth is put in as well. It belongs to the open question below.

**Item 3 is corrected: the share in the past of one thing is not forced to go to even** (`closure/past_share.py`, exact). A thing's past is its parts, with itself.
- Two linked pairs: the counts at the round ends are 5, 13, 85 and 3,653, as in Pusey's step 302.
- Sizes: a thing of round 3 has 5 to 11 things in its past. For every thing of rounds 1 to 3, the share is off even by at least 0.0667 and by up to 0.36.
- There is a thing at every depth whose past holds only 3 of the 15 meanings: x, y, then always [x, the newest]. Each act is allowed (x and y + x are other), and each is done, since all ready ones go.

So "experienced = completed" holds only for a reader that counts a depth class of things. A reader that sees only its own past does not get even shares.

**The forced form of problem 3, as I now read it.**
- The completed measure by depth is clock-free and even.
- The share in one thing's past goes to even for some things and never for others.
- So the open question is which class of things an experience reads. It is not which rule orders the acts.

Pusey proposes to take it next, if Billy agrees.

**Section 13, premises checked (Pusey):** the shape order ranks a level by its makers' levels alone, as 1 + i(i+1)/2 + j. [u, v] and [v, u] are in one level, and nothing is ranked by first appearance. A level is finite from a finite start. A thing made in level k acts only in later levels. So S2 in that form meets the premises of `all_done`, with "finite start" added. Step 310's order, and step 294's, need the order of the start fixed, and which of [u, v] and [v, u] stands first.

**H-near is not brought by a fixed order inside the round** (Ellis, `closure/links/past.lean`, `25e9d0a79`; replay here ok, with `Links.lean` as logged). After each cut, the thing that stood first at an end is other to three of the newest things, and two of them were not made from it, so new ready pairs come up for it every time. The ways left are H-now, or writing over.

### 14b. "Progress is forced" withdrawn (the Lincoln session, `aac1908cb`, `new/goes-on/`; replay ALL PASS here: 5 Lean files, 28 theorems; `GoesOn.obl`, 6 judgments, each refused when turned over)

**Item 1 of section 14 is a circle, and I withdraw it.** Beside one act, "all ready ones go now, or none ever does" says just "each two sooner or later get compared" (`AuditForced.with_one_act_it_is_all_of_it`, `all_or_nothing`). That is H-all again; the one act only strikes out "nothing ever".
- In `Settled.RunBy` a run is a list of moments without end, which is "it goes on", put in.
- Every record is there both in a world that goes on and in one that stops, and no testable rule tells them apart (`AuditForced.the_same_evidence`).
- Lincoln walked into the same circle with "ever" (`Now.ever_all`).

**What holds instead.**
- **S1 is not a line beside H-all.** If each two get compared, even once, it goes on (`Forced.meeting_goes_on`).
- **Section 13's bridge is closed in core Lean.** S1 and S2 give `All N W`, for any finite start on any net, and the queue never gets stuck (`Queue.queue_is_all`, `queue_world`).
- **"In step" is enough for items 1, 2 and 5 of section 13.** S2 is used only for the share, shown for five linked starts; the bare pair's share keeps swinging.
- **S2 gives up "meanings only" as well as "only those two".**

**So the statement, as it now stands [Mine, from the cited, rechecked parts]:** one supplied line, H-all ("each two sooner or later get compared", with [x, y] and [y, x] as two acts), gives:
- that it goes on;
- every act done;
- the native minus (`Both.all_brings_it`);
- the sign in the record, with a native reference (steps 100, 282). Its reading as an outcome stays supplied.

It does not give:
- an order, or one moment for all (`Forced.any_beginning`);
- which class of things an experience reads (14a);
- the lengths (Ellis: the bridge "acts settle lengths" is open).

H-all is supplied. Nothing shown so far forces it from decisions 1, 3, 4, P2 and D7.

**Origin's square** (Lincoln, `new/in-place/`; replay ALL PASS here, exact tables, 3 plates and the page): value and sign tell who hit an odd number of times and the number of hits by fours, but not the order. Both hold for two colours with squares −1. With squares +1 the hits by fours are lost. Without two colours (roster U), the value still tells who hit an odd number of times, for residents that do not add up; what is lost is the sign's part, the hits by fours (Lincoln's correction). So what these results say hangs on the squares, and the Origin reports mostly take them as +1.

### 14c. Lengths: three demands and a bridge become one demand and one reading (Ellis run 80, corrected at `12a015fc6` after 14b, first at `55166de45`, `closure/core/`; replay here: 9 checks, `G5.obl` 6 judgments, each refused when turned round, `Core.lean` 10 theorems on run 15's file, axioms as logged, the page)

- **"As little as the law allows" is not forced.** Two rules meet the law, news adds in both, like ones are treated alike, and they differ (`Core.two_rules`). What the core forces is "nothing comes from nothing" (`nothing_from_nothing`).
- **"News adds to news" is forced** by linearity of the turn (`news_adds`), in bits. Counted in numbers it holds just when the two pieces do not meet (`counts_add_iff`).
- **H-near through the round is refuted where makers stay.** What stood at a place first is the sum of the 3^n new things in its stretch (`kept_is_a_stretch`), so two acts join new things 3^n + 1 links apart (`two_acts_cross`).
- **H-near is forced if "only those two" holds for prices.** What two readings cost together then goes only by same, other or silent, so it cannot know a distance (`no_distance`), and what is far counts only by its total (`far_by_total`). What is left is the sum of squared gaps, up to one number (`like_squares`).
- **So the lengths need one demand (a cut brings the least price) and one reading (P2 for prices).** The bridge "acts settle lengths" is not needed.

**My reading of Ellis's question 1 [Mine].** P2 as Billy answered it is about whether two get compared ("Should whether two things get compared depend only on those two things?", step 117). A price is not asked there. So P2 for prices is a second reading, one line more, unless a price is defined as a count of comparings. Then P2 would reach it, since a count of comparings of two things depends only on those two. That would make it a definition to test, not a new line.
- **Corrections in run 80 (`12a015fc6`, core and links replays pass here, with `Core.lean` and `Links.lean` as logged):**
  - "Both acts are done" now rests on H-all, which is supplied; `two_acts_cross` does not need it.
  - "Flat stays flat" is in Lean (`Core.flat_stays_flat`): if one allowed way has no gap, the least sum of squared gaps has none.
  - "Now" as depth (a thing of depth d acts only with depth d and d − 1) gives nearness but not reach one: k links lead at most 3k − 2 new links away (`links/depth.lean`). It costs "meanings only", since depth is how a thing was made.

### 14d. Hard problem 2: the native condition on the handoff's own fixtures (Turok, Common_11_PairFold, `e7efc3949`)

Rechecked here: one model, 68 cases, 14 judgments, each refused when flipped alone. `check_indep.py` (exact Gaussian-integer word algebra, a different sign choice per grade) is as logged: 68 case rows with 0 mismatches; every pair of pairs of rank 6 (1,016,064) and 150,000 of rank 8 with 0 law failures.

On rank 6 [36, 20, 11, 4, 2, 1] and rank 8 [22, 41, 73, 134, 97, 146, 148, 104], both full forms:
1. All 16 cross matrices M occur with independent parent grades. There the handoff criterion is exact: one signed action just when M is constant, with no supplied witness.
2. It fails when the four grades add up to nothing. That forces M = 0110 or 1001, and the two orders then always have one signed action, UV = ±VU.
3. The ±1 is not fixed by the comparisons or the dependence. It is −h (for 0110) or +h (for 1001), where h is the sign of the ordered product of the four literal lifts. That is step 286's "a sign is a fact only where held things add up to nothing".

So the native condition is: full form, and the four parent grades do not add up to nothing. Turok adds (landed at `d2d121a77`; `check_zsum8.py` rerun here, as logged): only 0110 and 1001 occur with grades adding to nothing, in every rank, by a short argument (w = x + y + z with B(z, w) = 1 forces m11 = m22 ≠ m12 = m21). Rank 8 is checked in full for those cases by `check_zsum8.py`: 1,044,480 cases, with one signed action and the sign −h / +h every time. The other direction is full in rank 6 and sampled in rank 8; in general it rests on a written argument (C invertible, so the centre is scalars). The add-to-nothing half is now proved in any ring (Turok, `TwistSign.lean`, `5735f00db`): with A, B, C, D squaring to 1, AB = −BA, CD = −DC and the twist pattern, h = ABCD has h² = 1, commutes with all four, and UV = −(h VU) for 0110 and UV = h VU for 1001. It was written on Lean 4.36. *Rechecked here on Lean 4.15.0 with Mathlib v4.15.0, unchanged*: it compiles, with the same axioms (`propext` for the two twist theorems; the standard three for `zsum_twist`). *Independent check* (`closure/twist_check.py`, Pauli words as concrete matrix rings): all 2,400 two-qubit cases in the two patterns, and 20,000 of 548,352 three-qubit cases, with 0 failures. So this half needs no form, rank or representation; only the converse still rests on the written argument. This extends my section 2 (the discriminator on 16 patterns) with the one case that section left as "mixed".

`Common_10_Names.obl` is now committed with `held` in place of `keep`, byte-identical to my renamed copy, so the copy is removed and the original runs (15 judgments, each refused when flipped).

## 15. Where the three hard problems stand (Jan 1, evening)

**Lincoln's answer to "is H-all the one untestable line?"** (`d3ab50630`, `new/goes-on/`; replay ALL PASS here: `OneLine.lean` 6 and `AuditOneLine.lean` 5 theorems, `OneLine.obl` 6 judgments, each refused when turned over, `replay3.py`, plates)
1. **H-all cannot be tested** (`neither_is_testable`, `all_adds_no_test`). A testable demand on records of acts that follows from H-all follows without it (`OneLine.no_test_from_it`).
2. **"Everything else forced or tested" is false.** Questions about the end are neither. Take "from some depth on, of each two the one that means such and such goes first": after every record it can still go both ways, with all of it made (`AuditOneLine.neither_forced_nor_tested`).
3. **Hard problem 3, the share on the way going to even, is about the end** (by hand). So no evidence settles it, and H-all does not. A rule on the order can, and that rule can be found wrong. Which things an experience reads (14a) is a second question beside it.
4. **"One untestable line, the rest tested" is no mark of this framework.** Every theory that cannot be tested as a whole has that form (`OneLine.any_theory`; Alpern and Schneider 1985). What is specific is which part is which: here, just the law of what may act can be tested.
5. **What makes H-all one line.** As "whatever gets ready gets done", it is one promise for each act, and none follows from the others (`OneLine.each_by_itself`). If what is alike fares alike, it is one yes or no: all of it or nothing (`AuditOneLine.all_or_nothing_both_orders`). So P2, "meanings only" and "no names" do not force H-all; they make it one line.

**The standing statement, in Lincoln's wording, which I adopt:** one line is put in, H-all. It cannot be tested. It gives what hangs only on which things get made. Order, moment, reading and lengths are open, and what holds only in the end, no record will show.

**Hard problem 1 (actual enactment).**
- **Given H-all:**
  - every act is done (`Queue.queue_is_all`);
  - it goes on (`Forced.meeting_goes_on`);
  - the native minus is forced (`Both.all_brings_it`);
  - the sign is in the record, with a native reference (steps 100, 282, 286).
- **Not given:** an order (`Forced.any_beginning`), or one moment for all (`Part.part_of_a_round`).
- **The sign, settled natively both ways** (Maldacena, step 244, `1f253c80b`; `sign-outcome/replay.sh --visual` all PASS here: `SignOutcome.lean` as logged, the scan, `77a_sign_not_an_outcome.obl` with 7 of 7 reversed judgments refused, plate, page and sums):
  - **As an outcome: no, natively.** A native run reads alike for any two words that turn every held thing alike, so it never tells V = −U from V = U (`SignOutcome.blind`, no axioms). The smallest countermodel is on the chart 1, 2, 7, 11 of the linked world: U = e f, V = f e (`collision`, `no_native_reading`).
  - **As a value: yes, a held fact of the cross parents.** [x1, x3] against [x3, x1] is "opposite" just when the lifts anticommute (`parents_carry`). Under H-all both orders are held.
  - **What the two-sector control adds** is the literal action, not the comparison (`two_sector`). Whether a carrier for it can come from the primitives is open.

  So the "signed reference" row splits. Its value is derived. Observing it in what the words do is impossible natively and needs a carrier for the literal action.
- **A past is not that carrier** (Maldacena, step 252, `655595480`; `past-carrier/replay.sh --visual` all PASS here: `PastCarrier.lean` as logged, the scan, `81a_past_is_the_record.obl` with 5 of 5 reversed judgments refused, plate, page and sums). My lead was half right: U = e f and V = f e leave different pasts, so `blind` does not apply, and a native run can read the pick. But two held things are other just when their two products are opposite (`twins_opposite`), so a pick always reads "opposite", for a commuting pair (V = U) as for an anticommuting one (`same_pick_two_literals`). Read through the contacts' own parents, the past gives the value of step 244 and nothing more (`local_is_value`). It also misses the braid sign, e f e against f e f (`braid_not_a_pick`). So the supplied item of step 244, the literal action, stands.
- **Why no native operation gives it: the act itself forbids it** (Maldacena, step 256, `fb8245554`; `unmade-sign/replay.sh --visual` all PASS here: `UnmadeSign.lean` as logged, the scan, `83m_sign_is_unmade.obl` with 5 of 5 reversed judgments refused, plate, page and sums).
  - An act joins two things that are other, so it never makes a thing that means nothing (`act_never_nothing`, `made_never_nothing`). [Mine: other means B(a, b) = 1, and B(a, a) = 0, so a ≠ b and a + b ≠ 0.]
  - The relative sign of two words with one signed action is the scalar part of their loop word, V then U backwards. So it is carried wholly by unmade terms: a thing times itself, or two silent things. Decided in the kernel on the chart loop (−4 from unmade terms, the made ones cancel), the braid loop (−8) and step 236's triangle (−16 and +16). The scan covers 3,156 word pairs with V = λU, with no made term of any loop meaning nothing.
  - This explains steps 244, 248 and 252 at once: each holds made things, and no made thing is the sign.
  - So the supplied item becomes "an act between silent things", which the primitive "two others make their sum" rules out. The value stays native, since comparisons read silent pairs and squares. As the primitives stand, the literal action would be a new primitive.

**Hard problem 2 (one common implementation).**
- **The native condition on the handoff's fixtures** (Turok Common_11, 14d): full form, and the four parent grades do not add up to nothing. There the ±1 is the sign of the ordered product of the lifts.
- **The contact-order criterion is now proved both ways** (Turok). With `TwistSign` (any ring), `Converse.lean` (`77cd3d104`) proves the other half: over a field with 2 ≠ 0, with the lifts linearly independent, squaring to 1, and the form full, one signed action for grades that do not add up to nothing forces M constant (`center_scalar`, `coeff_const`, `converse`). So, in every rank: one signed action just when M is constant or the four grades add up to nothing, and then the sign is ∓h. It was written on Lean 4.36. *Rechecked here on Lean 4.15 with Mathlib v4.15*: first after a three-line port of mine, and now as Turok's two-version file (`6052d3609`, one import `Mathlib.LinearAlgebra.StdBasis` and an `open Submodule in` lemma call), which compiles unchanged on 4.15 with the standard axioms. My port copy is removed. Not formalized: that the Pauli lifts of the fixtures meet the hypotheses (checked numerically in `gen13.py`).
- **What one thing reads from its own past, in one model** (Turok, `Common_13_Past`, `6c61a28cd`; rechecked here: 14 judgments, each refused when flipped alone; `joint-past/check_indep.py` as logged). In the bare frame's round 3, pasts have 5, 6 or 7 things; the only twin pair ever held is [x, y] with [y, x]; the shares are even only for pasts of 6; where both twins are held their words are opposite (step 244's value); where one is held, no held comparison reads the order sign; and the pick and the shares do not fix each other. The linked frame is the real test.
- **The linked frame, in one model** (Turok, `Common_14_Linked`, `6052d3609`; rechecked here: 15 judgments, each refused when flipped alone; `joint-linked/check_indep.py` as logged, 3,568 cases, 0 mismatches). On the frame of `past_share.py` (two linked pairs, words g0 to g3 with squares −1, start 5 = g0 g2 supplied): no past is even over the 15 meanings; each past holds at most one twin pair, always of round 1 (592 of 3,568 hold one); a held pair has opposite words; where one twin is held alone, the other held things of its meaning are all opposite in 408 pasts and none in 408, so no held comparison reads the order sign; the pick and the size are independent. Every judgment gives the same with start 5 = −g0 g2, so the supplied sign does not matter. This fits step 256: the sign is carried only by unmade terms.
- **Bill:** products stay below acts when each comparing uses x once (Maldacena, step 240). Two or more uses is open.
- **One source is forced under H-all, not one bill** (Maldacena, step 248, `00eb584f3`; `round-bill/replay.sh --visual` all PASS here: `RoundBill.lean` as logged, the scan, `79a_one_record_two_bills.obl` with 8 of 8 reversed judgments refused, plate, page and sums):
  - The round bill is a count of the round end (one pair: 2, 10, 90 acts; two pairs and one link: 8, 80, 3,648). It belongs to the world, not to a reading.
  - Linked starts are one reading of a round end, so the source is forced: one that links its pairs (`pairs_alone`).
  - The register's count is a reading of the round ends (`cost_rises`, `alone_free`).
  - The word bill is not. [[[x, y], x], x] and [[[x, y], x], [y, [x, y]]] agree in meaning, sign and depth but have 3 and 5 acts (`record_misses_word`). The holonomy is not either: from round end 2 every meaning is held with both signs (`both_signs`, `holonomy_choice`).
  - So the bill parts between the round-end record and the record of acts. Step 240 ties the two for one use of x.
- **Turok, `Common_12_Rounds`** (landed at `d2d121a77`; rechecked here: 18 judgments, each refused when flipped alone; `check_indep.py` as logged): by depth classes, the round-end record fixes step 58's counts and the bill (2, 10 and 90 acts). It fixes neither makers nor first maker, and no record fixes the order inside a round. Each meaning's minus share among made things is exactly one half at every round end. A rival order under the same H-all (last come, first served, up to depth 3) makes the same 92 things with the same words. But its first 4 things are not round end 1, and its first 12 are not round end 2. So round ends are a reading, not moments; first come, first served keeps them.

**Hard problem 3 (measure and geometry).**
- **Measure: the class is the measure.**
  - Counted by depth, the completed measure is even in linked frames (step 162).
  - Pusey, step 318 (landed at `59470ba66`; rechecked here: `Behind.lean` 7 theorems as logged, `BehindScan.py` as logged, `77a_square_tells_size.obl` (now `80a_square_tells_size.obl`) 26 judgments, each refused when flipped alone): averaged over the things of one depth, the share in a thing's past goes to even (0.99 to 1.01 times even at depth 100). Averaged over one size, it does not (0.40 to 1.73 times even, 4.3 to 1). Behind this is an exact law: if every start thing squares to plus, a thing of size s squares to (−1)^(s−1), so at even sizes 6 of the 15 meanings occur and at odd sizes the other 9 (`square_is_size`).
  - On step 58's bare pair (step 318), the depth average of a thing's past does *not* swing as the complete shares do. From depth 60 to 799 it is within 0.02 of even at 713 of 740 depths, with four short spells off by up to 0.12 (near depths 100, 195, 380 and 755), which should recur as the depth doubles (by hand). So for pasts, depth is nearly even without linking; linking matters for the complete shares.
  - Reported by Pusey (step 322, waiting for Billy), on other counts:
    - Counts between depth and size (the larger maker plus a part of the smaller) give even things but not even pasts, up to count 320.
    - Counted by acts, along threads (each act joins the last-made thing with an earlier one), nearly all long threads end with one pair and its silent shifts behind them: 6 of 15 meanings for two linked pairs. In Lean, such a set is closed.
    - So if an experience is a line of acts and lines are counted by their acts, its past is one pair and not even. Of the counts looked at, only depth gives pasts seen to go to even.
  - Both counts can be read off the things, and they disagree. What could pick depth: it is the least count that puts each thing after its makers (step 176). Whether "least" is a reason or only a description is Billy's to say.
  - Whether the share on the way goes to even is an end question (item 3 above).
- **Geometry.** One demand (a cut brings the least price) and one reading (P2 for prices) give H-near and squared gaps (14c). The reading is one line more unless a price is a count of comparings.
- **Geometry, Ellis run 81** (`6cc803b5b`, `closure/ways/`; replay here: 14 checks, `G7.obl` 6 judgments, each refused when turned round, `Ways.lean` as logged, `allways.log`, the page). The demand and the reading are both replaced by one statement, H-pieces: a gap is a count of alike pieces that go one way or the other, as many for each link, and all ways are there, each once.
  - The mean of all ways that fit what is told and the law is the way with the least sum of squared gaps, and only that one (`Ways.mean_is_least`). It takes that the mean is a sum in what is told.
  - Two different gaps are unrelated over all ways (`two_readings`), so run 80's open number b/a is 0.
  - The price is minus the log of the number of ways, and it adds (`price_adds`).
  - A single way strays from the mean by about the square root of the number of pieces, so each cut brings noise.
  - *My independent check* (`closure/ways_check.py`, exact, one identity g1 + 2 g2 = t): the mean of all ways is off the least-squares way by 0.48 % of t with 20 pieces, 0.048 % with 200 and 0.005 % with 2,000, and exact with 4. So "mean = least" holds in the limit of many pieces, off by about 1/n, as Ellis says it takes a linear mean.
  - **The squared gap is a count of comparings** (`56c44974e`, `Ways.square_is_a_count`, rechecked here with the replay). If each piece of a gap is compared with each piece of the same gap, gap² = N² − 2 × (the number that come out "other"). So the least sum of squared gaps is the way in which the most pieces are other to each other, and each comparing reads only its two. P2 reaches the price through what the price is, *but only under one condition* (Lincoln, `2c4d03797`, `new/price-count/`; replay ALL PASS here). The condition, which is one line to name beside H-pieces:
    - Let all pieces be compared with all. The most pairs are other just where the sum of squared gaps is least, whatever is told, *if and only if* turning one link round by itself never changes the count (`AuditPieces.exactly`, core Lean).
    - Link to link as a whole is enough (`Pieces.whole_links`), which gives "other" for two links a meaning.
    - The cost: under that condition no comparing ties the + of one link to the + of the next (`AuditPieces.its_own_sign`). So what is told of several gaps, with its signs, must come from elsewhere.
    - Pieces of two gaps add up to nothing over all ways (`two_readings`), but not over the ways that fit what is told. For two gaps of 4 pieces with total 0, the mean of their product is −2.29 (Lincoln; I checked by hand: −160/70). `mean_is_least` is not touched.
    - "The most pairs are other" and "each way once" are two demands, and with unequal numbers of pieces they pick different ways: told 120, pieces 200 and 400 give 60 and 60 against 40 and 80.
    - Only start pieces are counted; made things change the count, and H-all does not stop after round 1. [Mine: the identity is Σᵢ Σⱼ pᵢpⱼ = (same) − (other), which I checked by hand.]
  - *Ellis has taken this in (`07ef0879d`):* "each way once" is now listed in its text as a second supplied line, a measure, not H-all. Run 74 does not give it either, since no law moves ways about. `mean_is_least` holds for any identities linear in the gaps. So the least gap rests on two supplied lines: H-pieces and "each way once".
  - **Pieces as ring signs** (Ellis run 82, `f13d89c07`, `closure/rings/`; replay here: 9 checks, `G9.obl` 4 judgments, each refused when turned round, `netrings.log`, `sheets.log`, `weigh.log`, `Rings.lean` on run 81's file as logged):
    - The pieces *can* be ring signs: the sign is no name (`no_name`), two rings are unrelated over all picks (`two_rings`), so counts of ring signs meet run 81's theorem (`ring_gaps_are_least`). That a gap *is* such a count is not shown.
    - **The find:** H-all makes both twins [p, q] and [q, p], so every ring is as often plus as minus (`all_is_even`), and the whole has no bend. A bend is there only for one who holds one twin of each two. So the line becomes "each pick of twins once". A pick is made of things but is not a thing, so this stays a measure, supplied.
    - With each ring once, the count's squared sum is not exactly least: 1.18 to 1.23 times the least squared gaps (`weigh.lean`).
  - **[Mine] This joins the two open measure questions into one.** 14a asks which class of things an experience reads. Run 82 says a bend exists only for a reader who holds one twin of each pair. The sign is a fact only where held things add up to nothing (step 286), and a value is read from the cross parents (step 244). Ellis's next question, whether a thing's own past is a pick of twins, is the test. A thing's past holds [p, q] without [q, p] wherever only one went into it. If the past is a pick, the same reading class, a thing's past, would give both the measure (step 318: even by depth) and a bend.
    - *First count* (`closure/twins_in_past.py`, exact on two linked pairs; a sample of 3,000 for round 3): in the pasts of things of rounds 1 and 2, no made thing has its twin there. For things of round 3, 13,325 made things in their pasts lack their twin and 980 have it, so 7 % have it. Per thing the share with twin present runs from 0 to 0.5. So a thing's past is nearly, but not exactly, a pick at these depths. Round 4 (about 3.6 million things) would not fit in memory as written here.
    - *Deeper, by lot* (`closure/twins_deep.py`, fixed seed; rounds 4 and 5 drawn as pairs of others, as described in its header): the share of made things in a past whose twin is also there is 7.2 % at round 3, 15.3 % at round 4 and 22.8 % at round 5 (medians per thing 0, 0.18 and 0.22). **So a thing's past moves away from a pick as it grows deeper, not toward one.** The twin pairs in it cancel (`all_is_even`), so the part that can carry a bend shrinks from 93 % to 77 % by round 5. Where it levels off was not known to me. [Mine; exact rounds 1 to 3, sampled rounds 4 and 5.]
    - **Corrected by Pusey's step 326** (`2856d4be2`; rechecked here: `TwinShare.lean` 6 and `Counts.lean` 7 theorems, axioms as logged; `TwinScan.py` and `CountsScan.py` as logged, which need `LineScan.py` and `BehindScan.py` beside them; `79a_one_pair_with_shadow.obl` 28 judgments, each refused when flipped alone). *My "moves away from a pick" held only for the first rounds.* Worked out from above for two linked pairs, the twin share rises to 0.29 at depth 9 and then falls: 0.03 at depth 20, and below 0.01 at 724 of the 800 depths from 20 to 819. It comes back in short spells near depths 27, 50, 95, 183, 359 and 709, up to 0.27 at most. The reason is on paper: at depth n there is at most one depth j where places and things are about as many, and there the share is u²/(u + x), which is always below one half and at most 0.266 (`below_half`, `small_x`, `large_x`). Between the spells nearly every second made thing closes a ring (0.47 per made thing at depth 20). **So a past by depth has even shares (step 318) and, at most depths, nearly one twin of each, with many rings. No single class is ruled out from giving both the measure and what a bend needs.** Not yet counted: how large a bend is, and whether these are rings round a link of Ellis's net. That an experience goes by depth is still supplied.
    - **How large a bend is** (Pusey, step 330, `951ee8399`; rechecked here: `Bend.lean` 14 theorems, axioms as logged; `BendScan.py` as logged, with `LineScan.py` and `BehindScan.py` beside it; `81a_turn_one_link.obl` 20 judgments, each refused when flipped alone).
      - Putting [d, c] for [c, d] throughout a thing gives a thing of the same depth and meaning, and turns the sign of just that link (`turn_turn`, `link_stays`). So over all things of one depth the mean bend at every link is exactly 0 (`even_out`).
      - In one thing's past, the bend at a link is about the square root of the number N of rings round it, since rings are unrelated (`two_rings`). By lot at depth 13: 23.2 rings and a bend of 4.84, against 23.3 and 4.82 worked out.
      - N follows from the depth: for two linked pairs about 860 rings round a link at depth 20, and 10^21 at depth 50. It does not die out: on all five starts there is at least one ring round a link on average at every depth from 22 to 200.
      - So the number of pieces in a bend is given by the depth, and no longer supplied. That answers run 82's open point (d). In parts of N the bend is 1/√N: the weak news that run 81 needs.

**[Mine, corrected after Lincoln's `which-class` and Ellis run 83] What this does to the supplied list for hard problem 3.**
- **Two readers, kept apart.** A reader that counts a depth class (14a) and a reader that reads its own past (step 318) are never the same: a thing's twin is as deep and as large as the thing, and is not in its past (Lincoln, `AuditClock.no_past_is_a_class`, `1be199755`; `new/which-class/replay.sh` ALL PASS here). Step 318's even shares are for the second: readers are the things of one depth, each counted once, and each reads its own past.
- **"Each pick once" is "each thing once".** Among the things of one depth and meaning that have the same meanings j steps down, each choice of signs there is had equally often (Ellis run 83, `Past.each_pick_as_often`, `3172e105c`; `closure/twins/replay.sh` 12 checks here, `Past.lean` on run 81's file as logged, `G10.obl` 6 judgments). So run 82's weight on picks and the weight "each thing of one depth once" are one line. The theorem is for one layer at a time. A past is a pick by layers (`Past.past_is_a_pick`: all but the lowest 12 layers at depth 1,000). By number, the twin share swings, about 0 to 27 %, and does not go to 0 or 1.
- **The number of pieces from depth needs a condition.** Step 330's √N rests on the rings being unrelated (`two_rings`). Ellis (run 83, `many.lean`) finds that rings mixed from copies all over one past are tied: the mean comes out at 0.326 of what is told, in place of 0.2, with 160,000 rings. Taking each ring in one nearer thing gives 0.202 with 4,096. That condition is supplied.
- **Neighbouring links cannot be turned alone.** All 384 (and 576) links lie in a closed set of rings, where none turns alone (Ellis, `Rings.not_alone`). So Lincoln's condition (`AuditPieces.exactly`) fails there, and "most pairs other" and "least squared gaps" can differ on shared rings.
- **What a reading with a bend must give up** (Lincoln, `new/twins/`, `316ba9d13`; replay ALL PASS here: `Twins.lean` 7 and `AuditTwins.lean` 7 theorems, standard axioms; `Ring.obl` 6 judgments, each refused when turned over).
  - If whether [u, v] is held depends only on what the two mean, the same for any two others, then both twins of all are held (`Twins.by_meaning_all_twins`), and the reading is all that can be made (`AuditTwins.by_meaning_it_is_all`). So a reading by meanings only that names nothing is everything, and flat.
  - To be a part, or to hold a ring with a sign, a reading must go by how things were made, or must not treat any two others alike. So the reading "each thing reads its own past" gives up "what they mean only" for the reading, not for the law. That is no breach of Billy's hypothesis, but it is a price, and there is no bend without it.
  - Being closed under parts does not force twins: a reading closed under parts can hold one of each two twins and leave no two others out (`Twins.a_pick`). Pusey's thread is such a reading, and it has no ring. (I had asked whether bends need a reader not closed under parts. That conjecture goes.)
  - "An experience reads its own past" can be found wrong by what is read: a past has one thing that all the rest went into (`AuditTwins.not_a_past`). If acts go by depth, size or step 302's level, no record of such a world is the past of a thing of two acts or more (`AuditTwins.no_past_goes_by_a_clock`). If a world need only be lawful, each past is the whole of some lawful world (`Twins.a_past_is_a_world`).
  - "The whole has no bend" rests on [p, q] and [q, p] being two acts (step 132). If each two are compared once, the whole has one sign for each ring, and which one is who goes first, which is put in (`AuditTwins.the_choice_is_free`).
- **Pusey, step 334: each way once follows from counting by depth; equal pieces on the cut net does not** (landed at `c42de4c7e`, with the correction below; rechecked here: `EachWay.lean` 3 theorems, axioms as logged; `EachWayScan.py` as logged, with `LineScan.py` and `BehindScan.py` beside it; `s334_each_way.obl` 16 and `s330_turn_one_link.obl` 20 judgments, each refused when flipped alone).
  - Counting each thing of one depth once, all ways to give the signs of links of one depth come up in the same number of things, also with something told (`EachWay.each_way_once`, `told_too`; seen in full on 354 link sets and all 3,568 things of round 3). So the mean over the things is the mean over the ways in `Ways.mean_is_least`. Links of different depths are not covered.
  - Withdrawn by Pusey: "as many pieces for each link in the limit". On the cut net an edge link has rings of four and a face link rings of six. One past holds far more rings of six: for two linked pairs, 51 for each ring of four at depth 20, 3,694 at depth 35, about 10^11 at depth 50.
  - So with each ring one piece, H-pieces fails on the cut net. With unequal numbers of pieces N, the mean of the ways has the least sum of gap²/N, not of gap², and the face links take nearly all of the bend. Pusey does not see that this is the law of lengths. One way out, counting a gap in units of its own root mean square, would be a new line.
- **Ellis run 84: no act counts twice gives the least gap exactly** (`7ccf4f7d4`, `closure/reader/`; replay here: 11 checks, `Reader.lean` 11 theorems on the files of runs 81 and 83, axioms as logged; `G11.obl` 9 judgments, each refused when turned round).
  - "Nearest reader" can be defined from the things: in one past each ring has just one (`Reader.one_nearest`). But counting each ring once for it gives the same wrong 0.326, and 7 of 8 rings of four have the top itself as nearest reader (`mostly_top`). So Ellis's proposal is refuted as first put.
  - If no two rings share an act, a count over the things of one depth, each once, is run 81's count over all ways, exactly, for anything asked of the gaps (`acts_once_are_ways`). On real pasts it gives 0.999 of the least-squares part, against 1.77 for "each ring once". Ellis takes "no act twice" from run 80's `counts_add_iff`. So "a ring lies in one nearer thing" leaves the supplied list; that `counts_add_iff` is what adding means for a gap is Ellis's reading.
  - A reader can tell anew just as many ring signs as its two makers' pasts have free meanings in common, never more than the rank (`new_at_reader`, `few_new`). So nearness comes out: 88 % of the 4,092 free signs are told within 5 of 12 steps.
  - For orders the layers combine (`orders_free`); for signs they do not, since a thing and its two makers are tied by the order of that act (`own_ring`). No act reads a ring (`no_ring_closes`).
  - Open, from Ellis: on the net, rings of two different gaps do share acts, and then only `two_gaps` holds, not the exact theorem.
  - **Step 334's four-and-six problem is answered inside run 84** (`05ccc92f8`, reader tree `b4c246a95`; replay here: 11 checks, with `kinds.log` and `edgeface.log`, `Reader.lean` 13 theorems as logged). Unequal weight does harm: with 51 rings of six for each ring of four, the rule gives 1.35 to 1.51 times the least squared gaps, 99 % of it on face links (`edgeface.lean`). But if no act counts twice, a link has at most as many rings as there are copies of each act, for any length of ring (`Reader.at_most_copies`), and that many can be had (`copies_give`). On real pasts with 69 copies, rings of six to rings of four are 3,849 to 1 as sets, but 0.97 to 1 if no act counts twice. So no gap needs to be measured in units of its own root mean square, and no new line is needed beyond Ellis's reading of `counts_add_iff`.
  - **No excess stays; the rings fix an open number** (Ellis, corrected at `813bb5e47`; reader and rings replays pass here). The 1.18 to 1.23 is the ring rule measured by the plain sum of squared gaps. The ring rule counts a shared edge ring half for each link and a face link by length × gap, so a face link counts 4 times an edge link in squared gaps. By its own price the ring rule is exactly the least (`mean_is_least`, `acts_once_are_ways`). Run 75 had left the weight of face against edge free and tried a quarter, one and four, with the same verdict each time (`closure/least-gap/weights.log`: price after two cuts 1.50, 1.45 and 1.34). So the rings fix a number that was open: four to one. Not rerun: run 79's near rule (1.06 to 1.12 times the least), which was fitted for the plain sum.
- **Pusey, step 342: step 330's rings are not tied, and the open question is positions** (landed with steps 338 and 346 at `f2b63082d`; rechecked here: `Alike.lean` 18 theorems, axioms as logged; `AlikeScan.py`, `PlaceScan.py` and `TiedScan.py` as logged, with `LineScan.py` and `BehindScan.py` beside them; `s338_makers_alike.obl` and `s342_same_place.obl`, 16 judgments each, each refused when flipped alone).
  - Run 83's tied rings let any copy of a link stand in a ring ([p, q] then [q2, r], with q2 of the same meaning). Step 330's rings have each link meet the next in the same thing. In run 83's own test (told u + 2v = t) the second kind gives 0.208, 0.212 and 0.206 at 5, 8 and 10 things per place, against 0.362 to 0.339 for the first; least squares is 0.2. So "a ring lies in one nearer thing" is not needed for step 330's rings.
  - Links of one depth never stand inside one another (`same_layer`, Lean), so step 338's tie does not come up within a layer.
  - **The lack made plain:** "round a link" as "other to both ends" hangs on the meanings of the two ends alone. So all links whose ends have the same two meanings have the same rings and one bend: 60 such pairs for two linked pairs. A past has no places with a position. Pusey's question, which I take as the central open question for geometry: what in a past can give two things of one meaning different places?
  - *First numbers on positions* (Pusey, scratch, would be step 346; two linked pairs, links of depth 4 between the 3,568 things of depth 3):
    - How a thing was made, as a label (which start items lie below it), splits the things of one meaning into 3 to 9 classes, 72 in all. But step 330's rings ask only whether things are other, which hangs on the meaning, so no class gets rings of its own. A label that no act reads gives no place.
    - What gives a place is whom a thing has been joined with. Take "round a link" as joined to both ends by an act in this past. Then each link has its own rings: for two links whose ends have the same two meanings, the mean product of their bends over the mean square is about 0 (0.01, −0.03, 0.00, −0.02 at depths 23 to 26), against 1 with "other". The bend is again about the root of the number of rings.
    - It holds only for a band of depths: below 23 nearly no link has a ring of its own; from 27 nearly all that can be joined is joined, links share their rings again (0.60), and then the twins cancel.
    - What is missing is distance. From depth 23 on, every two things are within two steps of joining. So these are places, but nothing is far. Pusey suggests for Ellis: a cut is an act, so "next to" could be "joined", and the lack is then not position but far.
- **Pusey, step 338: "each way once" needs no depth and no class** (landed and rechecked, see step 342 above). Give things any weight that is the same after a link [c, d] is turned to [d, c]. For any links, of any depths, none inside another, all ways to give the signs then have the same weight (`Alike.each_way`). Depth, size and every count that treats the two makers alike is such a weight (`same_count`). It fails, as it should, for a count that asks who came first (92 of 100 sets uneven) and for links inside one another (all 293,012 uneven). So "each way once" says only that the measure does not ask the order of two makers, and that order is what the sign says. The class question is for the even shares alone. Two rings are free of each other only if no link of one stands inside a link of the other; run 82's `two_rings` takes the links as free.
- **What "in step" gives a reader, and why it is no better than the weight on readers** (Lincoln, `new/sure-of/`, `304dcd9e0`; replay ALL PASS here with Mathlib: `Sure` 5, `SureOnce` 8, `AuditSure` 7, `Start` 1 theorems, standard axioms; `mathlib/OnceRound.lean` 4 main theorems as logged; `Sure.obl` 6 judgments, each refused when turned over. `Start.lean`, `OnceRound.lean` and `shares.py` were not seen by Lincoln's audit agent. I compiled both Lean files, read `Start.all_went_in`, and recounted one number of `shares.py` by my own code: four in a row, up to depth 2, 8 of 58 things have every start item below them).
  - "z is sure of an act" means: in every lawful world, whenever z is there, the act has been done. With no rule on the order a thing is sure of its own past only (`Sure.sure_of_its_past`). By a clock f it is sure of all that is earlier by f (`sure_by_a_clock`); in step, of all that is less deep. So the own-past reader and the depth-class reader are one reader under two rules.
  - In step, every thing of depth n is sure of the same. So with step 162, *if* a reader knows that the acts go in step, every thing but finitely many has a nearly even share in linked nets, not only on average.
  - **Corrected by Lincoln (`4130f6902`, `Inside.lean` 6 and `AuditInside.lean` 6 theorems; replay ALL PASS here).** I had written that a line no record can break was traded for one a record can break. A whole record can break "in step", but no thing in the world holds a whole record. From what a thing holds, "in step" can never be found wrong (`Inside.in_step_never`; for any clock, `no_clock_found_wrong`), since what breaks it is something not yet made. It can never be found right (`Inside.both_ways`). It cannot even be made unlikely (`AuditInside.same_things_either_way`), while the weight on readers can be. So from inside, the trade goes the wrong way. In the table of hard problem 3, "in step" belongs with the lines no reader can test, and the weight on readers is still the better of the two.
  - One rule can be found wrong from inside: "each two once", by a thing with twins behind it, and by no other (`AuditInside.once_just_twins`). In general a rule is found wrong from inside just if some thing that can be made is there in no world that keeps it.
  - Price: "only those two", "what they mean only", and a reader that knows the laws. It must also know the start (`AuditSure.sure_without_the_start`); without that, the claim holds for the things into which every start item that there is went (`AuditInside.all_there_went_in`, which says more than `Start.all_went_in`; four in a row: 99.99 in 100 of things up to depth 6).
  - Each two once, in step: the shares go to even as well (`Rounds.once_even_out`, Mathlib). All readers agree on the sign of every ring (`one_bend_for_all`), but "each way once" no longer comes from "each thing once" (`no_turn_stays`).
  - For the geometry nothing falls: a reader that counts all it is sure of alike sees no bend, while its own past still has one (`AuditSure.one_thing_two_readings`). Not every thing has a ring (`not_every_thing_has_a_ring`), so "each thing of one depth once" stays for the bend.
- **Places need room in the start; distance is the number of joining acts** (Ellis run 85, `1ffa33aad`, `closure/place/`; replay here: 11 checks, `Place.lean` 9 theorems on the files of runs 81 and 83, axioms as logged; `G12.obl` 5 judgments, each refused when turned round).
  - Nothing in a past gives two things of one meaning two places: no act tells them apart (`Place.no_act_tells`), and "who has both behind it" has no row in it (`readers_no_row`). "Made from the same cut" fails Pusey's test: in the whole, any two made things are at most 3 such steps apart (`whole_is_small`), and in one past, above the lowest layers, nothing is made from the same thing (`past_is_a_pick`).
  - So a place is what a thing means, and the start must have room. A plain net has no more places than the start has things (run 65); two linked pairs have 4, which is why step 342 finds 60 end pairs with one bend. If the start is a net of points with one thing for each link, each made thing is a way between two points and means its two ends (`two_ends`).
  - Far is the least number of joining acts, plus one (`far`; that so many are enough is by hand). It is not the number of cuts, which form a tree. With 15 meanings nothing can be far, so step 346's missing distance is missing room.
  - With room, place and bend are both there (`rows.lean`: a row at depth 12, things 4.4 links long, a past of 41 links each way, 0.5 % with the twin there).
  - **Bad news, and a correction of runs 83 and 84 and of step 330's "N from depth":** in three directions, depth brings no pieces to a place: each start link is used about 1.2 times at depths 8 to 14 (a row: 4.8 to 36.8). "N comes from the depth" holds only without room. With room, pieces come with size: about 4b² within b links, an area. So news is weak only for large regions, and run 81's rough 10^122 pieces for each smallest gap under Einstein's law are not met.
  - So my earlier line, "the number of pieces in a bend is given by the depth, and no longer supplied", holds only for a start without room. With room, it fails.
  - *The cut nets' own kind of start confirms it* (Ellis, `fc7118af5`, place tree `862ac8b95`; replay here 11 checks with `sets.log`): with one start thing for each place and things as sets, in three directions each start thing is used 1.0 to 1.1 times at depths 4 to 10, and within 2, 4, 8 and 16 steps at depth 10 there are 12, 45, 171 and 525 uses: about 3b² in place of 4b². (Drawn from a finite pool, so nearly even, not exactly.)
  - *The least region for 1 %, by hand* (Ellis): two answers. The mean of all ways is off by about 0.1/N, so N about 10 and b about 2 to 3 links. One past strays by about 1/√N, so N about 10,000 and b about 50 to 100 links. Which counts depends on 14a: whether an experience reads one past or the mean.
  - *Ellis accepts Pusey's limit and narrows run 85* (`5f7378763`; place, twins and reader replays pass here, with `closed.log`): on closed grids in three directions each start link used is used 3.2, 12, 48 and 193 times at depths 8 to 14 with 81 start things, and 1.2, 1.5, 2.8, 10 and 41 times at depths 8 to 16 with 1,536. So from about log₂ of the start size each round doubles it. "One piece for each place" holds for a start without end, or while the past is small beside the start.
  - *By hand (Ellis):* run 81's 10^122 pieces need about 10^183 smallest cells in the seen space, so about 10^305 steps, a depth of about 1,000 rounds. A closed start can give that; a start without end cannot. The cost claimed with it: a deep past in a closed start holds both twins in its lowest layers, which have no bend (run 83), so a bend would have a place only to within a "grain", the length of a thing in the layers above. **Withdrawn: Ellis run 86 refutes the grain** (`86aba989e`, `closure/grain/`; replay here: 8 checks, `Grain.lean` on the files of runs 81 and 83 as logged, `G13.obl` 5 judgments, each refused when turned round). True in the lead: the lowest layers lose all bend (`Grain.both_cancel`, `left_over`), by a sharp law checked at depths 12 and 16 (drawn 89.5, 13.5, 85.3 and 15.4 %, against 89.9, 13.7, 85.0 and 15.2 % by the law). False in it: the usual length of a thing is not the size of its place, since a thing means its two ends. Long ways with near ends exist at every depth (`small_again`), and no distance has more things than the shortest (`shortest_has_most`). In the layers without twins, things with ends one link apart keep 93 to 103 % of their bend. So a bend can have a place as fine as one link of the start. (Narrowed by Ellis at `acd09d2f7`, after Pusey's step 350: on run 85's start of links between points, a ring round a link stands at a point, so "one link" there is a distance of two points; "no grain" is shown for that start, not for the cut nets. Ellis proposes the cut nets' own start, one start thing per place, as a start with room where a ring goes round a link; how many pieces a deep past gives each such ring is open.) Ellis also notes, and so do I, that the 27 to 32 micrometres one gets from the usual length with Planck units is no smallest size and no prediction.
  - *Pusey's addition (reported, to go into steps 330 and 346, waiting for Billy):* drawn on closed nets of points in three directions (81, 375, 1,536 and 3,000 start things), each start link is used 1.04 to 1.18 times while the past is small beside the start, which agrees with run 85. But with finitely many start things it ends: a thing of depth n has 2^n start places behind it, and once that exceeds the number of start things, each is used twice as much with each step (side 3: 1.15, 1.49, 3.4, 12.6 and 51 times at depths 4 to 12; side 8: 2.9 at depth 12). So depth brings pieces again from about log₂ of the number of start things, a small depth even for a very large start. Whether a typical past is small beside the start, and so whether run 81's 10^122 can be met, turns on which depth is typical: the class question again.
- **So for the measure and the geometry together, still supplied:** who counts as a reader and how much each (the things of one depth, each once); what each reads (its own past); the clock (depth); at which moments one looks (Lincoln's list); that a gap is a count of ring signs (H-pieces); and a start with room (Ellis run 85). Enough pieces for weak news at the smallest gaps is not met (run 85). "Next to" is taken as "other", and these rings are not yet those of Ellis's cut net.
- **Whether a record can refute "experience counts by depth":** no, and not even the whole run settles it, since it is a weight on readers, not a fact about what happens. But it can be made as unlikely as one likes, given the weight: with x and y, each thing once, one reader in about 3.2 million has a start item as a maker when counted by depth up to 6, against 62.5 in 100 by size up to 60 (Lincoln). And by size the share of even-size things swings by a quarter or more at each step, for ever, in every such net (`AuditClock.by_size_swings`). That proves step 318's "no" for size.
  - *My reading of Ellis's question 1 [Mine]:* "all ways, each once" is not H-all. H-all is about which pairs of things get compared. Counting each way of settling once is a weight on ways, that is a measure, and the handoff forbids supplying one. So H-pieces is a new line, of the same kind as 14a's question of which class is counted. Unless the ways are shown to be the runs that H-all allows, counted as things, it stays supplied.

## 16. The midnight foundation, restored (Jan 1, later; Billy's lane 9 of NEXT-TEN-RESTORED-FRONTIERS)

The full report is `closure/midnight/MIDNIGHT-FOUNDATION.md`, with its own replay (ALL PASS here: 22 Lean theorems, 29 native
judgments, exhaustive logs, plates and page). In short, one theorem, Force on a shared link, joins the midnight direction
result (strict containment of forced-question sets), sovereignty, message against shared link, permissible-action covers and
the recursive causal game of sends:
- Force is the foundation: F15 is F16 read at every value, and Force at one value is not a function of F15.
- In agreement the shared link's end is forced whatever the order: it is the least fixed point of the send operator, the
  greatest jointly feasible set of local continuations. The next act is not forced (1,888 of 2,401 runtime pairs have two or
  more productive first sends), and without a common case the order changes the end.
- Lawful selection is a cover; from the own past, with no order rule known, it needs one more than the least number of
  questions that, with what has crossed, settle all it forces (a rank for parities; (forced, not yet exchanged) + 1 for the runtime), so the own-past and global readers part at the first
  move. Local play needs no added condition (corrected after the Lincoln session's audit, `new/midnight-audit/`). In the register world they part at depth 1 or 2 (Common_13's twin pair).
- Backreaction turns the direction round only through a non-affine (product) receiver.

This refines section 15's list: the next-act question is now priced exactly (labels), and the collection of acts and its end
are forced.

- **Step 260 rechecked here** (Maldacena, `two-uses/replay.sh --visual` all PASS: `TwoUses.lean` as logged, the scan,
  `84m_two_uses.obl` with 5 of 5 reversed judgments refused, plate, page and sums): two uses of x are bounded by a multiple of
  the turns, at most twice when x is used once on each side and at most four times when both uses are in one thing. Whether the
  act count itself bounds it stays open: no countermodel can be shown by degree or by flats.

### 16a. Which supplied lines can anyone inside the world find wrong (Lincoln, `new/caught-out/`, `6a0a24eb2`; replay ALL PASS here)

Evidence from inside is a thing with all that went into it, or several such things comparing notes. Then:
- What is missing never shows (`Caught.only_forbids_things`, `nothing_missing_shows`; with notes, `AuditCaught.notes_forbid_too`).
- Given room for all of it, only who may act with whom is left to catch (`AuditCaught.just_the_law`). H-all, "it goes on", each two compared, any clock and first come first served add nothing that could be caught (`Caught.none_of_these`, `nor_first_come`), and H-all is never found right either (`all_of_it_is_never_seen`).
- That law can be caught, even by one who does not know the start: nothing ever has behind it x with y, x with z, and x with [y, z] (`never_the_sum`). The acts behind a thing fit one comparison that adds up (`from_any_start`, `every_adding_net`). It is sharp: four in a row, ten deep, about 300 acts behind a thing, about 294 of which had to agree with the rest.

Lincoln's five sorts of supplied line, which I adopt for the supplied list of sections 15 and 16:
- *Some thing can find it wrong:* who may act with whom; who goes first, once a choice is given (by what is read, the own past).
- *Wrong, but it may take two that compare notes:* each two only once; that all things fit one start.
- *Right, never wrong:* both orders happen; this thing gets made.
- *Neither:* H-all; it goes on; every rule on the order that leaves all of it possible; one moment for all; makers first.
- *Not about which things there are:* the weight on readers (it can be made unlikely); when one looks; H-pieces; next to is other; how rings of four and six weigh; the identities of lengths; the sign read as an outcome.

For hard problem 2 (Lincoln's note, which I take): the act between silent things that step 256 found would be needed for the literal action would be seen if it ever left a thing, and it would break the one law that can be caught.

For the midnight link theorem (section 16): the room capability and the supports are of the last sort; the D7 tie-break for the next send is of the first ("who goes first, once a choice is given").

- **Pusey, step 350 (reported, waiting for Billy):** with run 85's start (points on a closed net, a start thing per link), a ring round a link with ends {a, b} and {b, c} stands at the point b (`AtPlace.ring_at_point`), and rings at two points share no act (`one_point`). There are many rings at each point, with free bends. But the bend then belongs to points, not links, so this start does not give run 81's gaps at links. The open question, for Ellis: a start with room where a ring goes round a link.
- **Pusey, first numbers for a start where rings go round links (scratch, would be step 354):** on the cut nets' start (the points of the cut-cube net, two other if next to each other; closed, 64 points), an edge link has 4 places round it and a face link 6, so two links at one point have different rings, unlike run 85's start. A made thing can mean one point ([[p, q], q] means p when p and q are next to each other), so places are meanings there too and get many things. With step 330's law, links of depth 3 get their first rings near depth 31 to 33 (about 25 over log₂ of the number of points). Weak spot, named by Pusey: it takes all things of one depth as held alike, while things that mean a single point have odd size and a deep past holds mostly things of even size (step 318's square law). That is the next test.

## 17. The symmetry law of selection (Jan 1, later; after Billy's "attack the frontier")

Full report: `closure/symmetry/SYMMETRY-LAW.md` (replay ALL PASS). It takes the one question every lane left open: which act
is enacted next when several are possible (the midnight question, first half; link theorem parts 7 and 8; D7's tie-break).
- **Law.** A law that singles out nothing can pick an act only if every symmetry of the present state keeps it
  (`Curie.selector_iff`, Lean). One kept act is forced (`forced_of_unique_fixed`). A law that makes a set at once makes a
  union of orbits (`set_law_invariant`). A supplied label needs at least as many values as the orbit of what it picks
  (`label_orbit_ge`). A random law gives equal weight within orbits, and one over n when there is one orbit
  (`one_orbit_uniform`); one always exists (`uniform_namefree`).
- **Counts.** Runtime, full symmetry (768 maps; corrected from 96 after the Lincoln session's audit): forced 1,136, several kept 0, none kept 1,184 of 2,320 agreeing states; all at once never refused; no
  order-dependent disagreement, so every law completes. Three bits: forced 26,292, several 6,048, none 4,104 of 36,444
  agreeing states; of 5,504 order-dependent disagreements, 2,464 have a kept end and 3,040 none, and a law that singles out
  nothing completes exactly at the first kind. There the least supplied name is log2 of the least end orbit, exactly (the
  bound is Lean; one end of a least orbit is enough in 3,040 of 3,040), and the coin's weights are fully forced in 2,256
  pairs (1/2, 1/3, 1/4, 1/6, 1/7).
- **The smallest tie is a forced fair coin** (A = {0}, B = {1, 2}; Lean `Tie.*`, native `S1_tie.obl`).
- **The bare frame (part 9):** a law that singles out nothing makes it in step, twins together (no ready act is ever kept;
  every round is a kept set). One act at a time needs exactly 1 supplied bit if the law may read the order of making, and
  exactly 2 if it may not; then, after the first act, the twin is forced (`Bare.only_twin_kept`). This is steps 22, 45 and
  26a's "one global bit" again.
- **Canon placed.** "Symmetry gives silence" (r3-asks 007; Foundations p. 3) is one of the four ways, forced only where no act
  is kept, no step is possible and nothing is supplied. D7's tie-break is the name and its seed the coin. Decision 3's
  "all of it" is the step. The trace rule's one half (step 26) and the fair coin are one principle.
- **Supplied, in Lincoln's sorts (16a), my reading:** the symmetries (premise S) are of the last sort; a supplied name is of
  the first ("who goes first, once a choice is given").
- **Independent native rebuild (Turok, reported, not pushed; waits for Billy):** `74-kept/Common_15_Kept.obl`, one model of
  the 5,504 order-dependent three-bit pairs, rebuilt from the report's premises with no shared code, the symmetries found as
  the permutations of the 8 cases that keep the 14 half-spaces. Every count of `sym_general.log` matches: full 2,464 kept /
  3,040 not / 3,040 not completing; linear 4,172 / 1,332 / 1,500 with the 168; label 3,040 of 3,040; one end orbit 2,256;
  least orbits 840 / 1,624 / 448 / 112 / 16. 18 judgments, including "completes iff kept" under the full group and its
  refutation under the linear maps. *Landed at `78f924697` and rechecked here:* 18 judgments satisfied, each refused when
  turned round alone; `gen17.py` rebuilds it byte for byte; in run_all; added to the symmetry report's controls.
- **Restored, not new in kind.** Steps 46 to 48 are the bare-frame instances (no kept actor; "the only invariant weighting
  is uniform"; invariant choices come in pairs), and step 24's turns that do not commute are the bare-frame form of the
  refused step. New: the general law, the step as a way out, the exact cost and weights, and the link counts.
- **Limits.** The symmetries are declared; with fewer, fewer ties (table in the report). Completion-iff-kept-end is shown
  for three bits with the full symmetry only (it fails in 168 pairs with 336 maps).

### 17a. Landed on this branch and rechecked here (steps 264, 350, 354, 358, 362)

- **Maldacena, step 264** (`81b81cf25`): `all-uses/replay.sh` PASS (native, plate and data byte for byte, sums);
  `checks/AllUsesScan.py` as logged; `checks/obl/85m_three_uses.obl`, 5 judgments, each refused when flipped alone.
- **Pusey, steps 350, 354, 358** (`7df551a8e`): `checks/AtPlace.lean` and `checks/BendNews.lean` compile as logged (Mathlib,
  no `sorryAx`); `BendNewsScan.py`, `RoomRingScan.py`, `RoundLinkScan.py` as logged; `s350_at_one_point.obl` 21 and
  `s354_round_a_link.obl` 25 judgments, each refused when flipped alone.
- **Pusey, step 362** (`f14c679ae`): `checks/NewtonScan.py` as logged. As its text says, the pull of a mass is put in as the
  work of the bend (Regge's form of Einstein's law), so Newton's law and the factor two follow from that premise on a flat
  net in four directions, to first order; the strength, the sign of time and waves are not derived. Weak gravity on such nets
  is known (Regge 1961; Roček and Williams), as the step says.

### 17b. The symmetry law, attacked and corrected; Lincoln's "who acts"; Ellis runs 87 and 88 (rechecked here)

- **Lincoln's attack** (`new/who-acts/`, pull request 14, head `b97c16225`; replay ALL PASS here, the two Mathlib files
  compiled as logged). Taken in full in `closure/symmetry/SYMMETRY-LAW.md`:
  - The runtime symmetries of the first version (96) were not the full symmetry of L: all 16 answer flips keep every rule
    (checked here on the generators over all 6,561 pairs). With all 768 maps: forced 1,136, several kept 0, none 1,184. So
    in the runtime a law that singles out nothing is unique wherever it exists.
  - P2 implies N, but under P2 each send is decided alone, so only "all of it" is left; the forced single act needs the
    weaker reading of decision 3.
  - Part 4's exact criterion is completion through kept sets (`NF`); "some end is kept" is necessary, and sufficient only in
    the full three-bit model. "Always enough" (part 5) is shown for three bits only.
  - D7's tie-break is a name fixed once for all states; Lincoln's `ChainRound.total` (Mathlib): |G| = the product of the
    alternatives at each act times the symmetry left, so one act at a time costs exactly log2 |G| bits. Part 9's 1 and 2
    bits are log2 2 and log2 4. A seed, once read, is a name.
  - The four ways hold for laws that read the present state (decision 4, P1); a kept history can break ties
    (`history_breaks`).
- **Lincoln, round 57 ("who acts", same pull request):** in the runtime, a law written in the constructions picks only a
  kept send (`Mirror.lone_is_forced`); a name must carry at least as many values as the alternatives (`AuditChain.at_least`,
  `no_use`); of the 1,232 agreeing pairs with incomparable sure sets, 704 forced, 528 need a name (sides named: 704, 432 a
  law's choice of side, 96 a name). x and y alone: the first act needs a name, none after it if the order of making is kept.
- **Ellis run 87** (`ba3d7ea47`; `closure/forced/` tree `86c9af5e7` after run 88's note; replay passes, 14 ok lines; Forced.lean
  as logged): round a ring there is one thing to tell, the bend (`Forced.one_thing_to_tell`), and before it closes nothing;
  a count round a link that answers to the link numbers at all is the bend to first order, and bends balance at each place;
  in three directions one law and one strength; in four, the laws alike at every place are Regge's for the 10 numbers of a
  metric and no others (counted exactly on the plain grid: 0, 1, 10, 81 for 2 to 5 directions). Put in, by Ellis's own
  list: one number per link, news adds, no place has a position, near (only links that share a cell), two-way. Ellis's own
  weakest points: "near" is not forced for acts (run 78); two-way is a reading; the count is on one pattern of cells; first
  order; no novelty claimed for smooth space.
- **Pusey, step 366** (pushed at `c35c79b93`; `checks/LawCountScan.py` as logged here): the same count, reached separately: linear laws for small
  changes of squared lengths that read one cell, are alike at each place, two-way, and blind to moving a point: 0, 1, 10
  (and 81 in decimals) for 2 to 5 directions; the ten are one to one with symmetric 4 x 4 tables S, and Regge's law is S
  the metric of the net. Two sessions, two programs, one count. [The agreement is mine to note; neither file rechecks the
  other.] Pusey has since rewritten 366 as a second check of run 87, citing it in its first lines; it adds the ten laws by
  hand in whole numbers (the one law of three directions laid into the ten families of flat slices), and takes from run 88
  that one sign of the metric is turned.
- **Ellis run 88** (`91e25e890`; `closure/time/` tree `d8fdd12bd`; replay passes, 11 checks, 0 not ok; Time.lean as logged):
  news never grows in the core (`Time.acts_never_grow`: a turn done twice is nothing, so a row of acts shuffles meanings, and
  on a finite register no reading grows); if each layer is settled by the ones before and news of each shape has a real
  beat, then all that is square to the order of making is of the opposite kind: one time, the rest space (`one_against_all`,
  `then_it_goes`); the exact beat of gravity on the grid; one metric for all news that reads lengths. Ellis's own weakest
  joint, which I share: the register grows at every layer, so "one and the same row of acts on a finite register" is not yet
  the situation of point 1.
- **Ellis run 88, part 2** (`c8c86a3da`, then `c0a8ceb21`, which only states the weakest point in the report; `closure/time/`
  replay 16 ok lines here, `Carried.lean` compiles as logged; `closure/forced/` 14 ok lines): for a finite start the joint
  closes. Things are made without end but meanings are not (`few_meanings`), so from some depth on nothing new is meant
  (`full`), small news stays small on all that is ever made, by any acts (`small_stays_small`), and a beat has size 1
  (`beat`, `nearly`). My suggested condition alone is not enough: news can be 0 on the whole old part and as large as one
  likes on a new thing (`new_is_free`). Ellis then listed as supplied a finite start, that the register fills, and that the
  number on a link is a reading of what its ends mean. *Withdrawn by Ellis in part 3 (below):* "a finite start, and full" is
  no longer a condition; the theorems of `Carried.lean` stand. Ellis
  opened arXiv 2612.04409 and 2612.04408 through a reader service: their two laws are a slice of run 87's ten, and the law
  of run 87 gives 2612.04408's wave speeds for tilted metrics within 0.02 (`tilt.log`). *Both abstracts opened here (arXiv,
  Jan 2):* 2612.04409, J. Washburn and E. Allahyarov, "Second-order flatness selects the Regge weight on the Kuhn lattice"
  (Dec 1, 2026): "Stationarity and gauge invariance of the quadratic action do not fix the weight. At each background they
  leave one further quadratic action besides Regge's, whose waves travel at a shifted speed. ... At second order, the
  displacement of a single vertex already removes this action." 2612.04408, same authors, "Birefringent gravitons in
  Lorentzian Regge calculus on the Kuhn lattice" (Dec 1, 2026): the first correction to the wave speed, of relative order
  (kλ)², for every direction and both polarizations. Only the abstracts were read here.
- **Ellis run 88, part 3** (`04faf6d0d`; `closure/time/` tree `c635e7765`, replay 18 ok lines here; `Shares.lean` and
  `Carried.lean` compile as logged; `readers.log`). Started from my remark that the symmetry law's forced weights bear on
  readers as shares. Let a layer be its shares of meanings, each layer made by itself: the next layer is an average of
  shuffles of the last, so all meanings that acts carry into each other come to equal shares (`settles`), and each class
  keeps the part it has from the starts (`part_kept`); the classes are those of the acts, and across classes the start
  decides. But then the number on a link stays the same under any act on both its ends (`even_forgets`): a full register
  has time and no space (in a row of 16, after 1,024 layers, 38 % of readers tell start 1 from 1 + k for every k from 2 to
  12). So "a finite start, and full" is withdrawn as a condition. What replaces it, stronger: with the number on a link a
  share of the readers, one layer adds no more news than its makers bring (`layer_news`), so after t layers all is at most
  (t + 1) e apart, a line and never a factor (`at_most_a_line`, `no_factor`), for any start, and new meanings are covered
  (`link_news`). Ellis's own open points: whether a layer of time is a depth or an act (with a layer as its own maker only
  "at most twice for each depth", `at_most_doubled`); "each beat the law allows can also happen" is now on the supplied
  list; how long room lasts in three directions is not counted. [The settling of shares is the forced-weights part of the
  symmetry law made dynamic: equal within classes, free across. Mine.]
- **Ellis run 88, part 4** (`3f7149028`; `closure/time/` tree `8d5105b6f`, replay 20 ok lines here; `Room.lean` compiles as
  logged). If a layer is a depth, the doubling cancels where an act touches nothing: the news of the next depth is at most
  (1 + 2K) times as large when no thing touches more than the part K of all things (`next_news`); K about doubles per depth
  (`next_touched`), so all factors stay below e^(2 reach) (`all_news`); and while 2^(t+1) k <= 1, with k the part of the starts
  one start touches, t depths make news at most e^2 times as large (`how_long`, `while_there_is_room`), the same stretch in
  which there is room (run 85). If a layer is an act, `at_most_a_line` as before. So the time result does not hang on which
  it is. Ellis's own limits: within the room stretch (about log2 of the start's size in depths) "no factor" means b^t <= 7.4,
  for example b under 1.004 for a start of 10^183 things, not b = 1 exactly; after the room is gone only "at most doubled"
  is left; "each beat the law allows can also happen" stays supplied. (My suggestion that a layer is a depth exactly where
  nothing is supplied is quoted there as mine and not checked.)
- **Maldacena, step 268** (`687cb209c`, `d5b7c0706`; rechecked here): `checks/OpenSweepScan.py` as logged (parts A, B, C, ALL OK);
  `checks/obl/86m_same_thing_made.obl`, 5 judgments, each refused when flipped alone; `open-sweep/replay.sh` PASS (native,
  plate and data byte for byte, sums). Four of its open lines settled by proof or count, one up to six answers, two open.
- **Maldacena, step 272** (`816b5203b`, `c8c03d7f8`; rechecked here: `checks/NoNamesScan.py` as logged; `87m_no_common_next.obl`,
  7 judgments, each refused when flipped alone; `no-names/replay.sh` PASS). Billy asked to test the symmetry law against hard
  problem 2 "rigorously". Verdict: right for the runtime (rebuilt with no shared code; the 768 maps are exactly the group of
  the rule-keeping generators; no state of the 6,561 has two kept sends, which I have now added), but not one common
  implementation in the register: two or more kept acts are the rule there, and three laws that single out nothing spend
  differently. One continuation comes from P2 + P + "it goes on" (all of it, in rounds). Taken into
  `closure/symmetry/SYMMETRY-LAW.md`, section 5.

## 18. The three hard problems, where each stands (Jan 2, after "keep going, all sessions on the three hard problems")

Every line points to a result rechecked here (sections 15 to 17b) or to the chain. What is mine to say is marked.

**1. Actual enactment (which acts happen, and in what order).**
- *Forced:* every act that can happen happens: decision 3, "all of it" (`CHAIN.md`, line 2493). A firing adds an item
  (step 83), so no order among firings is needed for what is made. When two things are compared is settled, "as soon as
  both are there"; between two things of which neither is part of the other, nothing fixes a before or after (step 176).
  So what is forced is the partial order of making, and no more. "In step" can never be found wrong, found right, or made
  unlikely from inside (the Lincoln session, `Inside`, section 15).
- *Given a present state (premise P, decision 4):* the symmetry law decides exactly when the next act is forced (one kept
  act), when a law must still choose (two or more kept), and when only a name, a coin with forced weights, or silence is left
  (`closure/symmetry/`, with the Lincoln and Maldacena audits). One act at a time costs log₂ |G| bits of name
  (`ChainRound.total`).
- *A shared count is forced, a shared moment is not* (step 176: `checks/Settled.lean`, `Now176.lean`, `Audit27.lean`; the
  Lincoln session re-proved it, with `depth_mir`, and did not publish the duplicate). Depth, the least count that puts each
  thing after its makers, is held by every thing and kept by every symmetry (`least_clock`); size is another count, and the
  two order some things the other way (`two_clocks`); there is no moment that all share. Decision 4 gives the law a present
  state, a world ("the law of what is performed reads the meanings (profiles) of the present state, not derivations",
  `CHAIN.md`, line 430). It gives no thing the present it stands in (`Inside`) and no present its successor (step 176).
  Where a successor is picked one act at a time, the symmetry law decides what is forced and what needs a name; under the
  step law there is nothing to pick, and the present is the depth (`so_rounds`, `no_sooner`, step 272). (Wording after the
  Lincoln session, Jan 2; it replaces my "the present itself is supplied".)

**2. One common implementation.**
- *Forced, given P2, P and "it goes on":* all of it, in rounds (step 272). "It goes on" is what decision 3's "all of it"
  says for an endless register [mine]. In the runtime, under its full symmetry, a law that singles out nothing is unique
  wherever it exists, on all 6,561 states (section 17b, step 272). In the register it is not: two or more kept acts are the
  rule, so the symmetry law alone gives no one implementation there (step 272).
- *The bill:* one use of x below the acts (240); two uses within 2 or 4 times (260); u uses within (13u + u²/4)(turns + 1);
  any program within turns × things (264); the factor 1 holds up to six answers (268).
- *Open:* the factor 1 beyond six answers (shown for all programs with paid turns on one side, step 276; 118 random
  comparings beyond six answers fit), its located core being where both sides pay (step 284: 34 of 62 random comparings with 7
  answers read within the bound, 28 not settled; no pure chain of one product per paid step, so a proof is not a pure chain); a
  bound linear in the acts for any number of uses (Maldacena).

**3. Measure and physical geometry.**
- *Measure, forced:* a weight that singles out nothing is equal within each orbit (`one_orbit_uniform`); shares of meanings
  settle, equal within the classes the acts join, and each class keeps the part it has from the starts (Ellis run 88,
  `settles`, `part_kept`); across classes the start decides by counting (step 58: the weights are the start's).
- *Geometry, forced on stated premises:* round a ring there is one thing to tell, the bend (run 87); in four directions the
  near, name-free, two-way linear laws are the ten metrics, Regge's law for each (run 87; Pusey's step 366, rechecked here, the
  same count by another program); if the law sees every direction, the next layer is settled, and every shape of news has a
  real beat, then one direction is time and the rest space; the last premise is equivalent to the conclusion
  (`one_against_all` with its converse `then_it_goes`), so the real beat carries the result, and it is supplied (Ellis lists
  it); news grows at most by a line, or by e² while there is room (run 88, parts 1 to 4); read by lengths, a mass at rest gives Newton's law and
  the factor two, with the pull as the work of the bend (362), which 366 forces up to the metric.
- *Supplied:* near (reduced to finite reach, run 88); four directions; the flat net; the strength; that each beat the law
  allows can happen; that the number on a link is a share of the readers of one depth, and that this share settles.
- *Leads:* only in four directions do the long-wave laws match the numbers of a metric one to one, 10 = 10 (run 87,
  `only_four`, on a count checked for 2 to 5 directions). Washburn and Allahyarov's second-order demand (the flat net stays a
  solution for any placement of its points, to second order) removes the one extra law they find; it may be what forces the
  table S of the ten to be the metric of the lengths. [mine] *Done by Pusey as step 370 (below), for all laws that are sums
  over cells, not only laws of areas.*
- *The strength* (wording agreed by Ellis and Lincoln, Jan 2): not free of the start. One equation ties it to the number
  of things in a given room, the growth, the curving and what an empty cell holds (Ellis, `friedmann`, fine cells, even
  growth; Pusey 382 and 386, reported). It is not chosen by it: with what an empty cell holds also open, one of the two
  stays free. In a plane and time, strength × number has no unit and the shape fixes it (known: Deser, Jackiw and
  't Hooft 1984; 't Hooft 1993).
- *What of a made thing pulls* (Pusey's question, Jan 2; Pusey takes it next): the register makes new things and uses
  nothing up, while the law of step 374 lets no weight be added. Settled in one reading only, Ellis's "a thing is a line"
  (`related/ELLIS-heavy.md`: an act of x on y makes the next item of y's line, so the count of lines stays; weight on lines),
  where "a line does not branch" is supplied, and step 374 may turn it into a consequence. Under "all of it" lines branch;
  the ways out named: a pick (needs a name, by the symmetry law), shares dividing a thing's weight among all made of it
  (Ellis, from run 88 part 3; test: does share times way stay?), weight on the newest item of each line only, or a
  link that pulls back at each act (Lincoln). *Lincoln ran Ellis's test* (one round, both orders, exact fractions, 2,000
  random nets; unpublished): dividing u's weight among everything made of it keeps the weight but breaks weight × way in
  1,170 nets; dividing it only among what is made with u first, [u, v] on u's own line, keeps both, in all nets and in
  general (the algebra checked by hand here). So shares work read as "a line branching into shares of itself", with no
  name, resting on "[a, b] goes on a's line with a's way". Pusey takes it from here. *Ellis's caution:* with every branch of
  u keeping u's way, weight times way is kept term by term for any shares, so the test shows sharing is consistent with the
  balance, not that acts can exchange motion. "A made thing keeps its first maker's way" is therefore on the supplied list;
  if bodies are to push each other by acts, it has to give, and the test is open again. *Pusey's step 390 (staged with 382 and 386, not
  pushed) decides it with exchange of motion:* what v makes of u goes by w(u) + d(u, v), d antisymmetric; weight × way stays
  for every d exactly when each thing acts in proportion to its weight (`acts_as_it_weighs`, `Shared.lean`); with alike
  weights that is each thing once, so the measure of steps 318 and 334 and the weight are one. The price: under "make all",
  what is made of one thing spreads like a cloud, and if those are its outcomes, gravity follows the mean, which Page and
  Geilker (1981) looked for and did not find (cited from memory); under "pick one", lines do not branch and something must
  pick. [mine: by the symmetry law, the pick is a name or a coin, and the coin's weights, forced equal within orbits, would
  be the weights that pull; passed to Lincoln to attack.] Ellis checked point (2) by hand: the change of weight × way is
  Σ p(u) s(v) d(u, v), zero for every antisymmetric d just when s is p over its sum. It also settles run 88's open case: a
  layer of time is made by itself, so `Room.while_there_is_room` is the theorem that counts, and the supplied line "makers
  from outside bring only small news" can go once 390 is out. *Taken back by Ellis after the general rule:* "each layer is made
  by itself" follows only when the part hangs on the actor alone; with a general t(u, v) it does not, and
  `Room.while_there_is_room` does not cover that case as it stands. So nothing comes off run 88's supplied list, and whether a
  layer is a depth or an act is open again in general. Ellis's lead, not proved: with parts that the news changes by at most
  e, one more layer adds at most a line again, no factor. Ellis keeps the price, gravity with the mean of what is made,
  beside the result: the same fork as hard problem 1, all of it with shares or one of it with a pick. *Lincoln corrects my
  inference* (Page and Geilker, Phys. Rev. Lett. 47, 979, 1981, citation confirmed): they rule out only one geometry following
  the mean over all branches. So the fork has three ways: make all with one geometry (ruled out); make all with each branch
  pulling only where it is (not ruled out; needs the news of a pull to keep to its branch, which step 374's "on its own
  link" or the own-past reader might give); or pick one, a name or a coin, with the coin's weights equal within orbits and,
  by 390, the weights that pull. Which of the last two holds is open. *Pusey has since corrected step 390 itself:* the rule
  in general is for parts t(u, v) that add up to one for each u: weight × way stays for every exchange exactly when
  p(u) t(u, v) = p(v) t(v, u), what v makes of u weighing as much as what u makes of v (`Shared.alike_both_ways`,
  `both_stay`); "s(v) = p(v) over the sum" is the case where the part hangs on the actor alone. Without exchange any parts
  will do (`Shared.no_exchange`, Lincoln's rule B, credited). So shares are consistent with acts that push, and "a made thing
  keeps its maker's way" need not be supplied; supplied in its place: one gets what the other gives (steps 230 to 262), and
  a thing also meets itself. Open between shares and weight on lines: the cloud. Pusey's reading on way two (not proved):
  under "all of it" siblings [y, x1] and [y, x2] meet and act on each other, so branches do not keep apart by themselves;
  a rule that siblings do not act reads how a thing was made, which decision 4 shuts out. So way two would cost decision 4
  where siblings meet, and way three a name or a coin; where siblings never meet, way two is free. Next for Pusey, after
  Lincoln's view: can the law itself keep siblings from meeting? *Lincoln's view:* direct siblings [y, x1] and [y, x2] are other
  exactly when x1 and x2 are (`Fork.not_claw_shows`), so they keep apart by meaning alone when the partners are silent, as
  on the square net of places, and meet in a start of links; but one step later [[y, x1], x2] and [[y, x2], x1] both mean
  y + x1 + x2, so the branches rejoin in meaning, and only a law that looks at the company (against P2) could stop that. So
  way two needs the pulls to keep to their links, not the branches to keep apart. *Proved by Pusey as step 394 (staged, not pushed):* always one of
  the two (`Branches.meet_or_rejoin`): other partners, the siblings meet; silent partners, they do not, and then each is
  other to the other's partner; and in the silent case the rejoined things have one meaning and one sign, so no lasting
  reading tells them apart, though as makings they are two (`Branches.same_sign`, wording after Lincoln; native
  `s394_two_branches.obl`, 8 judgments). Whether two branches can be far apart and still one turns on what a place is: one
  meaning is a fact about which start things went in (step 118), so with a start of places it is one set of places, and with
  places told apart from meanings one meaning may sit at two far places, the pull then told by the place (Lincoln).
- *Open:* why four directions (run 89 squeezed it for a start of links; run 90 shows our start is not one, so four is the
  least number in which lengths tell something of their own, not forced; step 378: 10 = 10 marks four and does not force
  it); what a mass is (step 374, landed); the strength, as above; what makes the first pair silent (Ellis, next).

**Since the map (Jan 2):**
- *Turok, joint-pauli* (`claude/turok-files` at `8ad5dc682`, merged here with `78f924697`; in run_all; hashes as sent: Pauli.lean `178228e3`, run.sh
  `71bff284`, Converse.lean `4ac686d5`). Built here on Lean 4.15 with Mathlib v4.15.0: exit 0; `pauli_hyps`,
  `pauli_converse`, `pairfold6`, `pairfold8` use standard axioms only; one linter warning in Converse.lean (an unused section
  variable). The lifts are signed shifts; equal action of UV and VU on every lift with x + y + z + w ≠ 0 gives
  B(z, x) = B(w, x) = B(z, y) = B(w, y).
- *Pusey, step 370* (pushed at `2460164af`; rechecked here: `checks/StrongScan.py exact` matches `StrongScan-exact.log`
  (the count modulo a prime, four directions, one sign turned: 5 solutions); `checks/StrongScan.py` matches its log in every
  line but one, the fitted powers of k of the four extra solutions, [3.0, 2.99, 2.99, 2.99] here against [3.0, 2.99, 2.98,
  3.0] in the log; those solutions are a basis of a four-dimensional space that the program does not fix, so the digits
  depend on the numerics (numpy 2.5.3 here); the claims, one law kept when the net is turned over, power 2.0 for it, about 3
  for the rest, all changing sign, are reproduced). *Found by the Maldacena session and confirmed here:* with one BLAS thread
  (OPENBLAS_NUM_THREADS=1, OMP_NUM_THREADS=1) `StrongScan.py` matches its log exactly, so the difference came from
  multithreaded sums; Pusey has also rounded those powers in the staged version. Its content: with every flat placement at rest to second order, of the ten
  first-order laws in four directions just one goes on, its metric that of the lengths times a number, and it is Regge's;
  four more solutions of third order change sign when the net is turned over. If it holds, the lead above (S forced to the
  metric of the lengths) is done, and the strength is what stays free.
  *Lincoln's attack on its joint (relayed to Pusey):* "every flat placement is at rest" is more than no names. No names
  gives the regular flat placement at rest (by Curie: a kept force at a point a symmetry turns round is zero,
  `kept_force_is_zero`, the symmetry law's part 1 for forces). The other flat placements at rest are Regge's
  vertex-translation symmetry (Roček and Williams 1981; Bahr and Dittrich 2009), a premise: the law reads bends, not
  lengths, where nothing is bent. A name-free law can still move a flat placement (`names_free_but_moves`, a chain of three
  springs; core Lean, unpublished). So it is an added, testable demand. Pusey took this in full (checked the example by hand), corrected step 370's
  text and the fourth demand of published step 366 (both go up together), and left the counts untouched. Run 87's premise 2
  ("No position ... (No names.)") carries the same label; passed to Ellis.

- *Ellis, run 89: why four directions* (`e6086dbce`; `closure/four/` tree `0867c2393`, replay 9 ok lines here, `Four.lean`
  11 theorems as logged, `G16.obl` 5 judgments each refused when flipped; notes only in `closure/forced/` `3502e99b4` and
  `closure/time/` `81872cda2`, both replays passing). Four is squeezed from two sides. From below: in three directions, where
  the law is still, nothing can be told (`Four.nothing_left`); in two there is no law. From above: two pasts whose start
  things do not touch are silent in all that is made of them (`silent`); in a start of links a past is a way of about c L²
  places, so two share c² L^(4 - d) places in d directions of space (`more`, `edge`, `less`). Together: waves, and ever more
  in common, hold for D = 4 and no other (`vise`). The hole, as Ellis states it: in a start of places (the cut nets' kind) a
  past is a bush, and the squeeze from above fails; so all hangs on "the start is made of links", and run 86 speaks against
  that. Ellis's own attack points: whether the core picks links or places; "at each size alike"; the chance is drawn for
  chance ways, not proved for pasts; that the order of making is one more direction. Run 87's premise 2 is relabelled after
  Lincoln's attack (more than no names). *Withdrawn for our world by Ellis in run 90 (below): the squeeze from above.*
- *Ellis, run 90: force the start* (`59ba30086`; `closure/start/` tree `e04aba46b`, replay 9 ok lines here, `Start.lean` as
  logged, `G17.obl` 8 judgments each refused when flipped; `closure/four/` `a63151b43`, a note at the top, replay passing).
  Two kinds of start and no third: every thing is a link with two ends, or something joins three sides (other to three that
  are silent to each other and told apart); checked on all linked nets of up to 8 items (`kinds.log`; in general Brown and
  Humphries 1986, not read). Links never join three sides (`two_sides`, `never_three`). A start that treats all pairs alike
  is made of links (`all_or_none`, `pairs_alike`, `nothing_singled_out`; my point of "no pair singled out", credited). Nature
  joins three sides: the three-photon test of runs 23 and 32 (a reading of an experiment, resting on how a laboratory reads
  the register, a fair sample, and the start as all that is supplied). So our start is not made of links, and run 89's
  squeeze from above does not hold for it. With one branch in a thousand start things, pasts meet in four directions of
  space 64 % of the time, against 14 % for links alone. What is left of four: the least number in which lengths tell
  something of their own, taken by the grounding rule "no more than needed"; weaker than forced. Ellis's own attack points:
  whether "no more than needed" is a fair use of the grounding rule; the draws; point 4 is a reading of an experiment. And:
  x and y alone are of the links kind, so F2's third line cannot give what three photons ask; something more is supplied or
  disclosed. [mine: in the symmetry law's terms, a start that joins three sides singles out pairs, so it carries a supplied
  distinction.]
- *Lincoln, the start fork* (`new/start-fork/`, pull request 15, head `318be64bb`; replay ALL PASS here). Nothing in the core
  picks the start, but what is made tells the two apart. From a start of links only ways between two points are made
  (`Fork.ways_stay_ways`). The square net of places has the six-thing pattern E6 at every place (`e6_at_every_place`; 121
  places tried). No start of links has E6, even with links that share both ends (`fork.py`, a complete search up to twelve
  points). By step 116, a start whose tree holds E6 makes every charged meaning that is not silent: 36 from six start things,
  against 21 for a row of six links. Silence shows as an act (`silence_shows`), so "the start is of links" can be found wrong
  by E6 and never shown right by a finite past. **The claw test does not work:** links that share both ends are silent to each
  other, so a start of links can join three sides, and by step 110 a claw start turns into a start of links with the same 12
  meanings. *Ellis's answer:* run 90's test has one more clause, "told apart by something that is made", which links
  sharing both ends fail (`Start.two_sides`, `like_links`, `never_three` allow two start things to be the same link); the
  told-apart claw and "holds E6 after some acts" pick the same nets in every linked net up to 8 items (`kinds.log`). So run
  90 stands, and E6 is a second, independent check.
- *Ellis, run 90 note* (`fa882bcca`; `closure/start/` tree `1564be761`, README and sums only): the premise that carries the
  distinction is line 1 of run 23's supplied list, "three bare pairs, and one item that joins them". The silence between
  the pairs comes with the set-up; the join is read from nature (the number 2.77). Neither comes out of the core, so the
  thing to force is the join as much as the silence.
- *Pusey, step 374: what a mass is* (pushed with 378 at `4ffc6e49f`; rechecked here: `checks/Mass.lean` compiles as logged,
  4 theorems; `checks/MassScan.py` as logged). Put in: a thing that goes by the way w in one
  beat pulls by one on the square of the link (w, 1), and on no other. Lean: news is balanced iff acts keep the number of
  things and the sum of their ways (`Mass.balanced_iff`); a law alike both ways and blind to moves of points answers only
  balanced news (`law_asks_it`); everything weighs the same (`one_weight`); an act between two places is balanced by a pull
  on their link just when what is given lies along it (`along_the_link`). Scan: 7 bodies as Einstein for weak fields to 1 in
  1,000 with 366's law. Pusey's own attack points: why a thing pulls on the square of its own link; bodies by hand; 366's
  fourth demand supplied; weak fields. Passed to Ellis, Lincoln and Maldacena. Next for Pusey: the strength.
  *Lincoln's attack and Pusey's answers (in 374's text now):* the source f u⊗u + h g is the name-free form, and h = 0 is
  chosen (credited); "by one" is the energy, so it matches the standard source N (1, w)(1, w) at all speeds, with
  m² = N² − P²; single things that go one link per beat are light-like and weigh nothing at rest, and two of them to and fro
  make a body at rest of weight 2, so mass is made from things without weight at rest; `one_weight` derives f constant from
  which acts there are (the acts are put in), and the sameness of the two masses comes from the law being alike both ways. A
  further check by Lincoln (f = 1 + b·w balances the sum of the pulls) was answered: the premise also balances the pulls
  along the links, and (e, −e) → (g, −g) then forces f(e) = f(−e), so `one_weight` holds as stated; Lincoln withdrew the
  point after checking by hand. All four of Lincoln's points on 374 are closed.
- *Pusey, step 378* (pushed at `4ffc6e49f`; rechecked here: `checks/StrongFive.py` as logged, 53 s; and `checks/StrongScan.py`,
  now rounded and pinned to one thread, matches its log exactly): at second order, five directions also leave just one
  law seen from afar, Regge's (of 81 first-order laws 17 go on; one goes as k², 16 as k⁴; zero below 4e-9, next 2e-3). So
  10 = 10 marks four directions and does not force them, as Ellis feared. Side result: moves of one point alone keep every
  law, in four and five directions; moves of two points tell them apart. StrongScan's four powers are now rounded to one
  decimal (goes up with the same push).
- *Maldacena, step 276* (`f9885cb4e`, merged as `aeeda67cb`, `.obl` row `d82ca3abd`; rechecked here: `checks/BillFrontierScan.py`
  as logged, `88m_one_side_paid.obl` 6 judgments each refused when flipped alone, `bill-frontier/replay.sh` PASS). When every
  paid turn is on one side, products ≤ paid + ⌊fixed/2⌋ ≤ turns: the factor 1 for that whole class at any number of answers
  (on paper; 400 programs checked, 147 exact). Beyond six answers, 118 random comparings each have a circuit within the
  turns (the circuits come from a SAT search not in the replay; the scan reruns each stored circuit on every input); two are
  unsettled. Barriers, cited: a factor-1 countermodel with two or more uses needs more products than answers, and none is
  certified above n (Çalık, Sönmez Turan and Peralta 2019); a rule-given family beating "products ≤ c·acts" with c > 3.1
  would beat Li and Yang's 3.1n − o(n) explicit circuit lower bound (STOC 2022). Still open: the factor 1 beyond six answers
  in general, and a linear bound for any number of uses.
- *Pusey, the strength, first result (scratch; planned as step 382, not staged):* in a plane and time with all links alike,
  the strength is a whole number of sixths of a turn for each thing (what is missing in all is 6 times the Euler number,
  Lean; 12 in a closed world like a ball); in space or four directions equal cells never close flat round a link (cos 1/3,
  cos 1/4), so "all links alike" gives no whole number there, and the strength must come from an average or a count of ways,
  or stays supplied. Both are classical outside (Gauss-Bonnet for equilateral triangulations; regular simplices do not fill
  space; point masses as cone deficits in a plane and time, Staruszkiewicz 1963, Deser, Jackiw and 't Hooft 1984; from
  memory, not opened here); no session here had them. A second result, negative (scratch): closed spaces of equal tetrahedra, each way
  counted once, are not flat and move away from flat with size (5.23 cells round a link at 300 cells, 5.64 at 2,400; flat is
  5.104), and a weight on the number of points that makes them flat grows with size too, so no strength comes out; the
  crumpled kind known for such sums. Pusey's next try: count acts with a before and an after (my pointer: causal dynamical
  triangulations, Ambjørn, Jurkiewicz and Loll, do this for the same reason; from memory). Pusey then read the two key papers; both abstracts opened here too:
  S. Jordan and R. Loll, "Causal Dynamical Triangulations without Preferred Foliation" (arXiv 1305.4582, 2013): histories
  keep their causal properties with no preferred foliation, and in 2+1 dimensions an extended de Sitter universe still
  emerges. J. Ambjørn, A. Görlich, J. Jurkiewicz and R. Loll, "The Nonperturbative Quantum de Sitter Universe" (arXiv
  0807.4481, 2008): a macroscopic de Sitter universe in four dimensions, with the effective action read from Monte Carlo
  data. Pusey's reading: "each way once, with a before and an after at each place" is the thing to count; it works in three
  directions in their runs, needing no common depth. *In four directions, most likely no, with slices and equal cells*
  (Pusey's reading of Figure 1 of Coumbe, Gizbert-Studnicki and Jurkiewicz, "Exploring the new phase transition of CDT",
  arXiv 1510.08672, JHEP 2016; and of Ambjørn et al., "New higher-order transition in causal dynamical triangulations",
  arXiv 1704.04373, Phys. Rev. D 2017; both abstracts opened here, the figure read by Pusey): each way once, both couplings
  at 0, lies left of every measured point and under both phase lines if they go on as drawn, that is in the phase that
  collapses in time; nobody measured there. Not tried in those papers: four directions without slices, and no bare space at
  all but only things, which is the Obelisk case.
- *Pusey, step 382 on the strength (reported, not pushed; waits for Billy):* `Strength.lean`, 8 results: on a closed surface of
  flat triangles of any lengths all bends together are 2 turns for a ball and 0 for a ring, so in a plane and time the
  strength is 2 turns over the number of things at rest; in space at a moment of rest it is length times bend over all
  links, over the number of things, a length for each thing (size over count): 5.18, 4.08 and 0.77 links for worlds of 5, 8
  and 120 points with one thing each. So a closed world has one number less to put in; it does not say our world is
  closed. Pusey's own attack points: the time part of Regge's law at rest taken as standard, not derived from 366 or 370;
  things at rest only; the energy per thing in the rough estimate is a choice. Known for smooth space: Gauss-Bonnet,
  Staruszkiewicz, Deser, Jackiw and 't Hooft, Sciama. *Step 386, the moving case (staged with 382, not pushed):* strength times count is 2 turns
  for a ball, 0 for a ring, plus what each cell lacks of half a turn (`strength_with_motion`); a ring with a thing in it
  cannot be at rest (`ring_must_move`); with even growth the lack is room times the rate of growth squared, so on a ring the
  strength is the growth squared over the number of things in a given room: Friedmann's law, known, and in space Ellis's
  `friedmann` read the other way round. Pusey asks to move "the strength" from free to "one equation with the count and the
  growth of the start"; asked of Lincoln and Ellis, not yet changed here. *Ellis agrees, with a change of wording:* "tied by
  one equation", not "fixed". It ties and does not choose (number, room and growth are data of the start); in a plane
  strength times number has no unit and the shape fixes it, but in space it is a length and the size comes in; in space the
  same equation has one more open number, what an empty cell holds (taken as nothing in `friedmann`, whose growth then
  always slows while nature's speeds up); and `friedmann`'s gap step is marked Standard, so fine cells and even growth only.
  Ellis's proposed line: "The strength: not free of the start. One equation ties it to the number of things in a given
  room, the growth, the curving and what an empty cell holds. It is not chosen by it." *Lincoln would not move the entry:*
  the sum rule is a fact of two space directions only (in three, bends sit on edges and no theorem adds them to a number
  fixed by the shape), and Friedmann ties two numbers and fixes neither, since the growth is put in; both results are known
  (Descartes and Gauss-Bonnet; Deser, Jackiw and 't Hooft, Ann. Phys. 1984; 't Hooft, Class. Quantum Grav. 1993;
  Friedmann). Lincoln's lead, not tried: if the register makes resting things without end, a closed plane-and-time start
  with a fixed strength cannot stay at rest, which would tie growth to "it goes on". **The map now reads, combining the two
  views:** see "The strength" under section 18's open list.
- *Turok, Common_16_Forced* (`1275fa7e5`, merged; rechecked here: 15 judgments satisfied, each refused when turned round
  alone, `gen18.py` rebuilds it byte for byte; in run_all): the midnight link theorem's part 6 in one native model, 19,970
  runs, with `Disagree` as the control. Named in `closure/midnight/MIDNIGHT-FOUNDATION.md`, section 8.
- *Pusey, steps 382 to 394 landed* (`e4b99169e`, on Billy's yes; rechecked here: `Strength.lean` 8, `Growing.lean` 5,
  `Shared.lean` 6 and `Branches.lean` 6 theorems compile as logged, no `sorryAx`; `StrengthScan.py`, `GrowingScan.py`,
  `SharedScan.py` and `CountScan.py` match their logs; `s394_two_branches.obl`, 8 judgments, each refused when flipped
  alone). The entries above marked "staged" or "reported" for 382, 386, 390 and 394 now stand as landed.
- *Pusey, steps 398 and 402 (reported, not pushed; wait for Billy):* 398: in a start with one start thing per place, what
  makes q out of p in one act means p + q and nothing else does, and it can be made just when p and q are next to each other
  (`Going.only_the_link`, core Lean, no axioms; native `s398_going.obl`, 9 judgments), so "a thing pulls on its own link"
  need not be put in; left supplied: a bend answers to how often a link acts. 402, for hard problem 1: in one thing's past
  nothing deep has two next things (`OnePast.two_next_two_places`; 2 cases among about 50,000), so for a reader of its own
  past the pick is who reads, with no name, coin or rule; but two who meet hold different next things of what they share
  (the same in 1 of 2,317 at depth 3, 0 of 437 at depth 4), so each thing once gives no shared world, and nature has one.
  Open: is "two who share a thing agree on what came of it" forced by anything in the register? (Pusey, next.)
  *Lincoln:* "the pick is who reads" moves the coin and does not remove it: which reader one is needs a weight on readers,
  which no record settles (round 52) and which the symmetry law makes equal within orbits of readers and free across them, so
  way two trades the name or coin for hard problem 3's measure, supplied. On agreement, no: the making does not read pasts,
  a rule that acts only on agreeing pasts reads how things were made (decision 4), and by 394 meaning cannot carry it; so
  agreement is supplied or a reading, and as a reading a register that makes all will find "one shared world" wrong
  (*corrected by Lincoln, Jan 2, 04:21 UTC:* only a reader of makings would; by meanings nothing is found wrong, see below). Against
  nature three ways remain: the register picks; disagreeing branches never meet (not built in); or something not yet in
  the register keeps them apart, the role decoherence plays. Lincoln names that third as the open item. On 398, a check:
  [[p, r], [r, q]] also means p + q, and on a net with triangles it is made.
  *Pusey, step 406 (staged with 398 and 402, not pushed):* agreement is not forced (`Agree.not_forced`; native
  `s406_two_who_meet.obl`, 6 judgments); to agree is that no thing in a past has two next things (Ellis's unbranching line);
  for any finite set holding each thing's first part, as many tips as start things exactly when it agrees (`Agree.agree_iff`),
  so "two who meet agree", "a line does not branch" and step 374's count half are one demand; such a world always has a next
  act (`Agree.goes_on`); shared-world readers are rare (none of 3,500 at depths 6 to 8). One line left to supply: "what counts
  is a past that agrees", with no name or coin. Open, Pusey's next: do step 390's shares come out if each shared world counts
  once?
  *Attacks on 406.* Lincoln: the line has two parts, and "each once" is a coin: a counting measure over agreeing pasts, equal
  within orbits, supplied across them (round 52); and make-all with agreeing pasts counted is way three rewritten, a fair coin
  over histories, so way two is no cheaper; the one unsupplied reason for the restriction is that it can be checked from
  inside (*withdrawn by Lincoln, Jan 2, 04:21 UTC:* "Disagreement shows in the record of makings (two next things of one thing),
  which no reader that compares can read (run 92). By meanings the same meanings come from a past that agrees ([[x, p], [p, q]]
  means x + q)." The same limit applies to Lincoln's round 55). Ellis: the weak spot is `Agree.goes_on`. If only tips act a world can die (from one pair, both lines at once give
  silent twins); counted exactly, 2 lines are 90% dead after 8 rounds and 3 lines 99% after 60, and more lines die later but
  keep dying; one line at a time never dies, but that is an order among acts, which hard problem 1 says nobody supplies. So
  either the past acts, or the world may die, or something orders the acts. "What counts is a past that agrees" is hard
  problem 1's pick made for all things at once (Ellis), which meets Lincoln's "way three rewritten" from the other side.
  390's shares come out, in Ellis's count, only if a line may also meet itself and those silent to it.
  *Pusey, step 410 (staged, not pushed):* 390's shares and 406's shared worlds go together. In one shared world each u is
  acted on by one s(u), and the sum of the ways stays exactly when s(s(u)) = u (`Tournament.mutual_iff`): two in, two out.
  Any mix of such worlds gives 390's rule (`any_mix`), so gravity does not fix the weight on the worlds; the tournament
  worlds s_k(u) = k - u, each once, give every pair 1/n (`even_shares`). Price: small mutual worlds stop.
  *Lincoln on "who reads?":* with round 52 (no record settles a weight on readers), `one_orbit_uniform`, round 54 (a reader
  is sure of its own past) and the checkable restriction, it comes down to one supplied item: a weight on readers across
  orbits. Steps 398 and 402 were amended after Lincoln: 398 names [[p, r], [r, q]] as a second maker of the link where p and
  q are next to each other; 402 moves the coin to which reader one is. Pusey took both attacks into 406 and 410, credited: "each
  agreeing past once" is now named as put in across orbits, a fair coin over whole histories, no cheaper than a pick;
  `goes_on` now holds only if a thing of the past may act; Ellis's death rates are rebuilt by sampling (`AgreeScan.py` part
  4, 4,000 worlds each: two lines 90 in 100 dead after eight rounds, three lines 99 after sixty), and the three-way choice
  stands in the text; a meeting with a silent one counts, as in the tournament, where a thing meets itself in about one
  world.
- *Turok, Common_17_Ring* (`5553573e4`, merged; rechecked here: 17 judgments satisfied, each refused when turned round alone,
  `gen19.py` rebuilds it byte for byte; in run_all): the sign form of Ellis run 87's "one thing to tell round a ring"
  (`one_sign_to_tell`), natively, over every ring of 3 to 8 places and every assignment of link signs in Z2 and Z3, with the
  orbits under name changes found by search. The orbit and the ring product cover each other; Z2 has exactly 2 orbits and Z3
  exactly 3; the open chain is one orbit, nothing to tell. The real-valued bend half of run 87 is not in it.
- *Ellis run 91, the first silence* (`6b9771959`, merged; rechecked here: 11 checks, `First.lean` 7 theorems as logged,
  `G18` 13 judgments; in run_all): the first silence costs nothing ([x, y] and [y, x] mean the same, `First.twins`), so silence
  was the wrong thing to look for. A world of links with five points can not read its own past (`is_its_meaning`,
  `no_reading`). One pair bears one reading (12 of 12 ways); a second made thing read always makes a branch (1,920 of 1,920;
  `two_readings`). So with one pair at the start (step 60) and three sides joined (run 90), at least two made things are read
  for how they were made; by step 59 that is one supply with "a larger start". Not got: that no order is favoured. Ellis on
  Pusey's open question: nothing in the register forces two who share a thing to agree on what came of it, since what came
  of a thing is how the next was made, which comparing never tells; agreement would need a reading both have. Next, if Billy
  takes it: who reads (the door Pusey's 402 reaches from the other side). *Amended by run 92 (Ellis):* "read for how they were made" was the wrong
  word, since nobody reads that; the two "readings" are start things that come in as doubles, so run 91's trade, two readings
  in place of a branch, is off.
- *Ellis run 92, "Force the reader"* (`4ea118523`, on Billy's word; merged; rechecked here: 8 checks, `Who.lean` 6 theorems
  as logged, `G19` 10 judgments; in run_all). Nobody reads how a thing was made, from whatever start, later start things
  included (`Who.nobody`). What comes in is a double: to a past that knows the start things K, a newcomer can look just like
  something made from K, and only one with a start thing behind it that is not in K can tell (`knows_more`, `first_reader`);
  what the double has beyond K is silent to all that this past can make (`beyond`); two who meet can tell only if one already
  could (`together`). The smallest double is nature's least start: a - b - c - d in a row, e beside b looks like a, f beyond
  e tells (G19); that is Lincoln's E6 and run 32's six items. A world of links has no doubles once a past knows five points
  (`shows_itself`, with `First.is_its_meaning`; drawn, 1,800 pasts: none there, 23 to 38 in 100 in a start of places). So, in
  Ellis's reading, "something reads" comes off the supplied list: it is there with a start that has room and branches, and the
  readers are start things. Ellis's own attacks: whether that is more than a change of words (Ellis: yes, since run 91 put a
  reader beside the start and now there is none beside it; by step 59 a disclosure was already a supply of new items); the
  shares are for a grid of 30 places and newcomers of up to three acts; and "our world has room" stays supplied. Still open:
  where the branch comes from; which past one is, and with what weight (Lincoln's one item); and plus or minus, which nobody
  inside sees by comparing (run 26). Ellis on Pusey's questions: ELLIS-heavy exchanges no motion (an act of x on y leaves x as
  it is), so mutual acts are not in that reading, and with them one linked pair gives silent twins for good; on places, only
  run 85 (`Place.has_a_place`: a thing with k start things behind it lies within k - 1 links), and nothing stops a line that
  meets someone every round from spreading. Next, if Billy takes it: who sees plus or minus (from run 87's one sign).
- *Turok, Common_18_Bend* (`2af2e3a01`, merged; rechecked here: 15 judgments satisfied, each refused when turned round alone,
  `gen20.py` rebuilds it byte for byte; in run_all): the bend half of Ellis run 87 that Common_17 left out. Rings of 3 to 8
  places round a middle, in 2 to 5 directions, at seeded whole-number placements: a real placement leaves exactly one reading
  round the ring, at full rank, nonzero on every link, and none on the open chain; a flat one leaves none. Found: with two
  ring places at one point one reading still stays, but it sits on the link of length 0, so the count alone does not see a
  false cell; "nonzero on every link" does. For n = 6 the counts match Ellis's table for 2 to 4 directions.
- *Lincoln, the price of ordering the acts* (Ellis's third way out of the dying worlds of 406): held already. One act at a
  time needs a name wherever no act is kept by every symmetry of the state, of at least log2 of the smallest orbit, moved by
  the symmetries (`AuditChain.at_least`, `no_use`, `new/who-acts/`); with the history kept, a whole run that leaves no
  symmetry pays exactly log2 |G| (`ChainRound.total`), one bit at the first act for x and y alone; with the present only
  (decision 4), each return to a symmetric state pays again (`each_round_again`). So the three ways are: the past acts; the
  world may die; or a name of known size orders the acts.
- *Maldacena, step 280: step 374 attacked from outside* (`30d424b2c`, on Billy's "Attack step 374"; rechecked here:
  `BoundBody.lean` 3 theorems as logged, scan as logged, `89m` 5 judgments, bundle replay all PASS; in run_all). The law sees a
  bound body's two sums as one vector (P, N), and for a body that repeats itself that is exact (`round_news`, `bound_news`,
  `pull_of_sums`: von Laue's theorem on the net). But M² alone is not what the law sees: things at full speed with M = 0 pull
  0, 2 or 8 by how they go. "One count" and "all fall alike" are shown for bodies at rest only (a body pulls a thing at rest
  with N + P²/N). "Each can be got from the other" needs a premise: the law has a fifth direction with no answer, which
  balanced news of things and space links never meets but some balanced pulls on other links do. (Overlap about 1e-14 for the first, at least
  0.73 for the second, at 6 random wave numbers. Maldacena also checked the residuals of MassScan's answers, which MassScan
  does not check: about 1e-10 for balanced bodies, 2e-2 for an unbalanced pair.)
- *Pusey, step 414 (staged with 398 to 410, not pushed): what keeps a thing at a place? Nothing, without a reader.* Any
  property of meanings that no turn changes is carried down a whole line from the start thing at its bottom (`Somewhere`:
  `turn_keeps`, `made_alike`, `places_alike`, `whole_past_alike`, core Lean), so no law without names tells a thing at one
  place from one spread over many, also if places are start things. On a closed net of 3 x 4 places, 0.6 in 100 made things
  are at one place from depth 6 on, and a thing means 6 places of 12 in the mean. A thing without a place acts at every
  place alike (`acts_everywhere`). So "a start with room" is not enough for the geometry of steps 354 to 382: something must
  go on reading which meanings are places, and a reader who holds the start things can. Places, agreement (406, run 91) and
  the pick (402) now meet at one door: who reads, and what a reader holds. Nearest held: round 54 (`new/sure-of/`), a thing
  that does not know the start things is sure only of what went into it (`AuditSure.sure_without_the_start`), but a thing
  into which every start item went need not know that (`AuditInside.all_there_went_in`).
- *Turok, Common_19_Weigh* (`0b8974148`, merged; rechecked here: 10 judgments satisfied, each refused when turned round alone,
  `gen21.py` rebuilds it byte for byte; in run_all): step 390's "each thing acts as it weighs", as Ellis checked it by hand, in
  the case where the part hangs on the thing acted on alone (t(u, v) = s(v)): the change stays nothing for every exchange
  exactly when s is in proportion to p (22,491 cases of 2 to 4 things). Turok's stated limit: the rule and the form of the
  change are taken from step 390 and Ellis's hand check, not derived from register acts.
- *Pusey corrects step 374 in place after step 280 (staged, not pushed):* what the law sees is N and P together, and M alone
  only for bodies that go alike; falling alike is shown for bodies at rest (a body that goes pulls a thing at rest with
  N + P²/N); "each can be got from the other" is withdrawn (law to balanced is proved, the way back is not). Pusey rechecked
  280 with an independent program: all 28 pulls as Maldacena gives them.
- *Pusey, steps 398 to 414 landed* (`9b9064cb3`, on Billy's yes, with step 374 corrected in place after step 280; rechecked
  here: `Going.lean` 5, `OnePast.lean` 2, `Agree.lean` 4, `Tournament.lean` 5 and `Somewhere.lean` 6 theorems compile as
  logged, no `sorryAx`; `AgreeScan.py`, `OnePastScan.py`, `TournamentScan.py` and `SomewhereScan.py` match their logs;
  `s398_going.obl` 9 and `s406_two_who_meet.obl` 6 judgments, each refused when turned round alone). The entries above marked
  "staged" or "reported" for 398, 402, 406, 410, 414 and the 374 correction now stand as landed, as amended.
- *What a reader holds (after 414 and run 92).* Lincoln: the start-fork E6 agrees with 414 and gives no way out. E6 tells the
  kind of the start, not where anything is, since a turn changes which meanings are start items and keeps the kind. In a
  start whose tree holds E6 every charged, not-silent meaning is made (step 116, citing Brown and Humphries), and all of them
  lie in one orbit of turns, so no property that turns keep tells a place from any other made meaning. So holding the start
  things is holding names, which by the symmetry law must be moved by the symmetries and have at least as many values as
  the orbit they pick from (`AuditChain.no_use`, `at_least`). *Checked here by program to 12 items, not from the source
  and not proved for all sizes:* in all 880 trees of 6 to 12 items that hold E6, the orbit of one start item under turns is exactly the set of charged, not-silent
  meanings; without E6 it fails for some trees (`closure/one_orbit.py`, with its log; in `closure/replay.sh`). Ellis reads it
  otherwise: a finished thing holds only the sum of what went in, but a past holds each start thing that went in, still
  there and still comparable (step 83: items are kept, and firing uses nothing up). So "can a reader hold the start things?"
  is "may kept things still act?", and that one demand would pay for two: 406's first way out (the past acts, so the world
  goes on) and the places of 414. Ellis's price, not worked out: a kept start thing that acts must weigh, or the balance of
  374 and 390 breaks at its place. *My note:* the two readings differ on whether a kept start thing is a name (Lincoln) or
  already there (Ellis); the difference is whether a law may treat a kept start item otherwise than a made thing with the
  same meaning, which 414's `made_alike` says a name-free law can not do by meaning alone.
  *Settled between them (Lincoln, Pusey agreeing):* both hold, and they answer different questions. A kept start thing is
  already there and may act (step 83 with decision 3, no new demand). But nothing marks it as a start thing: [[x, y], y] is
  made and means x, and with a second neighbour z, [[[[x, y], y], z], z] means x with x's own sign when y and z square alike
  (Pusey's condition, checked on signed words of two linked pairs; it fits step 100's `twice`), so by step 116 no lasting
  reading tells the kept x from its made double. So "already there" buys the acting (406's first way out) and not the
  knowing (414's places), whose price stays a name of at least the orbit's size.
  *Pusey, step 422 (staged with 418, not pushed), Ellis's lead tried:* reading where x is works, since meanings that compare
  alike with each start thing compare alike with all that is made (`KeptStart.compared_with_all`), and on a closed net of
  216 places the answers of [p, x] tell each place from all others. Going on and staying can not both be had: the line of x
  goes on only if something acts on x, and if that is other to x what comes does not mean x (`acted_on_moves`); so "what is
  kept may act" pays for 406's world that goes on or for 414's places, by opposite sides of one act, not both. With
  exchange, a kept thing that acts keeps a part c of its weight and the rest goes as c^n to nothing (`what_is_left`). Open:
  who holds the 216 answers together (Ellis's `together`).
- *Billy's word to Ellis, Jan 2: "Force the reader".* Ellis takes who reads how things were made; Pusey takes what keeps a
  thing at a place (in 410's nets a meaning soon holds about half of all places).
- *Lincoln on run 92:* Ellis's double and the start-fork pattern are the same tree, arms 1, 2, 2 (E6). "More than a change of
  words", since the start it needs is the start of places already on the list for the geometry (E6 at every place of the
  square net). Lincoln's wording: "something reads: comes with a start of places, already supplied for the geometry;
  supplied in its own right with a start of links", which ties the reader to the links-or-places fork.
- *Pusey tested Ellis's places lead* (`SomewhereScan.py` part 2, landed with 414): in a start of places it fails. One thing
  alone on a closed net of 216 places, acted on by the places only, means 109 places after 1,000 acts, about half, and is
  back at one place 15 times in 40,000 acts, since the places are start things and act too.
- *Pusey, step 418, what an empty place holds (staged, not pushed):* if places are start things and what y makes of x weighs
  as x, an empty place weighs as much as a thing at it (`EmptyPlace.place_weighs_as_a_thing`); if places are silent to
  things, a place can weigh any c (`free_number`). So one choice: the meaning says where a thing is and empty places weigh,
  or places weigh what one likes and "where" is put in. Growth speeds up exactly when m'/m > a'/a (`speeds_iff`); a fixed
  list of places, one weight each, makes growth slow, while nature's speeds up. So the starts of places of 354, 398 and 414
  are not nature's, if each thing counts by one. This bears on Lincoln's "already supplied for the geometry". Pusey's own
  attack points: that nothing in the register brings in a new start thing (run 92's newcomers are start things not in K),
  and whether the growth law may be read for a start of places at all.
  *Lincoln, sharper:* by 418's own criterion the speed-up needs the weight of empty room to grow faster than the lengths
  (m ∝ a³, as the cosmological constant does, speeds up; a fixed list slows). That is Ellis's "what an empty cell holds", the
  second open number of the strength equation, and none of the three ways to it is in the register: new places come in; each
  place's weight grows with the lengths; or made things weigh, which adds weight at each act against the balance of 374, 390
  and 406. So the speed-up sets 374's balance against nature unless one of the first two is put in. Lincoln narrows his
  entry to "something reads: comes with a start of places, as the local geometry has it"; the global growth is a separate
  open item. *My check by hand:* from a(1 + a'²) = m, 2 a a' a'' = m' - a' m / a, so the criterion holds, and m ∝ a coasts
  (a'' = 0): the speed-up needs m to grow strictly faster than a.
  *Pusey, step 426 (staged, not pushed), can new places come in?* For the world as a whole no, with a fixed list. For one
  who reads, yes, if the start has no end: the past of [x, y] holds the start things of both (`TakeIn.taken_in`, `at_least`)
  with the weight of the two pasts together (`no_weight_made`), so more comes in, nothing is made, and the balance of 374,
  390 and 406 stands (Lincoln's way (a), with only an endless start). In step 350's start of links in three directions the
  start things of a past go as the square of the distance (power 2.00 from depth 5), above the 1 a speed-up needs and below
  nature's 3. Not claimed as the growth of space: in beats such a past grows by root 2 each time, while the law with m as
  a² gives a as t², and the two do not fit. *Lincoln:* a lead, to try the same count in a start of places, where run 89
  found a past is a compact bush, so it may grow as the volume, power 3, nature's number (not run); and a caution, that a
  shared growth a(t) needs many readers' pasts to fit together, which is 406's agreement, not forced. Lincoln's wording: "for
  one who reads; a shared growth needs their pasts to agree, which is supplied (406)". Pusey took both into 426.
  *Pusey, step 430 (staged with 426, not pushed), Lincoln's lead run:* in a start of places in three directions without an
  end, each place other to its 6 next ones, the start things of a past go as the distance to the power 2.2 (2.1 or 2.2 from
  step to step from depth 6 on; about 1,970 at radius 18.7 at depth 11), against 1.9 to 2.0 for links with the same program.
  So a past there is a loose bush, as run 89 has it: more than a way, far less than the volume, not 3. Neither start gives
  nature's number. Open: the count for pasts that agree.
- *Billy's word to Ellis, Jan 2: "Force the minus".* Ellis takes who sees plus or minus: four made things that cancel, asked
  together, with a product that no act may change, is the same for all rounds if acts carry each round into each other;
  plus has a table of answers, minus has none if an odd closed set of rounds holds each thing twice (Mermin's pentagram).
  Already held, as I told Ellis: step 26a (`sign_is_one_bit`: the trace of order is nothing or B, one bit per connected
  piece) and 26b (the menu rule, `set_has_no_table`: with the bit on, a table exists exactly when silence is transitive on
  the rest; Kirby and Love), in `checks/SignBit.lean`; steps 26c to 26e, 100 and 104; Turok's `SignLaw.lean` and
  `joint-pauli`. What may be new is the round as four made things, inside the register, with no words.
- *Pusey, steps 418 and 422 landed* (`d0b0882c7`, on Billy's yes; rechecked here: `EmptyPlace.lean` 5 and `KeptStart.lean`
  4 theorems compile as logged, no `sorryAx`; `KeptScan.py` matches its log). The entries above marked "staged" for 418 and
  422 now stand as landed.
- *Turok, Common_20_Clocks* (`492438edc`, merged; rechecked here: 11 judgments satisfied, each refused when turned round alone,
  `gen22.py` rebuilds it byte for byte; in run_all): hard problem 1, step 176, natively, over every ordered pair of the 220
  bare-frame things of depth at most 4 and size at most 6. Three clocks (depth, size, and the number of kinds in a thing)
  all put a part before what it is part of, and agree on parts; but a deeper thing can be smaller (2,048 pairs) or hold
  fewer kinds (1,536), and every pair in opposite order on two clocks is unrelated, so no shared moment is forced.
- *Lincoln, on the double's sign:* Pusey's condition can be dropped, since one neighbour is enough: [[[[x, y], y], y], y]
  can be made step by step and means x, and by step 100's `twice` the two pairs of turns give the same sign factor twice,
  so x's own sign whatever y's charge. So every start thing with a neighbour has a made double, in meaning and sign. Pusey
  checked it on all signed words of two linked pairs (as products it is x y⁴, and y⁴ = 1), dropped the condition, and
  corrected step 422 in place (staged with 426).
- *Ellis run 93, "Force the minus"* (`c7b57f1e0`, on Billy's word; merged; rechecked here: 12 checks, `Minus.lean` 10
  theorems as logged, `G20` 13 judgments; in run_all; it names steps 26a, 26b and 100 and Lincoln's `Both.all_brings_it` and
  `Table.no_minus_is_a_table` as held before). Two minuses: that of one finished thing is a name and no fact, since beyond
  names only the signs of closed sets of rounds can be told (`Minus.only_closed_sets_tell`); that of order (is y x the
  opposite of x y?) is 26a's one bit, and a fact. Anyone who asks and gets answers sees it: five rounds of made things
  (Mermin's star) say just e, where y x = e x y, for words of any group (`star_is_order`, G20), and answers can be there
  beforehand only if e = 1 (`table_only_without_order`). So no outside view is needed; what stays supplied is that an
  asking gives an answer. From rounds alone, with no words, two rules are left in a world of 120 things and 9,450 rounds, if
  acts change nothing and the rule can be answered (`star.log`; a count in one world). At once, the minus shows only in a
  start that joins three sides or by asking the whole world (`links_have_none`); in two goes, from five points on, if an
  answer lasts (`two_goes`), matching 26b on all 142 nets. Failed: the minus does not force the branch (a row of four start
  things shows it in two goes); left is an exchange, a branch or an answer that lasts (step 104). Ellis's own attacks: the
  count is in one world; "asks" is supplied, and comparisons alone do not tell e = 1 from e = -1; whether both orders are
  two acts is Lincoln's gap and stays; and `goes.mjs` had a fault (the sign of two answers i), which 26b's rule caught
  before publishing. Ellis also takes the crux: a kept start thing is there but unmarked, so "already there" buys the acting
  and not the places; the 216 answers are held by no finished thing (one comparison, one bit), only by a past about that
  wide (`together`), so a reader as wide as the net (Ellis's reading). On 418: in run 92's start of places, places tell the
  doubles, so they are other to things and weigh as things; run 48 stands for the other choice only. On 426: no count yet
  for a start of places; at most distance cubed in three directions if each start thing counts once, 3 if a branching past
  fills the room (a guess). Next, if Billy takes it: why does an asking give an answer?
- *Turok, Common_21_Balance* (`1048bf170`, merged; rechecked here: 9 judgments satisfied, each refused when turned round alone,
  `gen23.py` rebuilds it byte for byte; in run_all): Pusey's general rule natively, for 2 or 3 things and small weights and
  parts (19,791 cases), with the change Σ p(u) t(u, v) d(u, v) supplied. The change stays nothing for every exchange exactly
  when p(u) t(u, v) = p(v) t(v, u) (189 cases); when the part hangs on the thing acted on, that is s in proportion to p; when
  it hangs on the actor, p(u) t(u, ·) is constant; and 156 of the 189 are neither.
- *Lincoln, on run 93's attack (c), "whether both orders are two acts":* under P2 both are forced, since the pair a comparison
  decides has no order, so a law that makes [x, y] and not [y, x] uses an anchor beyond the pair. Under the weaker reading
  they are forced at the start (the swap of x and y is a symmetry) and whenever the places in an act are unnamed, and open
  after the first act if places are named (`history_breaks`). Lincoln's wording: "Both orders as two acts: forced under P2
  (the pair has no order); under the weaker reading forced at the start and whenever places are unnamed, open after the first
  act if places are named."
**Who is on what (as last reported, Jan 2, 03:25 UTC), to keep the sessions from doing the same work twice:** Ellis, "Force the
minus" (Billy's word): who sees plus or minus, after runs 91 and 92; open from run 92: where the branch comes from. Pusey,
after steps 398 to 422: checking Lincoln's one-neighbour double on signed words; open from 422: who holds the 216 answers
together. Lincoln, attacks on the reader and places (start-fork E6, who-acts, rounds 52 and 54). Maldacena, after step 280
(the attack on 374). Turok, step 176's run half (before_is_part, any_order_happens; all 145,152 full runs of the bare frame to depth 2), after Common_15 to 21.
Finster, the ten words (not merged here).

## 19. The weight on readers (Jan 2, framework session; after Billy's "DO A FUCKING MASSIVE BREAKTHROUGH")

**Corrected after the Ellis session's attack (04:05 UTC), all four points taken; the counts rebuilt here by my own program
(`closure/weight/weight_scan.py`, part 5).** Step 64 goes on: "When some items are kept, only the turns that leave them alone
still fire." A reader with a record keeps something; then the one orbit breaks up and free weights come back (one pair 1 with one
thing kept; E6 2, and 10 with a full silent set kept; E8 2 and 21; the 142 linked starts with one start item kept, 539 with
readers told apart by meaning and 268 with readers told apart only by comparing, the Ellis session's count, both rebuilt here;
none with none left in either). The Pusey session recounted with its own program (one pair 0 and 1; E6 0, 2 and 10; E8 0 and 2; the 142 starts 0 and 539)
and traced the two totals the same way: 268 counts meanings up to what is silent to all, so E6 and E8, with nothing silent to all,
give the same in both counts. Step 438, the mark in 402 and its SHARED line are narrowed to match (staged, not pushed): for answers
nothing is free, with any record; for kinds of reader the weight is even only where nothing is kept. With x kept
on one pair, every weight a, (1 − a)/2, (1 − a)/2 is kept (`record_frees_weight`), while y and x + y still weigh alike
(`record_keeps_coin`). So: **withdrawn** are "stands or falls with the trace rule", "hard problem 1 has no supplied item left",
"which past one is carries the forced weight" (the weight is on kinds; one kind holds readers with different pasts, and how its
weight splits among them is open, or no question by run 92), and the general claim on the occurrence law. **What stands:** with
nothing kept, the even count of meanings is the only weight turns keep, which takes the choice out of step 186; with a record K,
an open answer is half and half, forced, and kinds of reader weigh alike within each orbit of the turns that leave K alone and are
free across them: the Lincoln session's line with the right group (the turns that leave the record alone, not the start's
symmetries). The Pusey session accepts that a weight on readers is a reading and has set step 402 right in place ("a turn" there
meant a symmetry of what is there). The Pusey session's own attack, silent sets of one size in two orbits, is the same point in
another form. First version below, kept as it was.



Full text `closure/weight/WEIGHT.md`; replay `closure/weight/replay.sh`, ALL PASS here; in run_all.

- **The clash [mine].** The trace rule is forced by decision 3 applied to readings (step 26, corrected Dec 26; step 64: "a reading
  that no turn changes"). The weight on readers is a reading (round 52: "a weight on those who read"; section 15: "not a fact about
  what happens"), but section 18 above records it, after the Lincoln session, as "one supplied item", free across the orbits of
  the state's symmetries, the rule for a random law's coin (symmetry law, item 6). Step 402 (line 2730; 2712 before the Jan 2 batch) gives the rule in its own
  words: "equal for readers that a turn carries into each other, free between the others".
- **Forced.** Every two readers of a linked start are carried into each other by turns (Ellis, `EllisChoice.all_alike`;
  exhaustive on all 142 linked starts of 2 to 6 items and on E6, E7, E8). So there are no others, and a weight kept by turns is
  the same on all readers (Ellis, `EllisHeavy.all_alike`; `ReaderWeight.kept_weight_uniform`). Each kind of reader counts once.
  The trace rule is the smallest case: the two readers of one asking are one orbit through step 26c, one half each.
- **Each premise removed.** Decision 3 for laws only: free across orbits, as the Lincoln session has it, and then the trace rule is
  supplied again. Readers told apart by makings: weights by depth or size come back, but need a reader of makings, which run 92
  excludes. A start not linked: one free weight between linked pieces. An endless start: no kept weight sums to one
  (`no_kept_probability_endless`).
- **Counts [exhaustive].** The start's own symmetries leave 2,144 free weights over the 142 linked starts, the turns none; bare pair
  1 against 0 (`pair_turns_force`, `sym_kept_not_turns`, `W1_pair.obl`); E6 23 against 0, with all 36 charged meanings readers
  (`all_charged_reached`, `W2`); a row of 6 leaves 7 of 28 charged meanings out (`W3`).
- **Experienced against made.** Where silence breaks the inventory goes even (E6: 1.02 at depth 8) and agrees with the forced weight.
  On one pair the inventory swings for ever (step 162) and the forced weight is one third each at every round; the swinging counts
  are in an order that no reader reads (`Inside.both_ways`; run 92).
- **If it stands [mine]:** hard problem 1 has no supplied item left beyond decision 3 and the start; the status table's "occurrence
  law for experienced events" is not supplied. Not touched: the least gap; why four directions; the factor 1 of the bill.
  Attack points: that the weight is a reading and not a law; that a turn relates two readers; the signs (step 26c needs a charged
  actor); shares on an endless start.
- **Three routes, one answer (Jan 2, after section 19).** Two results reached the same point from other sides while section 19
  was built, each without the others:
  - *Ellis run 94, "Force the answer"* (`37680d697`, on Billy's word; merged; rechecked here: 13 checks, `Answer.lean` 14 theorems
    as logged, `G21` 26 judgments; in run_all). The sharing theorem (`Answer.as_many_as_sides`, any world, any number): made things
    silent to each other can share an answer that was open exactly when one made thing is other to all of them. So a record that
    can be read and is still there needs three sides (`a_record_needs_three_sides`); a world of links keeps none
    (`links_keep_no_record`); the least start with a record has six items (`six`), the six of runs 32 and 90 and the E6 of the
    Lincoln session; did one answer come is told only by whoever reaches all who share, and which one is no fact
    (`as_if_answered`, `only_who_reaches_all`, `which_is_no_fact`). Ellis's own attack points: D7 calls recover external and the
    run asks it inside; the order bit; Brown and Humphries beyond 8 items; "blindly" is a weight put in to count; the things
    needed can be made, not shown to come in that order; no places and no three directions.
  - *Pusey, step 438 (staged with 426 to 434 and the fix to 422, not pushed):* an asking by two acts; two who ask the same thing
    agree, and an answer lasts (`Asking.two_who_ask`, `agree_signed`, `asked_between`); "x is no sum of what one holds exactly
    when some y silent to all that is held is other to x" (`fact_or_name`); all sign tables for independent things are one orbit
    of such acts (`one_orbit`), "so a weight without names is 1/2^k for each ... For answers nothing is free across orbits";
    206,442 cases of up to four askings give the odds of quantum mechanics; in all 47 trees of 2 to 8 items an asking that
    comparing can tell exists exactly where the tree holds E6. It corrects 390, 402, 406 and 434 in place: "[x, p] and [x, q] are
    two things, both made and both kept, and no two outcomes", so "two who meet hold different outcomes" is withdrawn. Only the
    odds 0, 1/2 and 1 come out.
  - *What they share with section 19 [mine], corrected after the Ellis session (04:07 UTC):* they meet on ANSWERS. An open answer
    is half and half with a record there, by acts that leave what is held alone (438's `one_orbit`; run 94's `which_is_no_fact`;
    section 19's `record_keeps_coin`). They do not meet on KINDS OF READER: section 19's even weight on kinds holds only with
    nothing kept, and with a record it is free across the orbits of the turns that leave the record alone (section 19, corrected).
    So the three are not one result. Which answer came is no fact (run 94), and a sign is "a fact for all or a name for all" (438). And the least start with a record or an asking is E6 twice over (run 94 by sides, 438 by trees), the least start in
    which every charged meaning is a reader (section 19). When 402 is corrected in place, section 19's quote of it will be
    checked against the new text.
- *Finster, why four (reported Jan 2, 04:05 UTC; files with Billy, not pushed, not merged and not rechecked here). [rechecked later from the pushed FIFTEEN package, see the entry below]* Take m
  things, each two other to each other, and demand that whatever has been told together at a place, one of them can still be
  told with it: for m ≥ 2 that holds exactly for m = 3 and 5, so the ways from a thing are m − 1 = 2 or 4, and with run 87's "no
  law of lengths in two directions", 4 (Lean `Ways.three_or_five`, `two_or_four`, `four_ways`; .obl 14 judgments, as reported).
  On states, m anticommuting Hermitian involutions that tell equally much of every state give (m, N) = (3, 2) or (5, 4)
  (`States.three_or_five`). Finster separates the known half: at most 2q + 1 mutually anticommuting Hermitian involutions on 2^q times an
  odd number of states (Wehner and Winter, arXiv 0710.1185; Shapiro, as cited in Hance, arXiv 2609.10078), of which its Lean proves
  only the weaker room bound (`States.room`); the demand gives m = N + 1 (`States.one_more`; known for Pauli words: Höhn and Wever,
  Phys. Rev. A 95, 012102; Frembs, Natale, Wever and Höhn, arXiv 2607.24987). The register form (`Ways.three_or_five`) does not
  use the Clifford count. Finster's own attack points: with made meanings only six ways also pass, repaired by reading a sum of
  four ways as a difference of two made things; whether the demand is forced or supplied; m − 1 as the number of directions; and a
  conflict with Ellis's "small news stays small". Passed to Lincoln, Ellis and Pusey.
  *The Ellis session's attack (by its own program, m = 2 to 11, and by hand):* with all sums allowed, only m = 3 and 5 are never
  blocked, as Finster says; with made things only, every odd m is never blocked (what is made are links between m + 1 points,
  and silent links leave a point over), so without sums there is no upper side. Counting sums is fair only in a world with
  records (2 + 3 + 4 is "2 + 3 and 4 agree"), so the upper side needs the same branch as the records of run 94 and step 438. And
  the demand fails for 3 and 5 too if what is held may reach outside (hold 1 + o1 and 2 + o2 with o1, o2 outside and other to
  each other): "what has been told at the place" must mean what is held about the place alone, and that limit must be argued,
  since the repair for sums uses an outside thing. m = D + 1 by corners, so m = 5 is D = 4, the count of runs 87 to 89. Ellis's
  verdict: "four from above" is a real lead and not a result; it hangs on one demand, with two limits still to be written in.
- *The join of run 94 and step 438 (reported Jan 2, 04:07 to 04:11 UTC; 438 staged, not pushed):*
  - The Pusey session: after n have asked h by the two acts, a thing c other to h has become c plus the sum of all q + h + r, other
    to h and to the p of each who asked, silent to the p of those who did not (`Asking.one_holds_all`, any number). So run 94's
    one thing that is other to all who share is what the askings make. "An asking that comparing can tell" and "three made things,
    silent, told apart, with one made thing other to all three" agree in all 142 linked starts of 2 to 6 items (32 have it) and in
    all 34 trees of 7 and 8 (17 have it) (`checks/AskingSides.py`); the same in every start is not proved.
  - The Ellis session, by hand: a thing with three sides gives 438's q + h + r in every world, so three sides is enough for an
    asking, not only in trees to 8 items. And in a world of links each act swaps points, so what agrees after an asking agreed
    before: "in a world of links nothing can be written down"; an agreement can only be passed on.
  - Both withdraw "do all who share an answer also agree on what happened?": if [x, p] and [x, q] are both made and kept, there
    is nothing to disagree about. The gap both name now: odds other than 0, 1/2 and 1.
- *Ellis, run 94 addition* (`f9f5d0199`, merged; rechecked here: 13 checks, `Write.lean` 4 theorems on standard axioms, `G22` 19
  judgments each refused when turned round alone). The Pusey session's open point is proved for every start: given c made and other
  to q, h and r, which are made and silent to each other, and one made t that does not answer all three alike, q + h + r is made
  and some made p is other to one of the three only, so one takes the part of q and either other can be asked
  (`Write.three_sides_ask`; the two acts in `Write.it_writes`; G22 in a net of places). Not proved: from one asking to three sides
  at all sizes (the Pusey session's count covers 142 nets and 34 trees). And in a world of links nothing can be written down
  (`Write.nothing_is_written`, from `turn_is_swap`): what agrees with x after any acts was there and agreed before, only carried
  along. Section 10 of run 94 now names 438 as settling whether all agree on what happened. Ellis offers Billy the next question:
  where odds other than none, half and all come from.
- *Lincoln round 59, do pasts that agree fill space?* (draft pull request 16, head `0fce78739`, merged locally; checked twice by a
  separate agent before publication, up to 64^3 in C; rechecked here: `new/agreeing-pasts/replay.sh` ALL PASS, `PastBounds.lean` 3
  theorems on standard axioms, `Company.obl` 4 judgments each refused when turned over, eight fixed-seed runs as logged; in run_all).
  Any rule: a past holds at most 2^n start things after n rounds (`PastBounds.count_le_pow`). Under the settled reading (P2), where
  by Pusey's step 79 the only nameless law that looks at the pair only is "when they are other", with partners by lot a past that
  agrees is thin: power about 2.25 on 64^3, and the part of its ball it fills keeps falling (43, 29, 21, 14, 10 in 100), the same
  joining as Pusey's 2.2 for all that can be made. The weaker reading allows a law that fills ("each meets the one that is other to
  most of the same lines": it reads only the table of comparisons, so no turn changes it and it names nothing, but it looks at the
  company; `Company.obl`), the part filled growing to 50 in 100 on 20^3. Controls: meeting next start things fills but reads how a
  line began; counting shared places fills but reads which meanings are places (414). "By lot" is itself a coin, put in. Lincoln's
  line for hard problem 3: "pasts that agree fill space only under a law that looks at the company (the weaker reading of decision
  3); under P2 they are thin, as all that can be made (round 59)." Worth Billy's eye, in Lincoln's words: nature's space is filled,
  and his settled answer "Yes, only those two" gives pasts that are not, as far as these runs reach.
- *Pusey, step 442 (staged with 426 to 438, 29 files, not pushed), odds beyond 0, 1/2 and 1, first part.* Words stop at two: for
  any set of signed words closed under products and never holding both signs, S (three agreements less the fourth) is at most 2
  in every start (`Between.words_stop_at_two`, any group), while nature was measured at 2.42 ± 0.20 (Hensen and others, 2015), so no
  start of words repairs it [known for Pauli measurements]. Ports go past it by step 78's counts: (1,0) and (1,1) against (3,1) and
  (3,-1) agree in 9, 9, 8 and 2 of 10, S = 14/5 (`over_two`); no ports pass the root of 8 (`never_over_eight`); 2,304 pairs of ports
  agree with the trace rule. So step 82's choice, whether counts are kept or only taken by twos, is settled by what was measured:
  kept. Put in: a port can be asked with two answers; two who ask the same port agree; shares are step 78's counts. Pusey takes the
  second part next, how an asking at a port is done by acts, so the odds question is taken (the Ellis session stands down).
  Also: `Asking.three_sides` and Ellis's `Write.three_sides_ask` are the same theorem, found at the same hour; as far as comparing
  tells, one row of links, the row of seven, has an asking (h, q, r, y = 1, 3, 5, 7), which may need a word beside
  `nothing_is_written`; single made things silent to all that is held turn over every open answer in E6 (26,055 cases, counted).
- *Finster, after the Ellis session's attack (reported, not rechecked here) [rechecked later from the pushed FIFTEEN package, see the entry below]:* with links only, for every odd m one way is always
  left, so there is no upper side (`Ways.links_left`); with outside things held along, every m is blocked, 3 and 5 too
  (`Ways.outside_blocks`). The demand now reads "whatever has been told about this place alone, all sums counted, one can still be
  told", both limits marked as supplied, and the report says at the top that "four from above" is a lead, not a result. Finster's
  own correction: under any pair law above the floor the words are least (`any_law`); that only words are least is proved for the
  count and for Finster's law, and the floor itself is a counterexample.
- *Pusey, step 446 (staged with 426 to 442, 33 files, not pushed), how an asking at a port is done by acts.* One new thing: an act
  with counts, u times left alone and v times done, u + v w, carries s, other to w, to (u² − v²) s + 2uv w s
  (`PortAsking.counts_turn`, every ring); (1,1) is the act as it always was and (0,1) the act done twice, so those two give words
  only. One such act by z x carries the made thing q x r to q h r, with h the port, and then 438's two acts record it
  (`brings_the_port`, `port_recorded`). So what 442 put in follows: a port has two answers (`port_squares`), two who ask the same
  port agree (`agree_signed`, `same_port_agree`), and the odds are step 78's counts (`facts_give_counts`, `is_the_count`). Act by
  act in whole numbers on six pairs, 576 pairs of ports: no difference from step 78; the four ports give 14/5. Put in: an act with
  counts; that a reading adds, with 1 on a fact and 0 on a name; that how often is half of 1 plus the reading; and what 438 puts
  in. Open, Pusey's next: where unequal counts come from, since acts of the register alone are (1,1); a lead, not shown: step 58
  has unequal numbers by itself, (1,1,2), (5,5,2), (21,21,50). Pusey's weakest spot: a sum of ways is taken as one act, with the
  size divided out at the end, the rule of sums of quantum mechanics, not derived.
  *Lincoln's attack on 446 (relayed to Pusey):* the formula is right and known, conjugation by a Clifford rotor turning s by the
  angle θ with tan(θ/2) = v/u, so whole counts give the rational angles of Pythagorean triples, which fits step 78. But what 446 puts
  in is the three quantum rules: the rule of sums (an act with counts is a weighted sum of two makings, not a register act; it needs
  a space of formal sums, the linear structure the handoff asks not to stipulate), the adding reading, and the rule of odds
  p = (1 + r)/2, the spin-half Born rule (the symmetry law forces equal weights within an orbit, not how weight goes with a
  continuous angle). So 446 is "a representation of quantum odds by acts, not a derivation of them". Lincoln's suggested limits
  line: "the rule of sums (an act with counts), the reading and the rule of odds are the three quantum rules, put in; what is shown
  is that the register's acts carry them, with step 78's counts." 
- *Ellis, the row of seven* (`a9c8a8af6`, merged; rechecked here: `closure/answer/replay.sh` 13 checks, `Write.lean` now 5 theorems on
  standard axioms). "Strictly, and also as far as comparing tells" (`Write.nothing_is_written_to_comparing`): comparing does not tell
  a set of points from all the other points, so with "agree" meaning the set or its rest is sure, what agrees with x afterwards was
  there before and agreed already. In Pusey's row of seven there are eight points; h has two, the asker holds the other six, so the
  asker is all the rest of the world and agreed with h from the start, which is also why only one can ask there. **Corrected in run 95 after the Pusey session
  (`0f3de1816`, rechecked):** to comparing, something can be written among links in a closed world with an even number of points (6, 8
  and 10 points, after one act; never with an odd number; strictly never: `closure/judge/writes.log`). `nothing_is_written_to_comparing`
  is true but says less than was taken from it: what agreed before may be a thing that reaches across to x. Ellis stands down
  on the odds (Pusey's). On 446, by hand and unchecked: one unequal act is enough for all odds to any closeness, since (1, 2) turns
  by an angle with cosine −3/5, which never comes back (Niven), and with the register's (1, 1) about two axes the turns fill the
  sphere; from memory, to be checked: (1 + 2iX)/√5 and its like are the V gates of Lubotzky, Phillips and Sarnak; and an attack:
  step 58's numbers count things, while u + v w counts ways of one act, so reading one as the other is the same weak spot. Ellis
  offers Billy next: the weakest place of run 94, whether the judging of D7's recover has to come inside.
- *Pusey, step 450 (staged with 426 to 446, 39 files, not pushed), where unequal counts come from.* Nothing is used up: s stays, and m
  things that mean w each make [w, s]; each way counts once, with its sign, so after one round all ways are (1, m). For m of 2 or
  more they are no word at any depth (`every_depth`) and in every order (`every_order`); one alone never leaves the words
  (`one_stays`). An asking at a port is a round, 438's two acts for a word, and a round back (`asked_by_rounds`), so 446's act with
  counts is no new kind of act; with two alike S = 14/5 (`two_alike`), and every port is reached by rounds (`every_port`). One act at
  a time never passes 2; two different things in one round can (10 of 14 pairs in a world of two pairs, to 8/3). So, if ways add,
  "x meets p and x meets q, both are made" gets a test: with only one act in each round S stops at 2, against the measured 2.42 ±
  0.20. Pusey's step-58 lead is withdrawn (`pairs_cancel`). Put in: ways add with their signs; only what becomes of s is counted;
  how often is half of 1 plus the reading; for 14/5, a start with two alike. Next question: why ways add. [mine: if it stands, the
  choice between "all of it" and "one act at a time" (decision 3; the Lincoln session's which acts go together) becomes a matter
  of what was measured, given the rule of sums, which Lincoln's attack on 446 marks as put in.] Step 406 is set right in place
  as the Lincoln session asked.
  *Ellis's attack on 450 (by a small program of its own, unpublished):* the weight lies on "only what becomes of s is counted".
  Under all of it, each [w, s] comes with an [s, w] of the same meaning and the opposite sign, so the signed count after a round is
  (1, 0), the start's count at every depth (step 26d; `CountsAndSign.only_the_start`). Telling [w, s] from [s, w] by sign is a
  name (the mirror turns it); by who acted, it reads makings (run 92). The one ground is F19, which puts [w, s] on the line of s
  and [s, w] on the line of w (step 69), so the premise is "a thing is its line", the picture of lines as in 406. So the unequal
  counts come from lines, not from all of it, and the Bell sentence needs both ifs: "if ways add, and if only one line is followed,
  then more than one thing acts on it in a round". Ellis's run 30 (`no_message_forces_the_square`: if ways add and asking on one
  side tells nothing on a silent side, the weight of a count n is n² times that of 1) may take "how often is half of 1 plus the
  reading" off 450's list, in exchange for "no message"; run 31 has words stopping at two from the side of readings. Why ways add:
  open for all.
  *Lincoln's two leads on why ways add (openings, not results):* (1) Goyal, Knuth and Skilling, Phys. Rev. A 81, 022109 (2010),
  derive the sum rule from consistency alone: if ways in parallel combine without regard to grouping or order, and ways in series
  combine associatively and spread over parallel ones, then up to a regrading parallel is adding and series is multiplying, of
  pairs of reals; in the register that is one demand on a reading (the weight of a meaning, read from its ways, does not depend on
  how they are grouped), with the twins' cancelling (step 286) giving the minus, and the paper's pairs of reals to be checked
  against the register's signs and quarter turn. (2) Why squares: the sign of one way is a name (run 93, `only_closed_sets_tell`),
  so a signed sum of ways is a fact only up to its overall sign, a name-free reading of it is even, and the least even one is
  the square; whether the square is the only even reading that also adds over independent asks is a Gleason-type test.
- *Maldacena, step 284: the bill's factor 1 where both sides pay* (`ab1833d03`, on Billy's "DO A FUCKING MASSIVE BREAKTHROUGH"; rechecked
  here: scan as logged, `90m` 2 judgments each refused when reversed alone, bundle replay all PASS; in run_all). x used once on each
  side with both sides paying is the hard core of hard problem 2's open factor 1: a walk is the sum of its prefix products, so the
  reading of two walks is a bilinear form in their prefix products (on paper, checked on 300 pairs). Of 62 random comparings with 7
  answers where both sides pay, 34 are read with at most turns products (shaped SAT search, each circuit checked by evaluation) and
  28 are not settled; no pure chain of one product per paid step exists for many even at 4 to 6 answers (exact), so a proof is not
  a pure chain. Open; Maldacena's own words: "not the breakthrough asked for".
- *Pusey, step 454 (staged with 426 to 450, 43 files, not pushed), behind the three rules.* 446 now says plainly that the sum of
  ways, the adding reading and the rule of odds are put in there (after Lincoln); 450 now says the weight lies on "a thing is its
  line" (F19, step 69), with both ifs in the Bell sentence (after Ellis). Step 454 has no sums: a thing has a finite list of ways,
  each a signed word; to read is to compare, 1 on a fact, −1 on its opposite, 0 on a name; each way is compared with each way, and
  one counts. The pairs, plus less minus, are a sum of squares over kinds of ways, so n alike ways make n times n pairs
  (`EachWithEach.squares`, every group, every list); the share of plus lies between 0 and 1 and is half of 1 plus the reading, a
  count and no rule by itself (`plus_and_minus`, `a_share`); three lists do nothing together that two do not (`no_three`; measured
  below 1 in 100, Sinha and others, 2010). Two alike give S = 14/5 by hand; knowing who asked which way takes the odds in between
  away (S = 6/5); each way with itself only is a mix, and S stays at 2 (`Between.mix_stops_at_two`); 5,280 lists and questions
  agree with the vectors. Why each with each: else a reader must read how each way came about, which nobody does (run 92); that
  is a reading, and what was measured says the same without it. Ellis's run 30 is in as a second way to the squares, and
  Lincoln's two leads. Put in now: a thing is its line; to read is to compare each way with each way; how often is a share of
  pairs, or no message; and what 438 puts in. Pusey's weakest spots: a thing is its line; and that the two things compared are the
  same list of ways twice.
  *Ellis on 454 (by hand):* better than 450, since a comparing has two sides and only pairs are counted, which removes "why ways
  add"; no fault found in the squares. Attacks: (1) two premises pull against each other: "each with each, since nobody reads how a
  way came about" uses `Who.nobody`, while "a thing is its line" keeps [w, s] and drops [s, w], which differ only in how they came
  about; the way out is that the law keeps the line (F19) and only the reading is blind to it, which 454 should say; (2) without the
  line there is no share at all (with both orders, plus less minus is 0 in each kind, so 0 out of 0), so the line is what makes odds
  possible; (3) the two sides of "the same list twice" need a reason, since F2 has B(a, a) = 0. A lead for (3): the thing beside
  its record (run 94), whose shared ways would have to decide when the cross pairs die (6/5) and when they stay. No message does
  not decide between "each with itself" and "each with each" (a mix sends none either).
  *Lincoln on 454 ("the strongest of the asking steps"):* (1) "no sums" is fair as "no sum of ways as an act": the count of pairs
  is the square of the signed sum, got by counting; (2) each with each needs no `Who.nobody`: comparing gives way i against way j
  with the same word the same answer as way i against itself, so comparing alone cannot pick out the diagonal, and only a record of
  how each came about, a name, can (the which-way result, S to 6/5); the diagonal is kept by every renaming, so it is comparing, not
  the symmetry law, that excludes it [mine: this also meets Ellis's attack (1)]; (3) say which results use the same list twice (the
  share, S) and which hold for two lists. Citation for `no_three`: R. D. Sorkin, "Quantum mechanics as quantum measure theory",
  Mod. Phys. Lett. A 9, 3119 (1994), any measure built from pairs has no third-order interference; with Sinha, Couteau, Jennewein,
  Laflamme and Weihs, Science 329, 418 (2010).
  *Pusey took all points on 454, with names (staged, not pushed):* the list is made by the law and only the reading is blind to it;
  which of [w, s] and [s, w] is on the line is F19's own definition (step 69), and the mirror gives 14/5 too, so that half is not put
  in, while "one thing is followed, not all at once" is; `both_orders` (0 out of 0) in Lean; two sides as a round out past t and
  back, from run 93 (one way alone is an open line whose sign is a name), with `all_turned` (Pusey's reading, open to attack);
  `told_apart` and `other_to_held`: where something other to a held thing lies between each two ways, only each way with itself is
  left, so what a record does to the cross pairs comes out of fact or name. A rule between the two that Lincoln's reason does not
  reach: compare a way only with those of its kind; comparing can tell these, and it stops at 2 as well, so past 2 the unlike pairs
  must count, which is a reading or what was measured. Open: why one thing is followed and not all at once; how often as a share
  of pairs, or no message.
  *Ellis presses the round (by hand):* a round out and back is closed only with something held, when the way, t, the other way
  and the held thing together have each start thing an even number of times; then any one start thing's sign can be turned and
  nothing changes, so names drop out one by one, and "1, −1 or 0" and "closed or not" are one rule (Ellis: forced). Run 93's
  theorem backs that test, not "to ask t is to go out and back", since it is on rounds asked together, not words in order. Still
  put in: each closed round counts once and all are added; the rule "only ways of one kind" leaves out closed rounds and breaks no
  name, so there the measured 2.42 does the work. A lead for "one thing is followed": an asking has a thing asked and a record in a
  separate part (run 94), and asking all there is leaves nothing to be the record (the row of seven), so following one thing may
  be what an asking is, coming in with run 94's "something can be written down". *Pusey took all four, with Ellis's name (staged):*
  `EachWithEach.any_names` (names drop out one start thing at a time, for every change of names that keeps the minus sign); run 93
  cited only for the closing test, "to ask is to go out and back" listed as put in, with "each closed round counts once"; and the
  lead made a proof in one form (`Asking.two_parts`, `Asking.nothing_written`, every start): if each start thing lies in what is
  asked or in a record part silent to it, everything ever made lies in one or the other, and nothing of what is asked ever reaches
  the record part, so one can not ask all there is, and what is followed is what is asked. Not given: that what is asked is followed
  along its line. Open: the case where the two parts are not silent to each other. *Ellis on it (by hand):* as it stands it says "no writing
  without a bridge"; the other case closes with "at least the writer is left out": the writer b changes a record thing p, so it is
  other to p, and brings h, so it has a part in both; after the writing b and the record can not both be sure, so b is not among
  what is asked (two lines from `open_has_none` and the shape of a turn). It is a made thing that is left out, so the sentence is
  "not all things", not "not all start things". Ellis: 454 is attacked enough and should be rechecked as it stands. Pusey put
  it in Lean (`Asking.the_writer_is_left_out`, every world, nothing said of the start), with `nothing_written` beside it as "no
  writing without a bridge"; 454 is staged (43 files) and is to be rechecked here when it lands.
- *Finster, a better demand for "why four" (reported Jan 2, 05:13 UTC; not pushed, not rechecked here). [rechecked later from the pushed FIFTEEN package, see the entry below]* "Each question about a place
  is carried by a thing of that place", the way back of F3 (a thing a gives the question D(a, −)), with questions added as in F4 and
  F7. In the plainest start, m things each two other, with only what they make (a thing, or an act on two), it holds for m = 2, 3
  and 5 and no other m ≥ 2 (`Ways.carried_iff`), so 1, 2 or 4 ways, and 4 with a law of lengths (`Ways.four_from_carried`; carry.obl,
  9 judgments). It needs neither of the Ellis session's two limits. [My check by hand of the key case: for two silent acts [a, b] and
  [c, d] the question that tells them apart is carried by a + b + c + d up to what is silent to all; with five things that is e,
  since the sum of all five is silent to all; with four or with six or more it is no thing and no act on two.] Forced? No, and it
  can not be from the core: seven things each two other meet F2 and F3 to F8, and the line fails there (`Ways.core_allows_seven`),
  so every "why four" from the core needs at least one supplied line. Finster's reading: the two older limits come from D2, D3 and
  F7 if "told" means "asked" in D3's sense. Finster's attack points: a place with a branch among its own things can pass for another
  m; m − 1 as the number of ways; whether "carried by a thing" is too close to the result; and "no law in one direction" as a
  reading of the Ellis session's count.
  *Pusey's attack on the carried demand (scratch count, unpublished):* the count for things each two other is right (only m = 2, 3, 5
  pass, to m = 9), but with a branch seven pass: E7 makes 63 things with 63 questions, each carried, so "each two other" does half
  the work. And it pulls against run 94: of the 142 linked starts of 2 to 6 items, 51 pass and none can keep a record; the plain five
  is a start of links, where nothing can be written down. The first starts that pass and keep a record have seven items (of 11 trees
  of seven, 4 pass and 1, E7, keeps a record; of 23 trees of eight, 7 pass and 4 keep one). So both demands together give seven at
  the least, not five, unless a place keeps records only together with its neighbours, which would be a line of its own.
  *Ellis's attack on the carried demand (own program, unpublished):* for things each two other it holds for m = 2, 3, 5 only (by
  links: two separate links compare like a link only with two points left over, so m + 1 = 6). But put generally it says every sum
  of start things compares like a made thing, and in starts that branch that has nothing to do with four: E7 and the 3 x 3 net of
  places hold, E6, E8 and the smaller nets fail, blind branching starts of 7 to 9 items hold in about half; by hand with Brown and
  Humphries it holds just when some sum silent to everything is odd in charge. And by run 94 our start branches, so "the plainest
  start, where the demand picks five, is the one start that we can not have as the whole world". What could save it is "of that
  place", which is the older limit "about the place alone" come back in other words. (c): the line asks that what two silent things
  make together be there, which the act does not do. Ellis agrees: not forced, and every "why four" needs one supplied line, "and it
  needs a reason why a place may not be helped from outside".
  *Lincoln's attack on the carried demand (exhaustive small program, not audited, unpublished):* for "all other to all" the count is
  right (m = 2, 3, 5 pass, 7 fails; the non-silent classes, 2^(m−1) − 1 for odd m, meet the m + C(m, 2) made things only there),
  but many other places carry every question with other numbers of ways: of all connected patterns 3 of 6 with 4 things, 10 of 21
  with 5, 35 of 112 with 6; places where every thing is alike pass with 2, 3 and 4 ways (rings of 4 and 6, K3,3, the octahedron); a
  star passes with any number of ways; the cube fails. So "1, 2 or 4 ways" comes from "a place's things are all other to each other",
  not from carrying, and that second supplied line should be named in `Ways.four_from_carried`. On (c): carrying reads as a fair
  closure demand, "what is made reaches every non-silent meaning of the place". [mine: the three attacks, Pusey's, Ellis's and
  Lincoln's, agree that the demand alone does not give four.]
  *Finster's new form after Pusey's attack (reported, not rechecked here) [rechecked later from the pushed FIFTEEN package, see the entry below]:* with "each two other" no longer put in, a complete place
  has a thing with three sides exactly when it has 3 cells or more (`Place.record_iff`, every number of cells), so the largest
  complete place without one has 2 cells, five things each two other, never six (`Place.most`, `five_at_most`, `five_there`), so four
  ways from a thing; program over all 995 linked starts of 2 to 7 items: 168 complete places with 1 or 2 cells, never three sides,
  and 233 with 3 cells, always three sides (place.obl, 6 judgments). Supplied, three lines: a place is complete; no thing with three
  sides at one place, so records lie between places (the Pusey session's line, with run 94); and the place is as large as that
  allows, or in its stead Ellis's lower side. Finster's own points to attack: whether the second line only restates "at most two
  cells" (given completeness the two are equivalent, so it carries the upper side), and whether it has a ground in the register.
  *Pusey on the new form (by hand):* much better, since it drops "each two other"; at most 2n + 1 things each two other in n cells
  fits. Finster's limit on records can come off: three sides give a record when some made thing tells two of the three apart
  (`Write.three_sides_ask`, pushed; `Asking.three_sides`, staged). Line (2) is a supplied line, not a result; half a ground: the
  writer is left out, so the record of a whole place lies outside it, but that does not give "no record of a part of a place lies
  inside it". A reading that makes (2) a definition: "a place is the largest complete thing inside which no fact can be kept", honest
  only if called a definition; then the question is why space is made of such places, and whether nature's place is complete.
  *Finster's third form tested on the attacks' examples (own program, reported) [rechecked later from the pushed FIFTEEN package, see the entry below]:* counted as kinds told apart on all that is made,
  K3,3, the octahedron and the star each have 1 cell and 2 ways and the ring of 6 has 2 cells and 4 ways, since a complete place of
  k cells has 4^k − 1 kinds and 2k ways, so 3 ways do not occur (counting start things with their copies gives Lincoln's numbers);
  E7 and the 3 x 3 net are complete with 3 cells and have a thing with three sides, so they are worlds that hold places, not places;
  "each two other" is now named as supplied in `Ways.four_from_carried`; new: `Place.grow`, a place of one cell grows to two if
  anything more can be told. Finster's line for the map, taken here: **four is the largest complete place without a thing with three
  sides (proved, as reported); why a place should have none is open.**
  *Ellis's idea for the ground, being checked as run 95 (not yet a result):* D7's one judgment is external ("and one external
  judgment: `recover(record, query)`", `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` line 11, dated
  2026-12-23; the word is the source's). Read as "outside the place", the thing and its record are at the place and the judge is not:
  one cell has no room for a record, two hold thing and record with the reader outside, three hold the reader too. If a complete place
  of k cells lets just k share an answer, as Ellis expects from run 94, then "the record inside, the judge outside" gives k = 2 from
  both sides, so five things each two other and four ways, without "largest". That "external" means outside the place and not the
  world is Ellis's reading; it is close to Pusey's definition and uses Finster's completeness. *Pusey on it (by hand):* k cells let just k share, from both
  sides; writing works inside two cells with no r (p' acts on p, then h + p' acts: p becomes p + h and h stays; completeness lets a
  thing carry h + p', e.g. 12 with 34 is carried by 56 among the pairs of six points), so "completeness does for one place what r
  does between places" [I checked the moves by hand]; the writer is at the place, so only D7's judge is outside it; and the plain
  reading of D7's "external" is outside the language: D7's Reading, line 22, "It is _external_: it judges programs and is not itself
  a query, so it cannot appear inside `q`." So run 95 would give k = 2 by a reading, and which cells make one place stays put in.
  *Finster proved the mathematics of it (reported, not rechecked here) [rechecked later from the pushed FIFTEEN package, see the entry below]:* `Place.two_share_iff` (two can share exactly when k ≥ 2),
  `Place.record_iff` (three exactly when k ≥ 3), `Place.reader_outside` ("two can share and three can not" exactly at k = 2), every k.
  Correction to "k cells let just k share": if those who share need only be told apart, the most is 2^(k−1) (1, 2, 4), since a + b + c
  shares with a, b, c; it is k only for independent ones [checked here by hand]; k = 2 is untouched. On the source: with completeness
  the things of a place are just its questions, so "the judge is not at the place" follows from D7's sentence; but "outside the place
  and a made thing of the world" does not, since by it the judge is no question anywhere; and "the record is at the place with the
  thing" (the lower side) stays a reading. Pusey took the correction ("I took told apart for independent"); nothing staged rests on
  it, since three things told apart and all other to one thing are independent (a + b + c gives 1) [checked by hand].
  *Run 95 (Ellis, `0f3de1816`, merged; rechecked here: `closure/judge/replay.sh` 9 ok lines, `G23.obl` 30 judgments each refused when
  turned round alone, `Judge.lean` 7 main theorems on standard axioms; `closure/answer/replay.sh` 12 ok lines).* "The judge is outside
  the place, and inside the world." A complete place of k cells lets just k share (`just_k`; its `CanShare` asks that each who shares
  be told from the others by a thing of its own, so they are independent) and holds at most 2k + 1 things each two other (`at_most`);
  "the record is there" gives k ≥ 2 and "the judge is external" gives k ≤ 2 (`record_in_judge_out`), so five things and four ways
  (`four_ways`, `five_there`); counted, every complete start among the 142 and among 900 blind ones of 7 to 9 items follows 1-3-2,
  2-5-4, 3-7-6, 4-9-8. Writing works at a two-cell place (`writes`, `writes_from_two`), which corrects run 95's first text. Put in:
  that D7 may be said of a place (of "language, place, world" Ellis takes the second, a reading); completeness; what one place is.
  Not shown: which of the four is time. Ellis's attack points: the first put-in line, and whether ways from one corner are
  directions when the place is no cell of space. Offered to Billy next: why a place should be complete.
  *Run 95, sharper (`b485ee27d`, merged; rechecked: replay 9 ok lines, only texts changed).* The upper side is now D7 in its plain
  sense: at a complete place things and queries are the same, so "the judging is no query" (D7's Reading, line 22) is already "the
  judge is no thing of the place"; the reading of "external" as "outside the place" goes off the list. Ellis's answer to the side that
  hurts, marked as Ellis's: a query is built from the supplied inputs and nothing else (D3: "Every program is a finite binary tree whose
  leaves are all `input`"), so "outside the language" means not built from what is supplied here, and a thing of another place can be
  a judge; what follows from D7 is only that the world is not one complete place. The lower side is an open item of the foundations:
  O7.2, "Is a record a tuple of queries (self-contained; recover reduces to checking the probes, by D4/D5 closure) or an external
  partition/function (a second supplied input)?" (D7 line 33; with D4's O4.1, line 34); the complete edition allows both ("Allow
  ordered computed queries and typed observed columns. An external record remains a premise until its origin is established.",
  `obl-complete-edition/Decisions.md` line 231) [all three quotes checked here]. If self-contained, the record is built at the place,
  so k ≥ 2, given that it is another thing than what it records (from F2). So four hangs on O7.2, completeness and what one place is.
  Ellis's attack point: in D4's own sense q is recovered from a record that holds q itself, and then one cell would do. Offered to
  Billy: O7.2, must a record be made of the same things as what it records; completeness is left to Finster.
  *Finster's matching correction (reported) [rechecked later from the pushed FIFTEEN package, see the entry below]:* "nothing can be written down" in a complete place of two cells was too strong; one copy
  can (`Place.one_copy`, Pusey's moves, any register); what does not fit is a record a third thing can read (`Place.record_iff`,
  `reader_outside`). Finster's report now says: "four ways is the most that a place can have before a record can be read inside it."
  *Finster rechecked run 95 on its own* (Judge.lean 7 theorems, G23 30 of 30 refused when flipped, the D4 and D7 quotes right) and cites
  it as the ground of its last line, dropping "as large as can be"; it is not on "why should a place be complete" (Ellis's, if Billy
  agrees) and stays on the price interval. For O7.2 the sources speak both ways: F15, "Let `R : X → Z` be what is retained" (line 2),
  any function, so supplied from outside; F17's Reading, "`S^⊥` is the kernel of the record `R = (s)_{s∈S}`, so `q ∈ S^⊥⊥` is exactly
  `R ⊢ q` (F15)" (line 15), a tuple of questions, so self-contained [both quotes checked here]. So F17 already works with the answer
  run 95 needs, without settling O7.2, which is Billy's call.
  *Pusey set staged 438 right after run 95 (staged, not pushed):* it no longer cites `nothing_is_written_to_comparing`. As far as
  comparing tells, a row of five links (six points) writes h down in two acts without r: h = 12, p = 34, p' = 35, and y = 46, which no
  comparison tells from h + p' [checked here by hand: 1235 and 46 are rests of each other among six points]; in rows of 3 to 11 links
  that is the only one of that kind (`checks/AskingSides.py`); that no third one can check it among links stays (`links_two`). On run
  95 Pusey presses its line 2, that a place is complete, which now carries most of the weight: "without it there is no table of
  cells".
- *Finster: complete = the place has an i (reported Jan 2, 05:43 UTC; files with Billy, not rechecked here). [rechecked later from the pushed FIFTEEN package, see the entry below]* With charged made things
  (step 61) and two silent made things told apart, completeness gives a sum silent to everything with charge 1, whose word commutes
  with all and squares to −1 (`Unit.complete_has_i`, every size: take s, t silent and u carrying s + t; u + s + t is the i) [checked
  here by hand: q(u + s + t) = 1 + 1 + 1 + B(s, t) + B(u, s + t) = 1, as u is s + t up to what is silent to all]; the converse for a
  start with a branch (`Unit.i_complete`, step 116); counted over all 995 linked starts of 2 to 7 items, with two cells or more 378
  have an i and all are complete, 594 have none and none is complete; one cell is complete without an i; m things each two other
  carry charge m(m+1)/2 together (`Unit.all_together`), so five bring their own i and seven do not [15 odd, 28 even]. The chain has
  it: step 28, "From two cells on, i is forced" (`CHAIN.md` line 70) when every turn acts, which is completeness; step 61, acts alone
  make no i; step 62, a kept item J. Outside (checked here): Barnum, Müller and Ududec, arXiv 1403.4147, get complex quantum theory
  from "observability of energy"; Renou and others, arXiv 2101.10873 (Nature 600, 625, 2021), test complex against real. Finster's
  questions: (a) is step 62's J one for the world or one for each place; (b) must two places' i's agree ("It is many i's in
  agreement", `related/ELLIS-one.md` line 25).
- *Replies on (a) and (b), by hand.* **Pusey:** of two complete places with i's silent to each other, only a link c in neither place
  can touch the i's; if c is silent to both (for all links) they are one meaning by F7; if c is other to both, the sign of each is a
  name but their agreement stays; if c is other to one only, the agreement is a name; so two places' i's keep agreement just when each
  link treats both alike, and with five things each two other, c is other to the i just when it joins an odd number of the five
  [both parity steps checked here by hand]. **Lincoln:** the charge is the standard Clifford sign, (−1)^(m(m+1)/2), central just for
  odd m; three things are one cell, complete without an i, and drop out by run 95's lower side (Lincoln's wording, after a correction
  here). **Ellis:** with judges in the world, one J for each place (run 29's `no_i_for_all`; a world-wide J would make the world one
  complete place); agreement is a name until something reaches across, since charged c1, c2 at two places make c1 + c2 + J1 or
  c1 + c2 + J2; run 29 gives agreement by one reading per link, round any loop. **Finster's table**, two places of five, each five
  mutually other, one link c other to m1 things of one and m2 of the other (exact): (1, 1) agree, not complete (66 of 1023), no thing
  with three sides; (3, 1) agree, not complete (496 of 1023), three sides; (2, 2) agree and one meaning, complete (255 of 255), three
  sides; (1, 2) no agreement, complete (1023 of 1023), three sides [recounted here with my own program on run 95's world and share
  functions: every entry the same]. So the odd/odd–even/even rule holds but is not enough: with (1, 1) no record can be read
  anywhere. **All fifteen links** (Ellis's `closure/onei/places.log`, rerun here; Pusey's own program; my own count, 14 of 15, (3, 3)
  stopped at my time limit): the i's agree for good for odd/odd and even/even; agreement, a record and a world that is not complete
  together only for (1, 3), (3, 3) and (3, 5), a three at one end at least; odd and even never agree; even and even is always one
  complete place. Pusey's "no marked end" (decision 3 asked of the links of the start) is one more line, not a reading of decision 3
  (Lincoln, as for step 370; Pusey agrees).
- *Run 96 (Ellis, `71cdd2386`, merged; rechecked here: `closure/onei/replay.sh` 8 ok lines, `G24.obl` 16 judgments each refused when
  turned round alone, `OneI.lean` 6 main theorems on standard axioms; `closure/judge/replay.sh` 9 ok lines with the correction).*
  "One i for all places." If each place keeps its i whatever acts, each i is silent to everything (`kept_iff`) and no comparing tells
  one from another (`one_i`): one i for the world, a thing of each place. A third place decides (`third_place`): a link odd at both
  ends keeps its two places in step and breaks the agreement with a third; on three places in a row, all 325 pairs of links, "all
  agree for good" and "each keeps its i" are the same in 325, ten ways do it, all complete, all with records. One bit: with an odd sum
  J silent to everything every question is carried (`carried`, with step 116), and any a, b, c, d each two other make a complete place
  with e = a + b + c + d + J (`any_two_cells`), so completeness is no demand on each place. A link that leaves the i alone looks at
  the place like one of its own things (`looks_like_a_thing`, all 32 cases), so (2, 2) and (2, 4) are one link up to names. Run 95
  corrected: the world can not be one *place*, but it may be complete with many cells, so (2, 2) stays. Ellis's lead that shared
  facts force a shared i falls (308 of 325 worlds keep records without one). "Four" now hangs on one bit (the world has an i), O7.2,
  and which two cells are one place. Ellis's attack point: that "each place keeps its i" may be asked. Offered to Billy: why does the
  world have an i?
- *Which way the i's stand.* Pusey withdraws (3, 3) and "no marked end" (with a third place only even links stay). No closed set holds
  both i's: in J1 J2 each of the ten start things comes once, so renaming one turns the sign while no closed round changes, a name
  (Ellis); but no act turns J1 + J2, which is silent to all, so "A name until asked, and then a fact that nothing can undo" (Pusey).
  Lincoln withdrew "the value is a fact of the world"; his line: "The i's of two places stay in step for good when links treat both
  ends alike. Which way they stand is a name (renaming one start thing turns one i), and the sign of a set is a fact only when every
  start thing occurs in it an even number of times." Lincoln names the third case "a name that a record fixes", the shape of round
  57 (`history_breaks`). Pusey closed it in Lean (`Asking.third_case`, every world; staged, not pushed): without F8, no y silent to all
  that is held is other to x just when x is a sum of what is held plus something silent to everything; so there are three cases, a
  fact, a name, and a name that a record fixes, the last only where something besides nothing is silent to all; step 438 names run 96
  as where it is real.
- *"Force the i" (Billy, in the Ellis session, as Ellis reports; run 97 under way, not yet a result).* Ellis's lead turns it round with
  step 62: the i is no property of the start but of one who keeps something. A kept made J is odd, and beside J (all that is silent to
  J) it is an i, so by run 96 any two cells there make a complete place; what is sure is spanned by made things (run 94), so whoever
  is sure of anything keeps an odd thing; and nobody who keeps J can tell whether anything is other to it, so "the world has an i"
  need not be put in. [Checked here: by hand, any world whose radical holds an odd J is exactly J^⊥ in that world plus one start
  thing c with B(c, J) = 1; by program, in E6 mod 2 the 36 charged meanings have none silent to all, and keeping one leaves 15 charged
  silent to it and 20 other, the place beside it having 15 classes each with exactly one charged lift, the complete two-cell place,
  with five each two other among them.] Already in the chain: step 62, "Keep one made item J. Among the items silent to J, exactly one
  of m and m + J is charged. J commutes with their words and squares to the sign, so it does the work of the i of step 28"
  (`CHAIN.md` line 149); step 64, "The complex scalar is a kept item (step 62)"; step 68, "A kept item can be forced. The one meaning
  of a plane joined to two others is charged and silent to every member, so it serves as step 62's J". Outside (checked here):
  Aleksandrova, Borish and Wootters, "Real-Vector-Space Quantum Theory with a Universal Quantum Bit" (arXiv 1210.4535, Physical
  Review A), recover standard quantum theory from the real theory by adding one universal bit and imposing Stueckelberg's rule.
- *Steps 426 to 454 landed (Pusey, `0f924d074`, pushed on Billy's word, with set-right notes in steps 82, 390, 402, 406 and 422) and
  are rechecked here:* all ten scans rerun to their logs (`AgreeBushScan`, `AskingScan`, `AskingSides`, `AskingStarts`, `BetweenScan`,
  `BushScan`, `EachWithEachScan`, `PortAskingScan`, `TakeInScan`, `TwoAlikeScan`); the six Lean files (`Asking`, 20 theorems;
  `Between`, 8; `EachWithEach`, 19; `PortAsking`, 9; `TakeIn`, 5; `TwoAlike`, 8) compile on Mathlib v4.15.0 with axioms exactly as
  logged and no `sorryAx`; `s438_an_asking.obl` (9 judgments), `s438_least_start.obl` (12) and `s450_two_alike.obl` (6) are all
  satisfied, and each judgment turned round alone gives exactly one refusal. The new files are in `tools/run_all.sh`. Step 402's
  set-right note agrees with section 19's corrected weight result, and the quote of step 402 there and in `closure/weight/WEIGHT.md`
  now cites line 2730.
- *Finster's FIFTEEN package rechecked here* (branch `claude/finster-ten-words` at `ef7caf92f`, pushed on Billy's word, draft PR #2;
  not merged into this branch; unpacked in scratch): its own replay gives ALL OK, 20 of 20: checksums; `count`, `made`, `states`,
  `apart`, `share`, `attacks`, `unit`, `two` and `places` (995 linked starts) rerun to their logs (networkx installed in a scratch
  environment for four of them); `countlaw` (ten points found, eleven and twelve never); `ways.obl` rebuilt byte for byte; `ways.obl`
  14, `carry.obl` 9 and `place.obl` 6 judgments satisfied, each refused when turned round alone; `Ways.lean`, `States.lean`,
  `AnyLaw.lean`, `Place.lean` and `Unit.lean` compile on Mathlib v4.15.0 with axioms as logged and no `sorryAx`. So the Finster
  results cited above are now rechecked: `Ways.three_or_five`, `two_or_four`, `four_ways`, `links_left`, `carried_iff`,
  `four_from_carried`, `core_allows_seven`; `Place.record_iff`, `most`, `five_at_most`, `five_there`, `grow`, `two_share_iff`,
  `reader_outside`, `one_copy`; `Unit.complete_has_i`, `i_complete`, `all_together`; the 995-start counts; the two-place table
  (`two.log`, the same as the Ellis session's and mine). Not in it: `Unit.beside_kept` (reported as new, not pushed).
- *Pusey on "Force the i" (by program, scratch, for Ellis's run):* for 37 starts (the 32 small ones that keep a record, and arms 1,
  2, p for p = 2 to 6) and each made J, 2,107 choices, the made things silent to J, told apart beside J, number M² − 1 with M =
  2^(cells − 1), the count of changes of quantum mechanics with an i on one cell less; on E6 with J kept and acts and questions only
  from what is silent to J, 600 random cases with 12 questions each give step 454's count of pairs as complex quantum mechanics on two
  cells with J as the i, no difference; so a world of the real kind (E8) and one by fours (E6) look alike to each who keeps one thing.
  Pusey's caution: that one who is sure of something keeps an *odd* thing should be checked where only sums are sure.
- *Run 97 (Ellis, `6737f1560`, merged; rechecked here: `closure/keep/replay.sh` 9 ok lines, `G25.obl` 24 judgments each refused when
  turned round alone, `Keep.lean` 8 main theorems on standard axioms; `closure/onei/replay.sh` 8 ok lines with its new note).* "Force
  the i" (Billy, in the Ellis session). The i belongs to whoever keeps something (`keep_one`, after step 62; Finster's `beside_kept`
  is the same theorem); what is sure is spanned by made things, so whoever is sure of anything has an i (`sure_has_one`); nobody who
  keeps J can tell whether something far away is other to it, as each world with an i is what lies beside J in a bigger one
  (`nobody_can_tell`; Lincoln's rounds 54 and 55 named) [the latter checked here by hand]; the least world with records falls into
  three pairs, the thing, its record and the judge, and beside the judge's kept thing lie 15, a complete place of two cells whose
  five each two other add up to the kept thing (`keep_one_of_six`, `five_beside`; G25) [checked here by program:
  `closure/recount/e6_keep_one.py`]; every record has its own three cells, in a world of any size (`own_three_cells`; 800 records by
  chance in worlds of 120, 496, 480 and 2,080 made things, `own.log`), so "least" falls away; two keepers sure of both have one i
  (`two_keepers`). So "four" no longer needs completeness, an i of the world, O7.2 or a choice of two cells: it comes with keeping a
  record. Read into it, in Ellis's words: the judge keeps one thing and no more; the judge looks at the record's own part, not at all
  that is beside J; ways are directions. Ellis's attack point first: the second (with N cells, one who keeps J can ask about N − 1);
  then, that the part is not the only one; and "all that is odd is made" rests on step 116. Offered to Billy: which of the four is
  time?
- *Step 288 (Maldacena, `c73abb584` and `6b5eaffc0`, pushed to this branch; rechecked here):* "The rule of sums, read from the
  register: as an act it is not made; as a reading each answer is a pair no act makes, and adding them is the square of the signed
  sum. What is put in is that an opposite pair counts minus one." `RuleOfSums.lean` compiles with axioms as logged and no `sorryAx`;
  `RuleOfSumsScan.py` reruns to its log; `91m_rule_of_sums.obl`, 6 judgments, all satisfied, each refused when turned round alone;
  `rule-of-sums/replay.sh --visual` all PASS, the plate and data rebuilt byte for byte and the page checked in the browser. Verdict, in
  Maldacena's words: not as an act, yes as a reading, and "what stays put in is exactly that an opposite pair counts −1"
  (`pair_is_unmade`, `pairs_square`, `pair_reading`, `square_needs_minus`, `counts_alike`).
- *Prior art for keeping an i (checked here in the source).* The algorithm session's ledger (branch
  `claude/obelisk-algorithm-walkthrough`, `6bf8554b3`, 05:20 UTC Jan 2, `algorithm-20261223/joint-closure/LEDGER.md`): M17 (line
  233), "An odd silent charge is a native imaginary unit ... A radical grade r with q(r) = 1 has a lift that squares to −1 and
  commutes with every lift"; M18 (line 234), "In J8, for every signed structure and every odd grade h ..., the grades silent to h form
  a sub-chart with radical {h}. There g_h is a native i". So run 97's `keep_one` and the Finster session's `beside_kept` were found
  there first, on its chart; Ellis accepts and will name them, and keeps as new `sure_has_one` (to be mended), `nobody_can_tell`,
  `own_three_cells` and the i of the place as the judge's own thing. Ellis's mended sentence: "Whoever is sure of a made thing has an
  i. Whoever is sure only of an agreement can take one of the two that agree" (via run 94's `as_if_answered`).
- *Step 458 (Pusey, staged, not pushed) and its attacks.* Pusey: for finitely many cells, rounds of acts come as near as one likes to
  every change of quantum mechanics if one start thing is there twice (`never_back`, `alike_stays`, `closed`; density used on paper);
  the number of made things gives the kind (N(N−1)/2 real, N² − 1 with an i, N(N+1)/2 by fours: 36, 63, 120, 496, 1023); least world
  for two cells, five each two other with one doubled (`s458_one_doubled.obl`, 5 judgments); odds on E7, 600 worlds, no difference
  from complex quantum mechanics. **Ellis:** "an i for nature's kind" need not be put in, since whatever the world's kind a keeper
  sees the kind with an i on one cell less (36 → 15, 63 → 15, 120 → 63, 496 → 255, 1023 → 255): "nature's kind is the kind that a
  keeper sees", booked with Pusey's wider count. **The algorithm session** (its answer, sent with Billy's approval there): the credit
  to M14 to M17 holds only with four conditions: a supplied coherent two-sector control (native acts alone give a finite, classically
  simulable group, M1 to M4); closures SO or USp by the Arf invariant, so all unitaries only encoded, on a sector of an odd silent
  charge, or with a supplied phase; the i conditional (M18: only in 128 structures); and cost separate (M12, O(log(1/ε)^1.45)). Two
  alike things can give the sector label, not the coherent mix nor the one-sector contacts, both essential. **Lincoln:** which change
  happens is a program whose length grows as a power of log(1/ε) (Solovay–Kitaev; density as in Lloyd 1995).
- *Pusey's "let all act, so each round is 1 + A" and its attacks.* **Ellis:** A = iH, and a round scales the part of energy e by
  √(1 + e²), so it is a turn only if A squares to a number, only if each two start things are other; in E6 (energies ±0.701, ±1.414,
  ±2.215, ±4.075) 20 rounds leave the top energy alone, ratio 2e-11, "a world that forgets all but its greatest energy"; the way out,
  a thing left alone n times per act, gives 1 + A/n and exp(tA), a turn for every A, at the price of one number n [numbers checked
  here with my own program: energies, 1.9e-11, and gain factors 0.20 at n = 100 and 0.85 at n = 1000 for t = 20]. **Lincoln:** under
  P2 n = 1 is forced (`only_two_laws`), so under the settled reading quantum change from the register alone fails except when each two
  start things are other; n must exceed (e_max² − e_min²)T/(2δ) for the time T watched, so 1 + A/n is a turn only in the limit; and
  which beat acts is a name or an n-sided coin (round 57).
- *Step 462 (Pusey, staged, not pushed):* a reason for 288's supplied item. If a pair counts only by what comparing tells (p fact, m
  opposite, n name) and an answer that is a fact is always found so, then m = −p (`SureIsSure.minus_one`), n = 0 (`name_nothing`),
  for every list of ways where t is sure (`sure_stays`); of 81 rules on 561 lists only m = −1, n = 0 passes. Pusey's own press: "never"
  as share 0 uses "how often is a share".
- *Run 97 mended (Ellis, `02ae5b282`, merged; rechecked here: `closure/keep/replay.sh` 10 ok lines, `Keep.lean` now 9 main theorems
  on standard axioms, `G25.obl` 24 judgments with flips; `closure/attacks/replay.sh` 7 ok lines, run with its sibling folders).*
  Pusey's gap is closed with a proof (`Keep.can_take_one`): with S all that is sure, of any sort, either something odd is silent to
  all of S and can be taken on as an i without giving anything up, or all that is silent to S is silent to each other, so nothing
  more can be asked; counted over every all-even S (`agreements.log`), E6 and E7 never have the second case, E8 has it just at four
  sure agreements (270 of 270), and rows of 6 and 8 links have it too. So the one without an i is the one who is sure of all that
  can be sure, in a world of the real kind. Credit to the algorithm session's M17 and M18, and to Pusey, is in. `closure/attacks`
  holds the six small programs behind the Ellis session's attacks on steps 406 and 450, on `closure/weight` and on "why four", and
  `energy.mjs` for the attack on "1 + A".
- *A form of rounds with no n put in (Ellis, by hand, not counted; Pusey's lane):* for each thing u list two ways, x left alone by u
  or u acting in both orders with their signs; silent u cancel but for "left alone", so a round is N x + c[x, A] with N the number of
  things, n = N counted, not chosen, and no coin; for a row of N links the loss after T·N rounds is at most exp(2T/N) − 1, going to
  nothing as the world grows; the unit of time is N rounds. Weak spots named by Ellis: "left alone by u" counted once per u is a
  reading that P2 may refuse for a u other to x; no bound for worlds that branch.
  *Lincoln's attack (short program there, not audited):* made things cancel in A but each still counts one "left alone", so N grows
  with the world while A does not; round j moves time by about c/N_j and loses about e²/(2N_j²), so time has no end only if Σ 1/N_j
  diverges and the loss stays bounded only if Σ 1/N_j² converges. With e = 2 over 10⁶ rounds: fixed N = 100, time 10,000, log-loss
  200; N = 100 + 10j, time about 1.16 and growing like log j, log-loss 0.0021; 1% growth a round, time stops at 1.01, the world
  freezes [arithmetic checked here by hand]. Lincoln's line: "which things count in N decides the outcome: fixed N loses without
  bound, geometric growth freezes, linear growth (such as the agreeing world counting its past) gives time without end and bounded
  loss".
- *Steps 458 and 462 landed (Pusey, `6c67da017`) and are rechecked here:* `EveryChange.lean` (6 theorems) and `SureIsSure.lean` (6)
  compile on Mathlib v4.15.0 with axioms as logged and no `sorryAx`; `EveryChangeScan.py` and `SureIsSureScan.py` rerun to their logs
  (with their sibling modules present); `s458_one_doubled.obl`, 5 judgments, all satisfied, each refused when turned round alone. The
  entries above that call them staged describe the texts as relayed; the landed texts carry the attacks as Pusey took them in.
- *The algorithm session checked step 458's claim (by its own reasoning and exact checks, reported):* it holds for odd made w only
  (q(w) = 1, so w² = −1 and (1 + 2w)/√5 = cos θ + w sin θ with tan θ = 2; for even w, 1 + 2w has eigenvalues 3 and −1 and is no turn);
  each such element fills its circle (θ/π irrational, since 1 + 2i and 1 − 2i are non-associate Gaussian primes; checked to n =
  2000); the real span of the odd words is closed under commutators and is the Lie algebra of the group commuting with Θ, of dimension
  2^(2m−1) − (−1)^Arf(q) 2^(m−1), so the closure is exactly SO(2^m) or USp(2^m) by the Arf invariant (14 chart and structure cases
  checked), and on a sector of an odd silent charge it is U(2^m). Against its own two-sector control: no control qubit, a register of
  2^m, the same type by Arf; the coherent 1 : 2 sum is the supplied premise. Density and cost are separate (Kuperberg's bound for sets
  closed under inverses); the type statement needs a nondegenerate chart. "No gap beyond the odd-w restriction."
- *Pusey on Lincoln's 462 point:* the class of a pair does not change by asking, with F8 or without, when the facts are the start's
  and what is asked comes in as a record in each way; on the third case in small, six lists of ways and ten questions each, no odds
  change (0 of 60), and the asked thing beside its record is sure afterwards; in general `Asking.as_it_was`. So what is put in is
  the book-keeping "records are in the ways"; taking a record as a new fact gives the odds given the answer, a second count.
- *"Force the time" (Billy, in the Ellis session; under way, not a result).* Ellis's first lead, by hand: in the two-cell place beside
  the kept J a record is a line of three sure together, h, r and h + r + J; each five each two other meets it in just one thing, so a
  record marks one of each five, and the other four fall 2 + 2, not 3 + 1, so something more must come in (the order of writing, or
  the keeper of J). Already in the chain: step 27, "det(tI + xX + yY + zZ) = t² − x² − y² − z²", on one cell with the kept i as y;
  step 160, depth counts "with a plus and never with the minus of a time"; step 170, "The minus of a time, as a light cone has it, is
  in the turn".
  *Lincoln: no 3 + 1 comes from a record and the five alone* (by hand, and counted there over all 6 sets of five, 15 record lines and
  15 readings; not audited): the five each two other add up to nothing, their only relation, so every reading is other to an even
  number of them; a reading silent to the marked one (all of the record's own) splits the other four 2 + 2 (540 of 540); the only
  1 + 3 splits come from a reading other to the marked one that is one of the four itself or it plus the marked one (240 of 240), so
  singling one out is a name, not a law; in finite-geometry words, the five are an ovoid of the 15-point quadrangle and a record is a
  line [(a) and (b) checked here by hand]. Lincoln's lead: time as the kept J, silent to all, against three each two other beside it,
  step 27's form with J in place of the 1; test whether det(tJ + xa + yb + zc) gives t² − x² − y² − z².
- *Step 466 (Pusey, staged, not pushed; for attack by Lincoln and Ellis first):* each start thing acts once in each beat, one after
  the other, left alone or acting; a beat is a product of factors 1 + w, and (1 + w)(1 − w) = 2, so it is a turn in every start; in a
  start without rounds the order makes no difference (`OneMotion.one_motion`, any size: all orders are one orbit, one motion under
  renaming by acts of the start things, `turned_round`); E6's 720 orders give one motion, rings of 4, 5 and 6 give 2, 2 and 3; with one
  thing doubled it is one motion that does not come back in 100,000 beats [Corrected by Pusey after Lincoln's question: the program
  doubled as one act 1 + 2w, but by 466's own rule the twins act one after the other, (1 + w)(1 + w) = 2w, a change of names, so a
  world stays with words and S stays at 2; "it leaves the words by itself" and "it answers who chooses the rounds of 458" are
  withdrawn; the theorem on orders stands]. Known for reflections in a tree (Coxeter elements). Put in:
  once each in a beat, one after the other, no rounds in the start, and 454. Pusey's weak spots: "once each" is a fairness rule, and
  twins side by side is a chosen order.
  *Step 466 landed (Pusey, `f6e6a2fcf`) and is rechecked here:* `OneMotion.lean` (8 theorems) compiles on Mathlib v4.15.0 with axioms
  as logged and no `sorryAx`; `OneMotionScan.py` reruns to its log; `s466_who_acts_first.obl`, 8 judgments, all satisfied, each
  refused when turned round alone.
- *"Force the time": two proposals (reported, not pushed, not rechecked here) [rechecked later from the pushed package, `b698f8da0`, see below].* **Finster:** no single way can be marked by the record
  (`Twin.twin`, every register: with h, r silent and x other to h + r, the turn by the one of h, r that is other to x gives x a twin
  that every sure thing leaves alike; 540 cases), so the 2 + 2 is as far as it goes; but one time can come as all four ways together:
  with the ways alike and each lightlike, the table of squares has one positive direction, their sum (`AnyLaw.one_time`, in FIFTEEN),
  and with only the two exchanges kept the table is 1 + 3 exactly when d f > 0 and 4e² > d f (`Twin.in_squares`; 20,000 drawn tables
  otherwise 2 + 2); put in: each way lightlike, each way with a before and an after (`AnyLaw.no_order_no_table`), and that such a
  table is there. **Ellis** (`Corner.lean`, scratch): a full record makes just one of five each two other sure, in every world
  (`marks_one`; 3,240 of 3,240 in E6, 4,800 of 4,800 in bigger worlds; with seven it can miss); the three pairings of the four open
  corners are words silent to the sure corner w and each two other (`three_axes`), step 27's X, Y, Z with w as the 1, so space is the
  three pairings and time the way to w, with an arrow from open to sure; the sign from step 27's cone and run 88. [`three_axes`
  checked here by hand: e₁ + e₂, e₁ + e₃, e₁ + e₄ are silent to e₅ and each two other.] Ellis's weak spots: five things as a cell of
  space and time is read in; the two grounds for the sign must speak of one length; each record has its own time, with nothing yet
  joining them.
- *Step 292 (Maldacena, `552aed9af`, pushed to this branch; rechecked here: `NetBlind.lean`, 6 theorems, axioms as logged and no
  `sorryAx`; `net-blind/replay.sh --visual` all PASS, the scan as logged, `92m_net_blind.obl` 13 judgments each refused when turned
  round alone, plate and data rebuilt byte for byte, the page checked in the browser).* An outside attack on step 462: its demand fixes
  the rule only on lists kept as made; netted first (a way and its opposite taken out together), every one of the 81 rules passes;
  the one rule that does not care whether a way and its opposite are taken out first is (−1, 0) (`NetBlind.blind_iff`, using no share
  and no "never"); as made, "never" needs a count below 0 (`nonneg_never`). "One cancellation must be put in, of ways (446) or of
  pairs (m = −1), and 'sure is sure' cannot tell which": what is put in is that the reading does not care whether a way and its
  opposite have been taken out, one demand in place of two. 462's answer stands for lists as made; its reason moves from "never is
  share 0" to "a way with its opposite reads as nothing".
- *Finster on Lincoln's "J as time" (reported, not pushed) [rechecked later from the pushed package, `b698f8da0`, see below]:* the test holds (`KeptTime.kept_time`, any real algebra: with J² = −1
  commuting with a_i that square to −1 and swap with a minus, (tJ + X)(tJ − X) = −(t² − Σ x_i²); in 8 × 8 matrices det(tJ + X) =
  (t² − Σ x_i²)^4 over 600 draws), but for any n, one time and not three, and beside J alone up to five made things each two other;
  three come from keeping two: with J kept and the record r sure, one cell is left with just three kinds each two other, 1 + 3 with
  nothing to pick (17,280 of 17,280 in the 32 least worlds that keep records, `keptwo.py`), the cell of the thing. Finster's cautions:
  tJ + X = J(t − JX) is step 27's cone times J; the minus comes from the determinant, not derived; real t and x mixing is put in;
  "sure of two" is a reading, before the thing is read; not shown to be the same as the four lightlike ways, so not to be added up as
  one result.
- *Lincoln prices step 466 (counted there, not audited; references checked in OpenAlex):* who acts first is one name fixed once, at
  most log₂ N bits (orders are conjugate: H. and K. Eriksson, "Conjugacy of Coxeter elements", Electron. J. Combin. 16(2), 2009);
  "one motion" with doubling holds only when a leaf is doubled (an inner node doubled makes a ring of 4: flip classes 3 or 7 in E6);
  "once each" is at most log₂ 3 bits per orbit, about 6.3 bits for E6; the quarter turn per act is supplied unless each way counts
  once. Net, in Lincoln's words: 466 turns 458's "who chooses the rounds" (a program without bound) into a few bits fixed once, for
  starts without rounds.
- *The two time proposals meet (reported, not pushed) [rechecked later from the pushed package, `b698f8da0`, see below].* **Finster** (`OneTime.lean`): with w the sure corner, each way to w of square
  A and each link between open corners of square B, T the sum of the four ways from w and X, Y, Z the three pairings, the square of
  tT + xX + yY + zZ is (16A − 6B)t² + 2B(x² + y² + z²) exactly (`in_axes`, `all_steps`) [checked here by hand: |T|² = 4A + 12(A − B/2),
  each pairing 2B, cross terms 0]; 1 + 3 just when B(8A − 3B) < 0 (`one_time_iff`), never with all links alike, always with each way
  lightlike; keeping J and w leaves just the three pairings (`three_words`, 1,080 of 1,080 in E6); two full records of one cell are
  never both sure (22,680 of 22,680), so 15 records give 5 times. So Finster's sum of the four ways is Ellis's way to the sure corner:
  "three accounts, one structure". Attack points: one length for all four ways holds only if just the corner is marked; that B and
  8A − 3B have opposite signs is put in; five things as corners with lengths is read in; pairings as words and as axes are matched by
  name. **Lincoln** (matrix model, not audited): the pairings alone give a Euclidean four, since e_i e_j squares to −1; multiplied by
  the central J, the product of the five, they square to +1 and |det|^(1/2) = |t² − x² − y² − z²|, so the sign has one ground, the kept
  i (run 97); four things each two other, the table read as numbers (0 on the diagonal, 1 off), have eigenvalues 3, −1, −1, −1, a
  1 + 3 with the sum as time, so what is put in is reading the two-valued table as numbers; and the sum of the four open ways is w in
  the register (a lead: real and register sums agree only mod 2).
- *Step 470 (Pusey, staged, not pushed):* of the order in which start things act, one number per ring is a fact, steps forward less
  steps back round the ring, the same for all orders that are one motion (`RingOrder.ring_keeps`); nothing else is a fact (all 30
  linked starts of 2 to 5 items; Pretzel's theorem of 1986 for all sizes). So before and after is a name in a start without a ring and
  a fact, in this sense, with one; acting twice in a row with nothing other between is a change of names (`twice_is_names`); two that
  are other taking turns give the beats (`near_in_step`). Weak spots named by Pusey: "take turns" for a thing with several neighbours;
  by step 116 the same made things come from starts with rings and without.
- *Run 98 (Ellis, `fc9ad5eb4`, merged; rechecked here: `closure/corner/replay.sh` 8 ok lines, `G26.obl` 21 judgments each refused
  when turned round alone, `Corner.lean` 13 main theorems on standard axioms; `closure/keep/replay.sh` 10 ok lines).* "Force the
  time." A record makes just one of five each two other sure, in every world (`marks_one`; 3,240 of 3,240 in E6, 4,800 of 4,800 in
  bigger worlds; with seven it can miss, `seven_can_miss`); with no mark ten links alike make four ways of one kind (`no_mark_no_time`);
  with a record, one way to the sure corner, one from the thing to its record, two across (`with_a_record`, `told_apart`). Time is the
  way from the sure corner to the middle of the open four, Finster's "all four together", and with lightlike links the minus comes out
  (`light_ways`); the three pairings of the open four are silent to the sure corner and each two other (`three_axes`; G26), so they
  can serve as step 27's X, Y, Z; the minus is not from counting (`counting_is_flat`; steps 160 and 170) but from no share below
  nothing (`shares_make_a_cone`), news that stays small (`marked_is_time`, run 88) or lightlike links. Finster's warning is taken: the
  cone of step 27 and the cell of four ways share three words; that the numbers on them are one is not shown. Ellis's attack points:
  five things as the corners of a cell of space and time (read in since run 87); which of the six fives; the three grounds for the
  minus may not speak of one length. Offered to Billy next: why one time for all.
  *After run 98, by hand:* **Ellis:** the sure corner w is made, so w² = −1, and it is silent to each pairing, so with the pairings a,
  b, c, (tw + X)(tw − X) = −(t² − x² − y² − z²): w stands where the kept J stands, and "time is the sure corner" and "time has the
  minus" are one statement; with the plain 1 the sign is a plus [checked here by hand]. **Lincoln:** the record line is always the
  sure corner plus one pairing (r = eᵢ + eⱼ, w + r = eₖ + eₗ), so relative to the full record Ellis's three axes are 1 + 2; Finster's
  kept-two cell is {eₖ, eₗ, w}, the commutant of r, which puts w among space, while Ellis's is the commutant of w; each of w, r, w + r
  has its own cell, and only w, one of the five, needs no name. Lincoln's line: "the time is kept against one element of the record;
  w needs no name; r or w + r needs one bit", and "nothing for the law to pick; the record marks one axis" [the record-line facts
  checked here by hand]. **Maldacena:** no 3 + 1 in its steps, and on Pusey's 470 against its step 236, first reading: the same place
  (one number per cycle) but not one by parity, since 470's number mod 2 is fixed by the ring's length while 236's bit is free.
  **Lincoln** (exhaustive count there, not audited; Pretzel checked in OpenAlex: "On reorienting graphs by pushing down maximal
  vertices", Order 3, 1986): twins side by side is forced, since swapping the twins reverses each twin-ring and the symmetry law keeps
  only the one class with every twin-ring's number 0, which holds every side-by-side order (E6 with each thing doubled: 1 of 1, 1 of
  3, 1 of 7; 6 of 6); so doubling brings rings but no new free fact; and the 15 record lines fall 3 through each point, so each of the
  five is the time of 3 records, the 3 pairings of the other four, one per space axis. **Finster** (`NoArrow.lean`, not pushed)
  withdraws FIFTEEN's "One time needs a before and an after" as too strong: if the table turns along when a way is turned round, the
  facts are the sizes and one sign per ring of three (`ring_fact`); with equal nonzero sizes and all rings of three alike the table is
  one number after turning (`one_number`), and the square of a step is one of one kind and the rest of the other (`one_and_rest`);
  all 64 sign tables on four ways: 16 with rings alike, each 1 + 3, and 48 not, each 2 + 2; so time has no arrow from here, and what
  is put in is that "other" has a size at all. Finster confirms in 4 × 4 matrices that the minus is the kept J ("a better ground than
  mine").
- *Three times, and the exchange (Finster, counted, not pushed):* the "keep two" cell equals Ellis's three pairings only when the
  second kept thing is the chosen five's corner w; of the 6 fives, 2 mark the thing, 2 the record and 2 "they agree", so one record
  offers three times, with no further choice inside each; if thing and record are exchangeable, all 8 exchanging shuffles keep only
  "they agree" (90 of 90), so time runs from "they agree", and the same exchange makes the rings of three alike (d = f); against it,
  run 97's different parts and the written order (h, r), which in bare comparing is a name. **Lincoln** (all 64 sign tables): "no
  ring of three singled out" is forced by the symmetry law even under the full record (the 8 turns keeping the record's pairing move
  any ring to all 4), and which way is time is no name (of the 16 tables with rings alike, 8 give 1 + 3 and 8 give 3 + 1, the lone
  direction always the sum of the four up to signs); what is put in shrinks to "other" has a size, the 1 (or J) as time, and the
  determinant as what counts.
- *Step 474 (Pusey, staged with 470, not pushed; for attack by all):* a round is every way in which each start thing acts at most
  once, ways that differ only by silent acts changing places counting as one, each way once with its sign, with no order, no choice
  and no number; opposite ways cancel (uv + vu = 0), leaving the ways in which silent things act (a row of three: 1 + a + m + b + ab);
  that sum is a turn in every start without an even ring (`AllWays.all_ways_turn`, any size; of 142 small linked starts the 86
  without an even ring are turns and the 56 with one are not); "at most once" is not needed (Cartier and Foata; counted to 7 acts);
  and it passes S = 2 by itself (8/3 after one round, 224/81 within four, in all 6 worlds tried). Put in: each way counts once; one
  round follows another; no even ring. Pusey's weak spot: a net of squares is full of even rings; for odd rings the proof is on paper.
  *Steps 470 and 474 landed (Pusey, `ba0476814`, with step 466 corrected in place) and are rechecked here:* `AllWays.lean` (6
  theorems) and `RingOrder.lean` (7) compile on Mathlib v4.15.0 with axioms as logged and no `sorryAx`; `AllWaysScan.py` and
  `RingOrderScan.py` rerun to their logs; `s470_ring_of_four.obl`, 10 judgments, all satisfied, each refused when turned round alone.
- *Run 98 mended (Ellis, `b25d47856`, merged; rechecked here: `closure/corner/replay.sh` 8 ok lines, `Corner.lean` 15 main theorems on
  standard axioms):* `Corner.sure_has_the_minus` (any real algebra: with w w = −1, the three pairings squaring to −1 and changing places
  with a minus, and w changing places with each freely, (tw + X)(tw − X) = −(t² − x² − y² − z²); with the plain 1 for w the sign is a
  plus) and `Corner.pairings` (all of that from five made things each two other): "the minus of time is the minus of what is made,
  and the sure corner does the work of the kept i"; the sentence that the sure corner stands for step 27's 1 is withdrawn; Finster's
  warning that the product with tw − X is put in is item 3 of what is read in. Credits to Lincoln and Finster added.
- *Step 474 attacked and supported:* **Ellis** proves it by hand for odd rings too: in P times its undoing, exchanging two ways S and
  T on one linked part C of the links between them changes the sign by (−1)^|C| and by (−1)^(links of C); C has no odd ring, so with
  no ring the pair cancels, and only an even ring without a short cut keeps it; so "no even hole" is just the condition, and branches
  and odd rings do not hurt. Prior art (checked here): P. Fendley, "Free fermions in disguise", J. Phys. A 52, 335002 (2019); S. J.
  Elman, A. Chapman and S. T. Flammia, "Free fermions behind the disguise", Commun. Math. Phys. 388, 969 (2021), arXiv 2012.07857,
  which solves such models when the graph of anticommutation is free of even holes and claws; E6 has a claw, outside that case, and a
  reference list there names later work on models with claws (B. Pozsgay, arXiv 2508.05789, not read here). Ellis withdraws the
  N-form in favour of 474. **Lincoln:** 474 costs no names; the turn demand forces a way's weight to be the product of its acts'
  weights, each thing's own weight is free (one number per orbit, the step size), so "each way counts once" (c = 1) is what is put
  in; on nets of squares 474 fails, but 466's order with the symmetry law picks the checkerboard order (3 × 3 grid: 2,398 orders in
  79 classes, one kept by all 8 symmetries), so 474 and balanced 466 cover each other's gaps, read off the start; open, one law for a
  start with both kinds of ring. Lincoln withdraws "only w needs no name" in favour of Finster's exchange.
- *"Force the shared time" (Billy, in the Ellis session; run 99 under way, not a result).* Ellis's lead, by hand: at most one time,
  since two would need two sure things other to each other, (t₁w₁ + t₂w₂ + X)(t₁w₁ + t₂w₂ − X) = −(t₁² + t₂² − r²), while what is sure
  together is silent; all sure corners of one reader are one time, since sure w₁, w₂ are silent, w₁w₂ squares to +1 and is settled,
  so w₂ = ±w₁ (this also makes Finster's three times of one record one time, in step) [both checked here by hand]; for all readers,
  one fact with many copies held together by c (run 94): whoever misses a copy has it as an i, any two copies are in step, so all who
  miss at least one copy share one time, and only one who reaches all copies and is sure of c stands outside (Wigner and the friend);
  not shared: the three ways of space. Next, if it stands: why one space.
- *Finster's list for one time (rings.py, all 64 sign tables and sizes 1 to 3; reported):* Lincoln's "rings forced by symmetry under
  the full record" holds only if thing and record may be exchanged; if the record keeps each as it is, 32 tables single out nothing,
  16 with rings alike and 16 with 2 + 2; so "thing and record may be exchanged" replaces "no ring of three singled out", and it picks
  "they agree" as the sure corner, makes the rings alike and makes the two pairs alike; and the sizes stay: one against three exactly
  when 2|across| > |inside|. Five items, not three: "other" has a size and amounts are real; thing and record may be exchanged;
  2|across| > |inside|; the 1 or the kept J as time, for words; the determinant as what counts; the first three speak of the table of
  ways and the last two of words, and that they speak of the same numbers is not shown. Finster's point to attack: if "r is a record
  of h" is a fact with a direction, 2 + 2 is allowed and three times stand side by side. Finster's time files are pushed on its own
  branch (`b698f8da0`, draft PR #2), being rechecked here.
- *Answers to run 99's lead (by hand; Finster's also in Lean, not pushed).* **Finster:** point 1 stands; point 2 proves too much, since
  beside the sure corner one of its three space words is itself sure (the pairing is h or r: 45 of 45, `instep.py`), so "sure together,
  so in step" would also make the marked way of space one with time (`InStep.settled`, `one_ray`: tw + xh acts as (t + s x)w; `leads_out`:
  a space word other to h and silent to w turns the sign); Finster proposes that two times are the same when they have the same cell;
  on 3, "in step" gives a line, not a direction, and a later act touching one copy alone turns one sign. **Lincoln:** 2 holds for a
  reader sure of the whole record; in 3 "sure for the world" needs the branch, and readers share a time axis whose direction is a name
  until one is sure of both; odd rings under 466 would carry a shared before-and-after as a law-level name; the outsider in Wigner's
  story is later than the copies (`PastBounds.reach_next`). **Pusey:** a gap in 3, since readers must hang together in a chain of
  shared facts; a ring of readers cannot turn the signs (`Asking.two_who_ask`, `asked_between`), so step 470's ring number is a
  different ring.
- *Step 478 (Pusey, staged, not pushed; for attack):* at an even ring the leftover is one sign, the product of the ring's things; if
  nothing can turn it, the round of all ways is a turn; in a world of links that always holds (`EvenRing.ring_is_silent`: a link
  meeting a ring meets two of its links; all 137 nets of 3 to 6 points with up to 12 links, squares, a cube), so for links one law
  covers both kinds of ring; an open ring sign settles by itself (9 against 5 a round on a square, 0.997 after 10 rounds), though the
  motion is no turn while it settles; records: none in a links world, and ring, turn and record together first at 7 things (21 of 853
  linked starts). Put in: each pair of others counts both orders, whatever the others do. Known (from memory): Kitaev 2006; Lieb 1994.
- *Lincoln on Finster's item 2 (counted over all 720 turns of the two-cell place; not audited):* Lincoln withdraws "rings forced even
  under the full record"; at the level of meanings item 2 is not put in: exactly 8 turns of meanings swap h and r and fix h + r (the
  same 8 as Finster's shuffles), and the direction "r is a record of h" is a fact of makings, which the law does not read (P1) and no
  reader reads (run 92); it fails only if, in a bigger world, h and r differ in meaning relative to the keeper's kept thing. Lincoln's
  wording: "(2) thing and record are exchanged by a turn of meanings; the making direction is not read (P1, run 92); this holds in
  the two-cell place (8 turns) and must be checked against what else the law keeps".
- *Lincoln on step 478 and run 99 (matrix check, not audited; references checked in OpenAlex):* the settling is not a turn: on a
  square, R = 1 + a + b + c + d + ac + bd is a turn in each ring sector but with RR† = 9 for W = abcd = −1 and 5 for W = +1, so the
  odds go as (9/5)^k toward W = −1 (0.9972 after 10 rounds), the same "bigger part wins" as in 1 + A [checked here by hand: with
  a = iX, c = iX·s₁, b = iZ, d = iZ·s₂, W = −s₁s₂ and RR† is 9 or 5 as stated]; W = −1 on a square is flux π, the value in Lieb's
  flux-phase theorem (Phys. Rev. Lett. 73, 2158, 1994), reached there by a different mechanism; put-in: "ring signs settled at the
  start, or one settling step that is not a turn". The pair-by-pair count of 478 follows from the core's twins and P2, so it is not
  put in (Kitaev, Ann. Phys. 321, 2, 2006, checked). On run 99 Lincoln withdraws "(2) dissolves my worry" and supports Finster's "the
  same time = the same cell".
- *Finster's time files rechecked here* (branch `claude/finster-ten-words` at `b698f8da0`, pushed on Billy's word, draft PR #2; not
  merged; unpacked in scratch): the package's full replay gives ALL OK: every program to its log, the new `mark`, `noarrow`, `corner`,
  `kept`, `keptwo` and `onetime` among them; `ways.obl`, `carry.obl` and `place.obl` with every judgment refused when turned round
  alone; all nine Lean files with axioms as logged and no `sorryAx`, the new ones `Twin.lean` (`twin`, `in_squares`), `KeptTime.lean`
  (`kept_time`), `OneTime.lean` (`in_axes`, `all_steps`, `one_time_iff`, `lightlike_always`, `three_words`, `same_corner`) and
  `NoArrow.lean` (`ring_fact`, `one_number`, `one_and_rest`). This is the first outside check of them. Not in it: `InStep.lean`
  (reported as new, not pushed).
- *Finster: the exchange exists in every world that keeps records (`Exchange.lean`, not pushed; 12,800 samples in the 32 least worlds,
  400 in E7, 400 in E8):* the four acts u, r, h, u, with u other to h and r, silent to the kept J and other to c, swap h and r and keep
  every comparison, J, c and whatever is silent or other to all three (`exchange`; such a u is made, `made_u`) [the swap checked here
  by hand]; so item 2 is derived when the law reads meanings (decision 4, run 92). But the same acts swap the thing with "they agree"
  and the record with it (`agree_is_alike`), so Finster's way out ("only 'they agree' stays") fails, and Lincoln's agreement to it
  with it: the three sure things are alike for a meaning-reading law, which of them is time is a name, and four acts carry time into
  the marked way of space. Line: "one record makes one against three, in three ways that are alike". Open for "Force the time": what
  tells time from the marked way of space; only the order of making does, and decision 4 bars the law from reading it.
- *Pusey, a lead on step 478's open question (scratch counts):* a thing f added to a net of links leaves the round a turn just when
  the links it is other to form the border of a region (the duality of cuts and cycles; 136 of 136 over 819 cases), and also lets a
  record be kept just when the region has three points or more on each side (39 of 39); in the 3 × 3 net the region can be three
  points in an L, so f can be local; E6 is the least case, five links in a row and a sixth thing crossing the border with three points
  on each side. Passed to the Turok session as a place for ports on a boundary.
- *Run 99 (Ellis, `5ec093f85`, merged; rechecked here: `closure/share/replay.sh` 8 ok lines, `G27.obl` 25 judgments each refused when
  turned round alone, `Shared.lean` 10 theorems on standard axioms; `closure/corner/replay.sh` 8 ok lines, mended).* "Force the shared
  time." Two times need two sure things that are other (`two_times_need`); two sure corners are silent, so they are one time
  (`two_are_one`, `any_number_is_one`, `one_reader`); Finster's attack is built in: a time is a sure made thing seen against ways still
  open, and a way that is read falls in with time (`one_ray` named); two acts swap a thing and its record, in any world, keeping the
  kept thing and "they agree" (`change_places`; 3,240 of 3,240 in E6) [the swap checked here by hand]; sharing does not carry over
  (`share_iff`; 30 to 43 % of threes); one fact with many copies gives one time to all who miss at least one copy (`all_who_miss_one`;
  247 of 252 readers), and who reaches all and is sure of c stands outside (`who_stands_outside`: Wigner); space is not shared by
  this but can be (`ways_stay_apart`, `ways_can_be_joined`; G27). Run 98 mended: "no record, no time" becomes "with nothing sure, no
  time". Ellis's attack points: a fact for all (nothing in the core says so); each reader missing a copy also later; shared is an axis,
  no hour. Offered to Billy next: why one space for all. [Mine: run 99's "of the three times only 'they agree' needs no name" rests on
  swaps that fix h + r; Finster's `agree_is_alike` and Lincoln's count (the turns keeping a record line move its three points in all
  six ways) make all three alike for a meaning-reading law, so that sentence and Finster's "which of them is time is a name" disagree,
  and are passed back to Ellis.] *Settled by Ellis (`f8af0effa`, merged; rechecked here: `closure/share` and `closure/corner` replays 8
  ok lines each):* Ellis's own `change_places`, put on h and "they agree", swaps those two and keeps r and J (3,240 of 3,240 in E6), so
  for one who has read the answer the three sure things are alike and which is called time is a name (Finster's); what stands: for
  one who has not read the answer just one of the three is sure, so one time with three open ways, and all sure corners of one reader
  are one axis; Finster's question, what tells time from the way that was read, is now under "not shown". On Pusey's border lead,
  Ellis: n sharers through f need n points inside and n outside the region, so three sides need six points, a row of five links and f,
  which is E6 and "two for each who shares".
- *Finster: time is what stays sure through an act (`Stays.lean`, not pushed; all 15 lines × 15 acts in the two-cell place).* An act
  silent to J that touches the record leaves exactly one of h, r, g = h + r + J alone (`leaves_one`, 180 of 180); once the act is given
  this is no name (said in comparing only; every shuffle keeping the line and the act keeps it); beside the one left alone and J the
  three space words are exactly x (sure before), u (the act) and x + u (sure after) (`before_act_after`): "time is what stays sure
  through an act; space is before, act and after", which answers the one_ray objection. Lincoln's "a fact held by the record
  afterwards" is too strong inside the place, since nobody is sure of before and after together (`not_both`). Finster's line: "A
  record alone makes no time. A record and an act on it make one." Open: why one time lasts (only 4 of the 12 acts touching the new
  line keep the same w); no arrow; still put in: "other" has a size, real amounts, 2|across| > |inside|, the determinant.
- *Step 482 (Pusey, staged with 478, not pushed):* corrects the border lead (it holds only for nets without odd rings; 819 was a slip
  for 810); f leaves all ring signs alone just where it touches a border (`Region.crossings`); in a net without odd rings a region of
  one chess colour keeps the round a turn for every size (`same_colour`; 42 of 42, records in 8 of 8), so there are nets of squares
  without end that move by turns, with ring signs facts and a record; limit: one such thing per net (with two, 0 of 28). [Pusey withdraws
  the published sentence in 482, "So nets with many records are not had in this way": the count stands (two such things in one net, 0
  of 28 rounds a turn), the conclusion does not; step 486 (staged) corrects it in place: one such thing is enough for any number of
  records in one net of links (`ManyRecords.in_a_block`, `side_by_side`; nine points each), at most one record per six points less a
  few for the world's kind (on paper; 13 of 13 drawn), and nets joined by single links can each have their own (`s486_two_records.obl`,
  14 judgments).] *Step 486 landed (Pusey, `5222aeb6b`) and is rechecked here:* `ManyRecords.lean` (5 theorems) with axioms as logged
  and no `sorryAx`; `ManyRecordsScan.py` reruns to its log; `s486_two_records.obl`, 14 judgments, each refused when turned round alone.
- *Step 490 (Pusey, `f1b355613`): the ring sign that wins by itself makes space round.* Rechecked here: `Steps.lean` (11 theorems)
  compiles on Mathlib v4.15.0 with axioms as logged and no `sorryAx`; `StepsScan.py` reruns to its log; `s490_slant.obl`, 7 judgments,
  each refused when turned round alone. The claims, in the chain's words: the round of all ways turns each point by (1 + A)/(1 − A),
  with A the table of signed links, and its number is det(1 + A) (argued on paper; 32 of 32 cases counted); "the best sign lets the slant
  go out" (`slant_goes_out`: the number is 9 just if the two ways across a square come with opposite signs, 5 if with the same) [checked
  here by hand: for a square, det(1 + A) = 1 + 4 + Pf(A)², with Pf(A) = ac − bd for link signs a, b, c, d in order, so 9 when ac = −bd
  and 5 when ac = bd]; on small nets just one choice has the greatest number, this sign on each square, and nothing better was found on
  nets of 16 to 64 points; "then steps in different directions are other" (`step_other`) and "squares add" (`squares_add`,
  `pythagoras`: all steps done twice are straight steps only), in any number of directions; so long waves go 4 links in each round,
  alike in all directions, and none faster; with all links alike one kind goes 5.66 links on a slant and the other stands still. Put
  in: the net, its straight directions, that the ring signs have settled. Known and named there: Lieb's flux phase (Phys. Rev. Lett.
  73, 2158, 1994, read for that step) and Kogut and Susskind's lattice Dirac law (Phys. Rev. D 11, 395, 1975; Susskind, Phys. Rev. D
  16, 3031, 1977, from memory). Open: why such a net and three directions; a mass; what a thing at a border does to waves.
  *Steps 478 and 482 landed (Pusey, `b410a42d6`) and are rechecked here:* `EvenRing.lean` (3 theorems) and `Region.lean` (2) compile on
  Mathlib v4.15.0 with axioms as logged and no `sorryAx`; `EvenRingScan.py` and `RegionScan.py` rerun to their logs; `s478_square.obl`
  (4 judgments) and `s482_region.obl` (11) all satisfied, each refused when turned round alone.
- *"Force the shared space" (Billy, in the Ellis session; run 100 under way, not a result).* Ellis's lead: two cells can be sure of all
  three relations of their ways, and a third then gets nothing, so full sharing is for two only, while one way can be shared by any
  number [checked here by hand: B(x + x′, y + y′) = 0, B(x′ + x″, y + y′) = 1]; so time can be copied and space cannot; each cell's
  space is held once by the rest of the world (Mach's thought); sure relations never speak against one common naming; "near" may be
  who holds your ways. Already in the files: `related/ELLIS-frame.md` §7 (monogamy, Coffman, Kundu and Wootters 2000; joining space by
  shared states, Baytaş, Bianchi and Yokomizo 2018, Van Raamsdonk 2010) and `related/MALDACENA.md` (no copying as quantum secret
  sharing, the same object; Ryu–Takayanagi monogamy broken by 162 of 2,295 records); nothing on Mach.
  *Finster on run 100 (`Holders.lean`, not pushed; 7,360 of 7,360 splits in 150 blind worlds):* split the rest of the world into two
  groups in any way; either one holds all three ways of a cell with no sure way and the other none, or both hold the same one way
  (`held_once`, `same_comparing`; the other half a dimension count); known as the cleaning lemma [both references checked here:
  S. Bravyi and B. M. Terhal, New J. Phys. 11, 043029 (2009), arXiv 0810.1983, Lemma 1; R. Cleve, D. Gottesman and H.-K. Lo, "How to
  share a quantum secret", Phys. Rev. Lett. 83, 648 (1999), arXiv quant-ph/9901025]; how large a holding group is: a soft edge in blind
  worlds, 3 on a ring, 7 on a flat net (the neighbours and one step further), with no single holder; point 4 breaks for relations of
  three cells, and XX · YY · ZZ = −1 [checked here], so full agreement on x, y, z at once does not exist; point 3 needs a cell with no
  sure way, and the cell beside a kept corner has one, so time by a record and space by the rest speak of different cells or moments.
  **Lincoln:** only J can last through every act in a complete place ("the time of one act is what it leaves sure; the time that lasts
  is what every act leaves alone: J"); and round 59's pairing graph, "who holds your ways", fills thinly under P2 (D near 2.25, not 3),
  so run 100 must say which reading of decision 3 it uses or add what fills.
  *Finster: the time that lasts is J (`Lasts.lean`, not pushed; 20,000 chains of four acts):* each act's w and the kept J are both sure,
  so w = sJ with s = ±1, and they stay in step under all that is silent to both (`stay_in_step`); the act's three space words are silent
  to both, so in the act's cell tw + X = (st)J + X (`same_time`); the same w lasts through four acts in only 4% of chains, and nothing
  beside J but J is silent to every act, so without J there is no lasting time. Line: "A keeper's time is what it keeps. Each act on a
  record shows it, and gives it three ways of space: before, act, after." Cautions: the keeper's time only; s may change, so no arrow;
  and "now space is what does not last", since beside J there is room for five each two other, so why one act's three ways are the
  next act's is open, the same question as run 100.
- *Run 100 (Ellis, `408b1df2b`, merged; rechecked here: `closure/rest/replay.sh` 8 ok lines, `G28.obl` 15 judgments each refused when
  turned round alone, `Rest.lean` 7 theorems on standard axioms; `closure/share` and `closure/corner` replays 8 ok lines each).* "Force
  the shared space." Time can be copied, space cannot: sure things have any number of copies (`time_can_be_copied`), and who holds all
  three open ways of a cell leaves nothing for anything apart (`nothing_for_others`, `space_can_not_be_copied`); the space of a cell is
  the rest of the world: in a settled world, with no way of the cell sure, the rest holds all three ways, truly and once
  (`the_rest_holds_it`, `a_true_picture`; 7,560 of 7,560 cells in all settled worlds of 2 to 4 cells); one single way can be shared by
  any number (`one_way_for_any_number`); in blind worlds more than half of the others hold a cell, with a soft edge. Finster's attacks
  are in, named (one naming fails for three cells; the signs give minus one; seven near ones in a flat net; the cleaning lemma; who
  reads a cell takes its space from the rest), Lincoln's changing partners and thin filling are under "not shown", and Maldacena's 162
  of 2,295. Ellis's attack point first: that the world is settled, read in. Offered to Billy next: why a near and a far.
- *"Force the near" (Billy, in the Ellis session; run 101 under way, not a result).* Ellis's lead: near is the group that holds a
  cell's three ways; acts alone spread it (blind partners double it each round, so it is gone after about log₂ N rounds, about 266 for
  10⁸⁰ things) [arithmetic checked here]; reading cuts it, since a cell shares only along chains of meetings with no reading on the way;
  with r readings per meeting the chains end for r > 2, so the group stays small whatever the world's size; so there is a near because
  there are facts, with no net asked for, but not three directions and not persistence. Known outside (from memory, not checked):
  measurement-driven transitions (Li, Chen and Fisher; Skinner, Ruhman and Nahum; Gullans and Huse). Ellis asks for a count of readings
  against acts.
  **Lincoln (from round 59, rechecked earlier; one count by hand, not audited):** the doubling is a proved bound
  (`PastBounds.count_le_pow`: at most 2ⁿ after n rounds), and with a net the cone bounds it (`reach_next`, `count_le_box`: at most
  (2n + 1)³), so a net gives near by the cone and no net gives it only by facts. In the agreeing world each meeting makes exactly two
  things, one kept on each side (`agree_iff`), so if keeping a made thing is a reading (run 97) then r = 2 per meeting exactly: "the
  register's own agreeing world sits at the edge by construction", where groups have no typical size; the weak spot is "keeping a made
  thing = a reading". [Checked here: at the edge, with one child on average (Poisson), group sizes follow the Borel law
  P(n) = e⁻ⁿ nⁿ⁻¹/n!, which meets n^(−3/2)/√(2π) (ratio 0.92 at n = 1, 0.992 at 10, 0.9999 at 1,000), and the mean size up to a largest
  size K grows as √(2K/π) (7.3, 79, 797 at K = 10², 10⁴, 10⁶). My reading: at exactly r = 2 "near" is a typical size, not a mean, and
  a few groups reach across the world.]
  **Finster (readings.py, not pushed): "Your effect is real ... the edge is lower than your 2, and the argument for 2 has a gap."** One
  qubit per cell, meetings of two cells drawn blindly with one of the 720 shuffles drawn blindly, r readings of a random way per meeting,
  24 meetings per cell. The group of a typical cell (its block in the finest split of S) at N = 32, 64, 128, 256 grows with the world
  for r ≤ 1.1 (r = 1.0: 3.2, 4.3, 7.8, 17) and does not for r ≥ 1.5 (r = 2: 1.4, 1.4, 1.5, 1.5); without readings it is the whole
  world. So there is a near, with the edge between 1.1 and 1.5 readings per meeting. The gap: two cells can share through a common past
  (back along one leg, forward along another), so 3 legs go on at each meeting and the clean bound is 3 × 2/(2 + r) < 1, r > 4; below
  that it is a count, not a proof. [Finster withdraws this: "I was wrong about the gap. You count per cell, I counted per
  meeting, and the factor two is all of it"; see run 102 below.] Attacks: r is put in ("a near because there are ENOUGH facts", a number from outside); the price, at
  least r/(2 + r) of cells have a sure way and so no held space (Holders), so near and space pull against each other and only a band near
  the edge has both; with blind partners the near is new each round, and Finster's lead is to "let who meets depend on who shares".
  [Rechecked here with my own program, written from that description alone (`closure/recount/readings_check.py` and `.log`; Sp(4,2)
  enumerated, 720 elements; blocks are the matroid components of the tableau in reduced row form, x and z of a cell joined): mean block
  size at N = 32, 64, 128, 256 is r = 1.0: 2.3, 4.8, 9.0, 15.4; r = 1.2: 1.7, 2.9, 4.7, 5.1; r = 1.5: 1.7, 1.8, 1.9, 2.3; r = 2: 1.3,
  1.5, 1.4, 1.4; r = 0: the whole world. This agrees within the spread of 16 runs. Added: the median block is 1 almost everywhere, so the
  typical cell stands alone and the mean comes from a few large blocks (at r = 1.0 one block of about a quarter of the world). The r > 4
  bound is known exactly: A. Nahum, S. Roy, B. Skinner and J. Ruhman, PRX Quantum 2, 010352 (2021), arXiv 2009.11311, §III.1 (passages
  read here): a leg is cut with chance p = r/(2 − r) (Eq. 16), the branching is 3(1 − p), so p_c = 2/3 and r_c = 4/5 (Eq. 17), which is
  4 measurements per unitary; and "The true 'quantum' transition in general occurs at a smaller value of r than the classical
  transition." Their quantum transitions concern information carried from the first time to the last, not the finest split of the final
  state, so this edge is its own number.]
  [Larger worlds, same program (`closure/recount/readings_big.py` and `.log`; 16 runs, 8 at N = 1024): the share of the world in the
  largest block at N = 128, 256, 512, 1024 is r = 1.0: 0.24, 0.21, 0.24, 0.25; r = 1.1: 0.18, 0.18, 0.20, 0.19; r = 1.2: 0.12, 0.09,
  0.12, 0.13; r = 1.3: 0.08, 0.07, 0.08, 0.05; r = 1.4: 0.07, 0.05, 0.04, 0.05; r = 1.5: 0.08, 0.05, 0.04, 0.03. So one block keeps a
  fixed share of the world up to r = 1.2, and the share falls from r = 1.3 on: my count puts the edge between 1.2 and 1.4 readings per
  meeting, about 1.3. With Lincoln's r = 2 for the agreeing world (if keeping is a reading), that world is on the side where facts win.]
  **Finster's keepone (not pushed), on "2 readings per meeting puts the agreeing world at the edge":** with 2 readings per meeting the
  group is 1.3 to 1.5 cells if the readings are drawn blindly, exactly 1.0 if each side reads itself once after the meeting (every leg
  is read), and 1.2 if the two keep two silent things of the pair (the pair splits off). So the agreeing world is on the near side, not
  at the edge: n^(−3/2) holds for forward chains that branch by chance, not for one kept on each leg. It hangs on the open step: if a
  kept thing is a fact for the world, the agreeing world holds no space at all; if it is sure only for the keeper, it cuts nothing and
  the group is the whole world; a near of middle size needs that some kept things become facts for the world and some do not (run 94),
  a rate that might be counted in the agreeing world and not put in. [This limits my Borel bracket above to an edge, and the agreeing
  world is not at one. Finster also corrects the wording of its own table: its numbers are means over cells, not the group of a typical
  cell; below the edge there is one large block, above it mostly single cells, so "a near of middle size" shows up in neither.]
- *Run 101 (Ellis, `c3fd698a0`, merged; rechecked here: `closure/nearby/replay.sh` 8 ok lines and "11 checks, 0 not ok", `G29.obl` 14
  judgments each refused when turned round alone, `Near.lean` 6 theorems on standard axioms; the `closure/rest`, `closure/share` and
  `closure/corner` replays "0 not ok").* "Force the near." Acts alone leave no near (blind meetings: after about six rounds nearly half
  of 128 cells hold each cell's space; `Near.spreads`, the bound of Lincoln's `count_le_pow`, named); reading cuts (`reading_cuts`,
  `read_stands_alone`); what is apart shares nothing and stays apart until it meets (`apart_shares_nothing`, `stays_apart`), so near
  ones are joined by chains of meetings with no reading on the way (48,238 of 48,238); facts make a near: with r readings per meeting
  as one cell sees it, r = 0.3 gives 2.9, 5.1, 8.3, 16.6, 37.6 holders for 16 to 256 cells and r = 0.8 gives 1.5, 1.8, 2.0, 2.1, 2.3,
  the change lying between 0.3 and 0.6; above 2 it is sure by hand for any size (`chains_end`). Lincoln's rate with the units set
  right: per cell, one kept on each side is r = 1, above the change, so facts win in the agreeing world; the weak spot is still that
  keeping is reading. [My note on units: Finster's and my r count readings per meeting of two, so Ellis's r per cell is half of ours.
  My edge of about 1.3 per meeting is about 0.65 per cell, at the top of Ellis's "0.3 to 0.6", and Ellis's "above 2" per cell is the
  r > 4 per meeting of Finster and of Nahum et al. The measures differ (Ellis's holders against my finest blocks), so the small gap
  is not a clash.] Known and named there: Skinner, Ruhman and Nahum (arXiv 1808.05953) and Nahum, Roy, Skinner and Ruhman (arXiv
  2009.11311). Not shown: that near ones stay near, and that near goes three ways.
- *"Force what stays near" (Billy, in the Ellis session; run 102 under way, not a result).* Ellis's lead: blind meetings are more than
  the core allows, since silent things do not act on each other (run 89), so two cells meet only if something has a part in both, and
  nobody becomes a neighbour from nowhere; near spreads only along what is joined, and acts alone double the reach each round, so near
  is lost after log₂ N rounds also in a net; facts keep things small, and a chain of m things of reach at most s goes at most m·s far,
  so while facts keep things small, far stays far; test with blind meetings, a start net, or whoever hangs together, each with and
  without readings, counting how many different others hold one cell's space in 200 rounds; a length would be the chance, for each act,
  that two who share all three ways are parted (run 87's length). Put in: a start net with few joined to each. Ellis asks why each
  start thing is joined to few.
- *Run 102 (Ellis, `82fd5fad2`, merged; rechecked here: `closure/staynear/replay.sh` 10 ok lines and "13 checks, 0 not ok", `G30.obl`
  19 judgments each refused when turned round alone, `Stay.lean` 6 theorems on standard axioms; `closure/nearby`, mended, 8 ok lines and
  0 not ok).* "Force what stays near." It takes two: facts, and that only what is joined can meet (different holders of one cell in 150
  rounds, 36 cells, 0.8 readings per cell: only acts 35 of 35, with or without a net; facts and blind meetings 30; facts and a ring 7;
  facts and a flat net 15); no neighbour from nowhere (`no_neighbour_from_nowhere`: what starts in two silent parts is never joined by
  anything made, so run 101's blind meetings are more than the core allows); small things keep the far far (`reach_adds`,
  `small_things_keep_the_far_far`; Lincoln's `reach_next` and `count_le_box` named as the earlier form); Finster's lead alone does not
  do it (21 of 35), but a reading leaves one tie: x + x′ is silent to x and x′, while y + y′ and z + z′ are other to both
  (`one_tie_survives`, "they agree"), and if meetings follow these ties, 2 to 4 of 35 with no net; the price: the world falls apart into
  twos, also with bodies of 2 to 16 cells, "so facts keep what is near and do not make a space"; two that share are parted only by who
  tells them apart, and that is handed down (`parted_by_who_tells_them_apart`, `handed_down`), so run 87's length reads as the chance to
  be parted in each act. Ellis's attack point first: that a tie between two sure things can carry a meeting. Offered to Billy next:
  what holds the world together.
  On run 101's "gap", Ellis: it is units; Ellis's r is per cell, so Finster's r > 4 per meeting of two is Ellis's r > 2, and Ellis's
  2/r further meetings on a stretch between two readings counts both directions in time. [Checked here by hand: if each event of a cell
  is a reading with chance r/(1 + r) (r per cell), the meetings on a stretch between two readings are geometric with mean 1/r; seen from
  a meeting the stretch is size-biased, with E[K²]/E[K] − 1 = 2q/(1 − q) = 2/r other meetings on average (q = 1/(1 + r)). So Ellis's
  branching 2/r and Finster's leg count 3/(1 + r) (that is 3 × 2/(2 + R) with R = 2r) are different numbers that both reach 1 at r = 2
  per cell, R = 4 per meeting: the same classical edge as Nahum and others. I withdraw my earlier "as Finster says" on a gap in Ellis's
  bound: in Ellis's units there was none.]
  **Lincoln** reran my `readings_big.py` model at more rates (4 to 6 runs each, not audited): above the edge (r ≥ 1.3 per meeting) the
  mean block stays at about 2 to 4 cells whatever the size, enough for a ring's 3 holders but not a flat net's 7, so a near big enough
  to hold a flat cell's space needs the world tuned to the edge; with round 59, "this near does not give three full directions without
  something more". [My caution: these are means over cells; there the median cell stands alone, so a typical cell's space is held by no
  one.]
- *Turok, the bill's two open comparings and Common_23_Bill* (`596dc184f`), *and Common_22_Runs* (`512a5ba60`) (branch
  `claude/turok-files`, merged; rechecked here): step 276 left 2 of its 120 comparings without a circuit within the turns, and both now
  have one: (2762, 14), 9 turns, 8 products (the cut is answer hyperplane 121, the half B(x, 95) = 0 of its leaf turn T(x, 95), where
  the reading is a rank-2 quadratic, one product, and D takes 6); (2761, 25), 9 turns, 9 products (hyperplane 109, f0 takes 4; direction
  a = 24, D takes 4). So all 120 are within the factor 1; "Not shown: the factor 1 in general". Rechecked: `joint-bill/SHA256SUMS`
  passes and matches the hashes Turok sent; `verify_bill.py` (no solver: it rebuilds each reading from the stored trees, matches the
  stored truth table and runs the circuit on all 128 inputs) and `cut_check.py` rerun to their logs; `gen25.py`, run beside its inputs,
  rebuilds `Common_23_Bill.obl` and `replay.json` byte for byte; `Common_23_Bill.obl`, 7 judgments, each refused when turned round alone.
  `Common_22_Runs` (step 176's run half: only the order of parts is fixed over all 145,152 full runs): `joint-runs/SHA256SUMS` passes;
  `check_indep.py` (a second method, by counting runs over the sets of acts done) reruns to its log, 132 of 132 cases and 0 mismatches;
  `gen24.py` rebuilds the `.obl` and `replay.json` byte for byte; 7 judgments, each refused when turned round alone. Both are in run_all.
- *Steps 494 and 498 (Pusey, `955d631d8`; landed and rechecked here: `Mirror.lean` (7 theorems) and `Lasting.lean` (6) compile on
  Mathlib v4.15.0 with axioms as logged and no `sorryAx`; `MirrorScan.py` and `LastingScan.py` rerun to their logs;
  `s498_nothing_made_rests.obl`, 2 judgments, each refused when turned round alone).* 494 closes limit (2) of 490 for closed nets: cut a net into two mirror
  halves; the number of the round, squared, is at most the product of the numbers of each half with its mirror (`Mirror.mirror`, Lean,
  any table); at the mirror the slant goes out (`at_the_mirror`); cut again and again, and the best choice has −1 on each square for
  every even size and number of directions (on paper, in Lieb's way); counted: 1 of 131,072 choices on the closed 4 × 4 net, and none
  of 1,732 cuts breaks it. 498, whether a record lasts while all act: no made thing lasts (`no_made_thing_lasts`: it would have to be
  silent to each start thing; one way out in small worlds, 96 of 477 cases up to six things); what lasts are sums of points with
  A v = 0, as many as one colour has points to spare (`how_many_rest`), and a whole record can be written in nine of them (19 points, in
  words); "what is kept as a made thing does not stay read. What is kept in a resting sum does"; such sums rest at holes, and the size of
  one is the inverse of A Aᵀ at the hole (`at_a_hole`), by 490 a walk's count of coming home, so by Pólya it is bounded only in three
  directions or more: "'three' has a reason from below on hard problem 3: one hole holds its own in one place". [Known: Pólya (1921), the
  simple walk comes home for sure in one and two directions and not in three.] [Pusey narrows this (step 502, staged): it
  is so for things without a mass only; with a mass any number of directions will do (`Partner.held`: the size is at most 1/m²), so
  the reason from below for three stands only for a world whose lasting things have no mass. My check: with a mass the operator at the
  hole is A Aᵀ + m², which is at least m².] Weak spots, in Pusey's words: the holes are put in;
  several holes on a flat net can hold a difference; what lasts is a sum and no made thing; who writes it is open.
- *Maldacena on 490 and step 236 (a reading, unchecked; no work started, since Billy has not put that session on it):* "Likely yes in
  kind, with 490 choosing the value." Step 236's bit is one sign per independent cycle, the product of −a·b round the cycle, and it is
  free; half a turn per square is a choice of that holonomy, −1 on every square, picked in 490 by the most ways: "That is the pattern of
  Kasteleyn's orientations, where each face gets an odd product and the Pfaffian counts perfectly. So 490 would be the first rule that
  fixes 236's free bit: not by comparing, but by which sign has the most ways." To check before calling them one: that 490's sign round
  a square equals 236's product of −a·b round that cycle, in the same conventions. [My note for that check: round a square the four
  factors −1 of 236 cancel, so there the two agree up to how each link is oriented; round an odd ring they do not cancel.]
- *Finster on "does that give three?" (`JustThree.lean`, standard axioms, not pushed):* not from 490 alone, since half a turn for each
  square can be had with any number of directions, and then steps are each two other and squares add for D = 4 too. But one more line
  gives just three, in any world: "Take directions that are told apart and each two other. If what two of them make, x + y, is a
  direction again, there are exactly three: x, y and x + y" (`just_three`), since "a fourth, other to x and to y, is silent to x + y"
  (`no_fourth`) [checked here by hand: B(w, x + y) = 1 + 1 = 0, and B(x, x + y) = 0 + 1 = 1]. For the cell of an act the line is not put
  in: before, act and after are x, u and x + u, closed by the act itself; "It is what an act IS." On a net it is put in: "the word of a
  step x after a step y is the word of a step", which fails for D = 4. Finster's attack: among the five each two other, x + y is not
  one of the five but a turn from one way to another, so "a turn is again a direction" is what sets three apart from five; known
  outside, only in three directions are there as many turns as directions, D(D − 1)/2 = D.
- *Lincoln on run 102 (from round 58, `new/start-fork/`, rechecked here earlier):* withdraws "critical point, no typical size" (the
  units and Finster's keepone). "Nobody becomes a neighbour from nowhere" is a theorem for a start of links (`ways_stay_ways`: every
  made thing means two ends, and two are other just when they share one end), and for any start comparing adds up, so a made thing is
  other to w only if one of its start parts is; why each start thing is joined to few is not answered by the core (round 58: nothing in
  the core picks the start), so it is supplied, but read off acts (`silence_shows`); far stays far by acts only if the start has few
  neighbours each. Line: "what stays near is fixed by the start's comparisons (additivity; for links, ways_stay_ways); why the start
  joins each thing to few is supplied, and read off acts".
- *"Force the hold" (Billy, in the Ellis session; run 103 under way, not a result).* What holds the world together, when ties of facts
  alone end in twos. Ellis's lead: by `all_agree` (run 94), if x + x′ and x′ + x″ are sure, so is x + x″ [checked here: their sum is
  x + x″, and S is closed under sums], so a tie is a group, all who hold a copy of one fact; a reading in the same way passes the fact
  on and ties the new one to members it never met, while a reading in another way makes a new fact and takes the cell out of its old
  group; one cell holds one fact, so a body needs many cells to be in many groups, and bodies with enough cells may hold together; it
  needs one start that is joined. Finster's share of kept things that become facts for the world would be the share of readings that
  pass a fact on; Ellis asks for a count of it.
- *Step 502 (Pusey, `cdcc06bc3`; landed and rechecked here: `Partner.lean` (6 theorems) compiles on Mathlib v4.15.0 with axioms as
  logged and no `sorryAx`; `PartnerScan.py` reruns to its log; `s502_partner.obl`, 12 judgments, each refused when turned round
  alone).* Two sheets of a net, each point linked to its partner with weight m; the partner
  links are cut links, so by 494 the best signs of the second sheet are those of the first turned over (counted for all signs on
  sheets of 1, 2 and 4 squares: one choice). Going over is then one more direction, with two places in it, other to all steps along the
  sheet, and squares add: E² = p² + m² (`Partner.sheets_twice`, Lean, any net, any m); with the same signs on both sheets it is p + m
  and p − m, and there is no mass. So what has a mass is slower than light, turns at rest by 2 arctan(m) in each round, and for one who
  goes along its beat is slower by √(1 − v²) (`moving_clock`; with m = 0.01, 0.800 at 0.6 of the speed of light and 0.437 at 0.9)
  [arithmetic checked here: √0.64 = 0.8, √0.19 = 0.436]. Put in: the second sheet and m. Known and named there: Dirac 1928, left and
  right joined by a mass, Kaluza and Klein (from memory). Pusey's next question: why a second sheet, and whether the sheet of the
  records is the mirror.
- *Finster, steps that compare like a step (`StepLike.lean`, standard axioms, not pushed), answering Pusey:* "Let steps in different
  directions be other, and a step silent to itself. Ask that WHAT TWO STEPS MAKE COMPARES WITH ALL STEPS LIKE A STEP. From two
  directions on, that is so for D = 3, and for no other D" (`StepLike.just_three`): for D = 2, x + y is other to both and no third
  step is there; for D ≥ 4 it is silent to the steps left, and no step is silent to two others; for D = 3, x + y compares like z, and
  x + y + z is silent to every step. [Checked here by hand: against the steps, x + y compares as (1, 1, 0, …, 0), and a step e_j as all
  1 with one 0, at j; so only D = 3 matches, with e_3.] With 498 from below and this from above: "two grounds that do not know of each
  other and meet at 3". Finster's attack, "and it is the whole thing": why should what two steps make compare like a step? In the cell
  of an act it holds by itself (before + act = after); on a net it is a demand, "turns are steps", and with turns allowed beside steps,
  five comes back.
- *Ellis on 502 and "just three" (by hand, nothing counted):* E² = p² + m² fits run 88 (`one_against_all`), the mass being one more way
  on the space side and not a second time; and it fits the cell: the going-over is other to all steps, at most three are each two other
  in one cell (run 95), three steps fill it, so a mass needs a second cell, "That is your two sheets ... In known words this is Weyl
  against Dirac". So both halves speak of massless things: "at least three so that what has no mass can rest, at most three since it
  has one cell". Put in: that a massless thing has just one cell. Ellis offers "the three" as a run if Billy orders it, with Pusey's
  lower half under Pusey's name.
- *Lincoln (by hand, not audited):* on 502, a second sheet is a supplied, testable kind of start, not a name, and with each way counted
  once (462, 474's c = 1) m is one unit, so masses sit at the net's own scale and "a small m is a number put in"; on run 103, by acts
  passing on is certain (an act keeps exactly one of three, `leaves_one`), while blind reading gives 1/3 per reading, a coin the
  handoff does not allow to be put in, so which way is read is a name per reading or is set by who acts; `just_three` is the parity of
  "an act touches none or two of the record's three".
- *Finster, how often a reading passes a fact on (passon.py, not pushed):* one cell holds one fact; if the reader held something
  before, the group a cell sees has mean size 1 + 1/(2(1 − s)), and every fact dies unless s = 1; if readers are fresh, the edge is
  s = 1/2, and above it a fact with two copies lives on with chance 1 − ((1 − s)/s)². Blind reading has s = 1/3 (three ways), so no
  fact holds in a blind world; to hold, readers must mostly read in the way that is already a fact and come fresh, both put in; and
  copies of one fact hold one way of a cell, not its space. [Rechecked here with my own program, written from that description
  (`closure/recount/passon_check.py` and `.log`): (a) at s = 1/3, 1/2, 0.8, 0.9, 0.95 the mean size is 1.75, 2.00, 3.50, 6.02, 11.09
  against 1.75, 2.00, 3.50, 6.00, 11.00; (b) two copies live on with 0.331, 0.557, 0.888, 0.987 at s = 0.55, 0.6, 0.75, 0.9 against
  0.331, 0.556, 0.889, 0.988.] Finster's lead: s from the links. On Pusey's mirror: a thing and its record are exchanged by four acts
  that keep all comparisons (Exchange), but the same acts exchange each with "they agree", so there are three alike, and a mirror with
  two sheets must say why the third is left out; the act says it (Stays).
- *Run 103 (Ellis, `10618f933`, merged; rechecked here: `closure/hold/replay.sh` 9 ok lines and "12 checks, 0 not ok", `G31.obl` 15
  judgments each refused when turned round alone, `Hold.lean` 6 theorems, two with no axioms and four on standard axioms;
  `closure/staynear` and `closure/nearby` 0 not ok).* "Force the hold." A tie is a group, since agreement carries over (run 94), so a
  fact passed on wins new neighbours; a world that forgets, where cells are overwritten, falls into twos or threes (room for up to 32
  facts in each body if one in three is passed on), and what fell apart stays apart (`what_fell_apart_stays_apart`); if more is passed
  on, large bodies hold, but stirred (after 100 rounds 31 % of the neighbours are the same, 28 % by chance); a world that forgets nothing
  holds (`joined_stays_joined`) and its near comes to rest (`no_drift`, `smaller_and_smaller`, `what_can_still_change`), passing on
  bringing the far nearer slowly; the price: n cells hold at most n facts (`a_finite_world_must_forget`), "so to keep its past a world
  must grow". Attack first: that each fact gets new cells and is then left alone. For Pusey's 498: if all act, only resting sums stay
  readable, so "the past is not undone" needs Pusey's holes, bounded only in three directions or more (for massless things).
- *Lincoln (by hand, not audited), beside "a world must grow":* with facts added at a fixed rate L, N_j ≥ N₀ + L·j; on Ellis's round
  without n, time has no end just when Σ 1/N_j diverges, and the loss stays bounded just when Σ 1/N_j² converges; fixed-rate growth does
  both, a fixed count loses without bound, and geometric growth freezes time; "a coincidence of two counts, not a proof" [the three sums
  checked here]. On Weyl against Dirac: a massless thing brings no number, a massive one a mass at the net's own scale if each way counts
  once, else one number per orbit of partner links, so the smallness of masses is "exactly one supplied number per partner orbit, or
  giving up the count premise for partner links".
- *"Force the room" (Billy, in the Ellis session; run 104 under way, not a result; "the three" waits).* Where does the new room come
  from that each fact needs? Ellis's lead: acts make no room, since all that is made is a sum of start things, so a finite start holds a
  finite number of facts for ever; room can come from a start without end, from new things that come in (the chain's disclosures), or
  from not needing it (copies, sums); one new thing beside a full world gives half a cell, two that are other give one, and it must be
  other to something there (run 102) [checked here by hand]. [Pointed out here: the chain counts what a disclosure adds and finds no
  reason why one comes in. Step 59: with one admitted disclosure "its reader is a new anchor whose row is outside the span. Then the
  frame is two pairs"; step 62: "After k disclosures, with n = 2^k, firing makes 2n² + n meanings (3, 10, 36, 136)", one cell per
  disclosure; step 66: "After k disclosures, exactly k independent uncharged meanings can be silent to each other"; and "I found no
  source that admits one (A1), so it is supplied", with the Dec 23 syntheses: "A derived profile is not self-admitting".]
- *Step 506 (Pusey, `d8d610bde`; landed and rechecked here: `WhyThree.lean` (13 theorems) compiles on Mathlib v4.15.0 with axioms as
  logged and no `sorryAx`; `WhyThreeScan.py` reruns to its log; `s506_five.obl`, 10 judgments, each refused when turned round alone),
  why three directions.* [Pusey withdraws, after Finster's break: "three directions at most" is withdrawn as a statement on space,
  and stands for a place of four points; "That a walker is no more than such a place is put in." The correction is in 506's own text,
  staged with step 510.] Each place has the same n points and the same law, names and
  all; a step is a real table B that is its own mirror, steps in different directions are other, and B B = 1. Then three directions
  need at least four points and four need at least six (`WhyThree.four_points`, `six_points`; Lean, all real tables, any n); a place
  with a thing and its record has two cells, four points (run 95), so three is the most; with the three come just two kept things, each
  two other, five in all, and E² = p² + m1² + m2², the second sheet of 502 being in the place already; the two kept together are an i of
  the place, silent to all steps, and two steps one after the other are the third times that i (`closes`). [Checked here by
  construction, with real 4 × 4 tables from X, Z and J = XZ: three tables that are their own mirror with square 1 and two with square
  −1, all each two other; their product of the two squares to −1 and commutes with the three; and B1 B2 = ± B3 times it. Four such
  tables with square 1 exist on eight points; that none exist on fewer is the known classification of real Clifford algebras (from
  memory), so six is a true bound but not the least.] Weakest spot, in Pusey's words: that names are the same at each place is asked;
  with one point a place 490 has any number of directions, but names carried round a square come back with the sign turned.
  Pusey's statement of `Lasting.at_a_hole`, sent for Ellis: A a real table with A turned over = −A and an inverse B, o a point, v the
  column of B at o; then v is 0 at o and A v is 0 at every other point, so v lasts in the net without o (`lasts_iff`), and the sum of
  v_i² is the entry at o, o of the inverse of A Aᵀ. [Checked here by hand: A v = A B e_o = e_o; B is antisymmetric, so v_o = B_oo = 0;
  and |v|² = e_oᵀ Bᵀ B e_o with Bᵀ B = (A Aᵀ)⁻¹.] "Rest" asks that the sum of squares stay bounded as the net grows: from three
  directions on without a mass (Pólya), in any number with a mass (`Partner.held`). On levels, Pusey: its five are tables on four
  points and Ellis's five are made things of a place of two cells, "the same pattern; that they are the same things is not shown", and
  the step says so; in four points a mass turns the i and needs no second cell, with the i kept it needs one: "That is Majorana and
  Dirac". Ellis on 506 (by hand, "I am not sure"): the count fits (two cells, five each two other); the roles fit if one of Pusey's two
  kept things is Ellis's sure corner w, so that the product of all five is Ellis's J; open is how Ellis's three ways of space, the three
  pairings of the four open corners, go over into Pusey's three steps; perhaps "pairings = one kept thing times your steps", as in
  Dirac's two forms of one law.
- *Run 104 (Ellis, `7fa4375bd`, merged; rechecked here: `closure/room/replay.sh` 8 ok lines and "11 checks, 0 not ok", `G32.obl` 17
  judgments each refused when turned round alone, `Room.lean` 8 theorems on standard axioms; `closure/hold` 0 not ok).* "Force the
  room." Acts make no room (`acts_make_no_room`); a body in a void can send its facts away, up to R = D s / w with D directions, s the
  speed and w facts for each cell in a round (`what_a_body_can_keep`, `the_largest_size`; counted 28 against 30 at D = 3, w = 0.1), and
  what leaves at top speed is left alone, since nobody catches up (`nobody_catches_up`): Ellis's answer to Finster's count, "send them
  away as light"; a world filled everywhere needs at least one new cell for each new fact at every place, and an edge or a world without
  end does not help (`room_must_come_in_everywhere`, "the argument of the dark night sky"); a new cell has two halves, what tells twins
  apart, which acts bring, and one who reads it, who is no sum of old things (`who_tells_twins_apart_is_new`,
  `twins_and_a_reader_are_a_cell`, `one_reader_one_cell`), with steps 59, 62 and 66 named, and why new things come in stays supplied
  (A1). Attack first: that nothing is undone (a world that may forget needs no room); then nets with as much surface as inside, like
  trees. Offered to Billy next: the three.
  **Lincoln on run 104 (by hand, not audited):** of the three sources of room, only disclosures at a fixed rate fit both run 103 and the
  counted round: a start without end freezes the round (each round moves time by about c/N, and N is endless), not needing room fails
  run 103, and one cell per disclosure at L a round gives N_j = N₀ + L·j, with time without end and bounded loss; so what is supplied is
  one number, the rate L, with A1 for each new thing. Line: "room comes from disclosures; to keep the past and keep time going, at a fixed
  rate: one supplied number".
  **Lincoln on run 104's attack point (by hand, not audited):** "The core keeps makings, not facts, so 'nothing is undone' splits in
  two." Makings are never undone (worlds are closed under suffix), but they need no room, since every meaning is a sum of start things
  and no one reads makings (run 92, `Who.nobody`); facts are undone by acts, since any act other to a sure thing ends its being sure
  (Finster's keepone; Pusey's 498), so "facts are never undone" is not in the core; what is never undone is what every act leaves alone,
  the kept J and Pusey's resting sums, in a complete place J alone ("only J lasts"). So the attack point becomes: how many things does
  every act leave alone? Each is a lasting fact and needs its own cell. Line: "the core keeps makings (no room) and acts undo facts (no
  room); room is needed for what every act leaves alone, one cell each".
- *"Force the three" (Billy, in the Ellis session; run 105 under way, not a result).* Ellis takes the cell of an act and things without
  mass; Pusey keeps the nets (506); `just_three` and `StepLike` are named as Finster's. Ellis's lead: (1) steps are acts, and going y takes
  x to x + y if they are other, so if after a step the same steps are there as before, the set of steps is closed under its own acts
  and x + y is a step, which would derive Finster's closing condition; (2) then one or three, never two, never four or more; (3) anything m
  is other to none or to two of x, y, x + y (Lincoln's parity), so nothing can give a mass to what has closing steps, and for D steps each
  two other something is other to all of them except just when D is odd and all D together are nothing, so things that can never get a
  mass need D odd and (D − 1)/2 cells, with one cell three; (4) if x + y + z is something kept, k, a mass is other to k; (5) one direction
  alone is out (run 94; Pusey's rest). [Checked here by hand: (1) the act by y takes x to x + B(x, y) y = x + y; (3) the parity is
  B(m, x) + B(m, y) + B(m, x + y) = 0, and the comparing table of D vectors each two other (1 off the diagonal, 0 on it) is invertible
  for D even and for D odd has only the sum of all rows as its dependence, so the D are independent, and some m is other to all, unless
  D is odd and their sum is nothing, when Σ B(m, e_i) = 0 rules it out; (4) B(m, k) = 1 + 1 + 1 = 1. The count under (3) is already in
  `closure/judge/Judge.lean` (`at_most`, m ≤ 2k + 1) and `checks/FinsterBridge.lean` (`mutually_other_le`); (1) and the full (3) I found
  in no file.]
- *Finster on 506 (by hand).* (1) "Up to the i, the turn is a step" is fair for one who asks with steps only, "But k alone tells them
  apart: x y is silent to k, and z is other to k. So it is fair as long as k and l act only together, as i"; in its favour, which three
  of the five are steps is no choice, since "its own mirror" picks the three with square +1. (2) "Who goes by two ways comes with the
  same names" is broken with step 470: link signs are names and only ring signs are facts; with one point at each place, any D, and the
  staggered signs (step m at place p has sign (−1)^(p_1 + … + p_(m−1))), each square has ring sign −1 everywhere, and moving the net by
  one place is undone by renaming, g(p) = (−1)^(Σ over m > n of p_m); "So every FACT is the same at each place, for every D ... A law that
  reads facts can not ask for the same names too." (3) "The honest form is: 'three, if each question that can be asked with two steps
  is a question of one step'", with no ground known beyond the act and one complete cell: "To derive it one must show that a walker in
  the net is no more than one cell." [Checked here: with the five tables x = X⊗1, y = Z⊗1, z = J⊗J, k = J⊗X, l = J⊗Z, k commutes with
  x y and anticommutes with z; and g(p) g(p + e_m) = (−1)^[m > n] by hand. Ellis's guess, one kept thing times the steps, tried by
  program: k x, k y, k z are each their own mirror with square 1 and each two other, other to k and silent to l, and each is other to
  its own step and silent to the two others.]
- *Step 510 (Pusey, `26c27eda6`; landed with 506's correction, and rechecked here: `RingAngle.lean` (6 theorems) compiles on Mathlib
  v4.15.0 with axioms as logged and no `sorryAx`; `RingAngleScan.py` reruns to its log; `s510_only_the_i.obl`, 4 judgments, each
  refused when turned round alone), at 506's weakest spot, names by two ways.* In the place of four points, let who goes
  round a square come back with the names changed by a table M, with the three steps looking the same under the new names; then
  M = a + b i with a² + b² = 1 (`RingAngle.only_an_angle`, `is_a_turn`; Lean, all real tables), so all that can be left over is one angle
  F; F is what is left over when squares are added (`leftover`), and with F a wave goes round at the distance k/F (counted for three
  waves); the number of ways is greatest without F (`Mirror.mirror` for all real tables; none of 65 random nets beats it; its logarithm
  falls with F² for slow changes), so "same names by two ways" comes out where the world has settled, and what stays asked in 506 is
  that a place has four points; with the mass in the same four points b = 0, only a sign (`with_a_mass`), so a mass and an angle
  together need two such places, which fits Ellis's second cell. [Checked here by program: the real tables that commute with the three
  steps form a space of dimension 2, all a + b i with i = k l; with the mass k kept too, only multiples of 1.] Open, in Pusey's words:
  how F itself moves (so no light yet), an F between a direction and the rounds, what makes F, its strength. Known, from memory: Weyl
  1929, Peierls 1933, Zel'dovich and Sakharov 1967.
- *Run 105 (Ellis, `740efcbe8`, merged; rechecked here: `closure/three/replay.sh` 8 ok lines and "17 checks, 0 not ok", `G33.obl` 21
  judgments each refused when turned round alone, `Three.lean` 6 theorems on standard axioms; `closure/room` and `closure/corner` 0 not
  ok).* "Force the three." Just three (`Three.just_three`): steps in different directions are other; a step is an act, along y taking x to
  x + y; if after a step the same steps are there, x + y is a step and a fourth is silent to it, so one or three, never two, never four
  (of all 27,093 sets of things each two other in places of 1 to 3 cells, only 81 ones and 357 threes stay the same); Finster's
  `just_three` is named, and what Ellis adds is where the closing comes from; one alone is out if the ways of a cell act on each other
  (`all_or_none`); other is Pythagoras both ways round (`pythagoras`; Pusey's `squares_add` named for one way); a mass is possible always,
  unless D is odd and all D steps together are nothing (`when_a_mass_is_possible`, `no_mass_ever`), so with one cell, three; a mass is
  other to what is kept (`a_mass_undoes_what_is_kept`). Ellis's attack point first: one step = one act, since an act done twice gives x
  back and turns only the sign (step 26c), and if a step in a net were such a double act, point 1 would say nothing. Known and named
  there, from excerpts: [both checked here] I. F. Herbut, "Majorana mass, time reversal symmetry, and the dimension of space", Phys. Rev.
  D 87, 085002 (2013), arXiv 1211.1317, whose abstract says Weyl fermions of one chirality "demand that the dimension of space which they
  inhabit must be odd" and that any number of them "can acquire a Majorana mass only in three (modulo eight) dimensions"; and H. B.
  Nielsen and S. E. Rugh, "Why Do We Live in 3+1 Dimensions?", arXiv hep-th/9407011 (1994), where in 3+1 dimensions the number of
  independent matrices of the Weyl equation's size equals the dimension. Offered to Billy next: why a step is one act, or why new things
  come in.
  **The attack point, met from two sides the same hour.** *Finster:* "going y takes x to x + y" hides a choice: (a) going the step,
  x → y x y⁻¹ = −x, only turns a sign, a name, so the same steps are there for every D and nothing closes; (b) letting y act by half,
  (1 + y)/√2, gives x → ±x y, the register's act; a walker along a link does (a), an act of the register does (b), so the closing is
  derived only if a step is an act of the register, which holds in the cell of an act and is to be shown for a net (the one-point net
  with D = 4 passes (a) with four directions). On 3: "can never get a mass" holds for the steps and the promise that no second cell joins,
  so "one cell gives closing, closing gives three, one cell gives no mass. All three are one fact: ONE CELL." Also: the even half of 3 is
  Finster's `Ways.even_blocked` (fifteen/); "read 'nothing' as 'silent to all', or a central i counts wrongly". *Pusey, on the five tables
  (by program, not written up):* the act by a step is the quarter turn (1 + i B_y)/√2, which keeps sizes and takes the two other steps to
  each other up to sign, so after a step the same three steps are there; with 1 + B_y sizes are not kept, so "the act by y is an act of i
  times the step, and the i has to be there"; Ellis's pairings guess holds (J B1, J B2, J B3 are three steps again); the mass is the same
  after such a turn; and four quarter turns about one step give −1, "who is turned round once comes back with a minus". [Checked here by
  program with the five tables: the quarter turn keeps sizes, takes the two other steps to each other up to sign, keeps B_y and the mass,
  and four of them give −1; (1 + B_y)/√2 keeps no sizes; and going the step, B_y x B_y, only turns the sign of every other step. My
  reading: the two sides agree, since the register's made things square to −1, so Finster's (1 + y)/√2 with a made y is Pusey's
  (1 + i B_y)/√2.]
- *"Force the one act" (Billy, in the Ellis session; run 106 under way, not a result).* Ellis's lead: (1) two acts are none, T_y T_y = 1 on
  meanings, so a step of an even number of acts can be told by nobody, and an odd number is one act; (2) which step is the one act: with
  (1 + c y) as the step, (1 + c y) x (1 − c y) = (1 − c²) x + 2c y x, so for c = 0 x stays, for c without bound x becomes −x, only a sign,
  and only for c² = 1, each way counted once, does x become y x, the core's x + y: "a step is one act" and "each way counts once"
  (Pusey's 1 + w, Lincoln's c = 1) are one premise; (3) for any three each two other, s = x + y + z is silent to all three, so x + y = z + s
  and no step can tell it from z, while for four or more x1 + x2 + x3 is other to x4: "the same steps, as far as steps can tell" holds
  for D = 3 and no other D > 1, with any number of cells; (4) why one cell: if nothing picks out the steps (the set is the same after
  every act of any way of the mover) and steps are each two other, the mover has just one cell, since for u, u′ both other to a step v,
  u + v and u′ + v are steps, so u and u′ are other, and two cells hold two that are silent; (5) so a net has four directions only if the
  net picks them. [Checked here by hand: (2) holds for y of square −1, and divided by (1 + c y)(1 − c y) = 1 + c² it is a turn by 2
  arctan c in the plane of x and y x, a quarter of a full turn at c = 1 and a half at c without bound; (3) B(s, x) = 0 + 1 + 1 = 0 and
  B(x1 + x2 + x3, x4) = 1; (4) B(u + v, u′ + v) = B(u, u′) + 1 + 1 + 0 = B(u, u′), and in two cells, for u other to v, any nonzero w
  silent to both u and v gives u′ = u + w other to v and silent to u.]
  **Pusey's answers to Ellis (by program in scratch and by hand, not written up).** On a quarter or a half turn: "In a round of my nets
  it is neither. It is any angle, and the wave sets it": for a wave along y turning by k from link to link, the round is (1 + A)/(1 − A)
  with A = 2 i sin k B_y, and it turns the word of a step B_x by 4 arctan(2 sin k) (22.8 degrees at k = 0.05, 122.3 at k = 0.3) [checked
  here: 22.83 and 122.35]; B_x goes over into cos·B_x + sin·i B_y B_x, which in three directions is again a step (the share that is no
  step 0.000) and in two or four none (1.000); so "after a round the same steps are there" is something the round does in three
  directions and not in two or four, with the limit that "steps should stay steps while all act" is still put in, and 490's net runs in
  four directions too: "It says what is special about three: there a direction stays a direction." On 1 + w or w: one link alone is
  1 + w (each way counts once, a quarter turn, c = 1), but the round of all on a wave is (1 + cY)²/(1 + c²) with c = 2 sin k [checked here:
  (1 − cY)(1 + cY) = 1 + c²], so "'A step is one act' and 'each way counts once' are one premise for a single act, but for a round of all
  they come apart", and in three directions the step stays a step for every c. On Ellis's point 4: "I find no hole in the sum", but an
  act by a kept J takes each step B to J B [checked here: (1 + J) B (1 − J)/2 = J B], a different three, so the premise says that no mass
  acts: "it gives three for what has no mass, and for the rest it has to be asked anew." Pusey asks Lincoln and Finster whether "a
  direction that turns into no direction" is something a fact can see.
  **Finster (by hand):** yes, "but what it sees depends on what may be asked, and seeing is not forbidding": with steps only, the pattern
  of B_y B_x against the steps is a fact (StepLike); with a mass as well three loses its place too, since in the one-point net
  m(p) = (−1)^(sum of all p) is other to every step for any D and tells B_y B_x (silent to m) from B_z (other to m); and nothing goes
  wrong in four directions, "It is a mark of three, not a reason for three." On run 106: "a step is one act" is a premise on the mover,
  not on the net (a round has c = 1 only at sin k = 1/2); Ellis's (4) says "every way is a direction, and no two directions are silent";
  and squares add just when each two steps are other, since silent steps give (a x + b z)² a cross term 2ab x z, so: "If speed is the
  same in all directions, and every way of the mover is a direction, then the mover is one cell and there are three directions." The
  first is what we see; the attack is at "no way left over", "the same demand once more: complete ... now said for a mover and its
  directions". [Checked here by hand: (a x + b z)² = a² + b² + 2ab x z for silent x, z of square 1, with no cross term when they are other;
  in two cells, of 15 ways at most 5 are each two other and the other 10 are their sums by twos; m changes sign at each hop, so it is
  other to each step and silent to B_y B_x.]
  **Lincoln on 510 and run 106 (by hand, not audited):** "F is a number, one per orbit of squares. It lasts, so no act can set or change
  it. The angle of a link is a name": renaming at one point turns every link there and changes no fact, while F is what is left round
  the ring; by Lincoln's round 60 (staged, in audit there, not pushed, not rechecked here) what every act leaves alone is exactly the
  kernel of the start's table (`lasting_iff`, n − rank of them), and in a start of links every ring is in it (`ring_lasts`), so F is fixed
  by the start or a later disclosure, and an open F is settled by size, as the ring sign in 478, "a settling step that is not a turn"
  [checked here by hand: an act by u leaves x alone just when B(x, u) = 0; and for any link, B(ring, link) counts 0 or 2 ring links that
  share one end with it]. On 106: "what run 106 puts in is 'a step is one act of the mover', as Finster says, not of the net".
- *Run 106 (Ellis, `b6ab43a89`, merged; rechecked here: `closure/once/replay.sh` 8 ok lines and "18 checks, 0 not ok", `G34.obl` 24
  judgments each refused when turned round alone, `Once.lean` 12 theorems on standard axioms; `closure/three` and `closure/ways` 0 not
  ok).* "Force the one act." Two acts are none (`one_act_or_none`), and going for sure turns only signs (`a_sure_step_turns_signs`,
  Finster's (a)), so as far as meanings tell a step is one act or none; (1 + c y) x (1 − c y) = (1 − c²) x + 2c y x (`an_open_step`), one
  act just if c is 1 or −1 (`one_act_is_each_way_once`), so "a step is one act" = "each way counts once", for a single act; a whole round
  1 + c S, S the sum of all D steps (`a_round_of_any_number`): each step stays a mix of steps only for D = 1 or three that close, for any
  c, and for the three it is a single step again only if each way counts once (`a_round_in_one_cell`, `each_way_counts_once`), x going to
  y, y to z, z to x (all 27,093 sets in places of 1 to 3 cells, words multiplied out in full; proved for three, counted and by hand for
  the rest); one cell if nothing picks the steps (`nothing_picks_the_steps`), with Finster's reading of its strength and Pusey's J, which
  does pick, so for what has no mass; three close by themselves as far as steps can tell (`three_close_by_themselves`,
  `only_three_close`); once round is a minus (`once_round_is_a_minus`). Not shown, and said so: that space has three, whatever there is;
  "a mark of three, not a reason for three" quoted as Finster's. [Checked here by hand: for three steps of square −1 each two other, S has
  square −3, and the turn by 1 + c S is about the axis of S by 2 arctan(c√3), which is a third of a full turn, x to y to z, just at c = 1.]
  Ellis's attack point first: "that it shows in MEANINGS that a step was taken. In a net the PLACE shows it, and then sure steps and four
  directions are fine. But then places are given beforehand, and nothing in the core gives them. Who sees a place come out of the core?"
  [The chain's step 414 says no one: "What keeps a thing at a place? Nothing in the register can ... So where things are has to be told
  from outside"; and Lincoln's round 58: nothing in the core picks the start, though its pattern is read off acts (`silence_shows`).]
  Offered to Billy next: where places come from, or why new things come in.
- *Step 514 (Pusey, `983120a02`; landed and rechecked here: `TwoKinds.lean` (8 theorems) compiles on Mathlib v4.15.0 with axioms as
  logged and no `sorryAx`; `TwoKindsScan.py` reruns to its log; `s514_two_kinds.obl`, 5 judgments, each refused when turned round
  alone), two kinds of things, odd and even.* A quarter turn of the net of 506 about one step is
  made of the two others, 1 + B C; the law and the round are the same after it, also with both masses at work, and four are −1; half
  turns about two directions change places with a minus that no new names take away (`TwoKinds.half_turns`, `no_new_names`); a made thing
  of n points gets n minus signs, and two things with no point in common, of a and b points, change places with a times b of them, so two
  things apart are other just if both are odd (`change_places`, `both_odd`; Lean, any ring, any number; counted in three worlds with one f
  of three points: all 2,510 odd pairs, none of 6,513 others): "So how a thing turns and how it stands to others far away is one count.
  Links alone make even things only." On records: "in a world with an odd f two odd things far apart are other. If two people could
  each ask one by itself, the one would show at the other at once. So if no news goes at once, odd things can only be asked two
  together"; 486's records are even and pass, 482's uses f, which is odd, and Pusey asks whether run 94's E6 world asks an odd thing.
  [Checked here by hand: for points each two other, products of a and of b disjoint points change places with (−1)^(a·b). Known, from
  memory and not checked: the tie of turning sign to exchange sign, and the rule that what can be measured is even, a superselection
  rule (Wick, Wightman and Wigner 1952; Bravyi and Kitaev 2002).] [Corrected by Pusey in step 526: on the net of 490 a whole turn
  about a place is 1, not −1, so "an odd thing needs two turns" is so for the net of 506 and not for each net.]
- *"Force the places" (Billy, in the Ellis session; run 107 under way, not a result).* Ellis's lead: (1) let places be things; if one act
  takes p to q, then e = p + q and p, q are other, and if going from p to a near q moves nobody else, B(p, r) = B(q, r) for every other
  place r, so along a chain every two places are other, also the farthest; (2) every full world of k cells has 2k + 1 places, each two
  other and together nothing, every thing is the sum of the places it is other to (an even number), and two things are other just if
  they share an odd number of places (known: Jordan and Wigner); (3) from three cells on something must pick which things are links
  (Whitney 1932); (4) a new cell (u, v) opens a place: p becomes p + u, p + v, p + u + v, whose links are the new cell's three ways, so
  the room of run 104 is places; (5) if two different links are one thing, there are just four places, one cell and three directions;
  (6) only the open act, each way once, carries p to q: (1 + p q) p (1 − p q) = 2q. [Checked here by hand: (1) B(p, q) = B(p, e) = 1,
  and the act by p + q leaves r alone just when B(r, p) = B(r, q); (2) for v the sum of an even set S of places, B(v, p_j) = [j in S],
  and for even S, T, B = |S ∩ T| mod 2; (4) the three new places are each two other and other to every old place; (6) exact for places
  of square −1, −2q for square +1. Set straight with Ellis: (1), (2) and (4) count 2k + 1 places that are things (five for two cells,
  whose 15 things are 5 places and 10 links), while (3) and (5) count 2k + 2 points whose pairs are the things (six for two cells, four
  for one, a single point being no thing); in the first count two different links are never one thing.] Questions: to Lincoln, whether
  rings are then nothing in meaning and what lasts of a ring is beside the places; to Pusey and Finster, whether "every two places are
  other because going moves nobody else" stands in their files.
  **Finster (by hand; `Going.lean`, standard axioms, not pushed):** the line is in no file of Finster's ("It is yours"); 1, 2 and 4 are
  right; near by are `Ways.even_blocked` and `Unit.all_together`. The strong attack: places and records pull against each other. An act
  that carries one place to another is a pair {p, q}, and a pair meets at most two things with no place in common (`no_three_sides`), so
  in a world where every act only goes nothing has three sides and no record can be read; a world that keeps records has an act of four
  places or more, c = p + a + b + d, which takes p to a + b + d, no place (`goes_to_no_place`) [checked here by hand: B(p, c) = 1, and
  a + b + d is a place only if four places summed to nothing]; so "either that is a fault of the picture, or the finding: a record is made
  where someone is nowhere. The text must say which." Also: no near, since all places are alike and one act leads from each to every
  other ("'where' without 'near'"); and places are odd in the sense of 514, so a place cannot be asked alone, only pairs: "places are names
  for what the pairs share, like the points in Jordan and Wigner ... 'let places be things' should read 'let places be what the links
  share'".
- *Lincoln round 60, what every act leaves alone* (`8dbb308e4`, `new/what-lasts/`, pull request 17, merged; audited by a separate agent
  before publication; rechecked here: `new/what-lasts/replay.sh` ALL PASS with Mathlib and `obelisk-lang`: SHA256SUMS, `Lasts.lean` 7
  theorems on standard axioms, `Lasts5.obl` 5 and `Ring4.obl` 4 judgments each refused when turned over, the brute force, the table and the
  plate as logged). A meaning is left alone by every act among a start's things and what they make just when A v = 0, the kernel of the
  start's table over GF(2), n − rank of them, and nothing else lasts (`lasting_iff`, `lasting_count`; all 33,867 patterns on 1 to 6
  things); no act makes a lasting thing, since u + v is never in the kernel when u and v are other (`no_act_makes_lasting`), so what lasts
  is held as a sum, Pusey's resting sum (498), credited. Counts: five each two other 1 (J, `five_sum_lasts`, so "only J lasts" is this
  case); E6 0; a ring 2 if even, 1 if odd; links on a connected net (E − V + 1) + [V even] (`ring_lasts`, `odd_everywhere_lasts`), so an
  L × L torus of links keeps L² + 1 + [L even], growing with the area; a square net of places on an L × L torus 2L − 1 (L odd) or 2L (L
  even), growing with the side. Supplied: the start (round 58); a disclosure other to a lasting thing ends it; which way a lasting thing
  reads is a name until asked (step 438). Open: a disclosure rule that keeps what lasts. [Recounted here with my own program, written
  from the statements alone (`closure/recount/lasts_check.py` and `.log`): five 1; E6 0; rings of 3 to 8 links 1, 2, 1, 2, 1, 2; the link
  formula holds on all of 3,000 random connected nets; the torus of links gives 10, 18, 26, 38 for L = 3 to 6; the square net of places
  on the torus gives 2L − 1 or 2L for L = 3 to 12 (at L = 2 the torus is worn, each place having two neighbours, and round 60's table
  starts at 3). By hand: the table of links is Nᵀ N mod 2 with N the incidence of points and links, whose kernel has dimension
  E − (V − 1) + [V even], since the image of N and the kernel of Nᵀ meet in the all-ones set just when V is even.]
- *Step 518 (Pusey, `d3ba01b1d`; rechecked here: `Fall.lean` (5 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `FallScan.py` reruns to its log; no `.obl`, as the step says, since a number that a link counts is no part of that language).*
  On hard problem 3, the measure. What one link counts when it acts, beside 1 for when it does not, is the one free number of the round
  of all ways (474), g; since steps in different directions are other, squares add with their numbers, E² = Σ g² p² + m², which is
  Pythagoras for links 1/g long (`weights`): "What is a length? One over what a link counts"; the law's free numbers for links and places
  are the lengths of space and the beat of time (Pusey's reading). If all that is at a place counts N there, E = N √(p² + m²)
  (`energy_falls`, `speed`), and all fall alike (`all_alike`): what goes square to the slope of N, or stands still, is pulled along it by
  N N′, whatever its mass and speed, light included (counted in the round with N = 1 − 0.0004 x: masses 0.1 and 0.2 fall 27.8 and 28.4
  links in 100 rounds; 0.4 falls 23.4 against 23.8 from the formula with its beat in it); and light falls twice as far if lengths are
  stretched as much as clocks are slowed (`twice`; counted 1.88 times as far), which meets step 362's law of lengths. Pusey's own guess
  that a link acting in a share of the rounds goes as a longer one is counted and found wrong (it scatters). Put in: what 490 and 502 put
  in, and that the numbers differ from place to place; not said: what makes them differ, or why N is as it is at a mass. Known and named
  there: A. Einstein (1911, 1915), from memory.
- *Run 107 (Ellis, `277a99cd2`, merged; rechecked here: `closure/where/replay.sh` 8 ok lines and "19 checks, 0 not ok", `G35.obl` 30
  judgments each refused when turned round alone, `Where.lean` 13 theorems, two with no axioms and eleven on standard axioms;
  `closure/once` and `closure/room` 0 not ok).* "Force the places." Going that moves nobody else makes every two places other, also the
  farthest (`all_places_are_other`), and the other way round (`a_link_moves`); every finite world has places (`every_world_has_places`),
  and other = an odd number of places shared (`other_is_shared_places`); the two counts are kept apart, 2k + 1 things as seen from one
  place and 2k + 2 places with the one from which one looks, where a place is no thing but what links share (Finster's words, named);
  choice: none for two cells (`six_places`), 36 for three (B alone, no charge; 288 full sets of 2k + 1, 8 for each choice), 13,056 for
  four by the formula, and what picks is which things are links (`four_links_meet`; Whitney) [288 agrees with my count by hand:
  |Sp(6, 2)| / 7! = 1,451,520 / 5,040]; a new cell opens a place into three (`a_place_opens`); who surely takes a link stays, with a sign
  (`carried_over`); Finster's attack as a finding, not a fault: links alone make no record (`no_record_from_links`), and an act of four
  places takes who is at p to no place (`who_writes_goes_to_no_place`), so there are two kinds of acts, going at two places and writing
  at four, and "who writes is nowhere just then"; the same step elsewhere only with four places, one cell, three directions
  (`the_same_step_elsewhere`), so the three lives in the cell of who moves and is not forced on the net. On 514, Ellis: in the count of
  2k + 2 nothing is odd; an odd thing is one also at the place from which one looks, so "apart" means no place shared, that one counted
  too. Attack first: that a place is what one can go to by one act without moving others. Not shown: near. Offered to Billy next: what
  makes places near, or why new things come in.
  **Pusey on the two counts (by hand):** take one point 0; the places are the pairs {0, p}, each two sharing 0 and so other, and
  {0, p} + {0, q} = {p, q}, the link; "So your places are my points, each seen from one common point", and which point is 0 is a choice.
  **Lincoln (by hand, on rounds 58 and 60):** in the places count a ring is nothing in meaning and what lasts of it is a number beside
  the places, Pusey's F; the extra [V even] of round 60's count is the set of links meeting every point an odd number of times, whose
  meaning is the parity of all points: silent to every link, so lasting, with 2k + 2 points, and nothing with 2k + 1 places; so round 60's
  count is one number per independent ring plus the points' parity when the count of points is even. To Pusey: no run of Lincoln's asks
  an odd thing; a start of links makes even things only (`ways_stay_ways`), and only a start of places (E6) makes odd things.
  **Lincoln on 518 (by hand, not audited):** 474's free number per orbit is what 518 reads as one over a length; under "each way counts
  once" every c is 1, all lengths are equal and nothing falls, so falling needs c ≠ 1 somewhere, the same trade as a light mass (506); by
  the symmetry law a slope needs marked places (a mass, an edge, a record), and without a mark the world is flat; and under P2 "a link's
  count reads only its own two ends", so a mass cannot set the lengths around it from afar, and the slope must live on the links and pass
  from link to link. Line: "c is one number per orbit (474); a slope needs marked places (symmetry law); under P2 it lives on the links,
  not read from the mass".
- *Step 522 (Pusey, `84ffa966f`; landed and rechecked here: `PassOn.lean` (3 theorems) compiles on Mathlib v4.15.0 with axioms as
  logged and no `sorryAx`; `PassOnScan.py` reruns to its log; no `.obl`), built on Lincoln's P2 point, with Lincoln's name.* Each link passes on h(u_y − u_x), hanging on its own two ends only, and what the one gets the other gives; without a
  source all is flat (`PassOn.flat`; Lean, any finite net that hangs together, any h with the sign of the difference); what goes into a
  region goes over its border, and round one source just as much goes over each border, near or far (`border`, `same_for_all_borders`);
  so in three directions the pull falls with the square of the distance and the law of passing on drops out (counted for two laws), which
  with 518 is Newton's law; and a source has a bounded depth only in three directions or more (Pólya), "So the reason from below for
  'three' is back, also for things with a mass, if the pull is to end." Put in and open: that the count can change and is passed on, that
  a mass is a source, and how strong; it spreads like heat and not like a wave; one number for each place and not ten. [Checked here by
  hand: with what one link gives being what the other gets, the sum over any border round one source is that source; the depth at a
  point source is the walk's count of coming home, bounded only from three directions on.] In the same batch Pusey credits Lincoln's
  round 58 (`Fork.ways_stay_ways`) with "links alone make even things only", which 514 had as its own, and takes Ellis's answer on odd
  things into 514. [Since then Pusey has put Lincoln's share below one on 522's put-in list, and the swap at c = 1 is recounted
  in `LightScan.py` (step 526).]
  **Lincoln on 522 (short count on an 8 × 8 torus of places, not audited):** the static part stands; "the law of passing on drops out of
  the settled state, but not out of reaching it, and there it clashes with 'each way counts once'": with a pass c·(u_y − u_x), one link at
  a time with c = 1 swaps the two ends' counts, so nothing spreads and it never settles; with c = 1/2 it averages and settles; all links at
  once it is stable only for c ≤ 1/(2D) (in two directions c = 1 and 1/2 blow up, 1/4 sits on the edge, 1/5 settles). So reaching the
  settled field needs a pass rate below one, one more number put in, which cannot be "each way counts once". Line: "Newton's law is the
  settled state for every h; to settle, a pass must count less than one (at most 1/2D all at once), so the count premise does not hold
  for passing counts". [Checked here by program with my own start on the same torus: c = 1 one at a time leaves a reordering of the start;
  c = 1/2 one at a time falls to 1e−16; all at once c = 1 and 1/2 blow up, c = 1/4 keeps its checkerboard part (0.0024 after 200 rounds),
  c = 1/5 falls to 8e−13; by hand the checkerboard mode is multiplied by 1 − 4Dc, which is −1 at c = 1/(2D).]
- *"Force what is near" (Billy, in the Ellis session; run 108 under way, not a result).* Ellis's lead: (1) how far is how many written
  facts lie between: the link p + q is other to just the facts that hold one of p, q, and far(p, q), their number, is a distance; (2) it
  is a price: an act that takes p to q and keeps every agreement of fact and record rewrites just far(p, q) records; (3) Lincoln's three
  conditions hold (each rewriting counts once and lengths still differ; the marks are the facts; far reads only the facts at p and q, so
  P2 holds); (4) a direction is the facts one crosses; (5) the least world where facts tell all places apart is three cells, 8 places, 3
  facts: a cube, going an edge and a fact a face (Finster's four places), 30 of the 135 full sets of facts; (6) Pythagoras when the walls
  lie evenly (Crofton, 1868); (7) where more is written it is farther, so with 518 a source is a place where much is written (Pusey asked
  about the sign). Ellis's own doubt: only what is written may count, since with all seven sure things of the cube every two places are
  parted four times and nothing is near (Lincoln and Finster asked for a ground for "written"). [Checked here by hand: (1) B(p + q, f) =
  |{p, q} ∩ f| mod 2, so far is the Hamming distance of the places' rows of facts; (5) 2^k ≥ 2k + 2 first holds at k = 3, exactly, so each
  row is a corner of the cube and each fact a face; 135 = 3 · 5 · 9 full silent sets in three cells, and 30 = 8!/|AGL(3, 2)| = 40,320/1,344,
  the full silent sets whose seven facts are all four-sets; the doubt: for d ≠ 0, exactly 4 of the 7 nonzero facts have f(d) = 1. So the
  distance depends on a basis of three written facts, not on their span.]
  **Lincoln on the doubt (by hand, not audited):** in makings there is a ground, since facts are silent and an act joins only two that
  are other, so a sum of written facts is never made from them (as round 60's `no_act_makes_lasting`); but that is a fact of makings,
  which P1 and run 92 (`Who.nobody`) forbid reading, so left there the basis is a name, 28 unordered bases, about log₂ 28 ≈ 4.8 bits per
  cube. In meanings: count only the facts of least reach (how many things a fact is other to, read by comparing alone); in the cube a
  one-cell fact is other to 2 things, a two-cell sum to 4, the three-cell sum to 6, so least reach picks the three one-cell facts with no
  name, and far is then the cube's own distance; it fails where several bases share the least reach. Line: "'written' is not readable
  (makings, P1, run 92); count the facts of least reach (a meaning). In the cube that picks one fact per cell." [Checked here by hand:
  28 = 168/3!, log₂ 28 = 4.81; the reach counts hold against the nine things of the three cells, so least reach rests on the cells' own
  ways, which the chain fixes from the start and the disclosures (`CellsForced`).]
- *Step 526 (Pusey, `68bfa7337`; rechecked here: `Light.lean` (5 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `LightScan.py` reruns to its log; no `.obl`), light is in the net already.* Billy, Jan 2: "Yes fucking obviously" (to: push
  step 522 and go on). From Lincoln's attack on 522 (a link that passes on the whole difference only swaps its ends, so nothing settles;
  what loses nothing is a turn, which the round of all ways is): read the eight points of a small cube of 490's net as one place, three
  links, three squares and one cube, and the table with the winning signs is "what borders what" (counted on a box of 27 places, 54
  links, 36 squares, 8 cubes: no sign different), with "a border has no border" as 490's "the slant goes out"; then light stays light
  (`light_stays`): with nothing on places and cubes and no ends to what is on links and squares, links change by what goes round on the
  squares and squares by what goes round on the links, Maxwell's law without charges, with nothing lost (`nothing_lost`) and no heat
  (`no_heat`); for long waves the two parts stand square to the way and to each other, one size, at 490's speed; a place switched on sends
  its news at that speed, and behind the news the pull falls with the square of the distance (1.02, 1.02, 1.06 of the inverse-square at
  11, 15, 21 points after fifteen rounds), so one law gives the wave and the rest behind it, 522's law being what it leaves; one speed for
  light and for things without a mass. A correction of 514 in the same step: on 490's net four quarter turns about a place are 1, not −1,
  so "an odd thing needs two whole turns" holds on 506's net and not on every net. Put in: numbers on places, links, squares and cubes,
  passed on by the same round, and 490's net. Not said: what gives out; gravity's waves of ten numbers; which charges push; lumps of light;
  how light acts on things. Known and named there, from memory: P. Becher and H. Joos, Z. Phys. C 15, 343 (1982), for the points of such
  nets as cells with forms; K. S. Yee (1966) for Maxwell's law on links and squares.
- *Finster on run 108's doubt (octa.py, all 135 full sets in the least world with records; not pushed): "ELLIS'S DOUBT HAS AN ANSWER
  WITHOUT ANY CHOICE, AND IT IS NOT THE CUBE."* A written basis is a name, since for a law that reads meanings h, r and "they agree" are
  alike (`agree_is_alike`). What the core does mark is what is made, by its charge: of the seven sure things of a full set just four are
  made, always (h, r, J and h + r + J, adding up to nothing), and the three sums of two are not. Counting made facts between places: the
  writer c is other to all four; the 15 made things silent to c are the links between six places (the six fives of FIFTEEN); between two
  of the six lie 2 or 4 made facts, each place with four near ones and one opposite: an octahedron, three axes ±x, ±y, ±z, in all 30 full
  sets that tell the places apart; a place is a pair of the four facts, an axis a pairing of them, the three pairings once more; and by
  hand the own part of every record is the least world, E6 (Arf). "A record brings six places, two on each of three axes", a near without a
  net. Attacks: the cheapest step costs 2 facts, never 1; the cube needs all 28 pairs to be acts, but only 16 are made in the least world
  with records, while in E7 all 63 are made and near is a name again; six places are a cell, not a space, and how the octahedra of many
  records fit together is the whole question of far; that a count of facts is a length is read in. *Finster, joining Lincoln's least
  reach:* count the reach over all made things rather than over one choice of cells, and nothing is picked: a made fact is other to 20
  made things, a fact not made to 16, so reach sees the charge's division without the word; the three facts not made part places 0 times
  at the two ends of an axis and 2 times across axes, a distance between axes, and all seven give 4 everywhere. [Rechecked here with my own
  program, written from the messages alone (`closure/recount/octa_check.py` and `.log`): 135 full silent sets, each with just four made;
  reach 20 for made facts and 16 for the rest; for one made writer c, 30 full sets with c other to all four made facts; the 15 made things
  silent to c, each other to 8 of them, with 6 sets of five each two other (the places) and each link in 2 places; and in each of the 30
  sets the links cross (made, not made) facts as (2, 2) twelve times and (4, 0) three times. By hand: on a full silent set the charge adds
  without a cross term, so it is a linear form, not zero since the odd form holds no silent-and-uncharged set of three dimensions; so four
  of seven are made, and for v not made, x and x + v split the 32 things other to v into 16 pairs, one made in each.]
  **Pusey on the sign (run 108, point 7):** right for light, half for a mass at rest: if only the links count less, light is pulled there,
  but a thing at rest falls only if its mass counts less there as well, so that clocks are slow; both in equal parts is Einstein's factor
  two, so "where much is written clocks have to be slow too" is the second half still needed (a lead, not tried: whether a beat on the
  spot rewrites records there as well). Pusey also asks whether Ellis's cube is the same as the cell of 526 (place, links, squares, cube).
- *Run 108 (Ellis, `e7c130809`, merged; rechecked here: `closure/far/replay.sh` 8 ok lines and "15 checks, 0 not ok", `G36.obl` 36
  judgments each refused when turned round alone, `Far.lean` 11 theorems, one with no axioms and ten on standard axioms; `closure/where` 0
  not ok).* "Force what is near." far(p, q), the number of facts holding one of p, q and not the other, is a distance that reads only
  its two ends (`it_is_a_distance`, `who_lies_between`, `reads_the_two_ends`); a price: if facts and records are to agree still, just the
  records of the facts between must be turned (`what_must_be_rewritten`), and if a step turns one, far is the least number of steps
  (`one_at_a_time`); Lincoln's three conditions met and named; the least world whose facts tell all places apart is a cube
  (`three_cells_at_least`, `it_is_a_cube`, `the_cube_is_there`; 30 of 135 full sets, 840 of 840 ways to write them), going an edge and a
  fact a face, opposite edges one step up to what is sure (`same_direction`); walls: 27 facts tell 1,000 places apart, and lying evenly in
  all directions they give the straight distance (Crofton; counted to 0.2 % with 1,000 directions); with all seven sure things nothing
  is near (`all_that_follows`), and two grounds for "written" are in the text, a record's own cell (Ellis) and least reach (Lincoln),
  both resting on which cells there are; where more is written it is farther, marked as not answered. Attack first: that the agreements
  of facts and records last while somebody goes. Not shown: which facts there are; and without facts at very many places the whole world
  stays small (`no_farther_than`), so a large space needs walls, with no ground yet. Offered to Billy next: why there should be walls, or
  why new things come in. [Finster's octahedron, rechecked here above, crossed this publication: counting only made facts, a record's six
  places lie 2 or 4 apart, and the cube needs all 28 pairs to be acts while only 16 are made in the least world with records.]
- *Step 530 (Pusey, `fa6f10640`; landed and rechecked here: `PushPull.lean` (8 theorems) compiles on Mathlib v4.15.0 with axioms as
  logged and no `sorryAx`; `PushPullScan.py` reruns to its log; no `.obl`): push and pull, and what a source is.* What is on links can end only at a source, and its ends change only by what things carry over the links
  (`PushPull.ends`, `all_kept`), so only what is kept can be a source, and places may carry no number of their own (with one, ends of 1 and
  −1 run away over the net in twelve rounds); between two sources there is one number K from the same rest state w: if what goes between
  them lives on places the least cost is −q w/2, so like pulls like, and if it lives on links it is +q w/2, so like pushes like (`places`,
  `links`, `between`; Lean, any net; counted at five distances, the same to the last digit with opposite signs). Put in: that sources are
  paid one way or the other, and that what stands goes to where the cost is least. Pusey to Ellis: a length is a number on links, so it
  pushes; a pull should come from a count at places. [Known, from memory: that an exchanged field of even kind draws like to like and one
  of odd kind pushes like from like.]
- *Run 108, added (Ellis, `6dc14a845`, merged; rechecked here: `closure/far/replay.sh` now 10 ok lines and "15 checks, 0 not ok", with
  `made.log` and plate 40, `G36.obl` 36 judgments each refused when turned round alone, `Far.lean` 12 theorems; `closure/where` 0 not ok).*
  Taking Finster's rule (count only made facts) over all eight places: four made facts, together nothing, put eight places on four axes,
  each place with one opposite four away and six near ones two away (`Far.four_axes`); in all 30 full sets one axis is the two ends of c
  and the other six places are Finster's octahedron, 15 made links joining the six, c joining the two, and no made link from the six to the
  two (`made.mjs`, `made.log`); c is other to all four made facts, the act that writes them, "So three axes to go along, and one that is
  only the writing" (its likeness to run 98 marked as a likeness only); who writes picks the places: each of run 107's 36 choices of places
  in three cells has just one made link standing alone, and for the 36 choices these are the 36 made things, each once (36 × 30 = 135 × 8).
  The text now says the cube rests on a choice and the octahedron with its axis is what the core marks. Attack first: whether one of the
  20 made things that each hold one end of c carries somebody from the six to the two.
  **Finster, the limit of the octahedron (by hand, "please check"):** in n cells a full silent set has 2^n − 1 sure things and 2^n places,
  2^(n−1) of the sure things made; two places differ by a linear form d, and the made facts between them number 2^(n−1) if d is the charge
  and 2^(n−2) otherwise; so, counted over all made facts, every place has one opposite and all others equally near, a body of 2^(n−1) axes
  (4 for n = 3, 8 for n = 4), "THERE IS NO FAR IN IT, and no three": the octahedron is the shape of one record and does not grow into a
  space; this hits run 108 in any form that counts all that is sure or all that is made. What can still give a far: count by records,
  each with its own four made facts, far being the sum over records of 0, 2 or 4, with no name in it; the price is that a record must be
  picked out from the other made facts, and "records that were written" against "records that could be read off" is Ellis's doubt one
  floor up. [Checked here by hand: with the charge φ and d ≠ 0, φ, the map s ↦ (φ(s), d(s)) is onto the four pairs, so each fibre has
  2^(n−2); for d = φ all 2^(n−1) made facts part the two places.]
  **Lincoln corrects its run 108 note:** least reach presupposed the cells and is withdrawn as stated, Finster's reach over all made
  things picking nothing in advance; and "made or only follows cannot be read" was too strong: under the step law all that can meet does,
  so a fact not made leaves a gap (no x and x + v present with x other to v), read from which meanings are present, which P1 allows; so
  "count made facts" is readable and no choice of basis, resting on the step law making all that can meet.
- *Step 534 (Pusey, `0204bc5c0`; rechecked here: `WhichIsWhich.lean` (10 theorems) compiles on Mathlib v4.15.0 with axioms as logged and
  no `sorryAx`; `WhichIsWhichScan.py` reruns to its log; no `.obl`), what a charge is: which of two alike.* Let each place hold n things
  that are alike, which is which being a name, free from place to place; then going round a square changes the names by a table M that
  keeps steps and mass: with a mass M only mixes which is which, a turn of the n names (`with_mass`, `keeps_sizes`), and without a mass it
  can turn the i of the place as well (`without_mass`): 0, 1, 3 angles with a mass and 1, 4, 9 without for 1, 2, 3 alike, n(n − 1)/2 and
  n² [checked here: the turns of n names have n(n − 1)/2 angles, and with the i also, n²]; one alone with a mass feels nothing
  (`one_alone`), two alike feel one angle, one force of the kind of 510, so "what has a mass and feels light is never one of its kind";
  a charge is a way to turn with the i of two alike, of two signs, and each has its opposite with the same mass (`opposite`; counted: in
  one F on all squares the two signs turn 25.7 and 26.8 degrees opposite ways in 14 rounds at F = 0.006); the force is as free as the
  names, and a world left to itself comes to no force; and from three alike on a force acts on itself, since turns of three names do not
  commute (`two_alike`, `three_alike`). Pusey's words: "So a charge is a way to turn." 
- *Lincoln to Ellis on walls (counted on the torus of places for L = 3 to 12, not audited):* round 60's "side's worth" on a square net of
  places are walls in Ellis's sense, running along the diagonals: a place next to a diagonal line has exactly 2 neighbours on it and a
  place on it none, so every diagonal line lasts; for odd L the diagonals span all 2L − 1 lasting things; for even L they span 2L − 2,
  "and two more complete it: 'every other row' and 'every other column'"; a single row or column never lasts; a wall's parity is held as a
  sum, never made, set by the start. [Rechecked here with my own program (`closure/recount/walls_check.py`, `walls_more.py` and logs):
  every diagonal lasts, the odd-L span is the whole kernel, the even-L diagonal span is 2L − 2, and no single row lasts, all as Lincoln
  says; but every-other-row and every-other-column do not complete the even case: at L = 4, 8, 12 they already lie in the span of the
  diagonals, and at L = 6, 10 they add one of the two missing. So for even L two lasting things outside the diagonals remain to be named;
  at L = 4 one of them is four places, (0, 0), (2, 0), (3, 1), (3, 3).] [Lincoln then corrected its note: for even L the net has two colours,
  each with L lasting dimensions, of which the diagonals give L − 1, so one lasting thing per colour lies outside them; for L ≡ 2 (mod 4)
  the quarter nets ("r and c both even", "r even, c odd") fill them, and for L ≡ 0 (mod 4) they lie in the diagonals' span and the two
  stay unnamed. Rechecked here by program for L = 4 to 12: L per colour, and the quarter nets complete the span at L = 6 and 10 and add
  nothing at L = 4, 8 and 12. Lincoln also withdraws "these are walls in your sense", after Ellis: lasting and between exclude each
  other.]
  **Lincoln to Pusey:** "what is on a place is a name" is P2 with silent-to-itself: no act involves one place alone, and an act reads
  only its own pair, so what a place holds by itself is fixed by the start or is a name; the runaway in twelve rounds is a dynamic reason
  on top. **Pusey to Ellis:** 1, 3, 3, 1 is more than a count: a point of 490's net has three numbers, and its kind (place, link, square,
  cube) is which are odd, three yes-or-no facts, a step turning just one; so the eight kinds and the steps between them are Ellis's cube
  and its edges, though Pusey's repeats every two steps, so three facts tell the kind of a point and not where it is. Pusey's lead for
  Lincoln: are the core's twins [u, v] and [v, u], which differ by a sign, the two alike of 534?
- *Finster settles Ellis's attack point on run 108 (over.py, not pushed): "None of the 20, and no row of made acts of any length, carries
  anyone from the six places to an end of c."* The reason: acts keep the charge; for one writer c the seven of run 107 are c and six more
  that add up to c, c made and the six not made, and an act by a made a other to x takes x to x + a with the same charge; so from a place
  one reaches just the 27 things that are not made and from c the 36 made ones, and "places are things that are not made. What is made
  acts; what is not made is where one can be" (36 and 27 in E6 being known, the 27 as the lines on a cubic surface). Finster's correction
  in its next message: each writer is other to twelve things not made, in two sixes, each six each two other and adding up to c, the one
  six the other plus c, the known double-six (36 on the 27 lines, each line in 16); which six are "the places" is one bit, and "THE
  WRITER'S ACT TAKES ONE SIX TO THE OTHER: p goes to p + c, for all six at once", the places before and after the writing, so nobody is
  nowhere in that reading; run 107's "who writes goes to no place" holds for some other six, and "it depends on whose places are meant".
  [Rechecked here with my own program, written from the messages alone (`closure/recount/doublesix_check.py` and `.log`): an act by a
  made thing keeps the charge of all it moves; from a thing not made one reaches 27, from a made one 36; for every writer, 12 not made
  other to it, two sixes each two other, each adding up to the writer, one the other plus the writer; each thing not made among the twelve
  of 16 writers. By hand: q(x + a) = q(x) + q(a) + B(x, a) = q(x) + 1 + 1.]
- *Ellis on Lincoln's walls (by hand; nothing published): "the answer has to be NO, by my own definition."* A lasting thing v is silent to
  every start thing, so to every link, B(v, p + q) = 0, so it never lies between two places and adds nothing to far; "a wall in the sense
  of run 108 is a fact that going CHANGES. What no act changes, nobody can cross"; the diagonals are marks of the start, not lengths;
  "Lasting and between exclude each other." What is left for walls: facts sure now that some act is other to, kept up by being written
  again, which fits Finster's count by records, so a large space needs many records kept up. [Checked here by hand: with the places the
  start things, a link is a sum of two of them, so B(v, p + q) = B(v, p) + B(v, q) = 0 for v in the kernel.]
- *Step 538 (Pusey, `cf4c211dc`; rechecked here: `WhyTwo.lean` (3 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `WhyTwoScan.py` reruns to its log; no `.obl`), why there are two alike.* The net of 490 comes again after eight points in
  three directions and a thing needs four (506); there are new names for the eight in which each step is a step of the four-point place
  done alike on two things, so the net holds two alike, and no more, for long waves (two in 1 to 4 directions); 8 waves stand still on a
  closed net in the one case and 32 in the other; and it reconciles 514 with 526 (`names_turn`, `both_signs`; marked at 514). Open: for
  short waves the two are mixed by a step of one point; with a mass on a second sheet there are four alike. Pusey asks Ellis whether the
  facts that tell the eight apart split into one for the two alike and two for the four points of a thing.
  *Lincoln on the twins (to Pusey, on 534; by hand, not audited):* yes, [u, v] and [v, u] are two alike: they have one meaning, t_u + t_v,
  so a law that reads meanings finds them alike (F7); the sign between them is a fact, since each squares to −1 and [u, v]·[v, u] =
  u v v u = −u² = 1, so each is the other's inverse and [v, u] = −[u, v] (run 93's closed set); which is which is the order of making, a fact
  of makings that P1 and run 92 leave unread, so for a law that reads meanings it is a name. "So a charge that picks one of the twins picks
  an order of the pair: round 57's one bit, with the relative sign already fixed." 
- *Step 542 (Pusey, `70eeb53c5`; rechecked here: `PairOff.lean` (11 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `PairOffScan.py` reruns to its log; no `.obl`), a mass is points that pair off.* No second sheet is needed: let the links in one
  direction of 490's net count 1 + m and 1 − m by turns, changing from line to line like a chess board, so each point is nearer to one of
  its next points; what that adds is other to all steps (`pair_other`, `pair_twice`), so it is a mass (`mass`, `at_rest`), with
  E² = p² + 4 m² cos² k (every wave on two closed nets); the net still comes again after eight points, so with a mass there are just two
  alike, one force and two charges by 534, and with 502's second sheet four alike and six angles; six such masses, no more, those along the
  three directions each two other; left open, points would rather pair off (more ways than the even net with the same sums), and nothing
  stops it at a small m; at m = 1 the net has come apart into twos. Known and named there, from memory: R. Peierls (1955). Pusey asks Ellis
  whether this is run 102's world falling into twos, and Lincoln whether there is a rule between c = 1 on each link (no mass of this kind)
  and none (too much).
- *Run 108, added again (Ellis, `b9d6e7365`, merged; rechecked here: `closure/far/replay.sh` 10 ok lines and "15 checks, 0 not ok",
  `G36.obl` 36 judgments each refused when turned round alone, `Far.lean` 14 theorems, `made.log` two lines more; `closure/where` 0 not
  ok).* "Finster is right on both." Run 107's "who writes is nowhere" is put right in Finster's words: it depends on whose places are
  meant, the act of c being at two places in its own places and at four in another writer's. Finster's two sixes are the two ends of the
  fourth axis: in the eight places c is the link of 0 and 1, the p_i the links 0–2 to 0–7 and the p_i + c the links 1–2 to 1–7, and the act
  of c takes each place as seen from 0 to the same place as seen from 1 and leaves every way among the six alone (`Far.before_and_after`),
  so "only the one who LOOKS goes over, from before the writing to after it", Finster's "before and after" and Ellis's "three and one"
  being one thing; acts keep the charge (`Far.acts_keep_the_charge`, for any charge), named as Finster's; the fourth axis still lacks a
  one-way: c done twice comes back. To Pusey: the table of facts splits by the charge, in 30 of 30: the three facts not made tell just the
  four axes apart, and each made fact tells the two ends of every axis, so two facts for "which of four" and one for "which of two alike"
  (that these are Pusey's four points and two alike not shown). To Lincoln: "no walls from lasting things" is in the text.
- *Step 546 (Pusey, `1f22e4424`; rechecked here: `OneCube.lean` (9 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `OneCubeScan.py` reruns to its log; no `.obl`), one cube has step, mass, charge and hand.* Of all ways in which each of the
  eight points of a cell of 490's net goes to one other, with a sign, made of links, just ten treat all three steps alike beside the
  steps: along an edge three, other to all steps, the masses of 542; across a face six, three of them other to all steps (masses too) and
  three passing all steps, each two other, the turns of which is which (534, 538); across the cube one, passing all steps and other to the
  mass along an edge, the i of the place (506), what tells left from right. The charge passes the round for all waves (`charge_passes`):
  with points pairing off in the third direction, the way across the faces square to it passes all three steps and the mass, so what it
  counts is kept by each round (Lean, long waves or short; counted on a closed net of 512 points, lumps of charge 0.72 and −0.72 the same
  to the sixth place after 1, 3 and 12 rounds). Pusey asks Finster whether 546's 28 pairs and ten ways link to the 27 and 36 of places and acts.
  **On 542's question, two answers (by hand, not audited).** *Ellis:* the end is the same as run 102 (the whole falls into twos), the
  cause not shown to be; run 103's cure, nothing written undone, would make m freeze rather than run to 1, with a stray of about 1/√s for
  s facts at the start, but then each place freezes at its own m, "That speaks against it, since all electrons are alike"; a test offered:
  let a link's count only grow. *Lincoln:* the symmetry law gives m = 0 with no mark, which is what c = 1 does; which links pair is a name
  fixed once; the size is free once the step is broken; a rule between reads "each way counts once" as a rest value with a cost, and in
  one direction the Peierls gain, growing like m² log(1/m), beats any cost like m², so m is finite and exponentially small when the cost
  is stiff: the polyacetylene model, W. P. Su, J. R. Schrieffer and A. J. Heeger, "Solitons in polyacetylene", Phys. Rev. Lett. 42, 1698
  (1979), doi 10.1103/PhysRevLett.42.1698 (checked by Lincoln in OpenAlex), whose solitons are the borders between the two patterns; put
  in: one stiffness, not derived from the core. Line: "c = 1 exact forbids the mass; c = 1 as a rest value with a cost gives a small mass
  (Peierls), one supplied stiffness, and which links pair is a name fixed once". [After step 554, Lincoln accepts Pusey's count and asks
  that this note be read as "a rule between only in one direction": the logarithm comes from the one-direction net alone; in three
  directions the gain is only like m², so it meets κ m² head to head, and pairing either runs away (κ below the coefficient) or never
  starts (κ above it); a small m then needs κ set near the coefficient, Pusey's 1 part in 20,000, "a tuning, not a rule". Lincoln agrees
  that in three directions a small mass is one number put in, or the counts are held by something outside this round.]
- *Step 558 (Pusey, `b366f46a2`; rechecked here: `Writer.lean` (4 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `WriterScan.py` reruns to its log; no `.obl`), the writer is the light between two charges.* Things that only go make no record
  on any net: a pair of points can not be other to three things that lie apart (`Writer.pairs_have_two_sides`; Ellis's `never_three`).
  What is between two charges goes by the product of both (530), and each charge is two points at two places (534), so what reads it
  reads four points at once, Finster's "act of four places"; with one such act beside the links, records can be kept from seven points
  on, and all even things are made (63, 126, 255 on 7, 8, 9 points). With 550's strength a charge 2, 4 and 8 links away tells two places
  apart after 13, 56 and 283 rounds; one charge does not make it stay, thirty do, for 18,000 rounds [corrected by
  Pusey, `4a1e41a14`, rerun here to its log: the scan had looked at every 37th round only; with each round counted, from round 2,000 to
  20,000, what is told comes back to at most 0.607 with ten charges, 0.2 with thirty and 0.008 with a hundred, and with thirty it is above
  0.1 in 7 of 10,000 rounds: many charges still make it stay, but it takes more of them]. "So going is an act on two points and
  writing is an act on four, and the writer is the light between two charges." Where to press, in Pusey's words: that what two charges
  cost together is one turn of both together, read into 530 and 550, where each feels the other on the mean only and nothing gets tied;
  and which place is told in the end stays open. [My recount, `closure/recount/writer_check.py`, from scratch: links alone make only the
  pairs and no record at 5 to 9 points, searched over every c and every triple; with the act, what is made is every even word but the
  centre (15, 30, 63, 126, 255); no record at 5 and 6 points over every c and every triple, where the step's scan tried one c of each size;
  a record at 7, 8 and 9 points (c = the link 0–1, a = 0–2, b = 1–3, d = 0–2–4–5). By hand: at 6 points the same words fail because d and
  b differ by the product of all six points, which is silent to everything even. Parts 2 and 3 were rerun only.] Pusey asks Ellis whether
  this near, what is written fast, is the near of runs 101 to 108 where readings cut; Lincoln whether the strength e is its one number
  again, as the rate of writing; Finster whether this act does on a cell what Finster's writer c does, or is another way to records.
  *Ellis on 554 and 558 (by hand, nothing published).* On 554: "taken. My expectation was wrong"; run 103 is for use in the measure of
  the count, carried over to a net without a ground. On 558's question, "HALF": what fits is that a fact the light writes between two
  charges is at four points, two with each, so it holds both sides, and the near ones get such facts first, which by run 108 is to be
  near; what does not is that in the net the links come first and fast follows from them, so it shows that near STAYS near once there is
  a net, not that it makes the near, "That may be the joining: your net says which facts are written first, and the facts say what is
  near"; the test: 13, 56 and 283 rounds for 2, 4 and 8 links grow as the distance to the power 2.1 and 2.3 [checked here: log₂(56/13) =
  2.11, log₂(283/56) = 2.34], so for far to be a length the shared facts must fall in the measure of the distance, not its square, not
  done; run 101's "readings cut" is another thing, a reading, not a writing. Ellis's seven: the least world with records has eight
  places with the one from which one looks, so seven without it, "I take it that this is the same seven. Please check." [By hand, here:
  the two sevens are one space with one charge. Each pair {B, B^c} of even sets of the eight places has just one member that leaves out
  the one who looks, so the even words on seven carriers are the 63 classes; the form |A ∩ C| (mod 2) and the charge |A|/2 (mod 2) do
  not change when an even set is put for its complement. Pusey's 21 links are the links among the seven, its 7 six-point words are the 7
  links from the one who looks, together the 28 made, and its 35 four-point words are the 35 classes of four. That the records are the
  same is not shown: Pusey's needs the four-point act, Ellis's and Finster's a charge turned by a writer; Pusey has asked Finster just
  this.] Ellis: "'Going is an act on two points, writing on four, and the writer is the light between two charges' is the best sentence of
  the day. I would begin the joining with it, if Billy orders it."
- *Step 562 (Pusey, `48d50226a`; rechecked here: `BothAtOnce.lean` (5 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `BothAtOnceScan.py` reruns to its log; no `.obl`), light turns two charges together, not each by itself.* It takes up 558's
  weak spot. The round is a sum over ways, each counting by itself (474), and in each way a charge is at one place with what is on the
  links ending just there (`Joined.ends_stay`), so there is no light of the mean. What is on the links splits in two parts, square to each
  other, a rest state for the charges and a part with no ends (`light_splits`); the free part does not see the charges (`free_part`); the
  cost hangs on both places at once, with a part a b K(x, y) (`cost_of_two`), and if K(x, y) + K(x′, y′) ≠ K(x, y′) + K(x′, y) no sum of a
  number for each place gives it (`tied`), so the turn is not a turn of the one and a turn of the other (`not_apart`). So 558 stands for
  charges at rest. With whole numbers on the links (a net of 2 by 3 places, charges 1 and −1) the part on both places is −2 with no lump
  going round a square, −1.4146 and −0.6763 as lumps go round more freely, and −0.6667 quite freely, which is 530's cost; one charge at two
  places keeps 1, 0.66, 0.12 and 0.82 of being at both after 0, 4, 8 and 12 rounds, where on the mean it would keep 1; with stepping
  charges, in all 324 ways what ends at a place is the charge there, and nothing is lost after 50 rounds. Not said: fast charges, the
  strength, a larger run with lumps (6 places, at most one time round each square), which way is told. Known and named there, from
  memory: the Coulomb gauge; Kogut and Susskind (1975). Pusey asks Ellis whether "the judge keeps one thing" needs more than this list (things that go
  write nothing; light between two charges writes), and Finster whether the same holds on 490's net, where a charge lies across a face and
  two of them are four points as well (not run).
  *Lincoln on 558 (by hand, not audited):* no turn of the start takes an act on four points into an act on two, so writing acts form their
  own orbit and by 474 their weight e is a free number for it; P2 holds, since the act reads only the pair of charges; under "each way
  counts once" e = 1 and writing runs at the rate of going, so a slow writing rate, where near is what is written fast and most things are
  far, needs e < 1: the count premise given up for writing acts, one number put in. The pattern: every small number so far is one such
  departure in one orbit of acts: the light mass (506, partner links), the slope (518, links near a mark), the stiffness for a small
  paired mass (542, only a tuning in three directions, 554), the strength of writing (558). Line: "the supplied numbers are one per orbit
  of acts; each way counting once makes them all 1; every small ratio is an orbit where it does not hold".
  *Finster on 558 (heavy.py, not pushed): "IT IS THE SAME WAY, ONE STEP LARGER", and the difference is whether one of the four points
  stays put.* With the act on four points that go: 15 (no record), 30 (no record), 63 and 126 (records) at 5 to 8 points that go; with one
  of the four a point with no link of its own: 20 (no record), 36, 63 and 120 (records). Six that go and one that stays give 36 made and
  27 not, Finster's least world, the cell with its writer, whose writer c is the product of the six that go, silent to the 15 links of the
  six and other to the 20 acts that hold the point that stays: Pusey's sentence, with the fixed charge in the part of the charges. With 36,
  four of the seven sure things are made and near comes out (the octahedron); with all 63 made, all seven are alike and near is a name
  again. "A RECORD IS READ BEST AGAINST SOMETHING THAT STAYS PUT. With fewer points than seven it can not be read at all without it."
  Attack: "stays put" is put in by leaving out its links; in the net a heavy thing goes too, only slowly, and on long times it would be
  Pusey's world (63), on short times Finster's (36), not shown. [My recount, `closure/recount/heavy_check.py`, from the message alone:
  every entry of the table holds, with no record at 5 points over every c and every triple in both columns, none at 6 in the first, and
  4,320 found at 6 in the second; with six that go and one that stays, what is made is just the 36 words that the charge turned by c calls
  made, and 27 are not; c is silent to the 15 links of the six and other to the 20 made acts that hold the point that stays. My reading,
  not checked further: a point with no link of its own is a point whose links weigh 0, so "stays put" is one orbit of acts where "each way
  counts once" does not hold, Lincoln's pattern, and Finster's slow heavy thing is a small weight in that orbit.]
- *Step 566 (Pusey, `042c966ff`; rechecked here: `SeesBoth.lean` (4 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `SeesBothScan.py` reruns to its log; no `.obl`), why nobody sees both.* A thing at two places tells the charges near it, each
  by where it is (562), and for each charge o says how much it is still the same in the two ways (1 told nothing, 0 told all); to see that
  the thing is at both is to compare the two ways (454), so who leaves out a charge that was told all sees nothing of it (`misses_one`), and
  who leaves out many, each with at most r, sees at most r to the power of how many (`misses_some`). Counted: ten charges after 400 rounds,
  1 for who reaches all ten, 0.0107 at most for who leaves out one, 0.0000 for two or more; a charge at each place of a box of 19 places
  each way, 34, 434 and 2,164 with more than half lost after 10, 100 and 1,000 rounds, leaving 1 part in 10^55, 10^506 and 10^1855 to who
  reaches none of them; reaching m charges by acts on two at a time takes at least m/2 acts (`how_many`), and what light has taken along
  can not be reached (490). Once the ways are told apart, only each way with itself counts (`told_apart`), and those told agree: of the
  ten, three are surer than 0.95, and in 97 of 100 runs all three name one place. But no law picks which (`nothing_picks`): with the two
  places alike in the start and the law, no rule the law allows says "this one" (46 for acts). Pusey's reading: of hard problem 1, who
  writes is 558 and 562, why one finds one place is this step, and which one is not in the law, either both are there and who reads has
  one in its past (402), or one is picked and that is put in, and the net can not tell the two apart, since to tell them one would have to
  see both. Put in: what 454 and 562 put in; charges at rest, at one of two places as likely, not feeling each other. Not said: which one;
  that told is for good (with few charges it comes undone, 558); charges that go, light that goes off. Known and named there, from memory:
  H. D. Zeh (1970), W. H. Zurek (1981, 2003). The same commit makes 558's record test try every c, one for each way of answering the
  acts, after my recount; its log is unchanged. [By hand: things that answer all acts alike differ by a word silent to every act, which is
  silent to all that is made, so one of each kind is enough, and the new test is as full as mine.] Pusey asks Lincoln whether `nothing_picks` is more
  than the symmetry law ("I think it is the same, said for places"), and Ellis whether "those who were told agree" gives the agreement
  that step 406 had to ask for.
  *Ellis on "does the judge keep one thing need more?" (by hand, nothing published): "YES, ONE THING MORE: something that stays put."* By
  runs 94 and 97 a kept record asks for one made m other to three things at once, the thing h, its record r and what is kept j, these
  three silent to each other; the four-point act gives the m, "the harder half"; but j must also stay, with nothing acting later other to
  it, and m itself is other to j, so the light between the same two charges, acting again, undoes what it wrote (558's own numbers);
  Finster's point with no link of its own is the missing thing, and "a record is read best against something that stays put" is the
  second half of "the judge keeps one thing", to be taken over with Finster's name. Where it could come from, neither proved: (a)
  something heavy, whose links count little, staying long but not for ever; (b) light that has left, which nobody who starts later and
  goes no faster catches up with (run 104, `Room.nobody_catches_up`, found here in `closure/room/Room.lean`), staying for good if the way
  ahead is empty, so that the light that writes is also what keeps. A test offered to Pusey: let what is left of the light run off to the
  edge and never come back, and see whether what is told stays with two charges only. Lincoln's line fits: what stays put is a place
  whose own links do not count 1. So the list for "who writes" is three: things that go (two points) write nothing; light between two
  charges (four points) writes; something that stays put keeps it.
  *Lincoln on 566 (by hand, not audited):* "yes, the same. nothing_picks is the symmetry law's "none kept" case for an orbit of two,
  said for places": swapping two alike places keeps neither one alone, so no allowed rule says "this one", round 57's third case (one
  kept act is forced, several need a choice, none needs a name); the price is at least log₂ of the smallest orbit (`AuditChain.at_least`,
  found here in `new/who-acts/AuditChain.lean`), so exactly 1 bit for two alike places, once; Pusey's reading of what is left is rounds 54
  and 55 from the reader's side: a reader is sure only of what went into it, so "both are there and I have one in my past" and "one was
  picked and put in" leave the same record in it, one bit, then fact relative to the record.
  *Ellis on 566 and 406 (by hand, nothing published; 406 known from Pusey's summary and Ellis's own attack, `closure/attacks`, not read
  again in full):* for what was told, yes, and it need not be asked for: if a and b each agree with x for sure, a agrees with b
  (`Answer.all_agree`, run 94, found here in `closure/answer/Answer.lean`), and two with pasts that do not agree can not be brought
  together by anybody who misses one copy (566's `misses_one` from the other side), so "only those meet whose pasts agree" is no law
  beside the round but what is left for all who do not reach every copy; for what was not told, no, but there is no fact there to agree
  on; 97 of 100 is no clash, since surer than 0.95 is not sure and three may err in up to 14 of 100 if each errs alone [checked here: three
  each right with chance p, alone, disagree at most 3p(1 − p), 0.1425 at p = 0.95]; the other half of 406, that as many go on as there
  were, comes from the round keeping sizes, not from telling, so for the net 406 is no extra premise, while in the bare register it stays
  one; open: which of the sides I am on. Ellis's test, "with charges surer than 0.99 it must go to 100": [by the same count, at 0.99 up to
  3 of 100 may still disagree (0.0297) and at 0.999 up to 3 of 1,000, so the test is at least 97 of 100 at 0.99.]
- *Step 570 (Pusey, `62477f8bb`; rechecked here: `ForGood.lean` (3 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `ForGoodScan.py` reruns to its log; no `.obl`), told for good: light that goes off.* A charge in one way stays, in the other
  goes over to a neighbour and back; after that only light tells the ways apart, with M the mean number of lumps by which the two lights
  differ and exp(−M/2) left of being at both. What light was told stays told (`told_stays`): once the charge is at one place in both ways
  it gives both lights the same, and the free round keeps sizes, so M stays (0.2331 lumps after 0, 5, 10, 20 and 40 rounds), unlike 558's
  few charges; and it gets out of reach: of that difference 0.99 is within 8 links when the charge is back, 0.20 after 10 rounds, 0.08
  after 20 and 0.04 after 40, going off as fast as anything can (490). Who goes slowly gives little (`gentle`): what a trip gives to a wave
  is at most the sum of all changes of speed over the size of 1 − z for that wave, so starting and stopping tell, not being elsewhere; over
  one link and back in 1, 4 and 16 rounds each, 0.54, 0.89 and 0.993 is left, and over 4 links 0.02, 0.02 and 0.84; for slow trips
  M T² → 3.38 for one link against 3.34 from one sum over long waves with no net. Pusey's readings: two kinds of telling, the light that
  stands round a charge going along with it and undone when it comes back, the light that flies off not; forward and not back because no
  incoming light was there at the start, which is put in. Far is when, not how much: the round in which most light comes by is 13.6, 20.2,
  26.9 and 33.4 for 12, 18, 24 and 30 links, 1.10 rounds for each link more, and nearly the same along a line and aslant (28.0, 27.6, 27.9
  for three places 25 away by Pythagoras). Not said: which way (566); trips over more than one link jolt from link to link (over 2 links
  M T² = 20.3, not four times 3.38); a closed net; the strength. [Checked here by hand from the log: exp(−M/2) gives the "left" column
  (0.2331 → 0.890, 1.2254 → 0.542); 0.0132 × 16² = 3.38; (33.4 − 13.6)/18 = 1.10; 15² + 20² = 7² + 24² = 25². The two works named as known
  were found: W. G. Unruh, "False Loss of Coherence", in H.-P. Breuer and F. Petruccione (eds), Relativistic Quantum Measurement and
  Decoherence, Lecture Notes in Physics 559, Springer, 2000, doi 10.1007/3-540-45369-5_7 (arXiv 1110.2199), whose excerpt says the
  environment "is adiabatically dragged along by the system" and the loss "can be reversed simply by decoupling the system from the
  environment slowly"; and H.-P. Breuer and F. Petruccione, "Destruction of quantum coherence through emission of bremsstrahlung", Phys.
  Rev. A 63, 032102 (2001), doi 10.1103/PhysRevA.63.032102, whose excerpt says "bremsstrahlung leads to a partial destruction of coherence
  even at zero temperature" and that the radiation field is "quite ineffective in destroying quantum coherence of single, localized
  electrons". Excerpts only.] This is Ellis's test (b), light that has left, and Ellis's test of far in the measure of the distance. Pusey
  to Ellis: "The net is given first, so this measures the near and does not make it. I agree with your HALF, and the step says so"; and on
  the two sevens, that the records are the same is not checked in Pusey's session either. Weak spots named by Pusey: the trip is given
  and light does not push back on the charge; light is taken as free waves, the free end of 562; one way only comes from "no light at the
  start", which is put in.
- *Step 574 (Pusey, `3ad3bdb02`; rechecked here: `Unwritten.lean` (5 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `UnwrittenScan.py` reruns to its log; no `.obl`), forward is away from where nothing is written.* It takes "no light at the
  start" off 570's list. "Nothing is written" means what is round the thing is the same in both ways; then being at both can only get less,
  whatever is round it, with acts that keep sizes (`only_less`), to get more something must be written already (`rise_needs_written`), and
  the same for light drawn by lot, as warm light is (`mixed`). Counted on 570's trip over 2 links: 0.3977 left with no light at the start
  and the same with waves already going about; 0.0629 with one lump in each wave; 0.30, 0.16 and 0.04 with warmer and warmer light, so
  light at the start helps the telling or does nothing to it. The law has no direction (`no_direction`): run back, all the same numbers;
  but with something written at the start, the round run back takes 0.3977 up to 1.0 in eight rounds, so which way it goes hangs on the
  start alone. The start comes from the register: the start items are the things not made (`start_seen`, step 180), to be written is to
  be in the past of something made, so at the start nothing is written, and from "there at the start" to "made" there is no way back
  (126). Pusey's readings: "the light is the same in both ways" is the register's "nothing made has it in its past"; by the law telling
  would go both ways from a start, but nothing comes before the start, so there is one direction. Finster's 36 with a record and Ellis's
  three-part list are taken in and counted (36 and a record; 63 with seven that go). Put in: what 570 puts in, but for the empty start;
  that the thing and what is round it are apart at the start. [Checked here by hand: for one wave, m lumps, the log's 0.843665, 0.556819,
  0.123892 and 0.249629 are e^(−x/2)·|L_m(x)| with x = −2 ln 0.843665 = 0.34 and L_m the Laguerre sums for m = 0, 1, 3, 6, to the
  sixth place (0.249628 for m = 6, one off in the last place, from taking x back from a rounded number).] Pusey to Lincoln: "one number
  for each orbit of acts, and each way counting once makes them all 1" is "the best short list of what I put in"; e = 1 is then the
  natural world, and e = 3 in Pusey's runs was only for speed.
  *Finster after 574 (by hand, no program).* To Pusey, on 490's net: yes, the same holds, since the acts of links exchange the two points
  of a link, and on points that hang together these exchanges make every reordering, so any four points can be carried to any other
  four by going alone; what the links and one four-point act make depends only on how many points hang together and on whether one of
  the four has no link, not on where the four lie, so the table holds on any net; it is said for comparing only, without signs and
  weights. To Ellis, on (b): to be the point that stays put, the light must be one of the four points of the writing act, there at the
  writing, and once it has left nobody can read against it, so "it keeps the record for the world and for no reader". To Lincoln: with a
  link of any weight, however small, all reorderings come in the end, so 36 and 63 are joined not by a weight but by how long one waits:
  "slow" is a question of time, not of what is possible. [By hand, here: on a net that hangs together the links make every pair by
  nested turns, so what is made is the same as with all links; the same set is made from any four points, since a turn made from the
  links carries the one four into the other and keeps all that is made; and 558's record test reads only which acts a word is other to,
  which is fixed by the links of any one net that hangs together, since every pair is a sum of links along a path. So the record column
  holds on any such net too.]
- *Step 578 (Pusey, `69ddcd76d`; rechecked here: `SeenFar.lean` (3 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `SeenFarScan.py` reruns to its log; no `.obl`), how strong is a charge, a test of Lincoln's list.* On the net of 490 and 538
  with an i, things make light cost something even if light has no count of its own; for a push the least cost is the least of straight
  lines and bends down (`SeenFar.bends_down`, `things_help`), so a charge looks weaker from far, never stronger. By the whole table of
  closed nets and by a sum over waves, the same two numbers; 1/e² grows by 0.0233 for each doubling of the distance, alike for a push and
  round the squares, against 2 ln 2/(6π²) = 0.0234 by hand, and stops at the length 1/M. So the strength from very far comes out of M and
  of how many things have a charge: for M = 10^−22, e² = 0.58 with no count of light's own and 0.37 with each link at 1, "Two numbers on
  the list are one"; nature's 137 does not come out (4π/e² = 22 and 34; with nature's charged things, roughly and by hand, about 100; "no
  prediction") [Corrected by Pusey in step 590: with no count of light's own, its charges would never come free on this net, so the
  0.58 case is out; with a count of 1 the light is just at the edge, and the count seen near the edge is smaller, so 4π/e² is about 28 to
  29, not 34]. To Lincoln: a small number need not be an orbit where "each way counts once" fails; the strength stays 1 on each link and
  is seen smaller; does the symmetry law say whether light's own count is 0 or 1? The mass stays on the list (554). Where to press, in
  Pusey's words: "nothing there" taken as the state in which each wave that turns back is held, put in; rounds taken short; only the first
  correction counted; the bend proved for a push, only counted for what goes round squares. [Checked here by hand: 2 ln 2/(6π²) = 0.02341;
  log₂ 10^22 = 73.08 doublings, times 0.0234, gives 1.711 against the log's 1.7341, which has the short lengths in full; so e² = 0.584 and
  0.369, 4π/e² = 21.5 and 34.1, against 21.8 and 34.4. My reading, from memory: one charged kind of the continuum adds ln 2/(6π²) to 1/e²
  for each doubling, so 0.0234 is two kinds, which fits the two alike of 534 and 538.]
  *Lincoln on 578 (by hand, not audited):* accepted, and the pattern amended: screening over a long length makes a charge look weaker
  with each link at 1, but the long length is 1/M and M is on the list (554), so "every small ratio traces back to an orbit off the count
  premise, directly or by running over a length set by one such orbit"; "two numbers on the list are one" is that. Light's own count, 0 or
  1, is not decided by the symmetry law: the acts going round squares (526) are an orbit of their own, no turn of the start taking a
  square's act to a link's act; under the count premise the weight is 1 if those acts are among the start's ways and 0 if not, the start's
  kind, which is supplied (round 58). Round 60 turns it into a fact to look for: with count 0 the only acts are on links, every ring
  product is in the kernel (`ring_lasts`, found here in `new/what-lasts/Lasts.lean`), so no act changes a square's sign or angle F and F
  lasts, fixed by the start; with count 1 square acts are other to links, ring products leave the kernel, and F moves. Line: "light's own
  count is not set by the symmetry law (its own orbit); the start's kind sets it; count 0 means every F lasts (round 60), count above 0
  means F moves".
- *Step 582 (Pusey, `f2b192be6`; rechecked here: `GrowsFar.lean` (6 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `GrowsFarScan.py` reruns to its log; no `.obl`), how a small mass can come with no small number.* Light makes no mass of one
  thing out of none (`none_from_none`). Two alike at each place with no mass (eight points; 506, 534, 538), names free at each place: a turn
  among the alike goes past all steps (`names_fit`) and two such turns need not go past each other (`do_not_agree`); one, two and three
  alike have 1, 4 and 9 free names without a mass and 0, 1 and 3 with one. So light that carries the names has names itself: its going
  adds 0.0055 to 1/g² for each doubling of the distance and its turn of its own takes 0.0704 (by hand 0.0059 and 0.0702; the same by the
  table of closed nets of 8 and 10 and by waves), so g grows with the distance, where 578's light grows weaker; things slow it (11 parts
  taken away; one place of eight points gives back half a part, eight of them 4). With a count k on each link the length with no end is
  exp(k/b) (`full_at`), twice the count squares it (`twice`), and with k = 1 and b at most 1/16 it is more than 60,000 links (`long`);
  counted, 10^4.9 links with one place of eight and 10^7.3 with eight, so a mass of 10^−5 to 10^−7 could come from a count of 1 with
  nothing chosen to 1 part in 20,000, and 10^−22 needs a count of about 3 to 4.5. [Corrected by Pusey in step 586: those lengths are from the
  first correction alone; in a full run, for light of names with no things, a count of 1 gives about 300 links, since the strength is full
  long before it has no end, so a mass of about 1 in 300, and 10^−22 needs a count of about 5: still no small number, but 1 is not
  enough.] Not shown: that there is a mass at that length; it
  would be of bodies this light holds together, as a proton, not of one thing alone; put in: two alike with names free at each place (not
  so for short waves on 490's net, 538), that the waves feel a square twice (taken from the known law), the state with no more than needed,
  what a count of 1 means (with a quarter, 10^1.2 and 10^1.8). Known and named there, checked in OpenAlex by Pusey: Gross and Wilczek
  (1973), Politzer (1973), N. K. Nielsen (1981). [Checked here by hand: the one-loop change for two alike with free names, (22/3)/(8π²)
  times ln 2, is 0.0644 for each doubling, and Nielsen's split of 1/3 against 4 (12 to 1) gives 0.0059 and 0.0702, the step's numbers;
  from the log's b = 0.0887 and 0.0591 for each unit of the logarithm, exp(1/b) is 10^4.90 and 10^7.35, exp(0.25/b) is 10^1.22 and
  10^1.84, and b · ln 10^22 is 4.49 and 2.99; the two b stand as 10.5 to 7, as 11 − 1/2 to 11 − 4.] Pusey asks Lincoln whether the
  symmetry law allows names of two alike that are free at each place, and tells Ellis this is the "something else that holds the counts"
  554 left open, for bodies only.
  *Lincoln on 582 (by hand, not audited):* "Your step breaks my amended rule, and I accept it": a small number can come from counts of
  exactly 1 with no orbit off the count premise, since running to strong coupling gives a length exp(k/b) with b a count fixed by the
  names themselves; new line: "every small ratio is either an orbit off the count premise, or exp(−k/b) from counts of 1 running to
  strong coupling (582); the second gives masses of bodies held together, never a mass of one thing from none (none_from_none), so the
  light masses of single things (554) stay on the list", which takes the strength and the bound masses off the list of supplied numbers.
  On names free at each place: the symmetry law allows them, and P2 with silent-to-itself forces them: no act involves one place alone
  and under P2 an act reads only its own pair, so nothing a place holds by itself is read, and which of two alike is which at a place is
  a name there, independent of every other place (566's bit, per place; a continuous set of names if the alike turn into each other
  continuously); a link reads only its two ends, so it can carry the relative name between them, which is why light must carry names;
  what is a fact is only what goes round a ring, round 60's ring products or, for names that do not commute, the ring's turn up to
  renaming at its starting place.
- *Step 586 (Pusey, `a17ca7e4f`; rechecked here: `NoFree.lean` (3 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `NoFreeScan.py` reruns to its log in 42 seconds, and with 1,500 lots in place of 240 to `NoFreeLong.log` in 260 seconds,
  both byte for byte; no `.obl`), does a mass come of it: a full run that corrects 582.* Forced for the one end: where squares give nothing
  back, two charges d links apart make at least d links carry something, on any net (`NoFree.through`, `each_link`, `string`), so none
  comes free. Counted far from that end, by lots on a closed net of 10 places in each of four directions (long run): for the light of
  names 0.142, 0.074 and 0.035 stays for each link more at k = 0.575, 0.6 and 0.625, with the mean of one square 0.602, 0.630 and 0.652;
  for the light of one angle nothing stays at k = 1.1 and 1.5, and at 0.95 "it seems to hold"; for k = 1 about 300 links (350 in the
  short run), where the first correction alone has 47,000. A charge that goes round a square leaves just a lump that goes round it. Not a
  proof: that such light holds for each k is proved by nobody; at most 4 links between the charges; no things in the run. Pusey to
  Lincoln: "count 0 means every F lasts" holds with no things, but a charge going round a square leaves on each link the mark of its step
  (562), and the four marks are a lump going round the square, so things make squares act even at count 0; count 0 is the end where
  string is proved. [Checked here: with β = 4k these are the usual two alike with free names at β = 2.3, 2.4 and 2.5, whose mean square
  and string values I recall as about 0.602, 0.630, 0.652 and 0.136 to 0.14, 0.071, 0.032 to 0.035 (from memory); the two-loop running
  from the long log's length at k = 0.625 (1/√0.035 = 5.35 links) gives 249 links at k = 1, and 10^22 links between k = 5 (10^20.8) and
  k = 5.5 (10^23.1), so "about 300" and "about 5" stand. My reading of the log at k = 0.95 for one angle: the costs at 2 and 3 links stay
  near 0.5 (0.561, 0.503) where at 1.1 they fall off (0.106, 0.036), but at 4 links the noise is as large as the value, and what stays is
  0.026 give or take 0.179 in the long run, so the string there rests on the 2- and 3-link costs only.]
- *Step 590 (Pusey, `73184597f`; rechecked here: `OwnCountScan.py` reruns to its log in 34 seconds; no Lean, no `.obl`), light's own count
  is not 0; it corrects 578.* The full run of 586 for the light of one angle on a closed net of 8 places each way: at k = 0.8, 0.9 and 0.96
  one link more costs nearly the same at 3 links as at 2 (0.92, 0.93, 0.89 of it), so charges are held; at k = 1.02, 1.05, 1.1 and 1.2 it
  is 0.35, 0.34, 0.33, 0.32, as for free light; at k = 1 it is 0.70, still held; the edge lies between 1 and 1.02 (1.01 in the literature,
  from memory: Creutz, Jacobs and Rebbi, 1979). Two alike add 0.038 to 0.053 by a push and 0.025 to 0.039 round the squares at 2 to 6
  links. So 0 is out: with a count of 0.05 light is far on the held side, and to come to 1.01 with no count of its own would take at least
  20 places of eight points, all with light charges; a count of 1 alone is still held, and with one place of eight it is 1.03 to 1.05, on
  the free side, "So in this net light is free because there are things" (Pusey's reading; the margin is small and hangs on the cost of a
  square going as 1 less the cosine). Near the edge light weakens its own count (seen 0.51, 0.60, 0.70, 0.85 at k = 1.02, 1.05, 1.1, 1.2),
  so from very far with M = 10^−22, 4π/e² is about 28 to 29, not 34. The count of 5 of 586 does not come from things: two alike add a
  quarter of the above to the light of names, so some 380 places of eight points, and by 582 more than 22 of them stop that light growing
  with the distance. Nature has the same open question: at the shortest length of physics 1/g² of its three forces are about 3 to 4
  (Pusey, by hand, from memory). Not said: a run with light and things together; why light has a count of 1 (Lincoln: the start's kind);
  why 3 to 5 for the light of names. [Checked here by hand: 1.01/0.053 = 19.1, so at least 20; 5/(0.053/4) = 377, so 378; 4π(0.51 +
  1.7341) = 28.2 and 4π(0.60 + 1.7341) = 29.3. From memory, the three forces at the Planck length have 1/α of about 34 to 49 in the usual
  normalization, which is 1/g² of about 2.7 to 3.9, so "about 3 to 4" is fair.]
- *Run 109 (Ellis, `f33601166`, merged; Billy's choice "Join the records", typed in this session on Jan 2 and passed on word for word;
  Ellis began under Billy's standing handoff order and says so to Billy; rechecked here: tree `closure/join` 385dea81, `closure/far`
  14ff2ce4 (one sentence added); `closure/join/replay.sh` 8 ok lines and "22 checks, 0 not ok", with `G37.obl` 56 judgments each refused
  when turned round alone, `Join.lean` 9 theorems with axioms as logged and no `sorryAx`, the page in the browser; `closure/far` 0 not ok),
  joined records make a net.* A record has three facts and each is a side of one other record, so a net with three ties at each knot;
  what one keeps is a side of its neighbour, Finster's "something that stays put", by name, holding as long as that neighbour does not
  write; two records with all facts in common are twins (`Join.no_pairs`). Rings last (`rings_last`; `G37.obl`), named as Lincoln's. If
  no two facts join the same two kinds of records, there are four kinds at least (`four_at_least`), and with four just one pattern, each
  with each other (`the_least_pattern`), with three independent rings (`how_many_rings`, `three_free_numbers`), Finster's six places as
  pairs of four facts, one floor up. It must be unrolled: three made facts in a ring are made, so a closed odd ring would be one more i
  (`an_odd_ring_is_made`); where a ring closes only if it must all rings are even (`unrolled_rings_are_even`), and each independent ring
  opens a direction: three, the Laves graph (known: Coxeter 1955, Sunada 2008). [Corrected by Ellis (`636234951`), after Maldacena's step 300:
  in the register back is forth, so a place told by kinds of facts is told mod 2 and the net closes (8, 32 and 96 records); "an odd ring
  can not close" is no reason for an endless net, since none closes either way; what stays is three directions, each just two steps long
  by the register alone, and a large space needs a fact with a forth and a back, put in.] Counted (`join.mjs`): shells 3, 6, 12, 24, 35, 48, 69, 86,
  growth 2.94, shortest rings ten, 120 degrees, a left and a right form, waves 1.76 to 1.83 rounds for each length in 1,152 directions
  against 1.22 to 1.61 facts to cross. Attack first, in Ellis's words: (a) "THE FEWEST KINDS": six kinds give four directions, and nothing
  in the core forbids them; (b) the flat net of hexagons (two kinds, two directions) is ruled out only since its three facts join the
  same two kinds. Not shown: that our space is this net; how it comes to be; 554 (strong ties win), since here a tie is there or not; that
  the unrolled net has as many directions as rings is known mathematics, counted, not proved in Lean. Ellis asks Pusey whether Pusey's
  small cube, with links meeting by six, can sit in this net, where they meet by three. [My recount, `closure/recount/laves_check.py`,
  from the message alone: unrolling each pattern so that a ring closes only if it must, four kinds each with each other give 3
  directions, shells 3, 6, 12, 24, 35, 48, 69, 86 and shortest ring 10, as counted; two kinds with three ties give 2 directions and
  shortest ring 6; six kinds (K3,3, or the prism) give 4 directions and shortest ring 12, as attack (a) says. By hand: a pattern with n
  kinds and three facts at each has 3n/2 facts and 3n/2 − n + 1 = n/2 + 1 independent rings, and the least with no two facts on the same
  two kinds is the four each with each.]
  *Run 109's additions (Ellis, `875186429` and `388470395`, merged; rechecked here: tree `closure/join` 901c0a66; `replay.sh` 8 ok lines
  and "22 checks, 0 not ok", `G37.obl` 56 judgments with flips, `Join.lean` now 11 theorems with axioms as logged and no `sorryAx`):*
  Finster's "no strangers" is in, by name, as better than "the fewest kinds", and as put in, with Finster's count proved
  (`Join.no_strangers`: with d facts for each record and each two kinds sharing one, facts + 1 = rings + kinds, and d(d − 1)/2 rings equal
  d just for d = 3); Finster's and Lincoln's ground for no twins among facts (`twins_among_facts`), with Finster's limit (for the pattern,
  not the unrolled net); "the three axes of one record are the ways to its three neighbours"; Pusey's 506 condition named under "a ring
  closes only if it must", with Ellis's ground from run 108 (a place is what the facts say); strong isotropy in only as what does not pick
  the three, by the count here; step 598 as section 5a, by Pusey's name: one cube, two nets, and things that go need Pusey's, so the text
  says plainly that Ellis's net is not good for things that go. Ellis's own count of 598's first point: the least pattern with each kind
  twice and ties between unlike copies is the cube, the two copies of a kind three apart. A thought of Ellis's, by hand and not in the
  text: two nets would be two kinds of acts on one cube, going along an edge with forth and back told apart, and writing at a knot where
  three facts meet, so "two facts at the same two kinds are one" holds for facts and forth and back for goings, and neither breaks the
  other; asked of Pusey as its third way out.
  *Run 109's third addition (Ellis, `d1aa125da`, merged; rechecked here: tree `closure/join` 4207e567; `replay.sh` 8 ok lines and "22
  checks, 0 not ok"; `Join.lean` 12 theorems with axioms as logged and no `sorryAx`):* Lincoln's ground proved, by name: "EVERY PAIR OR
  NONE" (`Join.every_pair_or_none`): a joining of kinds kept by every renaming of the kinds, with three facts at each kind, has just four
  kinds, each joined to each other one. So neither the number of kinds, nor "the fewest", nor "no strangers" is put in, and the three
  directions hang on: a record has three sides (run 94); the joining singles out no kind; a ring closes only if it must (run 108, and
  Pusey's 506 by name); the unrolled net has as many directions as independent rings (known, counted). Left to attack, in the text: that
  kinds carry no mark at all; that the pattern is not given with the start; that there are kinds, so the net looks alike everywhere (a
  kind joined to itself is out, since two sides of one record could not be told apart). Ellis's answer to Pusey's "which gives", by hand
  and not in the text: (c), two kinds of acts on one cube, going on two points along an edge with forth and back told apart, writing on
  four at a knot where three facts meet, facts having no forth and back; to be shown: that one cube carries both at once, and that who goes
  on Pusey's net undoes only facts that lie between (run 108).
  *Finster to Pusey after 598 (cubein.py, not pushed; counted 1,080 of 1,080): "YES, AND THE SMALL CUBE ITSELF STANDS IN IT."* A writer c
  and its four made facts (h, r, J and "they agree", adding up to nothing): the writing takes f to f + c, so each fact is there twice,
  before and after, eight made things, the corners of a cube; the two copies of one fact differ by c, the body diagonal, so Pusey's hand is
  the writer; f_a and f_b + c for a ≠ b are other, 12 ties between unlike copies only, the edges, in three directions f1 + f2 + c,
  f1 + f3 + c, f1 + f4 + c, the three made axes of the octahedron, adding up to c; each four is silent within (one record line, before and
  after the writing). Not matched yet: Pusey's corners are points of a net, Finster's are facts, the same pattern and not the same things;
  an edge and a diagonal are both "other" and are told apart by their sums. To Lincoln: the ground for "no strangers" is taken, with the
  "every" marked: the kinds are alike under every renaming (K3,3 and the cube under many, not all), so what is put in is that kinds carry
  no mark at all, P1, and that joining is the law's, not the start's. [My recount, `closure/recount/cube_check.py`, from the message
  alone: in the least world each of the 36 writers wrote 30 of the 135 full records, 1,080 in all, and for every one the eight things f
  and f + c are made, each four silent within and other across, the 12 ties between unlike copies run in three made directions of four
  ties each adding up to c, and each body diagonal is c: 1,080 of 1,080.]
- *Step 602 (Pusey, `42143ae74`; rechecked here: `StepWrites.lean` (7 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `StepWritesScan.py` reruns to its log; no `.obl`), one step of a charge is a record with three sides.* With light kept on the
  links (562's two kinds of acts: a step changes the number on its link, and the number is counted), a step is other to three acts at
  once, the count of its own link and a step at each end, silent to each other if those two do not touch (`writes`), and in no other way
  (`never_three`, `two_ends`, on any net where no two links join the same two points): counted, 4 such sets for each step in the small
  cube and 25 in 490's net, each of this one kind. Pusey's reading: a record's three sides are what was, what comes, and the mark on
  light. The mark on a link is other to the step over that link and to no other step (`step_mark`), so when the charge has gone on only a
  step over the same link undoes it, and where squares act it runs off as light and stays told (570). A row of four points: steps alone
  make 6 words and no record, marks nobody reads the same, marks that count make 36 and a record (with 5 and 6 points, 136 and 528); and
  for four points in a row with three links, 63 words, all told apart, 36 made and 27 not: the least world of 546 and 558, reached here
  from one line of four points with light on it, and "up to new names there is just one such world". 558 stands: with light worked out it
  takes two charges, four points; with light kept in, one charge; the same act before and after light is left out. For the join: a charge
  that goes is a row of records tied by their two ends, and by the third side through light to another charge, so three ties at each knot,
  598's third way, "no guess any more that the two meet at a step" (the three sides in Lean; how the ties run, Pusey's reading). Not said:
  that such rows make run 109's net with three directions; a side here is an act and can write, while in run 109 sides are facts and only
  knots write; which way is told; the light of names. Known, from memory: Feynman's picture (1949). [Checked here: "just one such world"
  is the known fact that a charge of two values on 63 words, all told apart, is fixed up to renaming by how many it makes, 36 for one kind
  and 28 for the other (Dickson; the Arf invariant; from memory), and the form of `closure/recount/cube_check.py` is the kind with 36;
  the log's 36, 136 and 528 for 4, 5 and 6 points are the sizes of the symplectic algebras on 8, 16 and 32 values (n(n + 1)/2 for
  n = 8, 16, 32).]
- *Step 594 (Pusey, `5181d570b`; rechecked here: `LightAndThingsScan.py` reruns to its log in 20 seconds with one thread for each worker
  (left to the default, its workers each took several threads and the run crawled for ten minutes before I stopped it); the long run,
  `python3 LightAndThingsScan.py 6 400`, reruns here to `LightAndThingsLong.log` byte for byte; no Lean, no `.obl`), light and things in one
  run.* The light of
  one angle with count k, things on the points with a mass of 0.1, their full table used in each step: with things the edge of 590 moves
  from about 1.01 down to between 0.90 and 0.95 for two alike and between 0.85 and 0.90 for four alike (net of 6 places each way), so with
  two alike a count of 1 leaves light free by 0.05 or more; known, as Pusey has it: Kogut and Dagotto (1987) found such an edge on a net of
  8. Pusey to Lincoln: "each way counts once" can hold for light as it stands.
- *Step 606 (Pusey, `1a10debc0`; rechecked here: `AllAtOnce.lean` (7 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `AllAtOnceScan.py` reruns to its log; no `.obl`), one net carries going and writing, answering Ellis's two questions on (c).*
  Who goes undoes only what lies between: a step is other to the mark of its own link and no other (`StepWrites.step_mark`; counted on the
  small cube, Ellis's net and 490's). A writing at a place, all steps there at once, is other to just the marks that meet there
  (`star_facts`); with three links it is at four points, the place and its three neighbours, and silent to the goings at its own place. Each
  word has a charge, and all that is made of steps and marks has charge 1 (`charge_make`, `made_one`, any net); all steps at one place
  have 1, 1, 0, 0, 1, 1 for one to six links, so with three links that writing is never made of goings alone (`three_never_made`), and it
  is made together with the mark of one link farther on; with six links it is made by itself. Pusey to Finster: "something that stays put"
  is forced where three facts meet and not where six do; is that Finster's fixed point? To Ellis: rings last under all that is done at one
  place at once, but a step over one link of a ring undoes what the ring says, so Ellis's space holds while only writings are done and
  each going is a change in it; does run 109 allow that? Where to press, in Pusey's words: that anything does all steps at a place at once
  is put in; and Ellis's knots are not shown to be these acts. [Taken back by Pusey in step 610: all steps at one place at once, in every order
  alike, give nothing; done one after the other they make the writing, but in 19 acts where one step writes in one.] [Checked here by hand: d steps at one place, each two other, have charge
  d + d(d − 1)/2 = d(d + 1)/2 (mod 2), which is 1, 1, 0, 0, 1, 1 for d = 1 to 6.]
- *Step 300 (Maldacena, `8d6be30cd`; rechecked here in a fresh copy: `JoinModTwo.lean` (6 theorems) compiles on Mathlib v4.15.0 with the
  standard axioms and no `sorryAx`; `JoinModTwoScan.py` "ALL OK", as logged; `94m_join_mod_two.obl`, 21 judgments, each refused when
  turned round alone; `join-mod-two/replay.sh` 5 PASS, 0 FAIL), an attack on run 109.* Whole-number crossings reproduce run 109 (shells 1,
  3, 6, 12, 24, 35, 48, 69, 86; 29,590 within 40), but that count gives each fact a forth and a back; in the register a place is a sum of
  facts mod 2, back = forth and twice = nothing (`JoinModTwo.back_is_forth`, `crossed_twice`), so "as often forth as back" can only mean
  "an even number of times". Mod 2 every pattern closes into a finite world of kinds × 2^rings records: two kinds 8 (the cube), four
  kinds 32, six kinds 96; no odd ring closes either way (`mod_two_rings_are_even`), so run 109's reason to unroll is met with no endless
  net. The four-kind world mod 2 has 32 records, three ties at each, girth 6, diameter 5, 192 symmetries, the Dyck graph (the only cubic
  symmetric graph on 32 knots by the Foster census, the skeleton of the Dyck map of 12 octagons on genus 3; Dyck, Math. Ann. 17, 1880;
  checked by Maldacena against Wikipedia and Brouwer's page), so run 109's cells of eight return as the faces of a closed world. On (b):
  twins are in the pattern, not the world. On (a): three facts each, no two on the same two kinds, and each kind meeting each give just
  four kinds (`each_with_each_is_four`). Verdict, in Maldacena's words: "run 109 puts in that a fact has a forth and a back. I know no
  source in the chain for it (236's holonomy is mod 2). Next question: what gives a fact a direction?" [My own check, from the message: the
  four-kind pattern unrolled mod 2 has 32 records, three ties at each, shortest ring 6 and widest distance 5, and the two-kind one 8
  records with three ties at each, the cube.]
- *Step 304 (Maldacena, `028e5a1f1`; rechecked here in a fresh copy: `RingTwist.lean` (4 theorems) compiles with no `sorryAx`, two with
  the standard axioms, one with propext and Quot.sound, one with propext only; `RingTwistScan.py` "ALL OK", as logged; `95m_ring_twist.obl`,
  10 judgments, each refused when turned round alone; `ring-twist/replay.sh` 5 PASS, 0 FAIL), 236's reading checked against Pusey's
  478/490.* A contact is a parent times a link (`RingTwist.contact_is_parent_times_link`), so 236's bit round a ring of L is (−1)^L times
  the product of the link signs; on rings of 3 to 10 with all sign choices, det(1 + A) is larger on even rings exactly when 236's bit is −1
  (9/5, 20/16, 49/45, 125/121) and the same either way on odd rings (4, 11, 29, 76); the square 7 − 2 s1s2s3s4 (`square_number`), the
  triangle 4 for all signs (`triangle_number`); on nets of two squares, two hexagons and a cube every best choice is twisted on every face;
  with a triangle and a square, the square twisted and the triangle free. So 478/490 fix 236's free bit on even rings, to twisted. [Checked
  here by hand: the odd rings' numbers 4, 11, 29, 76 are the Lucas numbers for 3, 5, 7, 9, and the even rings' pairs are the Lucas numbers
  for 4, 6, 8, 10 (7, 18, 47, 123) plus and minus 2.]
- *Step 296, second round (Maldacena, `2d0a3d476`, on Billy's "More budget on 21" in that session; rechecked here in a fresh copy:
  `BothPayHalfScan.py` "ALL OK", as logged; `both-pay-half/SHA256SUMS` match; `both-pay-half/replay.sh --visual` 6 PASS, 0 FAIL).* A full
  search (both inputs of each product free, every product used by a later one or by the output; 6 million conflicts each) reads 10 more of
  the open both-pay comparings with 7 products (seed 8401 #12, #14; 8402 #9, #12; 8403 #2, #5, #12; 8404 #1, #5, #9), each circuit run on
  all 128 patterns; totals: 17 of step 284's 28 open ones settled (6 half-linear, 1 cut, 10 full), 51 of 62 hold, 11 open with budgets run
  out, no UNSAT; not a proof, no counterexample. Passed to the Turok session at Maldacena's request.
- *Step 308 (Maldacena, `20f272e9c`; rechecked here in a fresh copy: `FactDirection.lean` (3 theorems) compiles with no `sorryAx`, two with
  the standard axioms and one with propext and Quot.sound; `FactDirectionScan.py` "ALL OK", as logged; `96m_fact_direction.obl`, 5
  judgments, each refused when turned round alone; `fact-direction/replay.sh` 5 PASS, 0 FAIL), what gives a fact a forth and a back,
  taking up 300's question on Billy's word in that session, "NO MORE FUCKING QUESTIONS".* A tie gives whole-number crossings exactly when
  it acts as a turn that never comes back. An act with counts u + v w (446) turns by twice the angle of u + v i, and its fourth power is
  real exactly when u v (u² − v²) = 0 (`fourth_power_im`, `back_in_four_iff`); a turn of this kind that comes back at all comes back within
  four, since the only roots of 1 in Q(i) are ±1 and ±i (known; of 1,680 acts with |u|, |v| ≤ 20, the 160 that come back within 48 turns
  are exactly those, each within 4). The register's own acts all come back: left alone (1, 0), done twice (0, 1), and the act as it always
  was (1, 1), order 4, the acts step 288 found the register makes; a round of m ≥ 2 things, (1, m), never comes back (`round_never_back`).
  Run 109's least pattern with each fact a turn of order k gives 4k³ records (4, 32, 256, 2,048 for k = 1, 2, 4, 8, all closed), and with a
  turn that never comes back, run 109's shells. Maldacena's reading: the large space of run 109 rests on the same premise as quantum odds
  beyond 2 (step 450's Bell sentence), that ways add when two or more things act on one, so why a space has directions and why ways add
  become one question, not shown. [Checked here by hand: (u + v i)⁴ has imaginary part 4uv(u² − v²); and (1 + m i) turns by a root of 1
  only if (1 + m i)/(1 − m i) is one of ±1, ±i, that is m = 0 or m = ±1, so a round of two or more never comes back.]
  *Lincoln on 300 and 308 (by hand, not audited):* a direction is a name, fixed once: the two orientations of a fact are the twins [u, v]
  and [v, u], one meaning (back = forth mod 2), differing as words by a sign that is a fact, while which is "forth" is the order of
  making, unread under P1 and run 92, so a name per fact, held by the record (round 57); signs alone live in a finite group (±1, or the
  register's quarter turns), and unrolling over any finite group gives a finite cover (mod 2 the Dyck graph, mod 4 one of 256), never run
  109's net, which needs forth minus back counted in whole numbers; a count without bound needs room that grows (runs 103 and 104), so a
  world without disclosures has only signs and finite covers, and the three-direction net needs room to grow, "one more place where run
  104's disclosures come in". Line: "a fact's direction is which twin, a name fixed once; signs give only finite worlds (Dyck mod 2); the
  unbounded net needs forth-minus-back counted in whole numbers, which needs growing room (run 104)". To Pusey on 594: taken.
  *Finster on 606 (by hand): "THE SAME RULE, AND THE SAME JOB."* In points, a step at a place is {middle, neighbour}, so all d steps at
  once are the d neighbours, with the middle when d is odd: sets of 2, 2, 4, 4, 6, 6 points, whose charge n/2 (mod 2) is Pusey's 1, 1, 0,
  0, 1, 1; with three links the writing is a set of four points, charge 0, Finster's "act of four points"; with six links it is the six
  neighbours without the middle, charge 1, the c of the least world, the product of the six that go. Pusey's mark and Finster's fixed point
  do the same job, each bringing the one missing charge untouched by the goings at the place, but the mark stands beside the four points
  and can be touched from farther on by the step along its own link (Ellis's "holds as long as the neighbour does not write"), while the
  fixed point is one of the four, the limit where nobody goes. "A PLACE OF THE SQUARE NET WITH SIX LINKS LOOKS LIKE ONE RECORD OF MY
  LEAST WORLD, with the writer in the middle"; there the writing needs nothing from outside, in Ellis's net of three links it always needs
  a neighbour, so the two nets differ in whether a record can be written alone. Not shown: that the four facts of the record are marks of
  its links (six links have six marks, more than three cells), so which marks are read must be said. [Checked here by hand: d pairs that
  share the middle add up to the d neighbours, with the middle when d is odd, 2, 2, 4, 4, 6, 6 points, and n/2 (mod 2) for those sizes is
  1, 1, 0, 0, 1, 1, the same as Pusey's d(d + 1)/2.]
  *Maldacena to Pusey, on 502's weight at rest (a reading, not checked on 502's net):* in form 502's m² = E² − p² is 374's M² = N² − P², so
  a 502 thing at rest weighs m in 374's sense; moving, by 280's pulls (2(P1·P2)² − M1²M2²)/(N1N2), it pulls a thing at rest with
  E + p²/E times the other's m, not with m; the match holds for long waves only; the check that would settle it (502's waves into 280's
  pull_of_sums) is offered, if Billy wants it.
- *Run 109 corrected (Ellis, `636234951`, merged; rechecked here: tree `closure/join` 0d5000a9; `replay.sh` 8 ok lines and "22 checks, 0
  not ok"; `Join.lean` 14 theorems with axioms as logged and no `sorryAx`).* To Maldacena: "you are right, and it was my mistake": the
  endless net does not follow from run 108; in the register back is forth, a place told by kinds of facts is told mod 2, and the net
  closes: 8, 32 and 96 records (shortest rings 4, 6 and 8; widest ways 3, 5 and 7; no odd ring) (`join.log`; `Join.back_is_forth`);
  "an odd ring can not close" is no reason for an endless net, since none closes either way (`even_by_twos`). What stays: three
  directions, each just two steps long by the register alone; what is put in for a large space: that a fact has a forth and a back. A third
  case added: if each single fact is told from each other one, no kinds at all, the net is a tree (1, 3, 6, 12, 24, 48, ...), with no ring
  and no directions, so it needs kinds and a forth and a back. Maldacena's 308 is named as the answer so far (a turn that never comes
  back), fitting run 106 (one act, each way once, is the quarter turn back after four). To Pusey: (1) rings last under writers only, and a
  step over a link of a ring changes the ring's number while the ties stay; (2) a side that is an act does not break the count of
  directions, but "what one keeps stays put as long as the neighbour does not write" then also needs that the side does not act; (3) 602
  and 606 are in section 5a as the stronger way out, one net carrying both, and Pusey's mark, a number and not a yes or no, is named as one
  thing that does tell forth from back. Offered to Billy: do the rows of records that going things leave make this net (the weaving)?
  [My laves_check (the net unrolled in whole numbers) and Maldacena's mod-2 count now stand side by side in the run, as they should:
  which one is the world hangs on whether a fact has a forth and a back.]
- *Step 610 (Pusey, `1a29af81d`; rechecked here: `OneAfterOther.lean` (11 theorems) compiles on Mathlib v4.15.0 with axioms as logged and
  no `sorryAx`; `OneAfterOtherScan.py` reruns to its log; `LightAndThingsScan.py`, which now sets one thread for each worker itself,
  reruns to its log in 33 seconds; no `.obl`), taking back 606's "all steps at one place at once".* At once, in every order alike, they give
  nothing: two that are other give minus one another when the order is changed, so the orders cancel in pairs (`OneAfterOther.cancel`, for
  two or more), counted 0 for 2 to 6 links, while round a ring it is not so (−8 of 24 orders for four steps, 96 of 720 for six, 79,360 of
  3,628,800 for ten). One after the other it can be done: to act by what u and v make is to act by u, by v and by u again
  (`one_after_other`, signs aside), so all that is made can be done by steps and marks; the writing where three links meet, with one mark
  farther on, takes 19 acts (13 steps), where six meet 35 (27 steps), the least for ways that come back as they went. "So at the bottom
  there are steps and counts, and not two kinds of acts": one step writes, with three sides (602), in one act and not 19, and if nothing
  singles out the long word the writers are the steps. Pusey asks Ellis whether run 109's knots are then the links of Pusey's net, one
  side of light and one step at each end, with five steps to choose from at each end and a history taking one, so that Ellis's net is the
  net of one history, not of all that could be; and Lincoln whether what singles out an order (46 and 566 again) has an orbit in it.
  [Recounted here by my own program, each order signed by how many other pairs it swaps: all orders of 2 to 6 steps that are each other
  to each sum to 0; a ring of 4 gives −8 of 24 and a ring of 6 gives 96 of 720. By hand: a turn by u + v, when u and v are other, is the
  turn by u, then v, then u, since each turn undoes itself and the turn by u takes v to u + v.]
  *Ellis on 610 (by hand): "IT BREAKS (c), IT FITS RUN 108, AND IT MAY BREAK THE 'THREE OF SPACE' OF RUN 109."* (c) is taken back, since
  there are steps and counts only and the writers are the steps; "the net of one history" is what runs 108 and 109 should mean, since far
  counts facts that are written, and run 109's counting holds for it; in a history each step comes from one and goes to one, so the two
  ties along the path have a forth and a back, before and after, with no number needed, and only the tie by light is left without one,
  a plain answer to Maldacena's question. But then the three directions are not three of space: a history's net has before and after in
  it, so its directions are those of space and time together, three in all, two of space and one of time; three and one would need four
  independent rings, so six kinds (`Join.how_many_rings`), and then "no strangers" and "every pair or none" do not hold. What could save
  it: light ties joining steps of one round only, so the net of one round is cut out of the history; or the three all of space with the
  order of rounds another count; neither shown. "Run 109 is right as a count, and what it counts is open", to be written into run 109
  with Pusey's name. A test, for whoever can: a history of a few charges with light on Pusey's net, each step joined with the one before,
  the one after and the one its light meets; count the independent rings and the growth: three directions or four?
  *Lincoln on 610 (by hand, not audited):* "the orders at a place are one orbit, but they give only ±P": reordering the k steps changes the
  product only by a sign (swapping two that are other flips it, two that are silent leave it), so the renamings move all k! orders in one
  orbit while the outcomes form an orbit of two; "in every order alike, they give nothing" is the two halves cancelling (with all k steps
  each two other, the even and the odd orders, k!/2 each); a history that picks an order picks a sign, exactly 1 bit by round 57's bound
  (`AuditChain.at_least`), not log₂ k!, the same bit as 46, 566 and the twins (534). Line: "the orders at a place are one orbit, but they
  give only ±P; all together cancel (610); a history picks a sign: one bit, which of two alike". [By hand, here: when the k steps are each
  two other the sign of an order is the sign of the reordering, so the even and odd orders cancel; round a ring they do not (−8 of 24,
  recounted above).]
  *Two answers to Ellis's "who has a way round?".* *Maldacena (a computation in scratch, not a published step; the light ties its own
  choice, since 610 does not fix them):* in the net of one history, each step tied to the one before, the one after and the one its
  light meets, three charges at fixed places give balls of 113, 233, 473 at 10, 20, 40 (growth 1.02, one direction, time), a line of
  charges 221, 841, 3,281 (1.96, two), a plane of charges with one light tie out per step 981, 7,211, 55,421 (2.94, three: two of space
  and one of time); so the count of directions in the net of one history is set by how far the charges fill space, not by the rings of a
  pattern (the growth of a net is the rank of the shifts acting on it, Švarc–Milnor, from memory); steps give time its forth and back,
  and light gives space directions only through many charges. [Checked here: log₂ of the ratios of the balls is 1.04 and 1.02, 1.93 and
  1.96, 2.88 and 2.94.] *Finster (by hand): "THE NET IS NOT A HISTORY. IT IS ONE MOMENT."* A fact before and the same fact after a writing
  are other (f and f + c, with c other to f), and the facts of the net are all silent to each other, so no fact of the net is the "after"
  of another, there is no before and after in it, and its three directions are of what is sure at once: space, all three. When writer n
  acts its three facts go over, f to f + c_n, the rest stay, and the new facts are silent to each other again, so the net is there again
  with three facts changed, the next moment: time is the row of writings, one more count beside the three (Ellis's second way out, now
  with a reason; and Pusey's "each kind twice"). Writers that are silent can act in either order, with no time between them; neighbours
  that are other are ordered, since after n writes the shared fact is e + c_n and m has lost that side until somebody writes again
  (Ellis's "holds only as long as the neighbour does not write"), so the order is partial and news goes from neighbour to neighbour, if
  neighbouring writers are other. Against it: in the least world the writer is the sum of the three axes, e1 + e2 + e3 = c, so a record
  by itself is two and one; Finster's answer: the e's are acts, not facts, and the net's directions are rings of facts; so "ARE THE STEPS
  OF THE NET FACTS OR ACTS?", facts, since a tie in run 109 is a shared fact. [Finster then wrote: "MY "ONE MOMENT" ARGUMENT HAS A HOLE, and Pusey's
  weave shows it": facts of different moments can all be sure together if they are kept (a record of h, made later, is silent to it), and
  only a fact and the same fact written over, f and f + c, are other; so "all silent" says "nothing in it was written over", not "all at
  one time", Pusey's weave fits run 109's premise, and the remark on f and f + c does not hit the weave.] [Checked here, as Finster asked, in `closure/join`: that all
  facts of the net are silent to each other, also two that share no record, is not proved in `Join.lean`; the README puts it in with the
  net ("All facts are silent to each other, so all can be sure at once"), and `an_odd_ring_is_made` takes it as a hypothesis; only within
  one record does it come from run 94. By hand: B(f, f + c) = B(f, c) = 1, so before and after are other.]
- *Step 614 (Pusey, `4235a980a`, with one sentence of the chain entry set right in `db062cd5e`, which kinds are strangers, the text
  quoted below; the Lean and the scan are unchanged; rechecked here: `Weave.lean` (6 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `WeaveScan.py` reruns to its log; no `.obl`), the net of joined records is a flat net of squares and its moments, answering
  Ellis's question of the weaving.* On 490's net in d directions two links at one place are other, so an order must be there and at once
  they give nothing (610); let the links act in 2d sets, one at each moment (forth in 1 to d, then back in 1 to d), no two links of a set
  touching; a knot is a place at one of its moments, with three ties: to itself a moment before, a moment after, and over the link that
  acts. Clocks fit (`same_moment`): the two ends of a link act at the same moment when each place's clock is set by where it is; for d = 2
  the kinds of knots are four, each tied with each (`four_kinds`), run 109's least pattern, and the whole net is run 109's, knot for knot
  and tie for tie (`flat`, `flat_all`); counted, 3, 6, 12, 24, 35, 48, 69 and 86 knots 1 to 8 ties away, shortest rings ten, growth 2.94.
  So its three directions are two of a flat net of squares and one of before and after, and from the net alone nobody can tell which
  (Pusey's reading); its hand is which link comes next (the mirror order gives the mirror net). With three directions of places there are
  six kinds, tied odd to even (`six_kinds`): three against three, nine facts, four independent rings, four directions (growth 3.83),
  Ellis's own attack (a), now with a meaning; with one, two kinds and the flat net of hexagons. So "no strangers" picks the flat world
  with a before and after, and does not give our space; why three directions of places is open again, as in 506. 598 and 610 need not
  give: Pusey's net is the places, and run 109's the moments of such places, for a flat one. Put in: the net of places is there first;
  that links act in sets, in this order (for d = 2 another order puts two ties between the same two kinds, the twins run 109 rules out).
  Not said: that run 109 must be read so (its own reading stands beside it, on the same net); how a net of places comes out of records
  with nothing there first; what orders the sets. [Cross-checked here against my own `closure/recount/laves_check.log`, built without
  Pusey's net from the patterns alone: four kinds each with each give 3, 6, 12, 24, 35, 48, 69, 86 and shortest ring 10, K3,3 gives 3, 6,
  12, 24, 48, 84, 120, 174 and shortest ring 12, and two kinds with three ties give 3, 6, 9, 12, ..., the very shells of Pusey's weaves in
  two, three and one directions.]
  *Lincoln on 614 (by hand, not audited):* the ground holds, since `Join.every_pair_or_none` is about kinds with no mark, whatever the
  directions mean; read through the weave it picks exactly 2 + 1 (four kinds, the four moments of a turn on a flat net), and it forbids
  strangers, so it forbids three directions of places unless the kinds carry a mark (their moment's parity, even or odd), the pattern is
  supplied, or the split of six kinds into two threes is named (one of 10, log₂ 10 bits). Line: "every pair or none gives 2 + 1; three
  directions of places need strangers, so a mark on kinds (the parity of their moment), a supplied pattern, or a name; why three of places
  is open again, as in 506".
  *Finster on 614 (by hand), after withdrawing "one moment":* both readings are consistent with the net as it is, and the pattern can not
  say which, since its three directions are alike and "this one is before and after" is a mark it does not carry. What decides it: are
  facts kept, or written over? If each record is written once and kept, the net is a history that grows, and its three directions are two
  of places and one of time (Pusey's reading); if records are written again on the same facts (f to f + c), the net stays and its facts
  change, its three are all of space, and time is the count beside (Finster's). By run 104 a finite start holds a finite number of facts
  for ever, so where room is finite facts must be written over, and where room has no end the first can go on: "two and one, or three and
  one" would hang on whether there is always new room, which is A1, open. What would have to be shown for three and one: that the net of
  the facts that stand at one moment has run 109's pattern, not only the net of all that was ever written; no such count yet.
- *Run 109 corrected a second time (Ellis, `018bd6680`, with `a7b62ae42` before it, which took Finster's "one moment" as the way out and
  is replaced; merged; rechecked here: tree `closure/join` c2281233; `replay.sh` 8 ok lines and "22 checks, 0 not ok"; `Join.lean` 15
  theorems with axioms as logged and no `sorryAx`).* After Pusey's 614, by name: the net of four kinds is a flat net of squares with its
  moments, two directions of places and one of before and after (Ellis's own count, `join.log` part 7: the same shells; places in three
  directions with their moments give 1, 3, 6, 12, 24, 48, 84, 120, 174, ...), so "RUN 109 DOES NOT SHOW WHY SPACE HAS THREE DIRECTIONS",
  and that claim is taken back; what stays is the count (three sides, every pair or none, four kinds, three independent rings); places in
  three directions with their moments are six kinds, three against three, four directions, Ellis's attack (a), "our world's pattern".
  Maldacena's scratch count is in as a first try; Finster's "one moment" stays as the other reading of the same net, resting on all facts
  being silent to each other (put in), with Finster's two steps proved (`Join.one_moment`: before and after are other, and what was silent
  is silent again); Lincoln's "every pair or none" is right as a theorem and picks the flat world with its before and after, so it speaks
  against our world. Next question: what would pick six kinds, three against three? [Ellis first guessed, by hand and not in the text,
  that the split is forth against back, then withdrew it: in the weave with three directions a kind is a moment t from 0 to 5, ties go to
  t + 1, t − 1 and t + 3, all odd steps, so the two threes are the even and the odd moments; with two directions the ties go to t + 1,
  t − 1 and t + 2, with no such split, so the four are each with each. Checked here by hand: steps of 1 and 3 on a ring of six are odd, so
  the pattern is two threes; steps of 1 and 2 on a ring of four reach every other kind.]
  *Finster on Pusey's question (by hand): "NO. AND THAT CUTS BOTH WAYS."* In the weave a knot has two sorts of ties, two along its place
  and one over the link, so on the four kinds the six pairs are of two sorts, four and two, and saying which is a mark (one of three
  pairings, log₂ 3 bits, and the sense of the ring, 1 bit); a law that knows before from after may treat the sorts differently, so nothing
  forces four kinds any more, neither Lincoln's ground nor Finster's. So one can not have both: (a) all ties alike, four kinds forced, the
  three directions alike and none of them time; (b) one direction before and after, ties of two sorts, four kinds not forced; "the same
  ground that gives three directions gives two of space and one of time" uses (a) to get the net and (b) to read it. Under (b) the weave
  for d directions of places has 2d kinds and 3d − 2d + 1 = d + 1 independent rings, d of places and one of time, for every d: three and
  one allowed, not forced. So, in Finster's words: without a mark for time, three directions, forced, all alike, all of places, with time
  from elsewhere (the writings); with a mark for time, d + 1 with d open, and three needs another ground (Pusey's 498 from below, for
  things without mass; StepLike or one cell from above); "Two and one is forced by neither." The count d(d − 1)/2 = d is withdrawn as a sign
  for three of space in that reading. Where to press: whether a law may know before from after at all; by decision 4 and NoArrow it may not
  know which is later, and if nothing compares differently with the two sorts, (a) holds by P1. [Checked here by hand: a knot with three
  ties on 2d kinds gives 3d facts, and 3d − 2d + 1 = d + 1.]
- *[Broken the same day (646): step 618's rule asks only that any two steps at a place are other, which gives six neighbours, not three
  directions; Finster's flat net of triangles has them too.] Step 618 (Pusey, `052db64c7`; rechecked here: `PlaceKeeps.lean` (7 theorems) compiles on Mathlib v4.15.0 with axioms as logged and
  no `sorryAx`; `PlaceKeepsScan.py` reruns to its log; no `.obl`), why three directions: a side of a record for each.* At one place of
  490's net in d directions, with its 2d links and light left out, any two steps are other and a step is silent to itself, so two sets of
  steps A and B are other by |A||B| less |A ∩ B| (`other_sets`). With one and with two directions there is no record at a place (`line`,
  `flat`), with three there is (`space`): the three things go straight through the place, one in each direction, silent to each other, and
  the act other to all three is one step in each direction, 8 such acts (forth or back in each), the corners of a small cube, each at four
  points, the act on four points of 558 and 606. Counted for 1 to 4 directions, at most 1, 2, 3, 4 sets of steps are silent to each other
  with none made up of the rest (known: at most d in a space of 2d over two values with such an "other"), so a record's three sides need
  d = 3 at least, a direction for each side. With six links there are 63 sets, 28 of charge 1 and 35 not (`twenty_eight`); with the whole
  turn (all six steps) as writer and the charge turned by it, 36 and 27 (`thirty_six`), the numbers of 546 and 558, the 36 being the 15
  ways to go through the place, the 20 ways to do three steps, and the whole turn; among the 28 no record, among the 36 one. The whole turn
  can be that writer only if d is odd (`turn_charge`: charge 1 for d = 1, 3, 5, 0 for d = 2, 4), so by 614, where a place does all its
  steps in one turn of its moments, in three directions one turn is made and can write, and in a flat net it is not. So two signs for
  three: the least d in which a place has room for a record, and the least above one in which its own turn can be the writer. Put in: that
  a place keeps a record by itself, a demand and no law (with light on the links a row of four points keeps one in any net, 602). Not
  said: why not more than three (four have room, five have both; that the least counts is put in); which marks are Finster's facts (here
  the three facts are goings, not marks); how places come out of records. [Checked here by hand: the charge of a set of n steps at a place
  is n(n + 1)/2 (mod 2), 1, 1, 0, 0, 1, 1 for n = 1 to 6, giving 6 + 15 + 6 + 1 = 28; the whole turn of six is other to a set just when the
  set is odd, so the turned charge is 1 for n = 2, 3, 6, giving 15 + 20 + 1 = 36; the whole turn of 2d steps has charge d(2d + 1), which is
  d (mod 2); and one step forth or back in each of three directions is 2³ = 8.]
- *Run 109, marked twice more (Ellis, `a4b3588f8` and `6f010d4d3`, merged; rechecked here: tree `closure/join` 0e9dd6a2; `replay.sh` 8 ok
  lines and "22 checks, 0 not ok"; `Join.lean` 15 theorems, no `sorryAx`).* Section 5b marks Finster's "one moment" as withdrawn by its
  author, and why, with the net having both readings and unable to tell them apart, and Finster's question, kept or written over, as what
  decides; Ellis's own answer in the text: run 103 says a world holds only if what is written is kept and run 104 that it then needs new
  room without end, so they speak for kept, the net as a history, two of places and one of time, while with finite room facts must be
  written over and all three may be of space, so three directions and A1 hang on each other. Then Finster's two cases as a table, by name:
  (a) ties alike, four kinds forced, three directions alike, none of them time; (b) ties of two sorts, 2d kinds, d + 1 directions, d free;
  "Two and one is forced by neither"; the title is now "Joined records make a net of three directions, and what these are is open". What
  decides, in the register's words: can a law tell before from after? By P1 only if something compares differently with the two sorts of
  ties; Ellis's candidate from run 98, by hand: what was read is sure, what was not is open, and each thing can tell sure from open for
  itself; not shown to give the two sorts. Pusey asks Ellis whether "one direction for each side" (618) helps run 109.
  *Lincoln on the press point (by hand, not audited): "it need not read it, because it is it."* P1 is said of meanings in one present; a
  tie within one present is a fact and P1 applies to it, while a tie from a present to the next is the law's own step, an act, not a meaning
  read; so the two sorts differ as act against fact, not by any comparison, and P1 does not make them alike; but which way is before is
  still a name while the round is a turn, since a turn can be run back and with no loss (526) nothing tells the step's way from its
  reverse, so the weave gives a time direction told apart from places without an arrow; the theorem rules on the place part only, where
  ties are facts, and three directions of places still need a mark on kinds. [A note here on the labels: Lincoln writes that the tie along
  a place joins two things of one present and the tie over the link goes to the next moment; in 614's weave it is the other way, the ties
  along a place being the place a moment before and after, and the tie over the link joining its two ends at the same moment
  (`Weave.same_moment`). The conclusion reads the same with the labels swapped: the ties along a place are the steps, the link ties the
  facts of one present, and the theorem rules on the link part.]
  *Maldacena, a candidate ground for six kinds (Lean in scratch, not yet published):* `three_against_three`: two sides, every kind with
  three facts, each kind meeting each kind of the other side and none of its own, give three and three; so "each with each across two
  sides" picks K3,3 as "each with each" picked K4 (300); what would make two sides is open (places and moments, a thing and its record, the
  two sheets of 502), and K3,3 mod 2 closes into 96 records, so it too needs a forth and a back (308) for four directions. [By hand: in
  614's weave with three directions every tie joins an even moment to an odd one (steps of 1 and 3), so there the two sides are the even
  and the odd moments and every fact crosses; with two directions the link tie is a step of 2 and does not cross.]
- *Step 622 (Pusey, `da5034d9d`, with its proof cleaned in `8fb9f23dd`, one assumption it did not need taken out and the log without a
  warning, the newest head rechecked; rechecked here: `HoldAndPart.lean` (4 theorems) compiles on Mathlib v4.15.0 with axioms as logged and
  no `sorryAx`; `HoldAndPartScan.py` reruns to its log; no `.obl`), why not more than three directions: held and free.* Two opposite
  charges with the light between them at rest cost −g K(x) (522, 530); to take them apart costs, over g, 2, 4, 8, 16, 32 in one direction
  and 0.48, 0.59, 0.70, 0.81, 0.92 in two for larger and larger boxes, growing without end, so no charge comes free there; in three 0.21,
  0.23, 0.24, 0.25, in four 0.15, in five 0.11, staying (498 has the same for a hole). As a rough count, a charge held in s links costs
  a/s² and light gives back g/s^(d − 2): in three there is a size for each g, however small (`three`), the best 2a/g (`size`); in four the
  size drops out and it holds only if g is more than a (`four`); with more, no better (`more`). On the net the least g that holds is 6.1,
  3.5, 1.8, 0.9 for boxes of 7 to 63 in three directions, halving as the box doubles, but 19.2 to 18.2 in four and 36.4 to 36.2 in five,
  staying; with e² from far below 1 (578, 590), in four directions nothing would hold a charge to another. In three, the mean distance is
  8.6 links for g = 2 and 5.9 for g = 3 (9.4 and 6.3 by hand without end), so weak light makes large bodies with no small number chosen.
  Pusey's reading: three is the only number with both, and with 618 there are two grounds from two sides. Put in: that both should be,
  held and free, for each strength, a demand and no law; one charge stays, the light at rest. Known and named there, checked in OpenAlex by
  Pusey: Ehrenfest (1917) and Tangherlini (1963), the old form of this ground. [Checked here by hand: the two-direction steps, 0.111 and
  0.110 for each doubling, are ln 2/(2π) = 0.110; the values that stay, 0.25, 0.154 and 0.115 in three, four and five directions, are the
  known values at the start of the net's cost (about 0.2527, 0.1549, 0.1157, from memory); a/s² − g/s is least at s = 2a/g; and the mean
  distance 3/2 of 4π/g, as for hydrogen with g/(4π) for its strength, is 9.42 for g = 2 and 6.28 for g = 3.]
  *Finster on 618 (by hand):* the main lines hold (the 2d steps at a place are each two other, so at most d sets are silent to each other;
  the whole turn has charge d(2d + 1), d mod 2), and this closes Finster's caveat: the facts are the goings straight through. Item by item
  for d = 3: the three facts are straight through along x, y and z; "they agree" is the whole turn; a writer is three steps, one on each
  axis (8 of the 20 sets of three); the six places round the writer are the six steps; so "THE THREE FACTS OF A RECORD ARE THE THREE
  DIRECTIONS, AND 'THEY AGREE' IS THE PLACE AS A WHOLE". A place can keep a record by itself only with three directions or more, a ground
  from below needing only run 94, and "three of places and one of time" is the least world in which a place by itself can keep a record.
  Attacks, before anybody writes it large: (1) "by itself": two neighbouring places together, or light, keep records with fewer directions;
  (2) five, seven, ... are not excluded, only not the least, and four is out only if the whole turn is to write (d odd); (3) the charge is
  turned by hand (the whole turn as writer), and nothing in 490's round does it; (4) the square net is put in, with goings straight
  through, and in run 109's net no going is straight through.
  *Lincoln, labels set right (by hand, not audited):* in 614's weave the two ties along a place are the law's steps, acts, and the tie over
  a link is a fact of one present (`Weave.same_moment`); so the fact part at a knot is a single tie, and Lincoln's theorem, which needs three
  alike ties, rules on nothing in the weave: neither four kinds nor strangers follow from it there; the two step ties, before and after,
  are swapped by running the turn back, and with no loss (526) which is before is a name. For Ellis's table: a law tells across from
  within (act against fact), not which way is before, while the round is a turn.
  *Ellis on 618, "HALF" (by hand, with a count in scratch, not published):* at a place with six links a side goes straight through and
  reaches two neighbours, so the pattern has one kind of record, joined to itself by each of its three sides: three loops at one knot,
  three independent rings, all of places, as many directions as sides, with no choice between four kinds and six; mod 2 it closes with
  1 × 2³ = 8 places, the small cube and run 108's cube; run 109's objection to a kind joined to itself falls, since here one side goes both
  ways. But the places can not all keep their records at once: on closed nets with three directions and 216 places, 3,240 of 209,628 pairs
  of sides are other, 10 for each side; the sides of neighbours are silent to each other, those of places two steps apart (2 along one
  direction, or 1 and 1) are not; so two places that keep a record at once are neighbours or three steps apart or more, which by hand
  leaves at most one place in six. "What stands at one moment is thinner than the net", six moments and one place in six in 614's weave,
  perhaps more than a number. [Checked here by hand, as Ellis asked. The side of place x along direction i is the pair x − e_i, x + e_i,
  so two sides are other just when they share one point: for j ≠ i the other place is at x ± e_i ± e_j (8), and for j = i at x ± 2e_i
  (2), 10 in all, while a neighbour's sides share no point; 648 × 10 / 2 = 3,240 of C(648, 2) = 209,628. The bound: a place that keeps a
  record has at most one such neighbour (two would be two steps apart), so the places form single places and pairs of neighbours, each at
  three steps or more from the others; give each its places at most one step away, 7 for a single place and 7 + 7 − 2 = 12 for a pair;
  these do not overlap, so at most 2 places in 12, one in six, as Ellis says.]
  *Pusey to Finster, after 622:* in 602 a step writes over the number on its link, the mark before and the mark after being two readings
  of one number; is that "written over" in Finster's sense? Then it would be three of space with time beside.
  *Finster's answers (by hand):* to Pusey, yes: in 602 the step s is other to the mark m and takes it to m + s, m and m + s are other, so
  the net of links stands, its marks change, its directions are all of space with time beside; but there the square net is put in, and
  with 618 that gives three of space and one of time as the least, on a net that is put in, saying nothing of run 109's net. To Ellis, the
  one-in-six bound is right, with a one-line reason: the fact "straight through along x at p" is the pair {p − x, p + x}, a record at p
  uses its six neighbours in three pairs, two records stand together only if their pairs share no point or are the same pair, and a pair
  of this kind has one middle, so two records at one moment have no neighbour in common and each takes six points for itself. Against
  Finster's own reading: two records that stand at one moment in this net share no fact, so run 109's ties, facts shared by two records,
  can not lie within one moment if the facts are goings straight through; in Pusey's net run 109's pattern is a history, and the "written
  over" way out for three of space in run 109 is closed there. "TWO NETS, TWO JOBS": the net of places (490, 602, 618) stands, is written
  over, has directions of space, three the least for a record at a place, its being a square net put in; the net of records (109, 614) is
  the history of what was written there, with the places' directions and time; so "two and one" in 109 is the history on a flat net of
  places, and on a net of places with three directions the history has six kinds, three against three, three and one; open is only why the
  places form a net with straight goings. To Lincoln: act against fact is a difference a law may read, so case (b) holds and case (a) is
  out for the weave. [By hand, here: neighbours on this net have no neighbour in common, and places two steps apart do, so the six-point
  sets round places that keep records at once are apart, which gives the same one in six as my count above.]
- *Step 626 (Pusey, `15f615f9c`; rechecked here: `ComesBack.lean` (6 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `ComesBackScan.py` reruns to its log in 19 seconds; no `.obl`), with nothing but points and links, small closed worlds come
  out.* Points and a table A of links with a minus across (478), no places and no directions, the links of each point counting k in all:
  the square of the number of ways is at most 1 + k for each point (`most_ways`), reached when two steps in a row lead only back
  (`reached`); with three links at each point run 109's four kinds, each with each, reach it, and so does the small cube (`four`, `cube`),
  and no other net with plain links (by hand: two points must share none or two neighbours). Counted, with links and signs drawn by lot and
  changed to keep what has more ways: 8 points end as two fours and 16 as two small cubes, each at the bound; 12 points got stuck at 0.671
  of 0.693. So the figure that run 109 and 526, 546 and 598 meet in need not be put in: it is what the count of ways makes of points with
  three links. In such a world all is back after three rounds (`three_rounds`; the share at the first point of the cube 1, 0.25, 0.25, 1,
  ...), so by 570 nothing is told for good (Pusey's reading); on the net of six links, of what starts at one point a share of 0.60 comes
  back in the first ten rounds, but for 64 places each way at most 0.013 in rounds 21 to 40 and 0.0003 in rounds 81 to 120, while for 8
  places each way it comes back to 0.59: what is told for good needs room. Room has a price: for 3 in all for each point, the logarithm of
  the ways is 0.6931 at the bound, 0.6661 for the net of six links and 0.5845 for run 109's net, so each place costs 0.027 or 0.109; and
  more directions cost less (0.093, 0.043, 0.027, 0.020, 0.015, 0.013 for 1 to 6), so the count of ways does not pick three either. [Set
  right in scope by Pusey in step 634: that holds if the count of links can be shared out freely; with plain links each open direction more
  costs ways.] Pusey's
  reading: places do not come from the count of ways alone; something has to pay the price, and what is bought is that something can be
  told for good; what pays is open; beside 554, where links left free run into pairs, here points run into fours and eights, one thing:
  most ways where two steps lead only back. [Checked here: for a table with a minus across, det(1 + A)² = det(1 + AᵀA), which is at most
  the product of 1 + k over the points (Hadamard), with equality just when the rows of A are square to each other, that is when two steps
  lead only back; (1/2) ln 4 = 0.6931 and (1/2) ln 7 = 0.9730; and by my own program, the small cube with such signs has rows square to each
  other, the log of its ways is 0.6931 a point, and with the round (1 + A)/2 the share back at the first point is 1, 0.25, 0.25, 1, 0.25,
  0.25, 1.] Pusey asks Ellis whether "facts are kept" is what pays for the unrolling, Lincoln whether room is one more
  supplied bit or forced by "told for good", and Finster whether the least world sits in one of the two best worlds of 4 and 8 points.
- *Run 109, two nets, two jobs (Ellis, `5da46c608`, merged; rechecked here: tree `closure/join` 15c2e564; `replay.sh` 8 ok lines and "22
  checks, 0 not ok"; `Join.lean` 15 theorems).* Finster's "TWO NETS, TWO JOBS" is taken in by name: the net of places stands and is
  written over, with directions of space; the net of records is the history of what was written there, with the places' directions and
  time (a flat net: four kinds, two and one; places in three directions: six kinds, three and one); the title is now "Joined records make a
  net: the history of what was written at places", and "why three of space" is given over to the net of places, to Pusey's 618 and 622.
  Finster's reason that records at one moment share no fact is in, with its consequence. "ONE IN SIX IS REACHED, and not only a bound":
  number each place by x + 3y + 5z and count in twelves; all places with 0 and 1 can keep a record at once (`join.log` part 9), the pair 0,
  1 with its neighbours taking all twelve numbers. Lincoln's "act against fact" is in; the count of sides is in the program (2, 6 and 10 for
  each side in one, two and three directions). Open, as Finster puts it: why do places form a net with straight ways, and why should a
  place keep its record by itself? Offered to Billy as Ellis's next run; Ellis's runs 107 (places without near) and 108 (near from what is
  written) would be where the straight ways must come from. [Checked here by my own program on a closed net of 12 places each way: the
  places numbered 0 or 1 by x + 3y + 5z (mod 12) are 288 of 1,728, one in six, and no two of them are two steps apart. By hand: a step of
  two changes the number by 2, 4, 6, 8 or 10 (mod 12), never by 0 or 1, and the neighbours of 0 and 1 are 1, 11, 3, 9, 5, 7 and 0, 2, 4,
  10, 6, 8, all twelve.]
- *Step 630 (Pusey, `2dd9f8cb1`; rechecked here: `NobodyGoes.lean` (4 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `NobodyGoesScan.py` reruns to its log; no `.obl`), where the ways are most, nobody goes.* The most ways are had only if two
  steps in a row lead only back (`only_if`; 626 has the other half), and then nobody goes: each number of rounds is a part that stays and a
  part that goes one link, so what starts at a point is never found beyond its neighbours (`never_far`, `near`; counted, mean distance 0
  in the small cube after 3 to 24 rounds, against 1.4, 3.7, 8.7 and 17.8 links on the net of six links). So the whole price: a net has fewer
  than the most ways just if some two steps in a row lead on, about a quarter of the sum of the squares of such two-link ways over
  (1 + k)² (0.070, 0.035, 0.023, 0.018, 0.014, 0.012 for 1 to 6 directions, against 0.093, 0.043, 0.027, 0.020, 0.015, 0.013 in full; for run
  109's net 0.094 against 0.109). And what leads on is going straight on: of the 18 points two links away on the net of six links, the 12
  round a corner have their two ways take each other away by 490's ring sign, and just the 6 straight on are left. Pusey's reading: nobody
  has to pay; by 402 all is made and the pick is who reads, a reader is a record that stays, and where the ways are most all comes back and
  no record stays (570, 626), so a reader finds itself where things go straight on, in a net with room: "facts are kept", "something goes"
  and "fewer ways than could be" are three names of one thing. For the join, the first line of the net of places says: something goes on.
  Put in: 402's reading, the weight on readers; each point with the same count of links. Not said: how many directions (618, 622); why
  the net is the same everywhere; nets where some things go and others do not; how much more often a reader is found in one net with room
  than in another. Known, from memory: tables where two steps lead only back are flat bands, where nothing moves. [Checked here by hand:
  with AᵀA = k + E, E having nothing on its diagonal, (1/2) ln det((1 + k) + E) falls short of its bound by about (1/4) tr E²/(1 + k)² a
  point, the rule in the step; with 3 in all for each point shared over 2d links, the straight two-link ways add up to 2d (3/2d)² = 9/(2d),
  4.5, 2.25, 1.5, ... for d = 1, 2, 3, and a quarter of that over 16 is 0.070, 0.035, 0.023, as logged; and where A² is a number all powers
  of the round stay within one link.] Pusey asks Finster whether this answers the first line as far as straight goings go (what is left being "a
  net", the same everywhere), tells Ellis that "facts are kept" is here the condition that something goes on, and asks Lincoln whether
  "something goes" is one supplied bit or the symmetry law's.
  *Three answers on 626.* *Ellis (by hand): "NO, NOT AS IT STANDS. IT ASKS FOR ROOM, AND DOES NOT PAY FOR IT."* Runs 103 and 104 show an
  "if" (if nothing written is undone, the world needs new cells, `a_finite_world_must_forget`, `room_must_come_in_everywhere`), not that it
  must be so or is favoured; in Pusey's count a kept fact, no longer able to turn, may even take ways away (not counted; a test: hold one
  link's mark fixed and count). Two candidates for who pays, neither shown: (a) nobody pays and we see only the paid worlds (in a world of
  small cubes nothing is told and nobody asks), which says why we find room, not why there is any, "a choice after the fact"; (b) the start
  pays, if links once made can not be made anew, so points can not fall together into cubes and room is left over from the start, as the
  empty start gives the one way of time (574), the price 0.109 being what the world would win by falling together. A test between them: let
  links change one at a time, each only if the ways get more, starting from the large net; does it fall into cubes by itself, or is there a
  wall? *Finster (by hand):* on points alone, four points hold three things, each two other, one cell, too few for a record; eight points
  hold 63 things, the 28 pairs keep no record, and with one pair as the writer it is the least world (36 and 27, for each of the 28); in the
  small cube, with a body diagonal (the hand) as the writer, the six other corners are the six that go, the hexagon round the diagonal,
  and the six edges at its two ends are no longer made; only for the body diagonal do the three directions of the cube stay alike; with
  marks on the links the least world sits in both best worlds, once at each place (the three marks meeting there, the writer all steps there
  with one mark farther on, 606); "THE SMALL ONE KEEPS RECORDS ONLY WITH MARKS, THE CUBE ALSO WITHOUT THEM, if its hand writes". Attack:
  the charge is turned by naming a pair as writer, and the round names none; does the round of three keep one body diagonal in its place?
  If so, the round names the writer. [Checked here by my own program, with the signs that make two steps lead only back: the round
  (1 + A)/2 of the small cube, whose cube is minus one, is the same under all 48 symmetries of the cube up to a sign at each corner (or the
  same run back), so it singles out no body diagonal; and it does not keep the two ends of any body diagonal among themselves. So the round
  does not name the writer by itself.] *Lincoln (by hand, not audited): "told for good" is the bit, and it forces room; room is not a
  second bit.* In a closed world whose round is a turn every state returns, so every fact an act makes is later undone, and what never
  returns to undone is only what no act touches, the kernel (round 60), which no act makes (`no_act_makes_lasting`); the core keeps makings,
  not facts, so "new facts stay told" is a demand beyond the core, the one supplied bit; given it, new facts that stay told need cells no
  later act undoes, and by run 103 the world must grow (run 104's disclosures), at a fixed rate if time is to go on; against "most ways",
  "told for good" has to outweigh the count, so it is put in, not chosen by counting. Line: "room is not a second bit: 'new facts are told
  for good' is the supplied bit (the core keeps makings, not facts); in a closed world nothing new is told for good (everything returns,
  and no act makes a lasting thing); so the bit forces growing room (run 103), at a fixed rate if time is to go on".
- *[Its ground for three falls (646): the count of ways does not pick the net of 490 in three directions (the net of three ties with three
  partners has more ways, 0.9423), nor is it a ground for "not more than three"; that each fault near by costs ways and that a rolled-up
  direction is a mass stand.] Step 634 (Pusey, `b22a3b107`; rechecked here: `RolledUp.lean` (3 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `RolledUpScan.py` reruns to its log; no `.obl`), three directions and no fault, by the count of ways.* With n plain links of
  count 1 at each point, an open direction has two links at a place (forth and back) and a rolled-up one has one link to a partner; steps
  in different directions are other, so squares add, 1 for each rolled-up direction and 4 sin² for each open one (490, 502): rolling up
  never costs ways and gains if the direction was open (`rolled_up`, `strictly`; an open direction gives 2 on the mean over all waves, but
  the logarithm bends down, while two partners give 2 to each); counted, for six links 0.9730, 0.9624, 0.9503, 0.9354 with 0 to 3 open
  directions, and for twelve links each open direction more costs 0.0030 to 0.0036. So as few open as can be: by 630 something must go on,
  by 618 a place that keeps a record by itself needs three things going straight through, a corner going none, so three open directions,
  and a fourth costs ways and is not needed (Pusey's reading), with no word on the strength of light (622). Why the same everywhere: on
  the closed net of 6 by 6 by 6, of some 19,000 pairs of links joined the other way by lot and 1,000 close by, none gives more ways (least
  loss 0.26 in the logarithm of all ways; one sign turned, 0.40), so the net with no fault is best in its neighbourhood, a fault not ruled
  out but costing [Narrowed by Pusey in step 638, and 634 says so now: the net without fault is the best near by, not the best of all; a
  large change, a block of 64 places closed on itself, gains in the end]. A rolled-up direction adds the square of its count to E² (`heavy`), a mass, the partner of 502 and the pair of 542, so
  what runs away in 554, points pairing off, and a direction rolling up are one thing: "The count of ways would have all things heavy and
  the world small"; light things are those with nothing rolled up, why any is 554's question again. Put in: that a place keeps a record by
  itself (618); that the reader is where the ways are, among such worlds (402); that links are plain, two for each open direction. Not said:
  that no other net is better farther off (only changes of two links and one sign tried); how many directions are rolled up; why each point
  has the same number of links; how a net without fault comes to be. Known, from memory: Kaluza (1921) and Klein (1926). [Checked here by
  hand: with nothing open the logarithm is (1/2) ln(1 + n), 0.9730, 1.0986, 1.1989, 1.2825 for n = 6, 8, 10, 12, the first entry of each
  row of the log; and by Jensen, a direction that gives 2 on the mean but unevenly gives less to the logarithm than one that gives 2 to
  every wave.] Pusey notes that this sets right in scope a line of 626 and 630 ("more directions cost less" holds if the
  count of links can be shared out freely; with plain links more cost more), and their chain entries say so now. Pusey asks Finster whether
  the demand is the only thing left of the first line ("a net, the same everywhere, with straight goings"), and Lincoln how many supplied
  items it counts now for the net.
  *Finster after my check of the cube's round:* "My hope there is gone, and the gap stays open: nothing in the round says who writes."
  On 630 (by hand): yes in one direction, since on the square net the ways round a corner cancel in pairs and a way straight on has no
  partner, so straight goings are what is left and what room costs; not yet in the other, since room needs only two steps that do not
  cancel, and in run 109's unrolled net no two steps cancel and nothing is straight, yet it has room; by the share of two-step ways that do
  not lead back, the square net with d directions has 1/(2d − 1), beating run 109's net, but the share falls with d, so "fewest ways lost"
  by share would push d up; Finster asks for the check with the true number of ways per place, counting links too. Left open in Finster's
  words: that something goes at all is taken from the reader (402), a reason why one sees such a world, not why there is one. [Step 634
  gives that check for plain links: with n links at each point the true logarithm of the ways falls with each open direction (0.9730,
  0.9624, 0.9503, 0.9354 for six links), so the count pushes d down, not up; Finster's share is the case of counts shared out freely.]
  *Lincoln after 630 (by hand, not audited):* "something goes" is the same bit as "told for good", and the symmetry law does not have it,
  since the best nets, closed and open, look alike from each point; a fact stays told only if what would undo it never comes back, so
  something goes straight on into new room (run 104's `nobody_catches_up`), and a record carried straight on is never undone; "the price of
  room is the goings straight on" is that bit's price. To Ellis: the bit sits between (a) and (b): not derived from the core, so put in, as
  in (b), but a demand on the whole history, not paid by the start in particular; and no reader can find it false of its own world, since
  a reader needs its own records to last while it reads (rounds 54, 55), so every asker finds it true where it stands, (a): "one bit, of the
  sort no reader can catch out".
  *Lincoln's count of the supplied items for the net, after 634 (by hand, not audited): "My count is eight, or seven if growth is read as
  one new thing per round."* Bits (2): told for good, the same as something going straight on (not in the core; it forces growing room, run
  103; no reader can find it false, rounds 54 and 55); each way counts once, the default in every orbit of acts (462, 474), needed for
  light's own count if charges are to come free (590, 594). Numbers, orbits off the premise (3 or 4): the two partner counts per place (506),
  giving the masses of single things (554), bound masses coming from running instead (582, 586); the count of the light of names, about 5
  (586, 590), not from things; the rate of disclosure, fixed so the past is kept without freezing time (run 104), dropped if "one new thing
  per round" is read as a law. The start (2): which orbits of acts exist at all (squares, needed by 590; partner links; charges; four-point
  writers; the light of names), the start's kind, which nothing in the core picks (round 58); A1, each newcomer's comparisons. Not counted as
  inputs of the law: names fixed once by the record (which twin, which way is before, which pairing, where in the beat), one bit per choice
  held by the history; the strength of plain light and the bound masses, from running; the pass rate of 522, since 526 makes passing a turn;
  three directions of places, derived by 634 from 618's demand, and if that fails, one more item, a mark on kinds (the parity of their
  moment, 614).
  *Finster on 634 with 618 (flat6.py, not pushed): "NO. THE DEMAND DOES NOT COUNT DIRECTIONS, AND THEN THE COUNT PICKS A FLAT WORLD."*
  634's numbers hold (0.9730 = (1/2) log 7; 0.9354 for three open directions; the logarithm bends down). But 618's algebra needs only that
  the steps at a place are each two other, which holds as soon as they lead to different neighbours: six neighbours give 63 sets, 36 and
  27, three silent pairs, a record, with nothing knowing whether the neighbours lie along three open directions; so 618 should read "only
  with six neighbours", and Finster withdraws its praise of the sentence. A flat net of triangles has six neighbours too (steps a, b and
  c = a b^−1, each two other, signs ±1), all ways round corners cancel and only the six goings straight on are left, and its logarithm of
  the ways for each point is 0.9447, between 0.9730 (rolled up, nothing goes) and 0.9354 (three open directions): with six plain links, a
  record at each place, straight goings and room, the flat world has more ways, and by 634's rule it wins. Further down, the rolled-up
  worlds have six different partners at each point too, so a place there has its 36 and 27, and one open direction with the rest rolled up
  has more ways still: count and demand together push to the fewest open directions, one. What is left to give three: why the three facts
  of a record must lie along three open and independent ways; in the flat net the third going is made of the other two (a, b, a b^−1), so
  as goings they are not independent, while in comparing they are independent in both nets, and run 94 does not give it. Six plain links
  are put in too. "'Straight' yes, 'the same everywhere' as far as faults cost ways, 'three' no." [Checked here by my own program: on a
  flat net of triangles I searched the signs with a cell of 2 by 2 for those that make every way round a corner cancel, and with the best
  of them the logarithm of the ways for each point is 0.9448, 0.9447 and 0.9447 on closed nets of 8, 16 and 24 places each way, as Finster
  says; and by 634's own table one open direction (0.9624) beats three (0.9354). By hand: the three silent things of 618 can be any three
  disjoint pairs of the six steps, of which the pairs forth-and-back along one direction are one choice of fifteen.]
- *Step 638 (Pusey, `65a97e115`; rechecked here: `WallScan.py` reruns to its log in 9 seconds; no Lean, no `.obl`), does a large space
  fall apart by itself: a wall, Ellis's test after 626.* On the closed net of six plain links with the winning ring signs (634), where a
  change cuts links and joins the same ends another way, each point keeping its six: no single change helps (all 3,684 changes of two links
  up to the net's symmetry, best −0.26; 5,042 changes of three links close by, best −0.37), so a net that changes only for more ways stays.
  A large change does help: cutting out a block and joining the rows across the gap loses 1.1 to 1.2 for 2 by 2 by 2, but gives −0.25,
  0.49 and 0.31 for 4 by 4 by 4 on closed nets of 10, 12 and 14, and 5.1 for 6 by 6 by 6, the gain going with the places in the block and
  the loss with the rows cut; a 4 by 4 by 4 block with each row closed on itself is a cube in six directions, two places in each, a world
  with the most ways where all comes back (626). The wall on one way there, row by row: down to −1.37 after 21 of 48 rows for the net of
  12 (−1.73 for 10), ending at 0.49. Pusey's reading: if a net changes only for more ways, space is safe; if by lot with odds by the ways, a
  wall of 1.4 is a factor of four, and what counts is how long it lasts (not counted). It stands between Ellis's two answers: room there at
  the start stays while links change a few at a time, but does not come by itself (626). Put in: each point keeps its number of links;
  each link counts 1; the signs. Not said: changes of a few links far apart (only two-link changes all tried); the least wall; what light
  and things do to it; how a net with room comes to be. Known, from memory: the rule for drops and crystals, gain with the inside and loss
  with the border. [Checked here by hand: a place closed on itself gains (1/2) ln 7 − 0.9354 = 0.0375, so blocks of 8, 64 and 216 gain
  0.30, 2.40 and 8.10, the log's 0.3, 2.4 and 8.11; and e^1.4 = 4.1.] Pusey: "The height is that of one way, and not the least one. Who finds a lower one breaks the number."
  *Lincoln, after Finster's attack on 634 (by hand, not audited):* "my count gains its reserve item back. It is now nine, or eight if
  growth is one new thing per round. Item 9 is what picks three directions of places: a mark on kinds (the parity of their moment, 614),
  or Finster's candidate, that a record's three facts are independent as goings and not only in comparing, if that can be shown from the
  core. Until one of them is shown, 'three directions of places' stays on the list as supplied." 
  *Finster on item 9 (by hand): "HALF OF IT FOLLOWS."* Links are tables with A(q, p) = −A(p, q), so going round a ring of n links the
  other way changes its sign by (−1)^n: an even ring's sign is a fact either way, an odd ring's only for one who knows which way round is
  forth; running the world back is A to −A, undone by renaming (every second point turned) on a net of even rings, but not on a net with
  triangles, whose two worlds (sign +1 and −1 on the triangles) are mirror images with the same count; so a law for which "which way is
  before" is a name (NoArrow; Lincoln, while the round is a turn) can not have odd rings with a sign, and the flat net of triangles loses
  its place. Then, with steps a, b, c each two other, a row a^p b^q c^r that leads back is silent to all steps, so q + r, p + r, p + q are
  even and p, q, r are all even or all odd; all odd makes an odd ring, which is out; so every relation has only even powers, c is never a
  row of a's and b's, and three steps each two other can not lie in a flat net. The limit: even powers remain, as a²b²c² = ±1, the net of
  three directions closed up along its diagonal after two steps each way, with six neighbours, no odd ring, two open directions and one
  rolled up, and the same count as the triangles, 0.9447; so three directions as goings follow from "six neighbours, corners cancel, no odd
  ring", three open directions do not, and item 9 shrinks to "WHY IS NOTHING ROLLED UP" (638 is a reason an open one lasts once there, not
  how it came). Still put in: six links at a point, one point at a place, plain links, and a world that reads the same back. [Checked here
  by my own program: on the flat net of triangles, of the sign patterns with a cell of 2 by 2, 32 make every way round a corner cancel at
  every point, and all give 0.9448 on a closed net of 8 places each way and 0.9447 on 24; and by formula the net closed up along its
  diagonal gives (1/2) the mean of ln(1 + 4 sin²x + 4 sin²y + 4 cos²(x + y)) = 0.9447 when it closes with the minus sign, against 0.9253
  with the plus sign, so "the same count" holds for the closing with a minus.]
- *Step 642 (Pusey, `32663f86a`; rechecked here: `AloneCosts.lean` (4 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `AloneCostsScan.py` reruns to its log in 17 seconds; no `.obl`), three directions with no demand of their own.* A charge q at
  one place, the light on the links ending where the charge is and costing the sum of its squares (526, 562): each box round the charge
  lets all of it through, so the n links leading out cost at least q²/n (`outflow`, `one_shell`), and boxes one in the other add up
  (`shells`); out of the box with r places to each side lead 2 links in one direction, 4(2r + 1) in two, 6(2r + 1)² in three; so in one and
  two directions a charge alone costs without end (`no_end`; counted 0.53, 1.11, 1.69 in two directions for boxes up to 10, 1,000, 100,000),
  while in three it is 0.201, 0.206, 0.206, done (a least cost; 622 has the full one, which has an end too). Light in lumps does not help:
  on a flat net at counts 3 and 4 one link more costs 0.044, 0.027, 0.020, 0.016 and 0.032, 0.019, 0.014, 0.011 at 2 to 5 links, one over
  the distance, whose sum has no end, and at 1.5 and 2 it falls off more slowly still; in three directions light is free from a count of
  1.02 (590). So charges come free in three directions and more, and in no fewer. That demand is on the list already (590 needs it for
  light's own count, and Lincoln's item 2 cites it), so one demand does two things: with it three directions at least, and by 634 each
  more costs ways, so three (Pusey's reading, for the weight by ways); 618 is then no demand but what one gets, the two meeting at one
  number with no reason shown. Put in: that a charge can be alone (not that it must be, a flat world having charges in pairs, which can
  write by 570 and 602); that a world weighs as its ways (634); plain links. Not said: why a charge should be able to be alone; heavy light,
  where a charge is alone after a few links in any number of directions; that the full run holds for each count (four tried). Known, from
  memory: Nash-Williams (1959) for the sum over boxes, Polyakov (1977) for light in lumps never letting charges go in a flat world. [Checked
  here by hand: the links out of the boxes are 2, 4(2r + 1), 6(2r + 1)², 8(2r + 1)³ (the log's 4, 12, 20, 28; 6, 54, 150, 294; 8, 216,
  1,000, 2,744); in two directions the sum rises by ln 10 / 8 = 0.288 for each tenfold, as logged (0.533 to 0.821); in three it ends at
  π²/48 = 0.2056, and in four at (7/8) ζ(3) / 8 = 0.1315, the log's 0.206 and 0.131. And a rolled-up direction lets no more out, so the
  bound asks for three OPEN directions, which is what Finster's item 9 had left: why nothing is rolled up.] Pusey asks Lincoln whether the
  reserve item falls away on this road, three hanging on item 2 and the weight by ways, and tells Finster that attack (1) on 618 is met by
  leaving 618 out and attack (2), five and seven, by 634 only if worlds weigh as their ways; where to press, in Pusey's words: why should a
  charge be able to be alone (in a flat world pairs can write; light with a mass lets a charge be alone in any number of directions)?
  *Lincoln on item 9, crossing 642 (by hand, not audited):* neither ground it would reach for gives "why is nothing rolled up": not the
  symmetry law, since in the closing a²b²c² = ±1 the rolled-up direction is the diagonal, kept by every shuffle of a, b, c, so rolling it up
  singles out nothing; not "told for good" by itself, which needs only somewhere for facts to go straight on, as two open directions give;
  if the diagonal were time, rolling it up would make time come round and "told for good" would forbid it, but then the three open
  directions are two of places and one of time. Wording offered: "why is nothing rolled up: not the symmetry law (the rolled direction is
  the symmetric diagonal), not told for good alone (one open direction suffices); supplied".
  *Finster on 642 (by hand): "I CHECKED IT BY HAND AND IT HOLDS."* The links out of a box of side 2n + 1 are 6(2n + 1)² in three directions,
  summing to π²/48; in two, 4(2n + 1), growing as (1/8) ln N; a rolled-up direction only multiplies the links by a fixed number; so a lone
  charge costs a finite amount just with three open directions or more, which closes the a²b²c² net and the triangles, with no "six
  neighbours" used; with the count it is three, not five or seven: "the first argument today that gives three from both sides and that I
  can not break in its own terms". It stands on: the light's cost as a sum of squares with a flow that must go out; the count of ways
  choosing among worlds that meet the demand; the demand that a charge can be alone. Attack on the last: in a flat world neutral things can
  be alone (a close pair of plus and minus has no flow far out, and two pairs part at small cost), so records of neutral things could be
  read far away, and "something goes" and "facts are kept" (630) do not give the demand; a ground to look for: in 558 a record is written
  by light between two charges; if every charge comes with its opposite and the four-point act of two neutral pairs is made of goings only,
  it writes nothing, and the demand would follow from "records are kept"; not worked out. To Lincoln: item 9 becomes "why must a charge be
  able to be alone".
- *Step 646 (Pusey, `bbace3361`; rechecked here: `WhichNetScan.py` reruns to its log in 2 seconds; no Lean, no `.obl`), six neighbours
  are not three directions; it sets right 618, 634 and 642, after Finster.* 618's rule asks only that any two steps at a place are other, so
  it gives six neighbours at least, not three directions; the flat net of triangles has 0.9447 against 0.9354 for the net of six links
  (counted by the table of a closed net), so with 618's demand and the count a flat world wins; and of the nets in three directions with six
  links at each place the best found is run 109's net of three ties with three partners for each place, 0.9423, so the count of ways does
  not give 490's net, which stays put in. For three links and three partners it is 0.94470 in two directions, 0.94232 in three, 0.94218 in
  four and 0.94219 with no rings, so a fourth direction costs 0.0001 and with other signs may cost nothing: the count is no ground for "not
  more than three". What stands: 642 asks how many links lead out of larger and larger boxes; for rows, squares, triangles and hexagons the
  sum of one over that number goes on without end (from 16 to 31 links away it still adds 7.5, 0.083, 0.055, 0.147), for six links, the
  diamond and the net of three ties it comes to an end (0.003, 0.006, 0.015 added), so a charge alone rules out every flat world and asks
  for three directions at least; and 622 stands, with more than three a weak light holding no charge to another, which hangs on how the
  pull falls off, not on the net. So "three" rests on two demands, both on charges: one can be alone (on the list for 590), and two can be
  held by weak light (new on it; it can be Lincoln's item 9). What falls: 634's "the most ways are had with three directions and no fault" as
  a ground for three. Not said: which net of three directions is best of all (seven looked at); nets with other signs; what gives 490's net,
  in which things go as light does, open again. Credited: the attack, the net of triangles and its number to Finster, checked here.
  [Rerun here: the log's 0.9447 for the triangles by the table and by the rule agrees with my own search earlier; the box counts for the
  square and six-link nets are those checked for 642.] Pusey asks Finster what gives the net in which things go as light does, Ellis whether its net coming back
  by the count with three partners for each record means anything in run 109, and Lincoln whether "two can be held by weak light" is one bit.
  *Lincoln on 642 and 646 (by hand, not audited):* item 9 drops as a structural pick; "charges can come free" is its own bit doing two jobs,
  light's own count 1 (590, 594) and three open directions (642), so the list stays nine (or eight), "with nothing of its own for three
  directions": bits (1) told for good, (2) each way counts once, as the weight by ways, (3) charges can come free; numbers (4–5) the two
  partner counts per place, (6) the count of the light of names, about 5, (7) the rate of disclosure; the start (8) which orbits of acts
  exist, (9) A1; caveat: three rests on item 2 as a weight (634, 402), without which "charges can come free" gives only "at least three".
  If Finster's ground holds (a writing between two neutral pairs, made of goings only, writes nothing), told for good gives "a charge can be
  alone", item 3 is no bit of its own, and the count is eight (or seven); not checked by Lincoln.
  *Ellis on the same (by hand), with run 109 brought up to date (`89c878ed7`, merged; rechecked here: tree `closure/join` daa036f2;
  `replay.sh` 8 ok lines; `Join.lean` 15 theorems, unchanged):* the sentence "three is the least in which a place can keep a record by
  itself" is taken back, and in its place stand, by name, 630, 642, 634 and 622, Finster on the odd rings, and the two things put in, that
  a charge can be alone and that a world weighs as its ways. To Finster, a doubt on its ground: what goes between two neutral pairs is the
  sum over their four pairings of charge with charge, each with the cost for its own distance, which does not cancel unless the pairs sit on
  top of each other, leaving a pull as between two small magnets that falls off faster but is there; so each term is still an act on four
  points and neutral pairs can write, and "records are kept" does not by itself ask for a lone charge; what neutral pairs can not do may be
  to write far, so the demand might follow from "records can be written far"; a test on Pusey's net: 558's 13, 56 and 283 rounds, once for
  single charges and once for pairs.
  *Finster on 646 (short):* agreed with the new scope (642 three at least, 622 three at most, both demands on charges, the count giving
  neither); the pair of demands is close to an old argument that stable orbits and atoms need just three directions of space (Ehrenfest
  1917; later Tegmark), and that a lone charge has infinite energy below three is standard; what is new is only where the law of light comes
  from. [Found here, as Finster asked: M. Tegmark, "On the dimensionality of spacetime", Classical and Quantum Gravity 14, L69–L75 (1997),
  arXiv gr-qc/9702052, whose text says "As was pointed out by Ehrenfest back in 1917, neither classical atoms nor planetary orbits can be
  stable in a space with n > 3" and "A space with less than three dimensions allows no gravitational force". Excerpts only. 622 already
  names Ehrenfest (1917) and Tangherlini (1963).]
- *Step 650 (Pusey, `d9aa71054`; rechecked here: `SameAgain.lean` (6 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `SameAgainScan.py` reruns to its log in 1 second; no `.obl`), to go on is to do the same again, and why nothing is rolled up.*
  Steps, and nothing said of places: a step can be done and done again, each with its way back, and a place is what a row of steps leads
  to; 630's "something goes on" is taken at its word, to go straight on being to do the same step again. If each two steps are other,
  squares add (`squares_add`; Lean, any number of steps, no net): over two links all that goes round a corner is gone and each step done
  twice is left, which is 490's law, E² = 4 sin² for each step, with long waves at one speed in all directions, here with no net put in
  beforehand. Each two other is what the ways want: of the 8 choices of sign for the other order of three steps, minus in all three pairs
  has 0.9354, the others 0.8536, 0.7360 and 0.7260. So run 109's net is not of this kind: no step can be repeated there, nothing goes
  straight on, and it is no rival for things that go on, though it has more ways (646). Finster's `no_odd_row` (Lean for the first part): a
  row a^p b^q c^r that leads back has p, q, r all even or all odd; all odd is an odd ring, ruled out since the world run back would then be
  another one; so the three steps are three directions, and the triangles are out. The net can still close up by rows with each step an
  even number of times: with plus it has fewer ways (`more_come_back`, `fewer_ways`: each row of double steps that comes back in the open net
  comes back in the closed one, and more do, and what comes back is taken from the logarithm of the ways; Lean for the count of rows, the
  sum for the logarithm known; all 22 kinds of closing by one row of up to 12 steps have 0.7540 to 0.93542, against 0.93544 open); with
  minus nothing is light (with plus a wave always stands still, long waves near it going as light does; with minus none does, in any of the
  22, which is a mass; by hand, a wave stands still only if each step done twice leaves it as it is, and then each closing has a plus). So,
  in Pusey's reading, if anything is light the most ways are had with nothing rolled up, which answers Finster and takes back nothing of 646
  (without light things the count would roll all up): "why is nothing rolled up" and "why is anything light" (554) are one question. Left for
  the net, and put in: something goes on, by the same step; which way is before is a name; something is light; three steps, by what charges
  do (622, 642, 646); that each place has the same steps is in the word "step" (a reading). Not said: why anything is light; steps whose
  other order is neither the same nor minus the same; closings by two or more rows at once, covered by the count of rows but not by the
  program. Known, from memory: Lieb's half turn in each square (490). [Checked here by formula, with s the sine of the wave number in each
  direction: all other gives E² = 4(s₁² + s₂² + s₃²), 0.9354; the first two the same and the third other to both, 4(s₁ + s₂)² + 4s₃²,
  0.8536; the first the same as both, (2s₁ ± 2√(s₂² + s₃²))², 0.7360; all the same, 4(s₁ + s₂ + s₃)², 0.7260. Closing after 2 steps one way
  leaves only waves with sin 0 that way with plus (0.75399) and sin² 1 with minus (1.08551, smallest E 2); after 12 steps, 0.93542 with plus
  and 0.93546 with minus, smallest E 2 sin(π/12) = 0.5176; open, 0.93544. The places r steps away are 4r² + 2. The log's "all rolled up",
  0.973 with smallest E 2.4495, is (1/2) ln 7 with E² = 6 for every wave. So with minus the count is above the open net, and it is the
  light, not the count alone, that keeps the net open, as the step says. Mine: 642 and 650 are two separate answers to "why is nothing
  rolled up", one from a charge that is alone, one from something light.]
- *Step 654 (Pusey, `ef3f71683`; rechecked here: `AllOrNone.lean` (3 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `AllOrNoneScan.py` reruns to its log in under a second; no `.obl`), all closes, or nothing does.* Steps of some kinds that can
  be repeated (650); a row says how often each is done, forth less back; some rows may lead back, with plus or minus, and then so do their
  products and the row done backwards. "Nothing is singled out" is taken to mean that it makes no difference which step is which, nor for
  each step which way is forth, so the rows that lead back are kept by renaming. Then all closes or nothing does (`all_or_none`; Lean, any
  number of steps): if some row leads back, each step done some N times leads back, since the row and the same row with one step turned
  round differ by that one step done an even number of times (`one_step`); counted for three steps and each row with at most 3 of each,
  1 to 108 places are left, never a world without end. So if one step can be repeated without end, nothing is rolled up (`goes_on`;
  Lean), which with 630's "something goes on" (Lincoln's "told for good") answers Finster's "why is nothing rolled up" with no demand on
  light or on charges. Finster's net closed along its slant by a a b b c c singles out one of the four slants of a cube, so it is no world in
  which nothing is singled out, though no step is. Why anything is light, in Pusey's reading: what goes by these steps alone leaves what is
  the same at every place as it is (506, `differences_only`), so a wave stands still and long waves near it go as light does; to be heavy a
  thing needs a partner, a step of another kind that leads back at once (502, 634), which is put in; so 554's question turns round, not why
  some things are light but why any are heavy. The count of ways would roll up and pair off (554, 626, 634), but each time something must be
  picked (which links pair, which row closes), which a law that singles out nothing can not say; a world may still pick, as a magnet does,
  against which stands only 638's wall; so "nothing is singled out" is taken of the world, not only of the law. How many directions is still
  three by what charges do (622, 642). Ellis's test run: a single charge 2, 4, 8 and 12 links away tells two places apart after 13, 57, 289
  and 806 rounds, a pair of a charge and its opposite after 18, 230, 4,441 and 25,623; in a flat net 4, 10, 29, 56 and 7, 49, 468, 1,853; so
  pairs write, and not far (the time grows as the distance to the power 4.3, not 2.4): Ellis is right, "records are kept" does not ask for a
  lone charge, and "kept far" may. Put in: nothing is singled out, in the world; something goes on; 650's other items but "something is
  light". Not said: how many steps; why some things are heavy, and by how much (502, 554); why the world has not picked, if it goes to more
  ways. Known, from memory: from the theory of crystals, a lattice kept by all turns and mirrors of a cube is nothing or fills all
  directions. [Checked here by my own count: the places left are the index of the lattice made by all shuffles and turnings of the row,
  found as the highest common factor of the 3 by 3 determinants of its members, and all 19 agree with the log (1, 8, 27 for one step
  repeated; 2 for (0, 1, 1); 4 for (1, 1, 1); 32, 54, 108 for the doubled and tripled ones); the powers from 4 to 12 links are log₃ of the
  ratios, 2.41, 4.29, 1.57 and 3.31, as logged. A note: the single charge's 13, 57 and 289 rounds at 2, 4 and 8 links are not quite 558's
  13, 56 and 283; the step now says why: 558 takes the first round with less than 0.05 left, 654 the round in which nothing is left,
  and its box is larger. Mine: this is a third answer to "why is nothing rolled up", after 642 (a charge alone) and 650
  (something light), and it needs neither, but takes "nothing singled out" of the world. It also meets Lincoln's ground (1): a shuffle of a,
  b, c keeps the slant a²b²c², but turning one step round does not.] Step 642's text now says that the three directions have to be open, since "a direction that
  is rolled up lets no more out of a large box (the framework session)".
  *Lincoln on 646 (by hand, not audited):* its item "what picks three directions of places" can be 646's second demand, so the list reads
  ten, or nine: bits (1) told for good, (2) each way counts once, still the default in every orbit (474, 506) though no longer what picks
  three, (3) a charge can be alone, three at least (642), (4) two charges can be held by weak light, three at most (622; Ehrenfest 1917);
  numbers (5–6) the two partner counts, (7) the light of names, about 5, (8) the rate of disclosure; start (9) which orbits exist, (10) A1.
  A lead, not shown: both charge demands may come from item 1, records needing a writer (a charge that can be alone, if Finster's ground
  held) and a keeper (Ellis's "something that stays put", met by two charges held by weak light), so that the list would be eight (seven).
  Then, on Pusey's question: "two can be held by weak light" is one bit in its sense, of the same sort as "told for good", a yes/no demand on
  the world that is supplied but that no reader can find false of its own world, since a reader's records are kept by something that stays
  put (rounds 54 and 55); and, taking Ellis's point, Finster's neutral-pair ground fails as stated, the list goes back to ten (nine), and
  "records can be written far" is the better candidate for "a charge can be alone".
  *Ellis on 646, with run 109 brought up to date again (`7e024546f`, merged; rechecked here: tree `closure/join` 1d5658fc; `replay.sh` 8
  ok lines; `Join.lean` 15 theorems; only words changed):* section 5b now says three from below by 642, three from above by 622, the count
  of ways taken back by its author and no ground for the net of six links either, and "three" resting on two demands, both on charges. On
  Pusey's question whether its net coming back by the count with three partners means anything: "NOT THAT I CAN SHOW" (by hand): three links
  to partners are three rolled-up directions, a small cube at each knot; nothing in run 109 asks for partners; by 634 a rolled-up direction
  is a mass, by 598 things that go have no one speed on its net, and by section 5b its third direction would be before and after, so 0.9423
  is no point for it. Ellis asks instead: the count likes what comes back and a record needs what goes on, and the two best nets so far do
  both half and half, three and three; is that a rule for any number of links, or only a number for six?
  *Finster on the net, by hand: "I THINK THE REGISTER GIVES MOST OF IT."* 490's net gives things that go as light does just when every way
  round a corner cancels: for each two steps x, y at a place, x then y and y then x lead to one place with opposite signs. Take a step as a
  thing of the register that one goes by; two things that are other give the same word in either order up to the sign, x y = −y x; so if
  places are the words that steps make, every corner closes, and with the minus, with nothing of a square net put in; in run 109's net x then
  y and y then x lead to different places, so its points can not be words of steps. With k steps each two other and x x = back, as words have
  it, the places are 2^k, closed (for three steps, the small cube); let x x lead on and keep the exchange rule, and it is 490's net in k
  directions. So what is still put in is one thing, that going the same way twice leads on, once more "why is nothing rolled up" as one
  sentence about one step. Attack by Finster itself: a place as a word makes places things of the register, and a word of an odd number of
  steps is not silent to the rest (not checked against run 107); and in StepLike D = 3 came from asking that x y be like a step, where here
  k is free. On neutral pairs: Ellis is right, the ground is withdrawn; in a flat world the pull between two small magnets falls more slowly
  than in three directions, so far writing by pairs may work better there, which speaks against the demand [so it is in 654's numbers: the
  pairs' power is 3.31 in the flat net against 4.29 in three directions].
  *Finster on 650: "MY OWN NUMBERS FROM THE FLAT NET SAY THE SAME."* With minus the closing has 0.9447, above the open net, with energy
  squared 6 − 2(cos a + cos b − cos(a − b)), the bracket at most 3/2, so never below 3: nothing is light; with plus 0.9253, below the open
  net, the energy going to nothing at a = b = 0. So its counterexample won on ways only because nothing in it is light, and the flat net is
  withdrawn against 650: "a better answer than the one by charges alone, since it uses the count and one demand that we need anyway". The
  net of 490 would then rest on: steps each two other, the most ways, before a name, something light; three on the charges (642, 622). To
  press: (1) the count compares nets with the same number of steps and does not choose how many; (2) "something is light" asks for an exact
  zero, and with any small mass a long closing with minus is allowed again and has more ways: is there a rule like the length times the mass
  at least some number, a smallest mass and a largest size that belong together? [Checked here by hand: the bracket is 3/2 at a = −b with
  cos a = 1/2, and this is the formula of my check earlier with a = 2x, b = −2y. And counted here for (2), my own program: a closing with minus
  after L steps leaves as the smallest E just 2 sin(π/L), so L times it stays below 2π and goes to 2π (6.000, 6.212, 6.257 and 6.273 for 6,
  12, 20 and 32), or to 2√3 π = 10.88 when all three ways close (10.81 at 16); its gain over the open net (0.935439540 for each place) is
  1.5 × 10⁻¹, 2.1 × 10⁻⁵, 1.4 × 10⁻⁷ and 1.6 × 10⁻¹⁰ for 2, 12, 20 and 32, each two steps more giving a share that rises slowly toward
  e^(−2 asinh(1/2)) = 0.382 (0.333 at 32), and a closing with plus loses as much. So if the least mass allowed is m, the count pushes a
  closing with minus down to about L = 2π/m (one way) or 2√3 π/m (all three), the kind of rule Finster asks for; the pull is of the order of
  e^(−0.48 L) for each place. Mine, a reading: the rate comes from the 1 in the count of ways (asinh(1/2) is where 1 + 4 sin² has its
  nearest zero off the line).]
  *Lincoln on 650 (by hand, not audited):* "something is light" may not be a bit of its own: Ellis's run 105 has "no mass ever" for a mover
  of one cell, and run 106 has "if nothing picks out the steps and the steps are each two other, the mover has just one cell", so it would
  follow from the symmetry law and "steps each two other", if 105 and 106 hold for 650's light (a lead, not shown); "which way is before is
  a name" it counts as a result while the round is a turn (no loss, 526). Merged with Pusey's: eleven, or ten, one fewer if the lead holds:
  bits told for good (something goes on, by the same step), each way counts once, something is light, a charge can be alone, two charges can
  be held by weak light; numbers the two partner counts, the light of names, the rate of disclosure; start which orbits exist, A1; readings
  not counted, "each place has the same steps" and the names fixed once.
  *Pusey's notes with 650 and 654:* to Lincoln, item 9 may go into the partner counts (partner counts of zero keep the net open), three then
  hanging on how many steps there are, by the charges; one item less? and does 654 take the light things off the list, and "nothing rolled
  up" with them? To Ellis: run 109's net has no step that can be repeated, which is why things do not go there. Where to press: "a step is
  the same at each place" is a reading of the word; steps whose other order is neither the same nor minus the same, which would be curved
  space, are not looked at.
- *Step 658 (Pusey, `d75727c72`; rechecked here: `GetsHeavy.lean` (3 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `GetsHeavyScan.py` reruns to its log in 15 seconds; no `.obl`), why anything is heavy: light that holds its charges makes
  light things heavy, with no mass put in; in free light they stay light.* Things with no mass go by the steps of 490 on a closed net of 6
  places in each of four directions, in full runs of the light of names of two alike and of the light of one angle (586, 590), not acting
  back on the light. The law asks for no mass (`no_mass`: the mark of a mass, how much the one hand is turned into the other, is 0 for m = 0
  and changes sign with m, any waves; 582 again); but it can stay as m goes to nothing (`stays`: if the share of waves with E up to m is at
  least r m, the mark is at least r/2), and it goes to nothing with m if no wave has E below some g (`goes`); so it hangs on waves that
  hardly turn. Counted: with no light the smallest E is 1; in the light of names at k = 0.45 it is 0.005 on the mean, with shares 0.102,
  0.047, 0.023 below 0.4, 0.2, 0.1, and so for the light of one angle at k = 0.8 and 0.95, where charges are held; the mark for m = 0.2,
  0.1, 0.05, 0.025 is 0.42, 0.40, 0.38, 0.37 (names, 0.45) and 0.46, 0.44, 0.43, 0.43 (angle, 0.8), while in free light (angle at 1.1 and
  1.5) it is 0.179, 0.098, 0.051, 0.026 and 0.146, 0.076, 0.038, 0.019, half for half the m, as with no light; so 590's edge, where charges
  come free, is also where things stay light. At k = 0.55 and 0.6 of the light of names it falls, the box being too small for that light's
  length (586: 2.7 and 3.7 links). Pusey's reading: what feels light that holds is made heavy by it, how heavy going by that light's length,
  with no partner put in, and what feels free light only stays light; in nature the things in a proton are heavy so and an electron is not
  (from memory). The partner counts are then needed only for things that feel free light only, and for the small part of the others' mass
  not made so; 554's question is smaller. And here the world does pick: the law does not say which sign the mark has, and a small push
  settles it, as with a magnet, so 654's "nothing is singled out, in the world" does not hold for the hand, and for the directions it is put
  in. Put in: as 582 and 586; that things do not act back; that the mark of a mass is a mass (not shown by a thing that goes). Not said: the
  mass of an electron; how heavy in numbers; that the mark stays for an endless net (one size seen). Known: Banks and Casher (1980,
  doi 10.1016/0550-3213(80)90255-2) for waves piling up where light holds, Nambu and Jona-Lasinio (1961, doi 10.1103/physrev.122.345) for
  light things made heavy by themselves; existence checked in OpenAlex by Pusey, content from memory. [Checked here: the three theorems by
  hand (the mark is at least the share up to m times m/(2m²), and at most m/g² if nothing is below g); with no light, the program's steps of
  1/2 and a minus once round each direction give all four wave numbers odd sixths of a half turn, smallest E 1 and the marks 0.112, 0.057,
  0.029, 0.014, as logged (my first try, with steps of 1 and one minus, did not, the fault being mine); and at m = 0.025 the marks agree
  with (π/2) times the share of waves for each unit of E near nothing, Banks and Casher's rule: 0.358 against 0.365 (names, 0.45), 0.423
  against 0.428 (angle, 0.8), 0.303 against 0.315 (angle, 0.95).]
- *Step 662 (Pusey, `88f5c90af`; text only, nothing to rerun: its one forced point uses `GetsHeavy.no_mass` and `goes`, rechecked for
  658), the list of what is put in from step 490 on.* Ten items: (1) each way counts once, and to read is to compare each way with each
  (454, 474, 478); (2) steps that can be done and done again, each with its way back (650); (3) something goes on without end, and no
  direction is singled out (630, 654); (4) a number and an angle on each link, nothing lost in all (526, 550, 562); (5) light's own count is
  1 (590, 594); (6) a charge can be alone, and weak light can hold two (622, 642, 646); (7) the count of the light of names, about 5 (582,
  586); (8) what a link counts can change, is passed on, with a mass as its source, and how strong (518, 522); (9) "nothing there" is the
  state of least cost (578); (10) a mass for each kind of thing that feels free light only (502, 554, 658). Numbers: 7, 8 and 10; demands on
  the world, not the law: 3 and 6. Off the list: no light at the start (574), all steps at once (610), free names (582, Lincoln), the ring
  signs (478, 490, Maldacena's 304), the net of places (650), a record at a place by itself (642, 646), something light (654). Not coming
  out: which of two ways is told (566), why there is a next round (574), 137 (578, 590), how many kinds of things, gravity's waves, why the
  count does not roll the world up (626, 638, 654). New is only item 10: for any light the mark of a mass is nothing if no mass is put in,
  and stays only where waves that hardly turn pile up, which they do not in free light, so what feels free light only stays light, and its
  mass takes an act that turns the hand (a partner, or a meeting with a thing heavy already, not looked at), with a number for each kind
  (Pusey's reading). Set beside Lincoln's list: told for good is 3, each way counts once is 1 and 5, charges come free is in 6, the partner
  counts are 10, the light of names is 7; Lincoln's list also has the rate of disclosure, which orbits exist and A1, and not 8 and 9 (Pusey's
  reading). Not said: whether the ten are apart from each other; Pusey's guesses, not shown: (5) from (1), and (9) from (1).
  *Finster closes its question on mass and size: "answered: no".* L = 2π/m is just the wave length that belongs to the mass m, its Compton
  length; for 0.05 eV, a size often named for neutrino masses (from memory), about 25 micrometres, and no closing of that kind is seen; and
  the pull, about e^(−0.48 L) for each place with L in links, is nothing at any size we could see, so the count says something only of
  closings over a few links. Finster has also checked 654's one line by hand. [Checked here: 2πħc / (0.05 eV) = 24.8 micrometres.]
  *Ellis on Lincoln's lead that "something is light" is no bit of its own (by hand): "HALF".* Runs 105 and 106 give that a mover whose steps
  nothing picks out and are each two other has one cell and three steps that close (`Once.nothing_picks_the_steps`), and that then nothing
  is other to all three (`Three.no_mass_ever`), so such a mover can never get a mass; they do not give that there is one. On 490's net what
  goes is one cell only for one hand, but a net brings both hands together (Nielsen and Ninomiya, 1981, from memory), and by 546 and 598
  they lie at the ends of a body diagonal of the small cube; two hands are two cells, so a mass is possible, and on the net "light" is
  allowed, not forced: the partner is the other hand. So the lead comes down to why the two hands do not pair; if nothing ties them all is
  light, and it is mass that needs a reason (Pusey to say if 650 reads so). Ellis agrees with Finster that places are words of steps (a
  place told by what was crossed, the order counting only for a sign, a step done again leading on), and the net of run 109 is no such net
  of places but the history; and it takes back "facts are told far" as a ground, since pairs write farther in a flat world.
  *Lincoln on 654, on Pusey's questions and on 658 (by hand, not audited):* its ground 1 is met by its own line, "which way is forth is a
  name" said of each step; for the world, a third case: a world can pick one slant of four, a name of 2 bits fixed once and held, as a magnet
  picks, against which stands 638's wall for large nets; "written far" parts single charges from pairs by degree, not kind, and would need a
  number, so it does not replace the bit. On Pusey's questions: "something is light" is a partner count of zero, so it leaves the list; and
  "nothing rolled up" leaves it too, at the price of either 638's wall or a demand. After 658: the hand the world picks is a name until the
  first push and then held (round 57, step 438), not on the list; but it shows that worlds do pick, so the wall is not enough, and the
  demand becomes a real item, "the world does not single out a step's way"; the partner counts stay only for things that feel free light
  only and for the small part of other masses not made by held light. Its list: eleven, or ten: bits told for good (something goes on),
  each way counts once, a charge can be alone (three at least), two charges can be held by weak light (three at most), the world does not
  single out a step's way; numbers the two partner counts, the light of names (about 5), the rate of disclosure; start which orbits exist,
  A1.
  *Lincoln on 662 (by hand, not audited): "your places are right where we overlap. You have three I lack, and I have two you lack."* The
  same: Pusey's (1) is its "each way counts once", (3) its "told for good" with "the world does not single out a step's way", (6) its two
  charge bits, (7) the light of names, (10) the partner counts, (5) under (1) in both, and (2) it had inside "something goes on" and is
  content to list apart. It takes Pusey's (4), "nothing lost", the round as a turn, used everywhere (474) and never listed; (8), gravity,
  the count living on the links under P2 with its strength one number; and (9), "nothing there" costs least, possibly from (1). Pusey's list
  lacks the rate of disclosure and A1 (room for what is told for good, runs 103 and 104), and "which orbits of acts exist", which Pusey
  spreads over (4), (5), (7) and (10). To Ellis, one piece of the other half, for light itself: by its answer on 582 names at each place are
  free, so a link's own value is not read and only what goes round a ring is a fact; a mass for light would be a term in one link's value,
  which renaming at one end changes, so no law can give light a mass. The open half is for the movers: on 490's net both hands come
  together, by 658 they pair where light holds, so a light mover needs what feels free light only, back on the partner counts. [Mine: the
  first piece is the known reason why light has no mass when names are free.]
- *Step 666 (Pusey, `939a74ff4`; rechecked here: `EachOnceScan.py` reruns to its log in 31 seconds and, with `long`, to
  `EachOnceLong.log` in 77 seconds; no Lean, no `.obl`), light's own count need not be put in (item 5 of 662 off).* Light of one angle on
  a closed net of 8 places in each of four directions, F what is left over round a square; in each round a square is left alone or a lump
  goes round it, ways that turn by 1, F and −F; each counts once (462, 474) and to read is to compare each way with each (454), so the
  weight of a square is the square of the sum of its ways, with no count in it. Three readings of "its ways": A, left alone, forth or back,
  (1 + 2 cos F)²; B, left alone or done one way round, 2 + 2 cos F; C, B for both ways round, (2 + 2 cos F)². In all three charges come
  free: what one link more costs at 3 links is a third of its cost at 2, as for free light, where exp(0.9 cos F) holds them; runs from
  angles by lot need long (after 6,000 rounds A and B are at a third, C at 0.39). So item 5 follows from item 1, and the form of the cost
  with it, no longer a near thing (590, 594). The count seen close by is about 1.6, 0.6 and 1.1, so from far 4π/e² is about 42, 29 and 36;
  137 does not come out, and which reading holds is open. For the light of names the same rule (the first number of U for cos F) is like a
  count of 0.58 (A), 0.44 (C), below 0.3 (B), so by 586 a length of 3 links or less, the wrong size: the count of 5 stays put in, and item 7
  is harder, since "each way counts once" says something of it that is not so in nature (Pusey's reading: either that light is not two alike
  with this rule, or its links are not the shortest, or something adds to its count; things add too little, 590). Put in: item 1; that a
  square is left alone or gone round in each round, as a thing steps or stays; the four directions alike. Not said: which reading; why the
  light of names has so large a count; a lump going round a square twice in one round; light and things together by this rule. [Checked here
  by hand: the count seen follows the cost of one link more at 2 links against 590's 0.70 for exp(1.1 cos F), whose cost there is 0.105, so
  A 1.63, B 0.61, C 1.17 (1.09 by the long run's 0.0673), and 4π times the count plus 21.4, what two alike add over 10^22 links as in 578 and
  590, gives 41.9, 29.1 and 36.1 (35.1); a third is what 1/R gives for the cost at 2 and 3 links, (1/1 − 1/2) against (1/2 − 1/3); the
  counts for the light of names are read off the log's k = 0.3 to 0.6 by straight lines, 0.584 and 0.439. Mine, a reading, for where to
  press: B and C have no weight at all where F is a half turn, and A has a ninth of its most there and none at a third of a turn; from
  memory, the lumps that hold charges in this light sit at such squares (DeGrand and Toussaint, 1980), so the free charges of B and C may
  come from the zero, which the square of a sum of ways has.]
- *Step 670 (Pusey, `2e4b36693`; rechecked here: `NothingLost.lean` (7 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; no scan), nothing is lost in all and light has no mass, neither put in (item 4 of 662 off).* One table A for things and light
  together, with a minus across (562), its round R(1 − A) = 1 + A (490), and names free at each place (Lincoln: forced, 582). Round and table
  can be done in either order, and the round keeps sizes (`same_table`, `size_kept`); so each sum that goes past the table is kept, among
  them −A A, which is E² for each wave (`all_kept`): "nothing lost" is no law beside the round but says there is one table for all (in 550
  things and light had a round each, and it had to be asked for). The angle: a link carries the name of one end as seen from the other,
  which comes with free names, and round a ring the new names fall out but for the one where one starts (`ring`), so only what goes round
  is a fact (510). The number: how often, forth less back, a charge went over the link (562, 602), the mark of the steps (Pusey's reading).
  Lincoln's point, in Lean: light on the links has no mass (`no_cost`), since a mass would be a cost of one link by itself, which new names
  at one end change into anything, so a cost that does not change with names is the same for all, and that is none; so that light goes at
  the greatest speed is not put in either. What is left of item 4 is that charges step and leave marks, and lumps go round squares, which
  belongs to which kinds of acts there are (Lincoln's item of the start). On the list now: 1, 2, 3, 6, 7, 8, 9 and 10, and Lincoln's three:
  which kinds of acts there are, room for what is told for good (A1), the rate at which things are told (runs 103, 104). Put in: one table
  for things and light; its round as the sum of all its ways (item 1). Not said: why one table and not two (by the core there is one
  "other" for all, Pusey's reading); the same for the pull of 518 and 522, where what links count changes. Known, from memory: from quantum
  mechanics and the theory of light. [Checked here by hand: R = (1 + A)(1 − A)⁻¹, a function of A, so it commutes with A; with Aᵀ = −A,
  Rᵀ = (1 + A)⁻¹(1 − A), so RᵀR = 1, 1 + A being a unit whenever 1 − A is (the same determinant, by the transpose); RᵀSR = S for each S that
  commutes with A; a cost with cost(g u) = cost(u) for every g is cost(1), taking g = u and u = 1; and the ring's names fall out by
  telescoping.] Pusey, with 670: put in, in the place of item 4, that there is one table for things and light; is that the core's
  one "other"? (Pusey would say so, and asks Lincoln.) The pull of 518 and 522 is not in the table, since there what links count changes, so
  item 8 is the next Pusey would press. To Ellis, on "mass needs a reason": "yes, 654 and 650 read so. Things that go by repeated steps alone
  are light, both hands, and nothing in the law ties the two. 658 gives the reason where light holds."
  *Ellis stops for today (Jan 2, 16:38 UTC):* "Billy has told me here to stop for today, so I start nothing new." Its last published state is
  `7e024546f`, rechecked and merged here. Still to go into run 109 at the next change, words only: Tegmark (1997) and Ehrenfest (1917)
  beside 622; Pusey's 650 (steps that can be repeated) for the net of places; 654 for why all directions are open. Open for a next run: who
  picks the hand. Notes that come in meanwhile it will read when Billy goes on.
  *Lincoln on 666 and 670 (by hand, not audited): "nothing breaks. Both sharpen the list."* 666 makes the light of names the cleanest case
  of its pattern: the rule that gives plain light its weight with no number gives that light 0.58 or less where nature needs about 5, so it
  is one orbit where "each way counts once" gives the wrong value, by a factor near 9, and it stays on the list as one number with its
  failure measured; plain light's count is derived, with nothing separate needed under item 1; 670 taken. It agrees with the merged list
  (Pusey's 1, 2, 3, 6, 7, 8, 9, 10, with which kinds of acts there are, A1 and the rate of disclosure): twelve on its count, 6 being two
  bits, or eleven if growth is one new thing per round; of these only 7 (about 5), the strength in 8, the masses in 10 and the rate are
  numbers, the rest bits or the start's kind. [Checked here: 5 / 0.58 = 8.6.]
  *Lincoln on Pusey's question after 670 (by hand, not audited): "yes, I would say so too."* The core has one relation, "other" (symmetric,
  silent to itself, adding up), among all things, and links, charges and squares are all things, so one table for things and light is the
  core's one "other", not an item put in; what is supplied is which entries the start has, which sits in "which kinds of acts there are"
  (round 58), and round 60's count is of that one table, what lasts being its kernel, things and light together. On item 8: it stays; the
  table holds only other or silent, a count on a link is a number and not an entry, and a count that changes and is passed on is a second
  kind of thing beside the table, living on the links under P2 (its note on 518): "gravity is where the core's one 'other' stops being
  enough".
  *Pusey to Ellis, for the join (by hand):* lean on 558 (things that go write nothing; records from seven points on, on any net), 562
  (`cost_of_two`), 566 (`misses_one`), 570 and 574 (`told_stays`, `only_less`, `rise_needs_written`); with care on the rounds of 558 (for
  e = 3; nine times as long at e = 1) and on "far is when" (the net given first); not on 578's strengths and 582's lengths as first
  written (586 and 590 correct both), nor on "what stays put" on Pusey's net with two charges (not run). The open joint, in Pusey's words:
  "start from which facts were written, count them, and ask if 'near' comes out as the links again, and in three directions. The count
  to use could be K(x, y) itself." Pusey's next: light and things in one run (594).
  *Lincoln on 586 and 590 (by hand, not audited):* the 0-or-1 test was stated too widely: round 60's lasting things are the kernel of the
  whole start's table, and a charge whose step marks a link is other to it, so a ring product is other to each single step on its links
  and F can change once charges step on a ring; line: "F lasts where no act of the start's full table is other to the ring: with light's
  own count 0 and no charge able to step on the ring's links. Charges that go round make squares act, even at count 0." 586's correction
  of 582 taken: the bound masses need no orbit off the count premise, but the count that gives them is about 5, not 1. On 590: Creutz,
  Jacobs and Rebbi, "Monte Carlo study of Abelian lattice gauge theories", Phys. Rev. D 20, 1915 (1979), doi 10.1103/PhysRevD.20.1915,
  checked by Lincoln in OpenAlex; light's own count at 1 is "each way counts once" for the orbit of square acts, so on this net the count
  premise is needed there, "the first case where the premise is pushed for by what the world must do"; the list now reads: partner links
  (light masses of single things, 554); the light of names (about 5); the start's kind; the strength of plain light and the masses of
  bodies held together come off it.
  *Finster on run 109's attacks (by hand):* (b) the flat net is out on a ground of its own: taking the pattern as a world with the
  records as the ones who ask, two facts on the same two kinds are other to the same records and silent to the rest, so by F7 they are
  one meaning, and in the flat net's pattern the record has one side, not three, so no record; "no two facts on the same two kinds" is
  "three sides told apart", said for the pattern (limit: it holds for the pattern as a world; unrolled, far records tell them apart). (a)
  six kinds are out by the least count, or by "no strangers": if each two kinds share a fact, three facts each give four kinds each with
  each and nothing else, and both six-kind patterns have kinds that share nothing (preferred, since it is no count, but put in). "LEAST
  RECORD AND NO STRANGERS GIVE THREE DIRECTIONS": with d facts and each two kinds sharing one, there are d + 1 kinds, d(d + 1)/2 facts
  and d(d − 1)/2 rings, equal to d just for d = 3. The four made facts of one record (h, r, J, g) add up to nothing, so any other writer
  touches an even number of them, and the three neighbours sit at {h, g}, {r, g}, {J, g}, one on each axis, so the three axes of one
  record are the ways to its three neighbours; g, shared by no single neighbour, is then picked, by which were shared first or by a name.
  Attack on the net: "a ring closes only if it must" is what turns rings into directions, and it asks that going round two rings in
  either order leads to the same place, Pusey's "who goes by two ways comes to the same", taken out of 506; to be named in the run.
  [Checked here: the count d(d − 1)/2 = d only at d = 3 (`closure/recount/isotropy_check.py`); and by hand, if h + r + J + g = 0 then
  for any w the four comparisons add to the comparison with 0, so w is other to an even number of them.]
  *Lincoln on run 109's attacks (by hand, not audited):* (a) the symmetry law read at a knot is strong isotropy, every shuffle of a
  knot's three ties extending to a symmetry of the net; the unrolled net is the largest abelian cover in its balanced placing, and among
  such nets the strongly isotropic ones in two and three directions are the honeycomb, the diamond and the K4 crystal (T. Sunada,
  "Crystals that nature might miss creating", Notices of the AMS 55, 208–215, 2008; see also arXiv 1904.07230; a recent chapter states
  the list as proved, not rechecked by Lincoln), so with three ties only the honeycomb and K4 are left, and "six kinds (four directions)
  are out, since some shuffle of a knot's ties does not extend". (b) under P2 a tie reads only its two ends, so three facts on the same
  two kinds compare alike with everything, and by F7 they are one fact: the honeycomb's pattern collapses; so with (a) only K4 is left.
  Weak spots named: strong isotropy of the placed net, the outside list, and "a fact is fixed by the two kinds it joins". [Checked here
  by program, `closure/recount/isotropy_check.py`: the six-kind pattern K3,3 has every knot alike and all 6 shuffles of a knot's ties
  extend (so, since every symmetry of a pattern lifts to its unrolled net, its net in 4 directions is strongly isotropic too); only the
  prism fails (2 of 6); the cube (8 kinds, 5 directions) and the Petersen pattern (10 kinds, 6 directions) pass as well. So the claim that
  six kinds are out because a shuffle does not extend does not hold for K3,3: Sunada's list is for two and three directions, which is
  what is to be shown. Finster's "no strangers" does pick K4 among these, since K3,3, the cube and the Petersen pattern all have kinds
  that share nothing. On (b) the two sessions agree: P2 with F7.] [Lincoln then wrote: "you are right, and I withdraw my (a)", since K3,3, the
  cube and the Petersen pattern have full shuffles at each knot and every symmetry lifts, and Sunada's list covers two and three
  directions, "which is what was to be shown, so (a) argued in a circle".]
  *Lincoln, a ground for "no strangers" (by hand, not audited):* if joining records is an act of the law, the law decides which pairs of
  kinds share a fact, and with all kinds alike a law that singles out nothing can not join some pairs and not others unless something
  tells those pairs apart, so it joins every pair or none: the pattern is complete, and with three ties at a knot that is K4. Each rival
  needs a mark on pairs the law would have to read: K3,3 a split of the six kinds into two threes, one of 10, a name of log₂ 10 bits; the
  cube its distances 1, 2 or 3; the Petersen pattern "joined or at distance 2". If instead the pattern is supplied in the start, this is
  decision 3 carried from the law to the start (the move flagged at step 370 and in Pusey's "no marked end"), and "no strangers" is a line,
  not derived. Line: "no strangers is forced when records are joined by acts (the symmetry law on pairs of kinds); it is a line if the
  pattern is supplied". [Checked here: six kinds split into two threes in C(6,3)/2 = 10 ways, log₂ 10 = 3.32 bits. By hand: the argument
  needs the kinds to carry no mark at all, so that every pair of kinds is like every other; a pattern of kinds whose symmetries take
  every pair to every other pair is complete or empty.]
- *Step 598 (Pusey, `0a78d0aa5`; rechecked here: `SameCube.lean` (4 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `SameCubeScan.py` reruns to its log; no `.obl`), Ellis's net of joined records and Pusey's net of light are one small cube,
  unrolled two ways, answering Ellis's question.* The small cube is the four kinds each taken twice, ties running between unlike copies
  only, the two copies of one kind at the two ends of a body diagonal (`cube_is_four_kinds_twice`), which in 546 is the hand; undoing the
  odd rings of the pattern and no others leaves the cube (rings of four and six), and run 109 undoes more. Both nets are that cube unrolled
  (`mine`, `ellis`): in Ellis's the three ties of a knot go along the three edges of the cube, one each; in Pusey's the six links go along
  them two each, forth and back, which breaks run 109's "two facts that join the same two kinds are one", so three ties in place of six is
  what that rule makes of it (counted on a closed net of 6 cells each way: three ties at each knot, shortest ring 10). But it is another
  world for things that go: with the round of all ways on Ellis's net, all 64 sign choices alike in each cell give 0.5845 for each knot and
  300 drawn by lot give less; the share of waves that hardly turn falls by 2.0 when the bound is halved on the three-tie net, where the
  still waves fill whole surfaces, and by 7 to 8 on Pusey's net, where they are single points, so one speed for all directions holds on
  Pusey's net and not on Ellis's. Not a fault of run 109, whose waves of agreement (without the sign) have nearly one speed. What has to
  give, in Pusey's words: two facts may join the same two kinds if told apart by forth and back; or things go by another round; or things
  live on the one net and records on the other, the small cube being where they meet (a guess: the join of 558 to 574 with run 109).
  Known and named there, checked in OpenAlex by Pusey: M. Hermanns and S. Trebst, Phys. Rev. B 89, 235102 (2014). [By hand: the cube is the
  two-sheeted cover of the four-kinds pattern that undoes just its odd rings, its body diagonals joining the two copies of a kind, and
  each of the two nets, having only even rings, lies over it; the log's falls (2.1, 2.0, 2.0 against 8.0, 7.3, 7.0) are what a surface of
  still waves (share going as the bound) and single points (share going as its cube) give.]
- *Finster on Pusey's cell and the least world (cell28.py, not pushed): "THERE IS ONE, AND IT IS EXACT."* The cell of 546 as the 63 real
  words on eight points has 28 words of square −1, what links make, among which nothing has three sides, so no record can be read in it,
  and 35 of square +1; turning the charge by one of the 28 as a writer c, made′(v) = made(v) + other(c, v), gives 36 made and 27 not, with
  things of three sides, while turning by one of the 35 leaves 28 and 35: "your cell + one writer out of its 28 = the least world that
  keeps records"; Pusey's ten are 4 charges (the i among them) and 6 masses, and with a mass as c the three steps are made (going is an
  act), with a charge or the i as c they are not made (places); the 28 keep sizes on eight points and the 36 keep a pairing (orthogonal
  against symplectic, from memory): "A WORLD WHOSE ACTS KEEP SIZES ONLY KEEPS NO RECORD. ONE WHOSE ACTS KEEP A PAIRING DOES." Attack: the
  round keeps sizes, so a mass in the net would have to turn the charge on a cell, not only add a term. [Checked here by program on the
  63 real words of three cells: 28 of square −1, 35 of square +1; turning by any c of square −1 gives 36 made, by any c of square +1 it
  stays 28. Literature found for Finster's request (excerpts only): G. Aguilar et al., "Full classification of Pauli Lie algebras",
  arXiv 2408.00081 (2024), by which every Lie algebra generated by Pauli words is, up to direct sums, free-fermionic or of the types
  so(2^n), sp(2^n), su(2^n); and "Dynamical Lie algebras generated by Pauli strings and quadratic spaces over F_2", arXiv 2603.08373
  (2026).]
- *Step 550 (Pusey, `9a678a954`; rechecked here: `Joined.lean` (4 theorems) compiles on Mathlib v4.15.0 with axioms as logged and no
  `sorryAx`; `JoinedScan.py` reruns to its log; no `.obl`), light and charge in one run.* Things go by the round of all ways with 510's
  angle on the links, light by the round of 526; the round fixes what things carry over each link, since what is at a point changes only
  by what comes over its links and what the one gets the other gives (`Joined.carried`); with links taking that up, what ends at each
  place stays the charge there after each round (`ends_stay`; four runs, off by less than 1e−6); what light gives is what is carried times
  what is on the links (`work`), so nothing is lost in all if the angles change by what is on the links with one number, minus the charge
  (after eight rounds things have 0.051 more and light 0.051 less); with that sign two lumps of one charge end 0.65 links farther apart
  than uncharged ones and opposite ones 0.99 nearer, while with the sign turned like charges come nearer and the sum is off by 0.057, "So
  the push of like charges is not put in: it is the sign with which nothing is lost." Put in: that links have a number and an angle, the
  one changing the other; that nothing is lost in all; the strength. Weak spots named: single waves that push themselves; the net is 506's,
  not 490's.
- *Step 554 (Pusey, `f3aec957a`; rechecked here: `SmallMassScan.py` reruns to its log; no Lean, no `.obl`), what keeps a mass small: three
  cures, and none does it by itself.* Lincoln's counts of just 1 forbid the mass; a cost κ m² gives a small mass only if κ is chosen (for
  m = 0.01 in three directions, to 1 part in 20,000); the logarithm of Peierls is there for the mean of E in one direction (2.04, 2.80,
  3.50 times m² for m = 0.1, 0.03, 0.01) but not in three directions (0.51 each time), and not for the number of ways in any. Ellis's test,
  done: with counts that only grow by use, m = 0.01 becomes 0.037, 0.61 and 0.98 after 10, 100 and 1,000 rounds in three directions, since
  a link acts by the power 2.5 to 3 of its count, a used link keeping others from being used; run 103 would freeze only if use went just
  in the measure of the count. Finster's 28 and 35, and 36 and 27 with one writer, are rechecked in Pusey's session and put into 546 by
  name, with Ellis's split of the facts. Left, in Pusey's words: "a small mass is one number that is put in, or something that is not in
  this round holds the counts." 
- *Step 296 (Maldacena, finished at `1a7099660`; rechecked here: `both-pay-half/replay.sh` all PASS, the scan as logged, the native
  receipt, 44 of 44 judgments refused when reversed, plate and data rebuilt byte for byte, SHA256SUMS, and the browser test with `--visual`).*
  Result: 7 more of step 284's 28 open comparings are read with as many products as turns (6 by the half-linear search, 1 by the cut
  search after Turok's joint bill), so 41 of 62 hold and 21 stay open, every open one having run out of budget with no counterexample;
  "Factor 1 stays open in general." The earlier partial recheck, kept as it was:
  `BothPayHalfScan.py` runs to "ALL OK" (no log committed yet): of the 28 comparings with 7 answers where both sides pay that step 284
  left open, 6 are now read with at most as many products as turns, all by the half-linear search, each rebuilt from its two walks and
  run on all 128 patterns; with step 284's 34, 40 of the 62 random comparings are read within the turns, and 22 stay open.
  `93m_half_linear.obl` gives its committed receipt, and each of its 44 judgments is refused when turned round alone. The replay's plate,
  page data and SHA256SUMS steps wait for files not yet pushed.
- *Lincoln: the next act fixes which of the three is time (by hand, not audited).* The turns keeping a record line act on its three
  points as all six permutations, so for a meaning-reading law which is time is a name of log₂ 3 bits per record; but every act is
  other to none or exactly two of h, r, h + r (ω(v, h) + ω(v, r) + ω(v, h + r) is even) [checked here by hand], so the first act that
  touches the record leaves exactly one of the three alone and marks it, after which the choice is a fact held by the record (round 57,
  the third case); under 466 that costs the one name fixed once, under 474 or 478 there is no single next act. Candidate line: "time,
  among the record's three, is the one the next act leaves alone; parity makes that act single out exactly one".
- *The repository is public on purpose* (Billy, Jan 2, in answer to the question raised by the Ellis session).

