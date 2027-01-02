# One problem or several? A ledger for the three hard problems

Agent-written by the framework session, Dec 31, 2026 (row B corrected at the Maldacena session's word), at Billy's "keep going, all sessions on the three hard problems". His point 2 asks for the results "simultaneously for the same source, permitted continuations and resource bill, not for subtly different versions of the problem". This page lists the versions now in use, so that the mismatches can be seen. It is my reading of the chain (`CHAIN.md`), the session pages (`related/`) and `STATUS.tsv`. It proves nothing new.

Every earlier choice of Billy's is a hypothesis here (see the banner in `README.md`).

## The three questions for each line of work

- **Source:** what is there at the start.
- **Continuations:** which acts are allowed, and who or what says that one happens next.
- **Bill:** what is counted as cost, if anything.

## The versions in use

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| **A. Bare register** (steps 1–60, 97, 176) | One pair of things that are other (step 1); the start fixes the number of pairs (56) | Turns of pairs that are other (F18); with "all of it", every ready pair, in beats (176) | None | H1 a step happened, H2 compare by profile, H3 only those two (P2), H4 present state only, "all of it", "every run" |
| **B. Worlds** (Maldacena, 184–220) | Any world, of any number of things, that meets 208's list: something is other to something; what two others make goes by the two alone, by a rule that names no way and no number of ways; it is new. F2 and the sum then follow (212, `frame`). The Lean holds for any type of things; only the scans are finite | Makings by two others; for computing, turns by fixed things and by the input (216), and comparings of two things that both carry the input (220). Who says that one happens next: nothing in B; for computing, "all of it" (216) | Two counts: acts, or the register's products (D5). No bound joins them (220) | 204/208's list: "something happens where two are other", "only those two"; 216 also "all of it", and F18's reading of the turn (what is in a's place afterwards is read), not decision 2's other reading; 220 uses none of them (any Frame world) |
| **C. Crowds on a net** (Pusey, 230–270) | Finitely many things at places on a net without end, with ways | Acts at a place (230) or on a link (258); then each goes one link. Order of rows, or chance, or two sets by turns: supplied each time | None; kept amounts (number, sum of ways, turning, a neighbour count in 266) | The order of acts is supplied; turning kept (258) and the count kept (266) are demands of their own |
| **D. Records and reading** (Lincoln, rounds 21–45) | One x and one y, or any finite start | One act at a time, or beats; "the whole" is read by a view | None; what a finite mind can be told | P2, "all of it"; the whole as a view |
| **E. Lengths and cells** (Ellis, runs 1–74) | A net of places with lengths (the added formulation), cubes cut into five cells | Area × gap; cuts by pairs in thirds; one tick for all | Energy of the waves (least energy; the undo rule of run 72 is struck by run 73; the least gap, a hypothesis, lets short waves die out) | The whole added formulation, which is Billy's to keep or not |
| **F. Action** (Finster, its own branch) | A causal fermion system | Its action principle | The action | The causal action itself |

## What does not match

1. **Three different sources.** A starts from one pair. B allows any world. C and E put things on a net with places. A net with places is not yet made from one pair: step 156 counts paths on a supplied net, and step 242 shows one comparison cannot say both what a thing is and where it is. **Step 224 (Maldacena session, on the branch, rechecked here) sharpens this for computing:** on the three things one pair makes, and on pairs alone, every function is a plain question and a constant, so neither bill has anything to charge (`one_pair_free`, `planar_free`). A start that links m pairs (m − 1 links are the least) carries steps 212 to 220 and both bills at once. So row A's source, one pair, can carry none of the computing results; the common source needs a linked start.
2. **Four different answers to "what happens next".** A has every ready pair in beats. C has an order of rows that is supplied, or chance. D has one act at a time or beats. E has one tick for all. This is Billy's point 1 in another form: in each version, whether and when the act happens is put in.
3. **No common bill.** B has two counts that no bound joins, and step 220 says where they part: a comparing of two things that both carry the input. So a common bill has to say how such a comparing is charged; that is where the computation side and the language side must agree. C counts nothing. E counts energy. A counts nothing. A single realization needs one bill. Choosing it is a hypothesis until the math picks it, and B shows that the math does not pick it alone.
4. **The measure.** Step 132 gets equal weight from "no comparison favoured" (one act at a time by even chance). Lincoln's round 42 shows that even chance, one act at a time, stops one of two worlds for good. Step 254 and its successors use chance orders in runs. E's measure (run 74, `related/ELLIS-measure.md`): even is forced where a law has one end and cannot tell the things apart; that holds for things; bodies are of one kind when their tables match; space has its content; the short news goes to one spread that is neither even nor like heat, and its amount stays small only under the least gap. So where equal weight comes from depends on the version.

## What one shared realization has to fix

- **One source:** one start, and how places come from it, or a statement that places are supplied.
- **One rule for the next act:** what record forces it (point 1). Pusey takes this from the acts, Lincoln from the record.
- **One bill:** what is counted (point 2). Maldacena takes this from the computation side, Turok from the language side (one `.obl` model as the common source).
- **One law that gives the measure,** not a chosen distribution (point 3). Finster takes this from the action, Ellis from the lengths.

When each line has given its answer, the table above should collapse to one row. Until then, a result proved in one row is not a result of another.

## First results (marked where they are on the branch and rechecked)

- **Point 1, from the acts (Pusey session, step 274, `checks/Happened.lean`, Mathlib, 7 theorems; on the branch and rechecked here, with `checks/HappenedScan.py` byte for byte).** For a law that can be undone on finitely many states, no reading of the state can tell that an act has happened (`tells_nothing`, `undone_tells_nothing`). It can be told only against a start that is not itself an after (`tells_iff`, a precise form of the known "past hypothesis"). Counting acts needs room (`room`). Where what is made stays, the act is its own record (`kept_counts`). My reading: the two halves of the chain sit on opposite sides of this. The crowds of steps 230 to 266 act on a fixed set of places, so there "it has happened" must be supplied. The bare register keeps what is made (step 56), so there the evidence of an act is the new thing, and what is open is only what forces the next one.
- **Point 1, from the record (Lincoln session, not yet audited, not saved here).** Evidence, and rules that can be found wrong, do not force a next act; one line must be put in. In that session's words for the three kinds: "has happened: can be found right. Goes on: neither. In step: can be found wrong." (The known split is "safety" and "liveness": Lamport 1977, Alpern and Schneider 1985. The rest of that round waits for its audit.)
- **Point 1, the motion side again (Pusey session, step 274, `checks/OneBit.lean`, Mathlib, now 6 theorems; on the branch and rechecked here).** With local waiting only (a part acts next only when those it waits for have done as many acts; step 238), a part that stops lets one d steps away do at most d more acts (`stop_spreads`), and on a net that hangs together either every part goes on or every part stops (`all_or_none`). A part that lags is seen by its neighbours' acts (`lag_is_seen`). So there are not many open lines, one for each act, but one for the whole net: "it goes on". The waiting is supplied (step 238), but it can be found wrong. It needs no memory that grows: two neighbours are never more than one act apart, so remainders by three tell who is ahead, level or behind (`three_marks`); even and odd do not (`two_do_not`).
- **The three ways, as both sessions now state them (Lincoln's, with Pusey's third):** (i) one line that cannot be found wrong for each two others, keeping "only those two"; (ii) a beat that all share, with one line, "there is a next beat" (step 176 says a shared beat is not given); (iii) local waiting, which can be found wrong, needs three marks at each part, and one line for the whole net, "it goes on", but gives up "only those two". Which to take is Billy's to say.
- **My reading of point 1 so far:** a next act is not forced by evidence. What has to be put in is one line that cannot be found wrong. How many such lines, and whether "only those two" survives, depends on what else is put in, and that is being audited. This is for Billy to weigh.
- **Point 2, from the language (Turok session, `Common_1_Source.obl`, one model, one bill; run here on `obelisk-lang`: hash `1978ec2f…` as sent, 25 judgments, all satisfied, each flip refused; on the branch since commit f1a0e818c, merged here, generator rerun byte for byte).** Source: dimension 2, start (1,0); continuations: two acts, each idle or a turn by (0,1), (1,0), (1,1); bill: acts that moved the state. The 16 chosen two-act histories leave 9 traces of what happened. Memory, recovery and cost all fit on the 9 (corrected by that session: end state plus the last act that moved recovers the middle state). The choices add only what no result sees and no record of what happened can recover: a chosen turn that does not cross "exists without happening" and leaves no trace. One end state is reached at bill 1 and at bill 2, so the bill belongs to the path; the extra unit comes from comparing the two acts with each other on a state that carries the input (B(x1, q2) = B(x0, q2) + B(q1, q2) = 0 + 1), which is where step 220 says acts and products part. **Corrected by the Maldacena session:** same end at two bills is F13 and step 95 (`CostUnseen`); the split is where a product is born (with the acts chosen by an input s1, s2, the end read against a is 1 + s1·s2, step 216 in its smallest form). But step 220's parting of acts and products cannot show in dimension 2 (rank 2 holds at most one product): the common model needs dimension 4 and a judgment that compares two states that both carry the input. And since no probe reads the bill, a common bill has to be kept in a record: there point 2 meets point 1. Pushed on Billy's "Push all five" to that session.
  - *Attack by the Pusey session, checked here:* the 9 traces count which of the two act slots each move fell in. If only what moved is recorded, in its order, the 16 histories leave 7. An act that moves nothing leaves no trace, so to tell the slots apart a clock is put in. On `tells_nothing`, 7 is the count of what happened. The Turok session agrees. `Common_7_Order.obl` (run here: hash `2098931c…`, 12 judgments, all satisfied, each flip refused; on the branch since commit 79e49b033, generator rerun byte for byte): the order-only record fixes the end and the bill, but not the slot of a move or the state between the slots. The slot record fixes both, and fixes the order record too, so the clock adds only "when".
- **Point 2, dimension 4 (Turok session, `Common_2_Dim4.obl`; run here: hash `02e6a135…`, 30 judgments, all satisfied, each flip refused; on the branch since commit f1a0e818c).** After the Maldacena session's note. Two pairs silent to each other, start (0,1,0,1), an input p1, p2, q1, q2 chooses four acts, bill = acts that moved. The second act of each pair moves exactly when the first did: one product each. Compared with the start, which carries no input, the end reads p1 + p2, no product. Compared with the middle state, which carries the input, the end reads p1·q1 + p2·q2: two products in one comparing, which neither product alone fixes. **Corrected by the Maldacena session:** this is step 216's paid step twice plus a reading, not yet step 220's parting, since the acts that moved already carry the products. The clean parting in the same frame: two starts x0 = e2 + e4 and y0 = e1 + e3, x0 turned by a1, a2 as p1, p2 choose, y0 by b1, b2 as q1, q2 choose; every chosen act moves, so the bill is p1 + p2 + q1 + q2 with no product, and one comparing B(x, y) = p1q1 + p2q2 reads two (checked here for all 16 inputs). The recipe for one model: a linked start (step 224), this two-start comparing, a shared direction for F13, and a per-act record for the bill. The bill's parity is the sum of the two comparings. Its limit, as that session says: in this family the end fixes the bill, so the same-end, two-bills case of F13 does not occur. One model that shows both is still to be built.
- **Point 2, both at once (Turok session, `Common_3_Both.obl`; run here: hash `b4031cd3…`, 24 judgments, all satisfied, each flip refused; on the branch since commit f1a0e818c).** Common_2 plus a fifth act c1 = a1 + b1, which shares a direction. Now F13 occurs (6 end states have two bills), and the comparing against the middle reads three products. **But the two comparings no longer fix the bill:** its parity is off from B(x0, end) + B(mid, end) by exactly r(1 + p1). The comparing reads whether c1 would cross the middle state; the bill reads whether c1 did cross when it acted. That session's proposed repair: compare each act against the state just before it. **My reading:** that repair is the record of each act, so the bill is fixed only by a record of the acts one by one, never by comparings of states. That is where point 2 meets point 1, as the Maldacena session said.
- **Point 2, the repair (Turok session, `Common_4_Repair.obl`; run here: hash `d3dc1760…`, 18 judgments, all satisfied, each flip refused; on the branch since commit f1a0e818c).** Same cases as Common_3. With cross_k = B(state just before act k, act k): each act moves exactly when it is chosen and it crosses that state; the per-act record of moves fixes the bill, and its parity is the sum of chosen × cross. The crossings alone do not fix it (the choices are needed), and no comparing of states does. So in one model with one bill, the bill is a record of what each act did when it acted.
- **Point 1, the general answer (Lincoln session, round 46, audited; on the branch and rechecked here: `Happen.lean`, `Two.lean`, `Audit46.lean`, 61 theorems).** What has happened is shown by the made thing: exactly the acts that went into it (`what_a_thing_tells`). That a next act happens is forced by no evidence and by no rules that would be found wrong if they were wrong, not even all together; a world that stops breaks none of them (`may_stop`, `no_evidence_forces_a_next`). They can say which act is next, not that there is one (`Audit46.half_done`). So one line has to be put in that would never be found wrong. "It goes on" is the least said so far. Beside it stands a rule on what may not wait (`Two.any_one_can_wait`), one of four: each two make sooner or later (not testable); a shared beat; in step (reads others' acts); each thing in its own step (new: testable, never stuck, no beat, reads no act of others, gives up H4). None is the weakest (`Audit46.no_weakest`), so which one is a choice.
  - *After the Pusey session tried to break it (Lincoln agrees):* the result rests only on this, that the world which stops at h is a world; to deny that is to put in that it goes on. On the fourth rule: it reads no act of others (`Audit46.own`), but it waits for them: what a thing must meet first has to be made, and an act that fails stops all (counts by program, `checks/lincoln/dry.py`, rerun here: one act left out stops everything after 3, 49 or 77 acts, in any order (Lincoln session: on paper, one more act done never forbids another, so every run ends at the same set; by program, 200 random orders, one end each), no maker deeper than 3). By the same test as "in step", it also gives up "only those two", unless what a thing has met counts as part of the thing. So the four stand as: (a) keeps "only those two", can never be found wrong, one line for each two; (b) keeps it, with a supplied beat; (c) and (d) can be found wrong, need no beat, and give it up. In (a) and (b) an act that fails leaves the rest going; in (c) and (d) it stops the world. For the crowds of steps 230 to 270, only (b) and (c) apply, since nothing there is made and nothing has a depth (the Pusey session). Open next: is a thing's own past part of the thing?
  - *What a fixed tie order puts in* (Lincoln session, for the Pusey session's step 278; by program and known theorems, not audited; `checks/lincoln/tie.py`, `checks/lincoln/kinds.py`, rerun here against their logs): for that acts happen, nothing beyond waiting, and the tie order must have no loop or some parts never act. For what comes out, only where tied acts do not commute (two silent turns commute by F18). How much is put in: write the tie order as an arrow on each link; a part acts when all its arrows point away, then they turn round. Orders that acts carry into one another are one law. What is left is one number for each loop of the net (arrows one way round less the other), which no act changes: one kind on a row or star, n − 1 on a ring of n, 6 on four that all touch, 9 on two rings of four side by side; on 678 nets the loops tell the kinds with no exception. So in step 238 "which begins" is a name. ~~In step 262 what is put in is one yes or no, the hand.~~ *Withdrawn by the Lincoln session after the Pusey session ran the test on 262's real net:* the going is a fourth part that touches all three rows, so the six orders are six kinds, and no act carries one into another; the two hands come from turning the net by 60 degrees, not from acts. The Pusey session counts 384 laws there, 14 up to turns and mirrors (reported, not checked here). On a closed string (step 270) of n beads there are n − 1 kinds; the number is how many links go round one way less the other, and any split holds (the Pusey session, reported). Known before: Pretzel 1986; Develin, Macauley and Reiner 2015 (toric partial orders).
- **Point 1 in the same model (Turok session, `Common_5_Next.obl`; run here: hash `bfdcf594…`, 12 judgments, all satisfied, each flip refused; on the branch since commit f1a0e818c).** With the next act c1 and the past record (choices, crossings and moves of the four earlier acts): the past fixes whether the next act can happen, its crossing, but never whether it does. What forces it is exactly the crossing and the choice: with no crossing nothing happens, and with a crossing it happens just when chosen. Afterwards no record of what happened fixes the choice. The same holds one act earlier. **My reading:** in the one model, the past forces "can", and only the choice gives "does"; the choice is in no record. That is Lincoln's and Pusey's point-1 result inside the shared model: what is open is exactly the line that says the act is done.
- **One model for points 2 and 1 (Turok session, `Common_6_Shared.obl`; run here: hash `34bfa532…`, 29 judgments, all satisfied, each flip refused; on the branch since commit 79e49b033, generator rerun byte for byte).** The Maldacena session's recipe in one model: two linked starts (x0 = e2 + e4, y0 = e1 + e3), free acts chosen by p1, p2, q1, q2, an act along a used direction (b1) and one along a shared direction (c1 = a1 + b1). Every chosen free act moves, so its moved bit is a choice, not a product. With free acts only, the bill is p1 + p2 + q1 + q2 and one comparing B(x, y) = p1q1 + p2q2 reads two products (step 220's parting). The same end is reached at two bills, and no comparing fixes the bill (F13); the per-act record does. The past fixes whether c1 can happen, never whether it does.

## Primitive closure audit (Jan 1)

The framework lane of the joint handoff (`new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at `20f037ea1`; this branch's checkpoint `ff000d232`). Full text: `closure/PRIMITIVE-CLOSURE-AUDIT.md`; interactive page `closure/ATLAS.html`; plate `closure/PLATE-cross.svg`; replay `closure/replay.sh`.
- **The handoff's cross-comparison discriminator, checked here** (`closure/cross_sign.py`, exact): for two contacts, U V = + V U just for M all zero, U V = − V U just for M all one, no scalar relation for the 14 mixed. In the algebra of the four parents alone the commutator is central for M = 6 and 9 as well (it is ±x y z w), so "all 14 mixed give noncommuting conjugations" needs the nondegenerate ambient that the handoff names. The signless register turns commute for 8 of the 16 matrices (0, 3, 5, 6, 9, 10, 12, 15).
- **New, this lane:** for pairwise disjoint contacts with constant cross blocks, the relative sign of two orders of one multiset of calls is (−1)^(sum of c(a, b) over the pairs whose order differs): a function of the order-only record (Common_7) and of ordinary cross comparisons of retained parents (`checks/ClosureSign.lean`: `const_cross`, `swap_adj`; 20,006 word pairs in `cross_sign.py`). The turn record does not carry it (`register_blind`; native `closure/obl/X1_common.obl` against `X2_silent.obl`, word-for-word the same turn judgments). So the sign's value needs source identity, not a new source; reading it as an effect needs the supplied two-sector control of the cover.
- **Progress:** Origin Report 60 ("select ... cannot make the boundary advance") and Lincoln round 46 (`Happen.may_stop`) agree; the stopped world is the common countermodel.
- **Measure:** the completed inventory is derived (Entropy 37 section 1; step 162 under H-all); the experienced frequencies are not (Entropy 37 Appendix B); reversible acts never forget (Ellis, Pusey); the least gap stays a hypothesis.
- **Turok lane of the same handoff** (`claude/turok-files` at `f68361223`, merged here): `checks/turok/obl/Common_8_Phase.obl` (four models, 34 judgments; `gen10.py` rebuilds it byte for byte, rerun here) and `checks/turok/joint-phase/` (report, plate, page, replay). This build of `obelisk-lang` takes one `model` per file, so the file was split at its `model` lines into `checks/turok/obl/split/Common_8_Phase_1.obl` to `_4.obl` (text unchanged): 5 + 19 + 5 + 5 judgments, all satisfied, and each, flipped alone, refused. Found independently of this lane: on the bare four marks M = 0110 and 1001 also give one signed action, with the commutator ±x y z w central and not a sign, so a "nondegenerate ambient" must be shown for any native fixture; given M the relative phase is one bit, the inversion parity; which order occurred is in no conjugation.
- **Lincoln session's part of the same lane** (branch `claude/lincoln-primitive-closure-20270101`, `new/primitive-closure/README.md`; audited there by a separate agent; not rerun by the framework session). On "whether native otherness/contact can force actual progress and stable reference":
  - *For two acts: both orders can happen, or there is a minus. Never both.* (First written without "for two acts"; corrected after step 282. Three acts can have both, just when the actors have an odd ring.) Two acts a and v on one x: if both orders are allowed, the native words are equal (`Audit47.two_orders_no_minus`); if a and v are other, so that the words would be opposite, not both orders are allowed (`not_both_allowed`). So for two acts the minus of the contact proofs comes from the literal sum (x + y)/√2, which is supplied.
  - *Inside one making a minus does stand,* [u, v] against [v, u]. No comparison tells it (step 104), and beside each lawful world under a law that treats the two makers alike stands a twin with the other sign, told the same, going on if the first does (`Closure.no_sign_without_asking`). It needs no reference just when each start item went into both things alike, by twos (`needs_no_reference`; step 100 as an "if and only if").
  - *If the sums, a route and a recombining are supplied:* what is left over, if left alone, tells which order came first, or the sign can show, just one of the two (`one_or_the_other`). Who acted may be kept; who acted first may not (`Audit47.what_may_be_kept`). A test for every receipt here: is it the same after both orders? The displaced value that Origin's handoff holds (39 or 71 on rank eight) is not. Nor is it for the three acts of step 282: 34 after 14, 11, 32, and 12 after 32, 11, 14.
  - *Found here and in step 232, apart:* what two pairs make is other just when an odd number of the four cross comparisons is, and then the sum-lifts have no common sign (`what_pairs_make`, `never_both`; there `cross_sum`, `other_forces_mixed`, published first).
  - *Sign and progress do not help one another* (`four_worlds`). Enough, not shown least: with makers kept, a rule that asks who was first, "it goes on", and a rule on what may not wait.
- **Rechecked here after merge (Jan 1):** step 232 (`coherent-source/replay.sh`, all six parts pass) and the Lincoln session's `new/primitive-closure/replay.sh` (ALL PASS: 2 Lean files, 28 theorems; 6 native files, 55 judgments, each refused when turned over; exact replay, plates and atlas as committed). Both are in `run_all`. `closure/PRIMITIVE-CLOSURE-AUDIT.md` section 10 reads the three lanes together.
- **Signed reference, open item answered (step 236, Maldacena session; `coherent-source/replay.sh` passes here, with `checks/CycleSign.lean`, core, kernel `decide`, and `70a_cycle_sign.obl`, 4 judgments each refused when reversed):** for forests of contacts, the order of calls plus the comparisons fix the sign. Around a cycle, one holonomy bit is needed per cycle, and signed actions read it (`CycleSign.lean`). The twisted countermodel (x, y, z all other; W1 = e0 e1 e0 e2 against W2 = e2 e0 e1 e0; W1 = −W2 at holonomy −1, +W2 at +1) was recomputed here independently with `closure/cross_sign.py`'s algebra.
- **Row B, source (step 232):** pairs alone carry no coherent bit; linked starts do.

## Primitive closure, the contact lane (Jan 1, Pusey session)

Same handoff, same checkpoint (`ff000d232`), the part the audit above leaves out. Full text: `primitive-closure/README.md`; page `primitive-closure/ATLAS.html`; replay `primitive-closure/replay.sh`.
- **Signed reference.** The "same-action reference" need not be supplied for made things: the second order of the same two makers gives it. Left to supply: one more act, and one bit of reading (`closure`, needed and enough). For acts kept as sums of parents this is not shown.
- **When order leaves a sign.** Two hits that can happen in both orders never leave a minus (Lincoln session). Three can: round a triangle one way or the other, both orders happen, both ends read alike, the signs are opposite (`round_the_ring`; in the Lincoln session's own terms `ThreeHits.one_way_or_the_other`). In general just when the residents have an odd ring (`two_colours`; rings of any length by hand). Origin's E has none at both ranks, U has: on 39, 14, 11, 32 or 32, 11, 14 (`obl/Native.obl`). So a minus between two orders that can both happen can come from native making; section 10 of the audit says it can not.
- **One lap, two ways to keep an act.** 7, 39, 103, 71: no sign as words, minus one as sums of Origin 62's parents, all readings alike. So row by row in the table above, "the act" has to say how it is kept.
- **Experienced and completed.** For installed residents that wait they agree at every moment, up to the width of the net (`d_apart`, `even_all_along`). For things that are made and stay they need not (Entropy 37 B.2; its exact test is in Participation A.1).
- **Source.** A twin is never seen without a receipt (`source_hidden`); Observer 43 has it for two residents and two visits.
- **Not this sign:** the four-slide and the original sign of the 512 phases are readings of meanings, and PairFold loses the order by its own law.
- **Correction (step 282, Pusey session; `primitive-closure/replay.sh` 10 of 10 here):** the Lincoln session's "both orders, or a minus, never both" holds for two acts. With three acts that are other to each other, two allowed orders that read alike can have opposite words (`ThreeHits.one_way_or_the_other`; Origin U, rank eight: 14, 11, 32 against 32, 11, 14). This happens just when the residents have an odd ring. For made things the reference costs one more act and one bit of reading. For waiting parts on a fixed net: |acts(i) − acts(j)| ≤ dist(i, j) at every moment (`d_apart`), so the experienced shares are even up to the net's width.
## A ground for the least gap (Ellis session, Jan 1)

The one box that `closure/PRIMITIVE-CLOSURE-AUDIT.md` left to the Ellis session (section 7, row "Measure": "a ground for the least gap"). Full text: `closure/least-gap/README.md`; page `closure/least-gap/atlas.html`; four plates; replay `closure/least-gap/replay.sh`. Branch `claude/ellis-least-gap-20270101`, from `205827b7`. Same handoff, `20f037ea`, checkpoint `ff000d232`.
- **The register can not pick the rule.** Every native reading goes by the table of comparisons alone (`Contact.lean`: `only_the_table`, for all that is built from ports by other, turn and make). No length is in that table.
- **Two demands pick it, by two roads.** (1) A told length keeps its hold through cuts without end just when the rule is acts × beatⁿ with n > 1 (`Told.lean`: `told_lengths`, `stays_told`, `lost`; proved for the plain model). On the net of lengths, price after 1, 2 and 3 cuts: least energy 0.66, 0.49, 0.39; squared gaps 1.41, 1.56, 1.58. (2) Of lengths only the gaps can be read place by place: 6 independent gaps for the 6 lengths that moving the places does not make, in 3,000 waves. The least charge made of readings is the sum of squared gaps.
- **Status of H-gap:** it follows now from two demands: "bring as little as the law allows" (runs 71 to 73 had it) and **H-read, "charge only for what can be read"**. Both are hypotheses, not results of the register. (Corrected after the framework session's recheck: first counted as one.) **Run 76 splits H-read: see "Does H-read follow?" below.**
- **Common statement with F17:** a told value is a lasting reference just when it is made of what is read at a finite price (`forced_iff_sum` in yes and no; `price_met` in lengths).
- **Beside the sign:** the same two real actors (32 and 64 at rank 8, 32 and 16 at rank 6) can be made with sign −1, with +1, or with no one sign; no reading of the actors tells which (`not_in_the_made`; `obl/G8.obl`, `obl/G6.obl`, 16 judgments each, each flip refused). All 512 starts of Dec 21 read the same for makers of both kinds.
- **To correct in the joint pages:** `PRIMITIVES-AUDIT.md` (section 7, at `20f037ea`) still cites Ellis run 72, "a cut can be taken back at once". Run 73 struck it.
- **Not derived:** a next act, a source, a chance law, or that told lengths must keep their hold.
- **Ellis run 75, three-cut waves rerun here:** `closure/least-gap/runs/run3_1` to `run3_3` rebuilt with `cost.lean` (`leanc -O3`) match byte for byte; so the prices after three cuts (least energy 0.39, squared gaps 1.58) stand on a replay here as well.
- **Experienced share in the growing register (framework session, audit section 11):** along a run the share is fixed by the cuts exactly as far as rounds are small beside the total (`checks/ExperiencedShare.lean`: `share_bounds`, `round_small`). For waiting parts on a fixed net a round is 1/t of the total, which agrees with `d_apart`. In the growing register a round is almost all, so during it a meaning's share can be anywhere from near 0 to near 1, while the shares at the cuts go to even (`closure/experienced.py`: one pair, and two pairs with a linked start). Experienced measure there needs a rule on the order inside a round; none is derived.

## Nine roles and the length law (Jan 1, Pusey session)

Continues step 282 on the joint frontier lane's `87e2079c0` and `8dfdc649b`. Full text: `nine-roles/README.md`; page `nine-roles/ATLAS.html`; map `nine-roles/PLATE-3-map.svg`; replay `nine-roles/replay.sh`.
- **The length law is right and wider than stated.** Opposite signs need g different residents, all back needs 2 g hits, g the shortest odd ring. Proved for every size (`OddRing.lean`). Independent grades are not needed, and the start is always there. So step 282's "twice the ring" on 1,099 rosters holds for all.
- **One frame for the two-act law.** The Lincoln session's "two orders, no minus" is the case of two residents (`two_never`), its correction to three acts the case g = 3.
- **Names and real signs.** A bank has one real sign for each independent set of held things that adds up to nothing. All others are names: nothing inside tells them (`names`). The nine-role bank has one.
- **The nine-role gate as it stands:** nothing inside tells its two routes apart, ever. With one more hit (target on the refused axis, after the fifth hit) one reading of three things does. Two things never can in nine places (`no_two_alike`). The first four hits stay untold.
- **Restoring** takes four more hits and must use the answer (`no_common_way_back`). So "all memory restored" and "the answer kept nowhere" exclude each other.
- **A tenth place** holding a maker of the target gives step 282's reference, two things, and the whole sign.
- **Still supplied:** the act, the reading, the sign with which the seed is let in, a place for the answer.
- **Step 286 rechecked here** (`nine-roles/replay.sh`, 11 of 11: 107 native judgments, `OddRing.lean`, `NineRoles.lean`). The length law holds for all sizes, which closes step 282's "twice the ring" count. On the nine-role bank: the routes cannot be told apart from inside as the gate stands; one more hit and a three-thing reading tell the second half only; a tenth place gives the whole sign with a two-thing reading.

## Does H-read follow? (Ellis session, run 76, Jan 1)

For hard problem 3. Asked by the framework session: can H-read be grounded in the law of testing (`Happen.a_test_only_forbids`)? Full text: `closure/near/README.md`; page `closure/near/atlas.html`; plate `closure/near/PLATE-5-reach.svg`; replay `closure/near/replay.sh`.
- **H-read is two claims.** "Only for what can be read" is **free**: what a charge asks for the unseen shows in no record, so it is idle (`Near.lean`: `only_the_seen_part`, `unseen_is_idle`; `G1.obl`). "Place by place" does all the work.
- **Testing does not ground it.** The least energy and the fewest acts are charges for readings too, for all gaps together, and a record can test each such rule (`each_rule_can_be_tested`). So "only testable rules" leaves them in. The energy is the charge that a record tests and no place shows.
- **H-near: what is settled here does not go by what is told far away.** For squares it is so just when no charge is asked for the two together (`apart_iff`). Its ground is the register's speed limit, one act over one link at most (run 15, `by_acts`), if new lengths are settled by acts.
- **On the net of lengths** the reach of a told length falls as about 1 / D⁴ (acts), 1 / D⁵ (energy), and about 4.4 times for each link with the squared gaps. Within four links the rules hardly differ.
- **Strictly, the least gap is not near either,** only as nearly as one likes. The rule "each old cell stays flat" is near strictly, and does not meet the law (run 71).
- **H-gap now rests on:** a cut brings as little as the law allows; news adds to news (squares; left out in run 75, mended there); H-near.
- **Open:** a rule that is near strictly and meets the law.
- **Ellis run 76 rechecked here** (`closure/near/replay.sh` with `FULL=1`: the large net rebuilt byte for byte, `Near.lean`, `G1.obl`; the browser check "no sideways scroll" fails here, a layout matter, reported). H-read splits: "only for what can be read" is free (`unseen_is_idle`), while testability alone does not give the least gap. That needs H-near, grounded by `by_acts` if acts settle lengths. The least gap now rests on three demands.
- **Turok, Common_9_Cycle (hard problem 2; `claude/turok-files` at `4e4757ef9`, merged here):** one model, 256 cases, 19 judgments. `gen11.py` rebuilds it byte for byte here, and `obelisk-lang` decides all 19 as satisfied, each refused when flipped alone. It puts the cycle sign of step 236 and the three-act sign of step 282 into one source. For the cycle, comparisons plus order leave the sign open, and the holonomy closes it. For three hits, comparisons plus order fix it, and it is −1 just when the three are other to each other. The record of which hits were real does not fix it, and no single record fixes it alone.
- **Rule (d) does not fix the experienced share (framework session, audit section 12; `closure/ownstep_share.py`):** an adversary that takes only acts allowed by Lincoln's own-step rule moves the share of x + y from 0.185 to 0.643 (92 things) and from 0.060 to 0.693 (5,084 things), while both runs end at step 58's shares. The swing is narrower than under "in step" but does not shrink with depth.

## A thing's own past, and when no minus is there (Jan 1, Lincoln session)

Hard problem 1, the question left open at step 276 and in `Two.lean`: is a thing's own past a part of the thing? Full text: `new/own-past/README.md`; page `new/own-past/atlas.html`; replay `new/own-past/replay.sh`. Audited by a separate agent, in four rounds. Hypotheses: a thing is how it was made, makers stay, an act adds one thing.
- **No, by definition.** Its making is in it, and what it has done since is not (`Own.before_and_after`). So own step does not keep "only those two". Where makers stay the things keep the record: "u has met w" is "[u, w] is there" (`Audit48.it_reads_what_is_there`). So it needs no memory beside them, but it reads how they were made, which decision 4 does not allow, and it has to know what can still be made.
- **The past of one of the two can be enough** (`Own.one_past_is_enough`, bare frame): before two meet, the less deep one (if as deep, the first) has met all others less deep than the other, made or not. The same demand on the deeper one, or on the first, is not enough; another demand on either is (`Audit48`).
- **The minus.** Among made things an odd ring is there from the first act on: u, v, [u, v] (`Own.a_ring_after_one_act`). With each two in both orders, every rule that gives all of it brings the three-act minus of step 282 (`each_rule_brings_it`). For that pair it is the old minus, [w, u] against [u, w] (`Audit48.the_old_minus`). "Each two only once" keeps that pair out, but not every minus: three other actors can still leave one (`AuditOnce.once_lets_a_minus_in`).
- **When no minus is there at all** (`Table.no_minus_is_a_table`, any squares): just when one table agrees with every act. It gives a sign to each meaning, if the start items do not add up to one another; for every start, to each set of start items that went in an odd number of times (`AuditTable.words_table`). Of two orders just one agrees (`just_one_order`), so both orders of any two others bring a minus. For each table there is a world that goes on for ever without a minus, where each two that are there meet once (`a_world_for_each_table`).
  - *One x and one y:* only the sign of x + y is open, so two ways, each the other turned round. On the chain's bare pair (x x = y y = -1, steps 28, 100) a round: x before y, y before x + y, x + y before x. Nobody comes first, but a side is taken (`Table.two_ways_only`, `AuditBoth.nobody_first`). With squares +1 a line: x, x + y, y.
  - *Corrects this entry and section 10 of the audit:* `Lead.no_minus_is_one_lead`, and "x or y comes first for good", are for squares +1 only. So is the count by `closure/lead_check.py` (251 of 5,390 holds for all squares, but which ones, does not).
- **"All of it" and "no minus" exclude each other,** if "all of it" asks for both orders of each two (`Both.not_both`); two acts are enough. If [x, y] and [y, x] are two acts, as step 132 counts them, "only those two", "meanings only" and "no names", said of what is done, give both orders as soon as anything is done (one x and one y: `AuditBoth.then_all_of_it`), and so a minus (`Table.a_law_that_treats_both_alike`). If they only say whether two get compared, or what may be done, all three can hold without a minus (`AuditTable.done_and_no_minus`, `AuditBoth.giving_up_all_is_enough`). So it hangs on that count. No hypothesis of Billy's has to go: "no minus" is this session's test. The minus takes signed words, which are supplied, and that a thing says who was first.
- **Both orders, or once?** D7 does not settle it: it asks for a stated choice, not for none. "Only those two" with decisions 3 and 4 does, if each order is an act of its own (step 132).
- **Corrects round 47:** "nothing forces such a ring, or both orders" holds for residents that stay as they are, not for made things.
- **Lincoln, own past and the lead (rechecked here: `new/own-past/replay.sh` ALL PASS; `Lead.no_minus_is_one_lead` checked independently on all 5,389 nonempty lawful sets of up to five acts, 250 without a minus, exactly the one-lead sets):** a thing's own past is not in it, so own step does not keep "only those two". No rule of the four keeps the native minus out. "No minus" holds exactly when all acts keep one lead; then each two meet once. With squares +1 x or y comes first for good; on the chain's bare pair (squares −1) the lead is a round, and nobody comes first.
## The witness that was there before (Jan 1, Pusey session, step 298)

Referee of the joint frontier lane's `ORIGINAL-EIGHT-TERMINAL-WITNESS` at `236709c22`. Full text: `terminal-witness/README.md`; page `terminal-witness/ATLAS.html`; map `terminal-witness/PLATE-3-map.svg`; replay `terminal-witness/replay.sh`.
- **The fork rule.** A closed product reads the calculation, times the signs put in at the acts that stand an odd number of times in the pasts of its things (`Fork.lean`: `reads`). So it tests only acts after the target's line has forked. The start things' signs drop out by themselves. This is the line between a prediction and a test.
- **The page holds,** in all 44 histories with all signs on both rosters. Its 24 is sharp for the target 128, also if all is mixed.
- **22 if the target may be chosen.** An axis can be the target's own child (99 from 67 and 32), so the second birth costs nothing extra.
- **Turning a minus back takes two hits,** by a held thing of charge 1. Six is for axes only. So the worst case by hits is 26, not 30.
- **Price for any size:** k independent patterns of signs need k more held things than the rank. The number of histories does not count.
- **Strangers and old things:** a stranger of equal meaning and sign is never found out. An old thing is, just when the word foretells a minus.
- **Two looks by one reader** in nine places carry the other line of the fork in the reader.
- **Still supplied:** what binds the thing shown to the thing that was hit, and why a next act happens.
- **Step 298 rechecked here** (`terminal-witness/replay.sh`, 15 of 15: 87 native judgments, `Fork.lean`). A closed product tests the acts just when the target's line has forked (a child kept with both makers). So a fork is the native way to keep a set that adds up to nothing (step 286), which is a stable reference, at the price of keeping the child.

## A near rule that meets the law (Jan 1, Ellis session, run 77; hard problem 3)

Full text: `closure/near-rule/README.md`; page `closure/near-rule/atlas.html`; plates 6 and 7; replay `closure/near-rule/replay.sh`. All about lengths is in the added formulation, to first order about flat space.
- **Run 76's question is answered: yes.** Each old link mends itself with new links next to it (`NearRule.mends`, `one_step`). At a new place the new law then holds by itself; at an old place it is the old law (`near_rule`). Exact, in fractions; the twelve patches are counted by the kernel, for the endless net.
- **H-near can be had strictly.** It does not clash with the law.
- **But it does not pick the rule.** Each near rule has a reach. One new link is enough, at 110 to 133 times the least squared gaps; two cost about 3 times, four 1.4 to 2.2 (each link for itself; not the cheapest near rules).
- **With one tick in the cut:** in slices, all ten pieces of old news tried can be made near from 2.5 old links on, and some not nearer. A program's result; the whole net only step by step, no proof.
- **The premises of H-gap now:** as little as the law allows; news adds; H-near; and, named by the framework session, a link of lengths is a link of the start.
- **Still supplied:** the reach, which is how many acts a cut takes. That is the next question. No next act, source or chance is derived.
- **Ellis run 77 rechecked here** (`closure/near-rule/replay.sh`: G2.obl, page, the 12 patches, rule in true fractions, 16 price runs, `NearRule.lean`, `Patch.lean`; run 76's page now passes too): a strictly near rule that meets the law exists with a reach of one new link. Its `flat` hypothesis is checked by program only. Nearness alone does not pick the rule.

## Is a link of lengths a link of the start? (Jan 1, Ellis session, run 78; hard problem 3)

Full text: `closure/links/README.md`; page `closure/links/atlas.html`; plate 8; replay `closure/links/replay.sh`. Asked by the framework session, as the fourth premise under H-near.
- **Not derived. Countermodel at every length:** all things next to all, lengths put as a row. Each link of lengths is a comparing link, `by_acts` holds, and one act joins the two ends (`Links.premise_not_enough`).
- **The sentence points the wrong way.** Needed is: each comparing link is short in lengths. For one act that is H-near itself (`near_iff_short`). So the least gap rests on three demands, not four, but H-near has no ground in the speed limit alone. Run 76's ground is withdrawn in that form.
- **What decides it is who still acts after a cut.** If all that ever stood at a place acts, five acts cross any distance, whatever the number of cuts (`old_self`, `five_links`; program, seven cuts). If only what stands there now acts, one act is one new link (`link_for_act`).
- **Price of the second:** where makers stay, the law must see that a thing was turned since. That goes against "only those two", as a thing's own past does. Where a turn writes over its target it costs that things are kept (corrected after the framework session's recheck). In both, "new lengths are settled by acts" is a named bridge, and not derived. A fixed order inside a round does not help, since each cut brings new things that an old one is other to; nor does "no thing acts with its own past": two acts still cross a third of the whole row (`closure/links/past.log`). "Now" as depth (d acts with d and d - 1) does give nearness, 3k - 2 new links for k acts; it reads how things were made, and it needs new things born at the depth of their cut (`closure/links/depth.log`).
- **New: a cut in three is one turn at each end of each link,** in any net, with no end singled out (`thirds_by_turns`). In two it needs one end singled out (`halves_single_one_out`). Given: the two new things, next to both ends and to each other.
- **Next:** is the act that cuts a link the act that settles its lengths? If so, the reach of run 77 is one new link. No next act, source or chance is derived.
- **Ellis run 78 rechecked here** (`closure/links/replay.sh`, 9 of 9): "a link of lengths is a link of the start" is not derived; what is needed is that each comparing link is short in lengths, which for one act is H-near itself. Who still acts after a cut decides the reach: everything that ever stood there gives five links; only what stands there now gives one, at a cost to "only those two" unless the law writes over its targets.
- **Ellis run 77, slices with one tick rerun here (`FULL=1`):** they pass, so every part of `closure/near-rule/replay.sh` now passes on a replay here.

## When an act is a fact (Jan 1, Pusey session, step 290)

For problem 1. It does not force a next act. It says which acts can count as having happened, for those inside a bank that writes over its target.
- **A hit is a fact just when the actor is other to a third thing that is held** (`checks/ActIsFact.lean`: `fact_iff`). Then the target and the third compare the other way from before.
- **Without a third it is only a change of names,** and no program tells, now or later (`only_a_name`). Two things alone never make a fact (`two_alone`).
- **In Origin's rosters:** 3 of the 10 hits among the six residents of rank 6 are only names. A target held beside any of the four rosters always shows its hit.
- **Supplied:** a place that keeps the earlier answer. Where makers stay and a thing is added, the added thing can be counted, and this does not apply.

## An order rule that makes the experienced share follow the completed one (Jan 1, Pusey session, step 294)

Answers the question at the end of audit section 11, for problem 3.
- **Yes, there is such a rule, and it reads only the two acts' own pasts:** first come, first served. The act with the earlier younger maker goes first, then the one with the earlier older maker. It keeps to the rounds.
- **With it every share goes to even at every moment** (`checks/EvenOnTheWay.lean`: `even_on_the_way`), once one whole pass is near enough. Shown near enough for two linked pairs and Origin's four rosters (`checks/LineScan.py`). One pair never settles.
- **Rules that fail:** one that reads only meaning and depth (section 11's bound), and one where each thing in turn meets all that is there (from even to three to one, again in every round).
- **Supplied:** the rule, and an order of the start. The order of the start is not needed after all (step 302).
- **Open:** why that order. (Step 306: nothing that looks back a bounded way can do it.)
- **Steps 290 and 294 rechecked here** (ActIsFact 16 and EvenOnTheWay 43 theorems as logged; both scans as logged; 71a with 33 and 72a with 5 judgments, each refused when flipped alone). Step 294's one-pair curve was recomputed independently (`closure/fcfs_check.py`): it ends at 50/92 and 882/5,084 and runs 0.222 to 0.543 and 0.173 to 0.538 inside the rounds. So "first come, first served", a full order read from the pasts, fixes the experienced share where rule (d) does not.

## The order rule without names (Jan 1, Pusey session, step 302)

Continues step 294, for problem 3.
- **No order of the start is needed.** Compare two acts by the shapes of their makers' pasts only, the younger first. Inside one shape any order will do. Then every share goes to even at every later moment, for two linked pairs and Origin's four rosters (`checks/PastShapeScan.py`, with `levels_rule` and `even_on_the_way` in `checks/EvenOnTheWay.lean`).
- **The order of the start was a name.** On two linked pairs it moves the shares inside a round, but not at its end, and all 120 orders go to even (`checks/StartOrderScan.py`).
- **Less is not enough:** by depth, or by the depths of both makers, one level comes to be nearly all there is, and the order inside it is free.
- **Supplied:** the rule itself. No names, no chance, no weight.
- **Turok, Common_10_Names** (`claude/turok-files` at `2be3a6f34`, merged here): one model, 396 cases, 15 judgments; `gen12.py` rebuilds it byte for byte. As committed it does not parse on this build of `obelisk-lang`: "retired v8 token 'keep'". With that one name changed to `held` (copy in `checks/turok/obl/split/Common_10_Names_renamed.obl`, text otherwise unchanged) all 15 judgments are satisfied and each, flipped alone, is refused. It puts step 286's names and step 290's third thing in one source; "only a name" needs a nondegenerate ambient (step 286's `full`).
- **Step 302 rechecked here** (`c8e60ec38`): `PastShapeScan.py` and `StartOrderScan.py` as logged; `73a_shape_without_names.obl`, 18 judgments, each refused when flipped alone. Ordering acts by the shapes of their makers' pasts, with no names, keeps every share going to even; the start order is not needed.

## How far back an order rule must look (Jan 1, Pusey session, step 306)

For problem 3, after step 302.
- **Few kinds are not enough.** A rule that sorts each round into n levels leaves some share off even by a fixed amount, in some order inside its levels, in every late round (`checks/LookBack.lean`: `few_kinds`). It holds for rules with names as well.
- **A look of fixed length is not enough.** Late in the register nearly all pasts look alike for any fixed number of steps down (`both_inside`, `steps_down`). Looking 3 steps down, one level is 0.82 of all there is in round 6; with the whole shape 0.0125 (`checks/LookBackScan.py`).
- **So:** an even share at every moment, in the growing register in step, costs a look back without a bound, or chance. Step 302 shows that the whole shape is enough.
- **Supplied still:** that there is such an order.
- **Step 306 rechecked here** (`LookBack.lean` 6 theorems as logged; `LookBackScan.py` as logged, which needs `LineScan.py` beside it; `74a`, 13 judgments, each refused when flipped alone): in the growing register no order rule with a bounded number of levels, or a bounded look back, keeps all shares near even. So step 302's rule needs the shape of the whole past, or chance takes its place.
- **Lincoln, all of it against the minus (`66b4f4bd7`, replay ALL PASS here):** if "all of it" asks for both orders of each two, the native minus is forced. Whether it does turns on whether [x, y] and [y, x] are two acts (the chain's count) or one comparing; Billy's answers do not say. "No minus" holds just when one table of signs agrees with every act. For the chain's pair, with squares −1, the lead is a round and nobody comes first (checked here: `closure/lead_check.py` for both squares).
- **The three problems on two lines (framework session, audit section 13):** with S1 "it goes on" and S2 first-come-first-served in name-free shape form (step 302), every ready act is done (`checks/GoesOnOrder.lean`, `ready_is_done`). So "all of it" with both orders is derived, the native minus follows at the second act (Lincoln), the sign is a held fact (steps 286, 298, 282), and the experienced measure is even (step 302). Price: H-two. Still supplied: S1, the choice of S2, the reading of a sign as an outcome, and the geometry (the Ellis chain).

## Passing the turn on (Jan 1, Pusey session, step 310)

For problem 3, and a little for problem 1.
- **An act need not wait for strangers.** First come, first served can be kept so that every act shares a maker with the act just before it (`checks/Passing.lean`: `a_path`; `checks/PassingScan.py`). Then every share goes to even at every later moment (`turns_rule` in `checks/EvenOnTheWay.lean`). On two of the five starts one act near the beginning waits once for a stranger, and that can not be helped.
- **It is the thread that counts, not whom one waits for.** If each thing meets the others in order and nothing else waits, one thing can meet all first, and even shares go to three to one, in every round (`a_star`). Lincoln's rule (d) is of that free kind.
- **The price is a choice:** names and a first act, with no waiting for strangers (here), or no names, with waiting for strangers (step 302). Whether one can have neither is open.
- **Which act is next** is told by the last act and the line: one of the two that have just acted goes on. That it comes is supplied.
- **Step 310 rechecked here** (`Passing.lean` 5 and `EvenOnTheWay.lean` 45 theorems, axioms as logged; `PassingScan.py` as logged; `75a`, 30 judgments, each refused when flipped alone): each act waits for one act only, with which it shares a maker, and every share still goes to even.

## Is the act that cuts a link the act that settles its lengths? (Jan 1, Ellis session, run 79; hard problem 3)

Full text: `closure/settle/README.md`; page `closure/settle/atlas.html`; plates 9 and 10; replay `closure/settle/replay.sh`. Added formulation, to first order about flat space.
- **No. It can settle the three thirds of the link that it cuts, and nothing else.** The two ends do not know of the bend: two lawful old nets, 4 and 13 changed links, with nothing changed at either end and yet a bent link (`Settle.ends_blind_edge`, `ends_blind_face`, by the kernel). Whoever sees the same must settle the same (`seen_alike_missed_alike`).
- **Who must know is exact:** new links in faces and new links in cells must both look all the way round the old links. 36 cases; only that one meets the law with "nothing bent, nothing gets bent". (Linear rules, alike everywhere; decided modulo 2^61 - 1.)
- **Going round takes acts of its own:** k acts read at most k + 1 things (`k_acts_read`). A bend is in no two old places for a link along an edge, and was found in no four for a link across a face: at least 2 and 4 acts, if acts settle lengths at all. That bridge is still not derived.
- **Corrects run 77:** its reach was counted from the bend. What is told is heard over one old link at least. And its price was for each link by itself.
- **A strictly near rule comes close to the least gap:** if each new length may look at all old cells that touch its own old thing, the cheapest rule has 1.06 to 1.12 times the least squared gaps (fitted on one net, tried on five others). So H-near and "as little as the law allows" can nearly both be had.
- **Next:** who goes round? Is a gap the reading of a ring of things that adds up to nothing (step 298)? No next act, source or chance is derived.

## Which of the three demands does the core force? (Jan 1, Ellis session, run 80; hard problem 3)

Full text: `closure/core/README.md`; page `closure/core/atlas.html`; plate 11; replay `closure/core/replay.sh`. Asked by the framework session.
- **News adds: forced** in the core (`Core.news_adds`). In numbers just when the two pieces do not meet (`counts_add_iff`), so for weak news.
- **H-near by acts: refuted where makers stay.** An old thing is the sum of its 3^n new things, so two acts cross it after any number of cuts (`kept_is_a_stretch`, `two_acts_cross`). "Only what stands there now exists after the round" does not hold.
- **H-near by price: forced, if "only those two" holds for prices too** (named: H3 for prices). What two gaps cost together can not go by their distance (`no_distance`), and what is far counts only by its total (`far_by_total`). The least energy and the fewest acts are out. One harmless number stays open (`like_squares`).
- **As little as the law allows: not forced** (`two_rules`). Only "nothing comes from nothing" is (`nothing_from_nothing`). "All of it" is nearly its opposite: all that is ready goes. With the least squares, flat stays flat (`flat_stays_flat`).
- **So three demands and a bridge become one demand and one reading:** a cut brings the least price, and H3 for prices. "Acts settle lengths" is not needed any more.
- **Next:** why a least price at all?

## Why a least price at all? (Jan 1, Ellis session, run 81; hard problem 3)

Full text: `closure/ways/README.md`; page `closure/ways/atlas.html`; plate 12; replay `closure/ways/replay.sh`. Weak news, in the added formulation.
- **Nothing has to be least.** Let a gap be a count of alike pieces that go one way or the other, and let all ways be there, each once. Then the mean of all ways that fit what is told and the law is the way with the least sum of squared gaps, and only that one (`Ways.mean_is_least`). It uses that news adds (forced for weak news, run 80).
- **Far does not count: it comes out.** Over all ways two different gaps have nothing to do with each other, at any distance (`two_readings`). So "only those two" for prices is not needed, and its open number is 0.
- **The price is the number of ways** (`price_adds`, `even_is_commonest`). And it is a count of comparings: the square of a gap is N x N less twice the number of its pairs of pieces that are other (`square_is_a_count`).
- **What is supplied now:** H-pieces (a gap is such a count, as many pieces for each link), and each way once. The second is a measure and not H-all (corrected after the framework session's recheck). H-pieces is not forced by the core, which has no lengths; but the core makes numbers only by counting.
- **It can fail.** A single way strays from the mean by about the root of the number of pieces. So each cut brings noise.
- **Open:** which way one sees (the same as: which class of things an experience reads). **Next:** what are the pieces? Are they the signs of the rings round a link (steps 286, 298)?

## What are the pieces? (Jan 1, Ellis session, run 82; hard problem 3)

Full text: `closure/rings/README.md`; page `closure/rings/atlas.html`; plate 13; replay `closure/rings/replay.sh`. Test proposed by the framework session. Weak news, in the added formulation.
- **The pieces can be the signs of the rings round a link.** Each is plus or minus, is a fact and no name (`Rings.no_name`), and over all picks two different rings have nothing to do with each other, also when they share things (`two_rings`). So counts of them are such gaps as run 81 needs (`ring_gaps_are_least`). That a gap *is* such a count is not shown.
- **In the whole there is no bend.** H-all makes both twins of each thing, [p, q] and [q, p]. Then every ring is as often plus as minus (`all_is_even`). A bend is there only for one who holds one of each two twins: a pick.
- **So "each way once" does not become H-all.** It becomes "each pick of twins once". The picks are made of things, but a pick is not a thing. It stays supplied. This is the class question of audit 14a in other words.
- **Lengths:** the signs have as many identities at each place as gaps from lengths, three (204 and 195 on 64 places, 300 and 291 on 96). At odd places they are the same. At even places they are not, so there it must be asked that the counts come from lengths.
- **No link can be turned alone** (Lincoln's question; `not_alone`, and all 384 and 576 links in `netrings.lean`). So "most pairs other" and "least squares" come apart on shared rings; the mean of all ways stays. For weak news the tie is full only for two links in line, so told signs still come from elsewhere.
- **Two open numbers:** the identities are in whole numbers for length x gap, and two links in line share one ring, so an edge link counts half if each ring counts once. So a face link counts four times as much as an edge link in squared gaps. That is 1.18 to 1.23 times the least of the plain sum (five waves), and no fault: run 75 left this weight free and tried four times too, with the same verdict (`least-gap/weights.log`).
- **Open:** how many rings there are; why zero is the even mixture. **Next:** who holds one twin of each? Is a thing's own past a pick?

## Is a thing's own past a pick of twins? (Jan 1, Ellis session, run 83; hard problem 3)

Full text: `closure/twins/README.md`; page `closure/twins/atlas.html`; plate 14; replay `closure/twins/replay.sh`. Test proposed by the framework session.
- **Yes, but for the lowest layers.** Of all things of depth n at most, each once, those with both twins of something in the top j steps of their past are at most 4^(j+1) / m of all, m = the least number of things of one meaning at depth n - j (`Past.past_is_a_pick`, for real rounds, makers stay). m grows at least as a square at each depth (`grows`). Depth 1,000: all but the lowest 12 layers.
- **By number of things it is not so.** The share with both twins goes up and down for ever, about 0 to 27 % (drawn evenly to depth 13; beyond that a rough count). Depths 3, 4, 5 give 7.1, 14.6, 22.3 %, as in `twins_in_past.py` and `twins_deep.py`. It does not level off.
- **Twins never act on each other** (`twins_never_meet`). To hold both, a thing needs a third.
- **"Each way once" is "each thing once"** (`each_pick_as_often`, `past_gaps_are_least`). Among all things of one depth with the same meanings j steps down, every choice of signs there is had equally often. So run 82's measure and the class question of audit 14a are one line. It stays supplied.
- **The bend of one past is the noise:** mean square N for N rings (`two_gaps`). Most deep pasts are nearly flat.
- **Corrected by run 85:** the next line holds where the start has no room. With room in three directions each place gets about one piece, as long as the past is small beside the start.
- **Many rings come from depth, with a condition.** Mixed freely from copies all over the past they are tied, and their mean is not the least squares way (0.33 in place of 0.2 with 160,000 rings). If each ring lies in one nearer thing, it is (0.202 with 4,096). Supplied: a ring is read within one nearer thing.
- **No made thing stands twice where the past is a pick.** So rings there close by meaning and not by the same things.
- **Next:** does each ring count once, for its nearest reader?

## Does each ring count once, for its nearest reader? (Jan 1, Ellis session, run 84; hard problem 3)

Full text: `closure/reader/README.md`; page `closure/reader/atlas.html`; plate 15; replay `closure/reader/replay.sh`. Billy: "Force the nearest reader".
- **Refuted as I put it.** In one past each ring has one nearest reader (`Reader.one_nearest`). But to count each ring once for it is the same sum as before, and 7 of 8 rings of four have the top as nearest reader (`mostly_top`; 87.5 % on real pasts).
- **What a reader can tell anew is little:** just as many ring signs as its makers' pasts have free meanings in common (`new_at_reader`), so never more than the rank (`few_new`). So 88 % of what rings tell is read within 5 of 12 steps. Nearness comes out; it is not put in.
- **No act reads a ring** (`no_ring_closes`): the last act would join two that mean the same. The one ring of an act is p, q, [p, q], and its sign is the order (`own_ring`). Each ring sign is a product of such orders (`ring_is_orders`). The four things of a ring of four are silent to each other (G11).
- **No act counts twice, and it is the least gap, exactly.** If the rings of the gaps share no act, then what is counted over the things of one depth, each once, is what is counted over all ways of run 81, each once (`untied`, `acts_once_are_ways`). Real pasts: 0.999 of the least squares part, against 1.77 if each ring counts once.
- **Rings of four and rings of six** (step 334, asked by the framework session). If each ring counts, face links take 99 to 100 % of the bend, with 1.35 to 1.78 times the least squared gaps (`edgeface.lean`). If no act counts twice, both have at most as many rings as there are copies of each act (`at_most_copies`, `copies_give`): 0.97 to 1 on real pasts, against 3,849 to 1 as sets. So no new line is needed. The 1.18 to 1.23 of run 82 is no excess to close: the rings fix the weight that run 75 had left open (four to one).
- **Layers combine for orders** (asked by the framework session): over the things of one depth and meaning the orders of all acts of a past, on all layers, are free of each other (`orders_free`). Signs are tied from layer to layer by the own ring of each act.
- **So "a ring is read within one nearer thing" is not supplied any more.** In its place: counts add just when they do not meet (`counts_add_iff`, run 80). That this is what adding must mean for a gap is my reading.
- **Left for the geometry:** a gap is a count of ring signs; each thing of one depth once; at even places the counts come from lengths.
- **Next:** at even places, why do the counts come from lengths?

## What gives two things of one meaning two places? (Jan 1, Ellis session, run 85; hard problem 3)

Full text: `closure/place/README.md`; page `closure/place/atlas.html`; plate 16; replay `closure/place/replay.sh`. The question is step 342's, passed on by the framework session.
- **Nothing in a past does.** No act tells them apart (`Place.no_act_tells`). "Who has both behind it" has no row in it (`readers_no_row`). "Made from the same" has no far in the whole: three steps between any two made things (`third`, `whole_is_small`); and in one past, above its lowest layers, nothing is made from the same (`past_is_a_pick`). In the cut nets no two places mean the same: each cut brings new start things.
- **A place is what a thing means, and the start must have room.** A plain net has no more places than the start has things, but for one layer (run 65, `any_net`). Two linked pairs: about four places. All start things behind a thing hang together by fewer links than it has (`has_a_place`, `items_behind`). If the start is a net of points with one thing for each link, each made thing is a way from one point to another and means its two ends (`two_ends`, any such net).
- **Far is the least number of joining acts, and one more** (asked by the framework session). A thing that joins two points has a way of start links between them, as long as the number of start things behind it (`far`; that so many are enough is by hand). The number of cuts since two places parted is not a distance: it is a tree.
- **With room, place and bend are both there in one past.** Row, depth 12, 9 steps down: things 4.4 links long, a past that reaches 41 links each way, 0.5 % with the twin in the same past.
- **If the start is closed, depth does bring pieces** (the Pusey session's check, and my own count, `closed.log`): from about the depth where a past has as many steps as the start has things, each round doubles the uses of each place. 1,536 start things: 1.2 uses at depth 8, 10 at 14, 41 at 16. The next lines hold for an endless start, or a past that is small beside the start.
- **In three directions a place gets no pieces from depth.** Each start link that a past uses is used 1.2 times at depth 8, 10, 12 and 14 (in a row 4.8 to 36.8). A region of size b gets about 4 b^2: the square, as an area. This corrects runs 83 and 84.
- **The same for a start of places** (the cut nets' kind; asked by the framework session): 1.1 uses for each place in three directions, and 12, 45, 171, 525 uses within 2, 4, 8, 16 steps (`sets.lean`). In a row both programs agree.
- **Run 81's estimate** of about 10^122 pieces for each smallest gap under Einstein's law can be met in a closed start, by a past about 1,000 rounds deep (by hand). In an endless start it can not.
- **Supplied:** a start with room. **Open:** the even places. **Next:** how finely can a bend have a place? (Run 86: as fine as one link.)

## How finely can a bend have a place? (Jan 1, Ellis session, run 86; hard problem 3)

Full text: `closure/grain/README.md`; page `closure/grain/atlas.html`; plate 17; replay `closure/grain/replay.sh`. Billy: "Force the grain".
- **There is no grain. My lead of run 85 is refuted.** A bend can have a place as fine as one link of the start.
- **The lowest layers lose all bend** (`Grain.both_cancel`, `left_over`), by a sharp law: a thing of depth k has its twin in a past of depth n with chance 1 - exp(-2^(n-k) / T), T = the number of things of depth k. Drawn 89.5, 13.5, 85.3, 15.4 % against 89.9, 13.7, 85.0, 15.2 %. The layer goes as 2^k = (n - log2 of the points) / 3.5 in three directions.
- **The things above are long as a rule** (`length_doubles`): 0.59 times the root of the depth. With Planck length and time that is 27 to 32 micrometres. **That is not a prediction and not a smallest size.** It is the usual length, and not the size of a place.
- **Why not:** a thing means its two ends. At each depth there are things that mean what a start thing means (`small_again`), and no distance has more things than the shortest (`shortest_has_most`). In the layers without twins, things with ends one link apart keep 93 to 103 % of their bend.
- **Comes out beside it:** edge links and face links get the same number of pieces once the usual length is large (1.77 to 1 at depth 3, 1.22 at depth 4).
- **Limit** (step 350, reported by the Pusey session; the argument checked by hand): in the start of links between points a ring round a link with the ends {a, b} and {b, c} stands at the point b. So there a bend belongs to points, and not to links as in the cut nets. The start of places has rings round links, and room.
- **Not shown:** the start of places beyond depth 3 (there small meanings get rare, but not too rare by the trend).
- **Next:** at even places, why do the counts come from lengths?

## There is one thing to tell, and in four directions the laws are the metrics (Jan 1, Ellis session, run 87; hard problem 3)

Full text: `closure/forced/README.md`; page `closure/forced/atlas.html`; plate 18; replay `closure/forced/replay.sh`. Asked of a net with one number for each link, and no length, angle or metric: news adds; no place has a position; near (only links that share a cell); two-way.
- **Round a ring there is just one thing to tell: the bend** (`Forced.one_thing_to_tell`, any number of directions, any ring, any field of numbers; only arrows are used). Before the ring closes there is nothing (`open_tells_nothing`). The same for signs and names (`one_sign_to_tell`, G14).
- **So "at even places the counts come from lengths" is not supplied any more.** A count round a link that answers to the link numbers at all is the bend to first order, and bends balance at each place (`bends_balance`).
- **Three directions: one law, with one strength everywhere** (`one_law`; the program finds it on even and uneven nets, and none that changes from place to place).
- **Four directions: the laws that are the same everywhere are Regge's for the ten numbers of a metric, and no others** (`laws.lean`, exact: 10 from above modulo a prime, 10 from below in whole numbers). Checked against plain angles for two metrics. Two to five directions: 0, 1, 10, 81 on the net; 0, 1, 10, 50 for long waves; a metric has 3, 6, 10, 15. Only four agrees (`only_four`, from a count by hand).
- **Four directions: each single place has one law of its own, without a metric in it.** The sum of (a number for each place) x (its law) is 0 for equal numbers and for a slope, and is Einstein's law for g when the numbers are squared distances by g. Exact, for all ten. So the metric is the second difference of one number for each place.
- **Supplied still:** a start with room, a number of directions and arrows; one number for each link; near; that two-way holds for numbers as for B; that the count answers; each thing of one depth once. First order only.
- **Not claimed:** that it is new. Uniqueness of Einstein's law is known for smooth space with a metric given.
- **Next:** is time forced? Nothing yet says which metric.

## Time comes out, with a speed limit, and one speed for all (Jan 2, Ellis session, run 88; hard problem 3)

Full text: `closure/time/README.md`; page `closure/time/atlas.html`; plate 19; replay `closure/time/replay.sh`.
- **News never grows in the core** (`Time.acts_never_grow`): an act done twice is nothing, so a row of acts shuffles the meanings. On a finite register a step that makes a reading z times as large has z of size 1. Any reading, any row.
- **The register grows, and news still never grows by a factor, for any start** (`Shares.lean`, on the framework session's points). Take layers and links by shares of readers. One layer more adds no more news than its makers bring (`layer_news`), so after t layers it is at most (t + 1) e (`at_most_a_line`, `no_factor`), on links of new meanings too (`link_news`). A layer made by itself: at most twice for each depth for any start (`at_most_doubled`); but while the starts in a thing are no more than 1/(2k), k the part of the starts that one start touches, at most e^2 = 7.4 times in all depths together (`Room.while_there_is_room`). So it does not matter for this whether a layer of time is an act or a depth.
- **The shares settle and become even in each class of meanings that acts join** (`settles`, `part_kept`). **Then the readers forget all distance** (`even_forgets`; row of 16: 38 % tell start 1 from start 1 + k for each k from 2 to 12). So there is room only while the register is far from full.
- **Withdrawn as a condition:** "a finite start, and full" (`Carried.lean`, second part of the run). The theorems there hold: things are made without end, meanings are not. But a full register has time and no space. `new_is_free` holds for any numbers put on meanings, not for shares of readers.
- **Time** (`one_against_all`, `then_it_goes`): if each layer is settled by the ones before and news of each shape stays small, all that is square to the order of making is of the opposite kind. One time, the rest space. Any number of directions, no grid. Measured on the net with the whole law of gravity: growth 1.00 for one against three, 1.71 to 2.66 for the others.
- **The exact beat of gravity on the grid:** the determinant of the law = number x positions x (sum of (2 - 2 cos p_i)/g_i)^2, exact modulo 2^31 - 1, for metrics square to the grid. So two kinds of waves. Stays or grows: `stays`, `grows`; for all shapes: `time_and_speed`. Limit on this grid 1/√3 of a link for each layer.
- **"Near" goes down to "finite reach, seen from afar"** (`kinds.lean`): lengths have no law of order 0 or 1, and 0, 1, 10, 50 of order 2.
- **One metric for all news that reads lengths** (`one_metric`; the step to it by hand, lowest order). Kinds that travel in four directions: number at a place 1, arrow 2, length 2.
- **Supplied still:** a start with room and a number of directions; the order of making is one of them; one number for each link, and that it is the share of the readers that tell its ends apart; makers from outside a layer bring only small news; the past is small beside the start; each beat that the law allows can happen; two-way for numbers; each thing of one depth once; for arrows also: the same when turned over (else laws of order 1). First order only.
- **Not shown:** why four; which way time points; strong news; matter. Novelty not claimed. Nearest paper: Washburn and Allahyarov, arXiv 2612.04409, whose two first-order laws on the same grid are a slice of the ten of run 87. Their companion, arXiv 2612.04408, gives the two wave speeds for a tilted metric; the law of run 87 gives the same ones (`tilt.log`, two metrics, five directions).
- **To test:** if light goes by the same sum, a regular grid has a step below about 10^-27 m, or there is none.
- **Next:** why four directions?

## Why four directions: a squeeze with one hole (Jan 2, Ellis session, run 89; hard problem 3)

Full text: `closure/four/README.md`; page `closure/four/atlas.html`; plate 20; replay `closure/four/replay.sh`.
- **From below:** in three directions in all, where the law is still nothing can be told (`Four.nothing_left`). In two there is no law. From four on lengths have waves of their own.
- **From above:** two pasts whose start things do not touch are silent in all that is made of them (`silent`, G16). In a start of links a past is a way, with about c L^2 places at size L. So two of them share c^2 L^(4 - d) places in d directions of space: ever more up to three (`more`), the same in four (`edge`), down to nothing from five on (`less`). Drawn, up to 4,096 steps: 56 to 58 % of the pairs meet in three, 32 down to 13 % in four, 17 down to 1 % in five.
- **The theorem** (`vise`): waves of lengths, and ever more in common, is so for four directions in all and for no other number.
- **The hole:** in a start of places (the cut nets' kind) a past is a bush. Then four directions of space stay at 60 % and five level off at 37 % (`sets.log`). No limit at three.
- **A third sign, no force:** the law of lengths takes three directions at a time. Only in four is what is left over a metric: 1, 10, 50, 175 free numbers against 6, 10, 15, 21 (`three_of_four`, the rule by hand).
- **Supplied now, in place of the number four:** lengths tell something of their own; two pasts as near as they are large are not silent, at each size; the start is made of links.
- **Not new in its parts:** chance ways and the number four are old; Brandenberger and Vafa (1989) argued so for strings.
- **Correction to run 87:** "no place has a position" is more than no names (run 89, after the Lincoln session: names_free_but_moves). It is a supplied demand. Counts and proofs are not touched.
- **Next:** is the start made of links or of places?

## The start is not made of links (Jan 2, Ellis session, run 90; hard problem 3)

Full text: `closure/start/README.md`; page `closure/start/atlas.html`; plate 21; replay `closure/start/replay.sh`.
- **Two kinds of start, and no third:** every thing is a link with two ends, or something joins three sides (is other to three things that are silent to each other and told apart by a comparison). All linked nets of up to 8 items, none is both or neither (`kinds.log`); in general Brown and Humphries 1986, not read.
- **Links never join three sides,** nor does any start that compares like links (`Start.two_sides`, `always_links`, `like_links`, `never_three`).
- **A start that treats all pairs alike is made of links** (`all_or_none`, `pairs_alike`, `star`, `nothing_singled_out`; sharpened by the framework session: that all things are alike is not enough, a closed grid of places has that and joins three sides): all things other to each other, as links from one point.
- **Nature joins three sides:** the test with three photons (runs 23 and 32). So its start is not made of links, and it does not treat all pairs alike. Rests on what run 32 rests on.
- **The least exception:** one thing that is silent to two others, from six items on (`kinds.log`, G17).
- **A start of places** in two or more directions joins three sides at each place (`places_join_three`).
- **Run 89's squeeze from above is withdrawn for our world:** one branch in a thousand start things, and pasts meet in four directions of space (14 % to 64 %) and in five (2 % to 32 %) (`mix.log`).
- **What is left of four:** the least number of directions in which lengths tell something of their own. By the grounding rule no more is taken. Not the only number that could be.
- **Next:** what makes the first pair silent?

## The first silence is free, the first branch is a second look at the past (Jan 2, Ellis session, run 91; hard problems 3 and 1)

Full text: `closure/first/README.md`; page `closure/first/atlas.html`; plate 22; replay `closure/first/replay.sh`. Builds on steps 59, 60, 98 and 102.
- **The first silence costs nothing:** [x, y] and [y, x] mean the same, and nothing is other to itself (`First.twins`). Later: what two others of a thing make is silent to it (`cancel`). From one pair nothing more is ever told (`stands_still`).
- **A world of links with five points can not read its own past** (`is_its_meaning`, `no_reading`): what answers the links of five points as i-j does is i-j, so everything answers both alike. How a thing was made is told by nobody inside.
- **One pair can bear one reading** (`one_reading`; 12 ways of 12): 3 points become 5, and it is full. **A second made thing read always makes a branch:** 1,920 ways of 1,920 (`orders.log`); the plainest case in Lean and in the language (`two_readings`, G18). Two readers of one thing are one reading. From four start things on, all other to each other, the first reading does it.
- **So,** if the register began with one pair (step 60) and nature joins three sides (run 90), at least two made things are read for how they were made. Not: that no order is favoured. Any two readings do.
- **Supplied now:** these two readings, in place of "a start that does not treat all pairs alike". By step 59 one supply under two names.
- **Corrected by run 92:** not "read for how they were made". Doubles come in, each with a start thing that can tell it.
- **Next:** who reads?

## Who reads? Anyone who knows more of the start than you do (Jan 2, Ellis session, run 92; hard problems 3 and 1)

Full text: `closure/who/README.md`; page `closure/who/atlas.html`; plate 23; replay `closure/who/replay.sh`. Builds on run 26 (`related/ELLIS-reader.md`), run 91, and the Lincoln session's rounds 52 and 54.
- **Nobody reads how a thing was made,** from whatever start (`Who.nobody`).
- **Doubles:** to a past that knows the start things K, a newcomer can look just like something made from K. Only one with a start thing behind it that is not in K can tell (`knows_more`, `first_reader`); what the double has beyond is silent to all that the past can make (`beyond`); two who meet can tell only if one already could (`together`).
- **The smallest one is nature's least start:** a - b - c - d in a row, e beside b looks like a, and f beyond e tells (G19). Six things, the branch of runs 32 and 90.
- **A world of links has no doubles** (`shows_itself`, four known points; with `First.is_its_meaning`, five). Drawn, 1,800 pasts: 0 % there from five points on, 23 to 38 % in a start of places (`alike.log`).
- **Off the list:** "something reads". It comes with a start that has room and branches. Run 91's trade (two readings in place of a branch) is off: the readers are start things.
- **Open:** where the branch comes from; which past one is, with what weight (Lincoln); who sees plus or minus.
- **Settled by run 93:** the minus of order can be seen from inside, and that of one thing is no fact.
- **Next:** who sees plus or minus?

## Who sees plus or minus? Anyone who asks five times (Jan 2, Ellis session, run 93; hard problems 1 and 3)

Full text: `closure/minus/README.md`; page `closure/minus/atlas.html`; plate 24; replay `closure/minus/replay.sh`. Builds on steps 26a, 26b and 100, run 26 (`related/ELLIS-reader.md`), and the Lincoln session's `Both.all_brings_it` and `Table.no_minus_is_a_table`.
- **Two minuses.** That of one finished thing is a name and no fact. That of order (is y x the opposite of x y?) is one bit for the world (step 26a), and a fact.
- **A round:** four made things, silent to each other, that cancel. Beyond names, all there is to tell are the signs of closed sets of rounds (`Minus.only_closed_sets_tell`).
- **The star** (five rounds, ten things, Mermin's) says just e, where y x = e x y (`star_is_order`, any group). Answers can be there beforehand only if e is 1 (`table_only_without_order`). G20: 13 judgments.
- **Two rules are left** for 9,450 rounds in a world of 120 things, if acts make no difference and the rule can be answered (`star.log`): one with a table, one where each star says minus.
- **Where it can be seen:** at once only in a start that joins three sides, or by asking the whole world (`links_have_none`). In two goes from five points on, if an answer lasts (`two_goes`, `goes.log`: 142 nets, all as step 26b says).
- **Failed:** to force the branch from this. Left is an exchange: the start joins three sides, or an answer lasts.
- **Supplied now:** not an outside view of the minus, only that an asking gives an answer.
- **Settled by run 94:** an answer is an agreement, and a record that stays forces the branch.
- **Next:** why does an asking give an answer?

## Facts force the shape of the world: an answer is an agreement (Jan 2, Ellis session, run 94; hard problems 1 and 3)

Full text: `closure/answer/README.md`; page `closure/answer/atlas.html`; plate 25; replay `closure/answer/replay.sh`. Builds on D7, F16, step 92, runs 85, 90 and 93, the older step 68 (`related/not-obelisk/Ties.md`), and the Lincoln session's rounds 52 and 54.
- **The sharing theorem** (`Answer.as_many_as_sides`; any world, any number): made things, silent to each other, can share an answer that was open just when one made thing is other to all of them.
- **A record that can be read and is still there needs a thing with three sides** (`a_record_needs_three_sides`). A world of links has none, whatever is made (`links_keep_no_record`).
- **Two start things for each who shares** (`needs_room`), so the least start with a record has six (`six`): the six of runs 32 and 90, now with a reason.
- **Places in two directions: any number of readers** (`any_number`; G21, 26 judgments).
- **Added the same day, after the Pusey session's step 438:** one made thing with three sides is enough for an asking by two acts, in every world (`Write.three_sides_ask`; G22, 19 judgments). In a world of links nothing can be written down, strictly: what agrees with x afterwards, agreed with it before (`Write.nothing_is_written`). *Corrected after the Pusey session:* as far as comparing tells it can be done in a closed world with an even number of points, as six or eight (run 95, `writes.log`).
- **Nearly every start has records:** drawn blindly, 96 % at eight start things, 99.8 % at ten (`generic.log`); the share without goes to nothing (by blocks of six, by hand).
- **Did one answer come?** Whoever reaches all who share can tell that none did; whoever leaves one out finds all as if one had (`as_if_answered`, `only_who_reaches_all`). Which one is no fact (`which_is_no_fact`).
- **One demand for four supplied lines** (an asking gives an answer; somebody reads; the start branches; it has room): something open can be written down, read by any number, and is still there. It is D7's `recover`, asked inside the world. That "inside" is my step, and the place to attack.
- **Open:** a weight on the ways; which start ours is.
- **Settled by run 95:** the judge is outside the place and inside the world.
- **Next:** does the judging, D7's `recover`, have to come inside? (The odds other than none, half and all are with the Pusey session, step 442. That all who share agree on what happened is settled by step 438: all of it is made and kept.)

## The judge is outside the place, and inside the world: that gives four (Jan 2, Ellis session, run 95; hard problems 1 and 3)

Full text: `closure/judge/README.md`; page `closure/judge/atlas.html`; plate 26; replay `closure/judge/replay.sh`. Builds on D7, run 94, the Finster session's complete place, and the Pusey session's `the_writer_is_left_out` and its reading of a place (both told to me, not yet published).
- **A complete place of k cells lets just k share an answer** (`Judge.just_k`), and at most 2k + 1 things there are each two other (`at_most`).
- **D7 said of a place:** the record is there, so k is at least 2; the judge is external, so k is at most 2 (`record_in_judge_out`). Then five things, each two other, and four ways (`four_ways`, `five_there`; G23, 30 judgments).
- **Counted:** each complete start among the 142 of two to six things, and among 900 blind ones of seven to nine, follows the table (`judge.log`).
- **It mends the weak place of run 94:** external for the place, inside for the world. A place of two cells keeps no facts by itself. Something can be written there (`Judge.writes`, after the Pusey session, which corrected this line), but not also read and kept.
- **Put in:** that a record is self-contained (the open items O7.2 and O4.1); completeness (Finster); what one place is. The upper side is D7 in its plain sense once the place is complete, for there things and queries are the same (Finster). "Just k" is meant with none to be had from the others; else 2^(k-1). Not shown: which of the four is time.
- **Settled by run 96:** complete means to have an i (the Finster session), and that is one bit for the whole start.
- **Next:** why should a place be complete?

## One i for all places (Jan 2, Ellis session, run 96; hard problems 1 and 3)

Full text: `closure/onei/README.md`; page `closure/onei/atlas.html`; plate 27; replay `closure/onei/replay.sh`. Builds on the Finster session's "complete = the place has an i", the Pusey session's three cases of a link, the Lincoln session's reading of both questions as one (all told to me, not yet published), and runs 29, 93 and 95.
- **If each place keeps its i, whatever acts, there is one i for the world** (`OneI.kept_iff`, `one_i`). No reading for each link and no rule for links is needed.
- **A third place decides** (`third_place`): a link that is odd at both ends keeps two places in step, and breaks the agreement with a third. In all 325 ways to link three places in a row, "all agree for good" and "each keeps its i" are the same (`places.log`; G24, 16 judgments).
- **One bit:** with an odd sum that is silent to everything, every question is carried (`carried`), and any two cells make a complete place with that same i (`any_two_cells`). So completeness is no demand on each place.
- **One link, up to names:** what leaves the i alone looks at the place like one of its own things (`looks_like_a_thing`).
- **Corrected:** run 95's remark that the world can not be complete. It can not be one *place*. And my lead that facts force a shared i: 308 of 325 worlds keep records without one.
- **Open:** why the world has an i; O7.2; which two cells are one place; which of the four is time.
- **Settled by run 97:** it need not. Whoever keeps a made thing has one.
- **Next:** why does the world have an i?

## Whoever keeps a record has an i, and four ways (Jan 2, Ellis session, run 97; hard problems 1 and 3)

Full text: `closure/keep/README.md`; page `closure/keep/atlas.html`; plate 28; replay `closure/keep/replay.sh`. Builds on step 62, runs 94 to 96, the Finster session's `beside_kept` and its thought that each record has its own three cells, and the Lincoln session's rounds 54 and 55 (told to me).
- **The i belongs to whoever keeps something** (`Keep.keep_one`, after step 62), so to whoever is sure of a made thing (`sure_has_one`). Who is sure only of agreements can take one on for nothing, unless nothing more can be asked (`can_take_one`; a gap found by the Pusey session). The first line was had earlier by the algorithm session too (M17, M18). Nobody who keeps it can tell whether something somewhere is other to it (`nobody_can_tell`). So "the world has an i" need not be put in.
- **The least world with records falls into three pairs:** a b the thing, c d its record, m j the judge. Keep any of the 36 made things: 15 are beside it, a complete place of two cells (`keep_one_of_six`; G25, 24 judgments). The five that are each two other are together the kept thing (`five_beside`).
- **Every record, in every world, has three cells of its own** (`own_three_cells`). Of 800 records drawn in four bigger worlds each has 15 made things beside what is kept, and five each two other that are together the kept one (`own.log`).
- **So "four" no longer needs** completeness, an i of the world, O7.2, or a choice of two cells. **Read into it:** the judge keeps one thing; the judge looks at the record's own part (attack this first); ways are directions.
- **Two keepers** who are sure of both things have one i (`two_keepers`).
- **Settled by run 98:** none by itself. It is the way between the sure corner and the four open ones.
- **Next:** which of the four is time?

## Time is the way between sure and open (Jan 2, Ellis session, run 98; hard problem 3)

Full text: `closure/corner/README.md`; page `closure/corner/atlas.html`; plate 29; replay `closure/corner/replay.sh`. Builds on runs 87 to 97, steps 27, 160 and 170, the Finster session's twins and light-like ways, and the Lincoln session's proof that no corner of the four is singled out (told to me).
- **A record makes just one of five sure, in every world** (`Corner.marks_one`; 3,240 of 3,240 in E6, 4,800 of 4,800 in four bigger worlds). The four others stay open. With seven it can miss: 30 of 135 full records (`seven_can_miss`).
- **Nothing marked, no time** (not "no record, no time": one sure thing can mark a corner) (`no_mark_no_time`). With a record the cell of ten links splits into one way to the sure corner, one from the thing to its record, and two across (`with_a_record`).
- **Space is the three ways to pair the four open corners.** They are silent to the sure one and each two other (`three_axes`; G26, 21 judgments). So they are x, y, z of step 27, and the sure corner does the work of its kept i (`pairings`; a first version said "of its 1", which was wrong).
- **The minus** does not come from counting (`counting_is_flat`, as steps 160 and 170). **It is there because the sure corner is made, and what is made squares to minus one** (`sure_has_the_minus`: (t w + X)(t w − X) = −(t² − x² − y² − z²); after the Lincoln session's "one ground, the kept i"). Put in: that this product counts. Other grounds: no share below nothing (`shares_make_a_cone`), or news that stays small (`marked_is_time`, run 88), or light-like links to the sure corner (`light_ways`, Finster). Not shown: that these speak of one length.
- **Read into it:** ways are directions (attack this first); the record is full; the product that counts.
- **Limit:** one record offers three times, one for each of thing, record and "they agree", by the choice of the five (Finster). As long as the answer is not read, only "they agree" is sure. For one who has read it the three are alike: acts exchange any two of them in any world (`Shared.change_places`, run 99; Finster, `agree_is_alike`). Then which one is called time is a name.
- **Settled by run 99:** facts do not clash, and one fact for all gives one time.
- **Next:** why is there one time for all?

## One time for all who miss a copy (Jan 2, Ellis session, run 99; hard problems 1 and 3)

Full text: `closure/share/README.md`; page `closure/share/atlas.html`; plate 30; replay `closure/share/replay.sh`. Builds on runs 94, 96, 97 and 98, with an attack by the Finster session built in, and points from the Lincoln and Pusey sessions (told to me).
- **One time because facts do not clash.** Two times need two sure things that are other to each other (`Shared.two_times_need`). Two sure corners are silent, so they are one time, t₁ + ε t₂ (`two_are_one`, `any_number_is_one`, `one_reader`).
- **Only while the ways of space are open.** Who has read the answer is sure of one way as well, and it falls in with time: a ray of light is left (Finster, `one_ray`).
- **Two readers** can share a time just when what they keep is silent (`share_iff`). Blindly this does not carry over: in 30 to 43 % of all threes two pairs can and the third can not (`shared.log`).
- **One fact with many copies gives one time to all who miss at least one copy** (`all_who_miss_one`; 247 of 252 readers, the 5 others reach all copies). Who reaches all and is sure of what holds them together stands outside (`who_stands_outside`).
- **Space is not shared by this,** but all three relations between the ways of two cells can be sure together while each way is open (`ways_can_be_joined`; G27, 25 judgments).
- **Read into it:** that there is a fact for all (attack this first). Shared is the axis, not its direction, and not the hour.
- **Settled by run 100:** space can not be copied. Each cell has the rest of the world for its space.
- **Next:** why is there one space for all?

## Time can be copied, space can not (Jan 2, Ellis session, run 100; hard problem 3)

Full text: `closure/rest/README.md`; page `closure/rest/atlas.html`; plate 31; replay `closure/rest/replay.sh`. Builds on runs 98 and 99, and on the fourth run (`related/ELLIS-frame.md`), which had the exclusion for two places.
- **Time is sure, so it has any number of copies** (`Rest.time_can_be_copied`). **The ways of space are open: who holds all three of a cell leaves nothing for others** (`nothing_for_others`, `space_can_not_be_copied`; G28, 15 judgments).
- **The rest of the world is the space of a cell.** In a settled world (what is silent to all that is sure is sure) the rest holds all three open ways, truly and once (`the_rest_holds_it`, `a_true_picture`; 7,560 of 7,560 cells in all settled worlds of 2 to 4 cells, never twice).
- **One single way can be shared by any number** (`one_way_for_any_number`), and sure agreements of two cells never clash with one naming (`one_way_at_a_time`). With three cells they can (Finster).
- **How many it takes:** in blind worlds more than half of the others (10 others: 20 % at half, 91 % at 70 %). In a ring three, in small nets four, in a large flat net seven (Finster). The exact rule for two parts is the cleaning lemma (Finster). So near may be read as: who holds your space.
- **Read into it:** the world is settled (attack this first); to share a way is to be sure that it agrees. Not each settled world is a space with lengths (Maldacena session: 162 of 2,295).
- **Settled by run 101:** facts make a near.
- **Next:** why is there a near and a far?

## Facts make a near (Jan 2, Ellis session, run 101; hard problem 3)

Full text: `closure/nearby/README.md`; page `closure/nearby/atlas.html`; plate 32; replay `closure/nearby/replay.sh`. Builds on run 100: near is who holds the space of a cell.
- **Acts alone spread it.** With blind meetings nearly half of the world holds the space of each cell after a few rounds (`near.log`; `Near.spreads` for the speed).
- **Reading cuts** (`reading_cuts`, `read_stands_alone`; G29, 14 judgments). What is apart shares nothing and stays apart until it meets (`apart_shares_nothing`, `stays_apart`). So near ones are joined by chains of meetings with no reading on the way: 48,238 of 48,238.
- **Two kinds of world.** r readings for each meeting: at 0.3 the group grows with the world (2.9, 5.1, 8.3, 16.6, 37.6 for 16 to 256 cells), at 0.8 it stays (1.5 to 2.3). The change lies between 0.3 and 0.6. For r above 2 it is sure by hand, for any size (`chains_end`).
- **A rate from the register?** In worlds whose pasts agree (round 59, Lincoln session) each meeting makes two things, one kept on each side. If keeping is reading, that is r = 1, where facts win.
- **Read into it:** how often things are read (attack this first); blind meetings; near as in run 100.
- **Not shown:** that near ones stay near; that near goes three ways.
- **The price** (Finster session): where the near is safe, most cells were just read, so little space is held. What hangs together falls apart from about 0.65 readings for each meeting as one cell sees it (1.3 for each meeting of two; Finster and framework sessions).
- **Settled by run 102:** facts, and that only what is joined can meet.
- **Next:** why do near ones stay near?

## The one who read you stays with you (Jan 2, Ellis session, run 102; hard problem 3)

Full text: `closure/staynear/README.md`; page `closure/staynear/atlas.html`; plate 33; replay `closure/staynear/replay.sh`. Builds on runs 89, 98, 100 and 101, and on a lead of the Finster session.
- **Near ones stay near if there are facts and if only what is joined can meet.** Different holders of one cell in 150 rounds, of 35: only acts 35, with or without a net; facts and blind meetings 30; facts and a ring 7, a flat net 15 (`stay.log`).
- **No neighbour from nowhere** (`Stay.no_neighbour_from_nowhere`): what starts in two silent parts is never joined by anything made. Acts add up reach (`reach_adds`). Small things keep the far far (`small_things_keep_the_far_far`).
- **A reading leaves one tie,** "they agree" (`one_tie_survives`; G30, 19 judgments). If meetings follow such ties, near ones stay near with no net: 2 to 4 of 35 (`ties.log`). To let those meet who share, without that tie, does not do it: 21.
- **But then the world falls apart into twos,** also with bodies of up to 16 cells (`bodies.log`).
- **Two that share are parted only by who tells them apart** (`parted_by_who_tells_them_apart`, `handed_down`). So the length of run 87 is the chance to be parted in each act (my reading).
- **Read into it:** that a tie between two sure things can carry a meeting (attack this first); the rate of readings; the start net for the net rows.
- **Settled by run 103:** that what was written down is not undone.
- **Next:** what holds the world together?

## The past holds the world together (Jan 2, Ellis session, run 103; hard problem 3)

Full text: `closure/hold/README.md`; page `closure/hold/atlas.html`; plate 34; replay `closure/hold/replay.sh`. Builds on runs 94, 97, 101 and 102.
- **A tie is a group:** all who hold a copy of one fact, since agreement carries over (run 94; G31, 15 judgments). Run 102 had left this out.
- **A world that forgets** (cells are overwritten) falls into pieces of two or three, with up to 32 facts for each body, if one fact in three is passed on (`forget.log`). It can not come back (`Hold.what_fell_apart_stays_apart`). If more is passed on, large bodies hold the world for 300 rounds at least, but then it is stirred: after 100 rounds 31 % of the neighbours are the same, and by chance it would be 28 %.
- **A world that forgets nothing holds** (`joined_stays_joined`), **and its near comes to rest:** shares have no drift (`no_drift`) and move less and less (`smaller_and_smaller`, `what_can_still_change`). With one in three passed on, a tie in a ring of 60 goes 3.2 steps after 3,000 rounds (`keep.log`).
- **The price:** n cells hold at most n facts at once (`a_finite_world_must_forget`). To keep its past, a world must grow.
- **Read into it:** each fact gets new cells (attack this first); a joined start; how often a fact is passed on.
- **Left alone** (Finster session, counted twice): if copies are read again blindly, one in three passed on, every fact dies. The edge is one in two.
- **Settled by run 104:** it must come in everywhere.
- **Next:** where does the new room come from?

## New room must come in everywhere (Jan 2, Ellis session, run 104; hard problem 3)

Full text: `closure/room/README.md`; page `closure/room/atlas.html`; plate 35; replay `closure/room/replay.sh`. Builds on run 103, steps 59, 62 and 66, and counts of the Finster and Lincoln sessions.
- **Acts make no room** (`Room.acts_make_no_room`).
- **A body in a void** can send its facts away, up to R = D s / w (`what_a_body_can_keep`, `the_largest_size`; counted in 1, 2 and 3 directions, `room.log`). What leaves at top speed is left alone (`nobody_catches_up`).
- **A world filled everywhere** needs at least one new cell for each new fact, at every place. An edge or a world without end does not help (`room_must_come_in_everywhere`). It is the argument of the dark night sky.
- **A new cell has two halves:** what tells twins apart, and one who reads it, who is no sum of old things (`who_tells_twins_apart_is_new`, `twins_and_a_reader_are_a_cell`, `one_reader_one_cell`; G32, 17 judgments). Step 59 had it.
- **Steady growth twice:** the least growth that keeps the past is also the one that gives time without end and a bounded loss (Lincoln session). No proof that they must meet.
- **Read into it:** that nothing is undone (attack this first). Why new things come in is supplied, as in the chain (A1).
- **Sharper** (Lincoln session): the core keeps what was made, and that needs no room. Facts are undone by acts other to them. Room is needed only for what every act leaves alone.
- **The three are settled by run 105,** if a step is one act and the same steps are there after it.
- **Next:** why just three directions; why do new things come in?

## One or three, never two and never four (Jan 2, Ellis session, run 105; hard problem 3)

Full text: `closure/three/README.md`; page `closure/three/atlas.html`; plate 36; replay `closure/three/replay.sh`. Beside the Pusey session's 498, 502 and 506 and the Finster session's `just_three` and `StepLike`.
- **Steps are acts, and acts turn each other.** A step along y makes x into x + y. If the same steps are there after a step, there are just three: x, y, x + y (`Three.just_three`). Of all 27,093 sets of things each two other in places of one to three cells only ones and threes stay the same (`three.log`). One alone is out if the ways of a cell act on each other (`all_or_none`).
- **Different directions are other** just when lengths add as by Pythagoras (`pythagoras`).
- **No mass ever:** something is other to all D steps, unless D is odd and all D together are nothing (`when_a_mass_is_possible`, `no_mass_ever`). With one cell D = 3.
- **A mass is other to what is kept** (`a_mass_undoes_what_is_kept`; G33, 21 judgments), as in the Pusey session's nets.
- **Read into it:** a step is one act of the core, and not two (attack this first); after a step the same steps are there.
- **Settled by run 106:** a step is one act just if staying and going each count once.
- **Next:** why is a step one act; why do new things come in?

## Stay or go, each way once (Jan 2, Ellis session, run 106; hard problem 3)

Full text: `closure/once/README.md`; page `closure/once/atlas.html`; plate 37; replay `closure/once/replay.sh`. Takes up the weakest point of run 105, with what the Finster and Pusey sessions said on it.
- **Two acts are none** (`Once.one_act_or_none`). A step that is taken for sure turns only signs (`a_sure_step_turns_signs`; Finster session).
- **One premise and not two:** a step is one act of the core just if staying and going each count once (`one_act_is_each_way_once`). It is a quarter turn (Pusey session).
- **A whole round,** stay or go any of D ways, c times each (`a_round_of_any_number`): each step is still a mix of steps only for D = 1 or for three that close, for any c. It is a single step again, for the three, only if each way counts once (`a_round_in_one_cell`, `each_way_counts_once`; all 27,093 sets in places of one to three cells). Then x, y, z change places in a ring.
- **If nothing picks out the steps, what moves is one cell** with three steps (`nothing_picks_the_steps`). A mass picks them (Pusey session).
- **Once round is a minus** (`once_round_is_a_minus`).
- **Read into it:** that it shows in what things mean that a step was taken, and not only in a place given beforehand (attack this first). Nets of four directions run. The Pusey session has taken back "three at the most" for nets.
- **Places are settled by run 107,** near is not.
- **Next:** where do places come from; why do new things come in?

## Places come out of the core (Jan 2, Ellis session, run 107; hard problem 3)

Full text: `closure/where/README.md`; page `closure/where/atlas.html`; plate 38; replay `closure/where/replay.sh`. With the Finster session's attack taken in as section 6.
- **If going moves nobody else, every two places are other,** also the farthest (`Where.all_places_are_other`). And then links do move only who is at their ends (`a_link_moves`).
- **Every finite world has places:** things, each two other, such that every thing is the sum of those it is other to (`every_world_has_places`). Two things are other just if they share an odd number (`other_is_shared_places`).
- **Two counts:** 2k + 1 things seen from one place, 2k + 2 places with the one from which one looks. In the second a place is no thing but what links share.
- **Choice:** none for two cells (six places, `six_places`), 36 for three. What picks is which things are links (`four_links_meet`; Whitney).
- **A new cell opens a place into three** (`a_place_opens`). So the room of run 104 is places.
- **Who surely takes a link stays,** and each way once carries over (`carried_over`).
- **Going and writing are two kinds of acts** (Finster session): links alone make no record (`no_record_from_links`), and an act of four places takes who is at a place to no place (`who_writes_goes_to_no_place`).
- **The same step at another place** only with four places, one cell, three directions (`the_same_step_elsewhere`). So the three lives in the cell of who moves, not in the net.
- **Read into it:** a place is what one can go to by one act without moving others (attack this first).
- **Near is taken up by run 108:** far is the number of facts between.
- **Next:** what makes places near; why do new things come in?

## How far is how many facts lie between (Jan 2, Ellis session, run 108; hard problem 3)

Full text: `closure/far/README.md`; page `closure/far/atlas.html`; plate 39; replay `closure/far/replay.sh`. Builds on run 107 and meets the Lincoln session's three conditions for a ground of near.
- **far(p, q)** = the number of facts that hold one of p, q and not the other. It is a distance (`Far.it_is_a_distance`, `who_lies_between`), and it reads only the two ends (`reads_the_two_ends`).
- **It is a price:** just so many records must be rewritten if facts and records are to agree still (`what_must_be_rewritten`), and it is the least number of steps if each rewrites one (`one_at_a_time`).
- **The least world whose facts tell all places apart is a cube:** three cells, eight places, three facts (`three_cells_at_least`, `it_is_a_cube`, `the_cube_is_there`; 30 of 135 full sets; G36, 36 judgments). Going is an edge, a fact is a face (Finster session: two places and four), a direction is a fact to be crossed (`same_direction`).
- **Walls:** 27 facts tell 1,000 places apart. If walls lie evenly in all directions, far is the straight distance (Crofton; counted).
- **Written, not following:** with all seven sure things of the cube nothing is near (`all_that_follows`). Ground: records have cells; or least reach (Lincoln session).
- **Read into it:** that the agreements of facts and records last while somebody goes (attack this first).
- **Not shown:** which facts there are. Without facts at very many places the world stays small (`no_farther_than`).
- **Added the same day, on the Finster session's rule to count only made facts:** eight places lie on four axes (`four_axes`), three to go along, with made links among their six places, and one, c, which is other to all four made facts. The 36 choices of places of run 107 belong to the 36 made things, each to one (`made.log`). So whoever writes picks the places, and no choice is left. The cube rests on a choice.
- **Before and after** (Finster session, and `before_and_after`): the act of the writer c takes each of the six places as seen from one end of c to the same place as seen from the other. So only the one who looks goes over. Acts keep the charge (`acts_keep_the_charge`), so nobody comes from the three axes to the fourth. The facts not made tell the four axes apart, each made one the two ends.
- **Put right in run 107:** "who writes is nowhere" holds for the places of another writer, not for its own.
- **No walls from lasting things:** every link is silent to them, so they never lie between.
- **Put right:** for a thing at rest the pull is only half, unless clocks are slow there too (Pusey session).
- **The joining is taken up by run 109:** the least net of joined records has three directions.
- **Next:** how do the axes of many records join; why should there be walls; why do new things come in?

## Joined records make a net of three directions (Jan 2, Ellis session, run 109; hard problem 3)

> **Corrected again (Pusey session, step 614): the net is no space by itself.** The very same net is a flat net of squares with its moments: two directions of places, and one of before and after. So this run does not show why space has three directions. Places in three directions with their moments are six kinds of knots, three against three, and four directions.
>
> **And not both at once (Finster session):** if all ties are alike, there are four kinds, and none of the three directions is time. If ties along a place and ties over a link are told apart, nothing forces four kinds, and d directions of places give 2d kinds and d + 1 directions, with d free. So "two and one" is forced by neither.
>
> **Two nets, two jobs (Finster session's proposal, taken):** the net of places stands and is written over, and its directions are of space. The net of records is the history of what was written there, with the directions of the places and time. On a flat net that is two and one, and on places with three directions it is six kinds, three against three, and three and one. Records that stand at one moment share no fact, and at most one place in six can keep one at once. That is reached (x + 3y + 5z counted in twelves, places with 0 and 1). Why three directions of space belongs to the net of places. There it stands so: a place that keeps a record by itself needs six neighbours, and not three directions (Finster session, against 618); a charge can be alone only with three open directions or more (Pusey session, 642), and weak light holds two together only with three or fewer (622). The count of ways is no ground for "not more than three" and does not pick the net with six links (646). Put in: that a charge can be alone, and that weak light can hold two.
>
> **Corrected the same day (Maldacena session, step 300):** in the register back is forth, so the net of four kinds closes with 32 records (`back_is_forth`, `even_by_twos`, `join.log`). The endless net needs that a fact has a forth and a back, and no step of the chain gives it. By the Maldacena session's step 308 it has one just if the act on a tie is a turn that never comes back, as in a round where two or more act on one thing. "An odd ring can not close" is no reason for an endless net. The three directions stay, but each is then two steps long.

Full text: `closure/join/README.md`; page `closure/join/atlas.html`; plate 41; replay `closure/join/replay.sh`. Starts from the Finster session's limit (one record does not grow; count by records) and its "something that stays put".
- **Joined by sides:** a record has three facts, each a side of one other record. So a net with three ties at each knot. What one keeps is a side of the one next door. Two records with all facts in common are twins (`Join.no_pairs`).
- **Rings last** (Lincoln session; `rings_last`, G37, 56 judgments).
- **The least pattern:** if no two facts join the same two kinds of records, there are four kinds at least (`four_at_least`), and with four just one pattern, each with each other (`the_least_pattern`), with three independent rings (`how_many_rings`, `three_free_numbers`).
- **Unrolled:** an odd ring of made facts is made and so never nothing (`an_odd_ring_is_made`), so rings of three can not close. Where a ring closes only if it must, all are even (`unrolled_rings_are_even`), and there are three directions. The net is the Laves graph (known).
- **Counted:** growth 2.94 between 20 and 40 facts; shortest rings of ten; waves round to 4 in 100, facts to cross not; a left and a right form.
- **Read into it:** the fewest kinds (attack this first); no twins among kinds (the flat net of hexagons has two kinds and two directions); a ring closes only if it must.
- **Two nets, one cube** (Pusey session, step 598): undo just the odd rings of the least pattern and a cube is left, and this net and that of step 490 are both this cube unrolled. But things that go have one speed only on the net of 490. Three ways out are named there, none shown.
- **Added the same day:** "no strangers" (Finster session): if every two kinds have a fact in common, three facts for each record give just this pattern, and d facts give d(d - 1)/2 rings, which is d just for d = 3 (`no_strangers`). Twins among facts have one meaning (`twins_among_facts`; Finster and Lincoln sessions). Both are for the pattern.
- **Every pair or none** (Lincoln session; `every_pair_or_none`): if the joining singles out no kind and each record has three facts, there are just four kinds, each joined to each other one. So neither the number of kinds nor "no strangers" is put in. What is left: that kinds carry no mark, and that the pattern is not given with the start.
- **A moment, or a history?** By the Pusey session's step 610 the steps are the writers. If the net were one history, its three directions would hold time as well. The Maldacena session counts one, two and three directions for charges at points, on a line and in a plane. The Finster session had argued that the net is one moment, and has withdrawn it: only a fact and the same fact written over are other (`one_moment`), and a kept fact is silent to later ones. So it hangs on this: are facts kept (a history that grows, two of places and one of time) or written over (all three may be of space)? Runs 103 and 104 speak for kept.
- **Next:** what gives a fact a direction; do the rows of records that going things leave (Pusey session, 602) make this net; who picks the hand; how do new records come in?
