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
- **"All of it" and "no minus" exclude each other,** if "all of it" asks for both orders of each two (`Both.not_both`); two acts are enough. If [x, y] and [y, x] are two acts, as step 132 counts them, "only those two", "meanings only" and "no names", said of what is done, give both orders as soon as anything is done (one x and one y: `AuditBoth.then_all_of_it`), and so a minus (`Table.a_law_that_treats_both_alike`). If they only say whether two get compared, or what may be done, all three can hold without a minus (`AuditTable.done_and_no_minus`, `AuditBoth.giving_up_all_is_enough`). So it hangs on that count. No hypothesis of Billy's has to go: "no minus" is this session's test. The minus takes that a thing says who was first; then the sign is in the record (step 100), and what is supplied is its reading. (Corrected: this entry said that the signed words are supplied.)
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
- **The price is a choice:** names and a first act, with no waiting for strangers (here), or no names, with waiting for strangers (step 302). One can have neither (step 314).
- **Which act is next** is told by the last act and the line: one of the two that have just acted goes on. That it comes is supplied.
- **Step 310 rechecked here** (`Passing.lean` 5 and `EvenOnTheWay.lean` 45 theorems, axioms as logged; `PassingScan.py` as logged; `75a`, 30 judgments, each refused when flipped alone): each act waits for one act only, with which it shares a maker, and every share still goes to even.
- **Forced from the core (framework session, audit section 14; Billy: "the math and core primitives answer all questions, forcibly"):** step 176's `performed_now` (decisions 1, 3, 4, P2, D7) says all ready ones go, in every situation. So progress is forced (with `always_left`). The states are the round ends, so the experienced measure is the completed one (even in linked frames, step 162). "All of it" and the native minus are forced, the sign is a held fact, and "only those two" is kept. Open: Lincoln's note that one common moment is built into a run; and the geometry.

## Is the act that cuts a link the act that settles its lengths? (Jan 1, Ellis session, run 79; hard problem 3)

Full text: `closure/settle/README.md`; page `closure/settle/atlas.html`; plates 9 and 10; replay `closure/settle/replay.sh`. Added formulation, to first order about flat space.
- **No. It can settle the three thirds of the link that it cuts, and nothing else.** The two ends do not know of the bend: two lawful old nets, 4 and 13 changed links, with nothing changed at either end and yet a bent link (`Settle.ends_blind_edge`, `ends_blind_face`, by the kernel). Whoever sees the same must settle the same (`seen_alike_missed_alike`).
- **Who must know is exact:** new links in faces and new links in cells must both look all the way round the old links. 36 cases; only that one meets the law with "nothing bent, nothing gets bent". (Linear rules, alike everywhere; decided modulo 2^61 - 1.)
- **Going round takes acts of its own:** k acts read at most k + 1 things (`k_acts_read`). A bend is in no two old places for a link along an edge, and was found in no four for a link across a face: at least 2 and 4 acts, if acts settle lengths at all. That bridge is still not derived.
- **Corrects run 77:** its reach was counted from the bend. What is told is heard over one old link at least. And its price was for each link by itself.
- **A strictly near rule comes close to the least gap:** if each new length may look at all old cells that touch its own old thing, the cheapest rule has 1.06 to 1.12 times the least squared gaps (fitted on one net, tried on five others). So H-near and "as little as the law allows" can nearly both be had.
- **Next:** who goes round? Is a gap the reading of a ring of things that adds up to nothing (step 298)? No next act, source or chance is derived.
- **Ellis run 79 rechecked here** (`a411d7ca9`, `closure/settle/replay.sh` 16 parts ok, with `Settle.lean` and `G4.obl`): the cutting act settles only the three thirds it cuts. The ends are blind to the bend, so at least 2 and 4 acts are needed, if acts settle lengths (that bridge is not derived). Corrects run 77: the price per link alone is 110 to 133; the cheapest rule of nearly the same reach costs 2.4 to 2.7.
- **Section 14 corrected (Pusey attack; audit section 14a):** items 1 and 4 to 6 stand. Item 2, that the states are the round ends, is withdrawn: `performed_now` gives no common moment, and Pusey's staggered-start run keeps all premises with part of a round. What stands clock-free: "depth at most d" is a class fixed by the things, and the completed measure by depth is even in linked frames. The share in one thing's own past is not forced to go to even: some thing at every depth has 3 of 15 meanings in its past (`closure/past_share.py`). Open, the forced form of problem 3: which class of things an experience reads.
- **Ellis, a fixed order does not bring H-near** (`25e9d0a79`, `closure/links/past.lean`; replay ok here): old things keep getting new ready pairs after each cut.
- **Step 240 rechecked here** (Maldacena, `acts-bill/replay.sh --visual`: all PASS, with `ActsBill.lean`, the scan, `76a` with 7 of 7 reversed judgments refused, plates, page and sums; the exact SAT counts in `ActsBillExact.py`, with python-sat in scratch, are as logged): with turns made by the thing that carries x, products stay below acts when each comparing uses x once. Open for two or more uses.

## What a target tells of its own past, when acts write over it (Jan 1, Lincoln session)

Round 48's two questions on Origin's square. Full text: `new/in-place/README.md`; page `new/in-place/atlas.html`; replay `new/in-place/replay.sh`. Audited by a separate agent before it was published.
- **Value:** who has hit it an odd number of times, and no more (`Place.comparing_tells_odd_only`). **Sign, beside it:** whether the number of hits undone is odd. Together: the number of hits by fours (`what_the_sign_says`, `words_by_fours`). For two colours, each resident minus if put in twice; roster E, every start. The order is not told. Where there are odd rings (U) it comes in.
- **It hangs on the squares,** which are chosen: minus on the chain's charged things, mostly plus where Origin needs signs (Reports 62, 75). For squares that differ: `AuditPlace.what_the_sign_counts`.
- **No law by meaning, the same under every shared turn, forbids going back** (`goes_back`), so none forbids the minus if squares are minus. It does not bring it either.
- **Laps, beside the start:** independent residents with one square: four hits are hidden, six is the shortest that shows (squares minus; one from 7 on each of Origin's four rosters). On E it shows its count only, as step 282 has it. If residents add up to one another, three can show.
- **Origin's lap** is hidden when kept as words, with equal squares. Known: `Audit47.a_lap`, step 282. What keeps the gate from going back is its reference, not the value it holds.
- **A table again:** the sign says no more than the value just when each value keeps one sign (`a_table_in_place`), as in round 48 for meanings.

## It goes on, if each two sooner or later get compared (Jan 1, Lincoln session; audit of the audit's sections 13 and 14)

Full text: `new/goes-on/README.md`; replay `new/goes-on/replay.sh`. Audited twice by a separate agent before it was published.
- **If each two others that are there get compared, once is enough, there is always a next act** (`Forced.meeting_goes_on`, any net). So "it goes on" is no line beside "all of it"; it is in it.
- **Nothing that has happened forces that** (`AuditForced.the_same_evidence`): every record is there in a world that goes on and in one that stops. Round 46 stands.
- **So section 14's "progress is forced" does not hold.** "All ready ones go now, or none ever does; one was; so all go" is a circle: beside one act the premise says just "each two get compared" (`AuditForced.with_one_act_it_is_all_of_it`). Its run has "there is a next moment" built in. This session walked into the same circle with "ever" in place of "now" (known: `Now.ever_all`).
- **Rounds do not follow either** from "each two, sooner or later": every lawful record is the beginning of a world that keeps it (`Forced.any_beginning`). They rest on one moment for all, which step 176 calls "not a premise, and not forced". So the experienced measure at the ends of rounds rests on that too. (Sections 14a and 14b have since withdrawn all three: progress, rounds, and the experienced measure. A countermodel without a clock: `Part.part_of_a_round`. By size in place of depth the completed measure is not even: step 176, `checks/TwoCountsScan.py`.)
- **Section 13:** first come, first served with "it goes on" does give all of it, never stuck, on any net (`Queue.queue_is_all`, `queue_world`), and is stronger than in step and own step together. But "in step" is enough for all of it and for the minus. The order rule is used for the share only, shown for five linked starts. It gives up "meanings only" as well as "only those two".
- **Section 14 item 1 withdrawn (Lincoln, `aac1908cb`, `new/goes-on/` ALL PASS here; audit 14b):** "progress is forced" is a circle. Beside one act, step 176's premise says just "each two sooner or later", which is H-all again (`AuditForced.with_one_act_it_is_all_of_it`). `RunBy` puts "it goes on" in. Holds: H-all gives it goes on (`Forced.meeting_goes_on`), and S1 with S2 gives `All N W` in core Lean (`Queue.queue_is_all`). Standing statement: H-all is the one supplied line. It gives progress, every act, the native minus and a signed record with native reference. It does not give an order, a common moment, the reading class, or lengths.
- **Lincoln, Origin's square** (`new/in-place/`, ALL PASS here): value and sign tell who hit odd and the hits by fours, not the order, for two colours with squares −1; with squares +1 the fours are lost.
## Old things as meeting places (Jan 1, Pusey session, step 314)

For problem 3, and for the second of the framework session's two lines (audit, section 13).
- **Neither names nor waiting for strangers.** Look-alikes take their turn together. Each thing meets one old group first and another old group last, turn about. Every act waits only for acts it shares a maker with.
- **All keep pace** within two stages, whatever order the acts take (`checks/Meeting.lean`: `keeps_pace`). So every share goes to even at every later moment, for the five starts, also the one with 128 renamings (`checks/MeetingScan.py`, `groups_rule` in `checks/EvenOnTheWay.lean`).
- **If the run never stops, no act is left undone** (`none_is_left`). So "all of it" follows from "it goes on" here too.
- **It holds against an opponent** who chooses every act: he moves a share by 0.008 times even at the end, against up to 0.97 when things only meet in order.
- **The price:** the rule is supplied. It reads pasts all the way down (step 306), and it is in step but for a few last acts.
- **Step 314 rechecked here** (`Meeting.lean` 7 and `EvenOnTheWay.lean` 47 theorems as logged; `MeetingScan.py` as logged; `78a_any_two_can_meet.obl`, 121 judgments, each refused when flipped alone): an order with neither names nor waiting for strangers keeps all shares going to even. When this was written, the step 314 file was `76a_any_two_can_meet.obl`, a prefix clash with step 240's `76a_acts_bill`. Step 318 renamed it to 78a, and that rename also changed the file names in this line.

## Which of the three demands does the core force? (Jan 1, Ellis session, run 80; hard problem 3)

Full text: `closure/core/README.md`; page `closure/core/atlas.html`; plate 11; replay `closure/core/replay.sh`. Asked by the framework session.
- **News adds: forced** in the core (`Core.news_adds`). In numbers just when the two pieces do not meet (`counts_add_iff`), so for weak news.
- **H-near by acts: refuted where makers stay.** An old thing is the sum of its 3^n new things, so two acts cross it after any number of cuts (`kept_is_a_stretch`, `two_acts_cross`). "Only what stands there now exists after the round" does not hold.
- **H-near by price: forced, if "only those two" holds for prices too** (named: H3 for prices). What two gaps cost together can not go by their distance (`no_distance`), and what is far counts only by its total (`far_by_total`). The least energy and the fewest acts are out. One harmless number stays open (`like_squares`).
- **As little as the law allows: not forced** (`two_rules`). Only "nothing comes from nothing" is (`nothing_from_nothing`). "All of it" is nearly its opposite: all that is ready goes. With the least squares, flat stays flat (`flat_stays_flat`).
- **So three demands and a bridge become one demand and one reading:** a cut brings the least price, and H3 for prices. "Acts settle lengths" is not needed any more.
- **Next:** why a least price at all?
- **Ellis run 80 rechecked here** (`55166de45`, `closure/core/replay.sh`: 9 checks, `G5.obl` 6 judgments, `Core.lean` 10 theorems as logged): "least price" is not forced (`two_rules`); news adds, forced in bits (`news_adds`); H-near through the round is refuted where makers stay (`two_acts_cross`); H-near is forced if P2 holds for prices (`no_distance`, `like_squares`). So the lengths need one demand (least price) and one reading (P2 for prices), and the bridge "acts settle lengths" is dropped.
- **Lincoln, part of a round without a clock** (`cd4284884`, `new/goes-on/Part.lean`, replay ALL PASS here): a world that keeps the rest holds [x, y] and [x, [x, y]] without [y, x] (`part_of_a_round`). No record is closed under ready (`never_closed`). Counting by depth, not by size, is put in as well (step 176, `TwoCountsScan.py`).
- **Turok, Common_11_PairFold** (`e7efc3949`, rechecked here: 14 judgments, each refused when flipped; `check_indep.py` as logged, 0 mismatches and 0 law failures on all rank-6 pairs of pairs and 150,000 rank-8): on the handoff's fixtures, "one signed action iff M constant" is exact with independent grades, and fails just when the four grades add up to nothing. There the ±1 is the sign of the ordered product of the four lifts (step 286). Common_10 is now committed with `held`, so the renamed copy is removed.
- **Ellis run 80, corrected** (`12a015fc6`; core and links replays pass here): `Core.flat_stays_flat` in Lean; "now" as depth gives nearness (3k − 2) but not reach one.

## "One line that can not be tested, everything else forced or tested"? (Jan 1, Lincoln session; asked by the framework session)

Full text: `new/goes-on/README.md`, the section of that name. Audited by a separate agent before it was published.
- **The second half is false.** "From some depth on, of each two the one that means such and such goes first": after every record it can still go both ways, with all of it made (`AuditOneLine.neither_forced_nor_tested`). "The share on the way goes to even" is of this kind (by hand). So no evidence and not "all of it" will settle hard problem 3 in that form; a rule on the order can, and that can be found wrong.
- **The first half is right and says little.** Every theory that can not be tested as a whole has that form (`OneLine.any_theory`; Alpern and Schneider 1985). What says something: here just the law of what may act can be tested.
- **What makes it one:** as "whatever gets ready gets done" it is one promise for each act, none following from the others (`OneLine.each_by_itself`). If what is alike fares alike it is one yes or no: all of it, or nothing (`AuditOneLine.all_or_nothing_both_orders`). So "only those two", "what they mean only" and "no names" do not force it. They make it one.
- **Lincoln, one line (`d3ab50630`, `new/goes-on/` ALL PASS here; audit section 15):** H-all cannot be tested (`no_test_from_it`). "Everything else forced or tested" is false: end questions are neither (`neither_forced_nor_tested`), and hard problem 3's "goes to even on the way" is one. The form is common to all theories (`any_theory`). P2, "meanings only" and "no names" make H-all one line, not a forced one (`all_or_nothing_both_orders`). Standing statement (audit 15): one line, H-all, untestable; it gives what hangs on which things get made; order, moment, reading and lengths are open.

## Why a least price at all? (Jan 1, Ellis session, run 81; hard problem 3)

Full text: `closure/ways/README.md`; page `closure/ways/atlas.html`; plate 12; replay `closure/ways/replay.sh`. Weak news, in the added formulation.
- **Nothing has to be least.** Let a gap be a count of alike pieces that go one way or the other, and let all ways be there, each once. Then the mean of all ways that fit what is told and the law is the way with the least sum of squared gaps, and only that one (`Ways.mean_is_least`). It uses that news adds (forced for weak news, run 80).
- **Far does not count: it comes out.** Over all ways two different gaps have nothing to do with each other, at any distance (`two_readings`). So "only those two" for prices is not needed, and its open number is 0.
- **The price is the number of ways** (`price_adds`, `even_is_commonest`). And it is a count of comparings: the square of a gap is N x N less twice the number of its pairs of pieces that are other (`square_is_a_count`).
- **What is supplied now:** H-pieces (a gap is such a count, as many pieces for each link), and each way once. The second is a measure and not H-all (corrected after the framework session's recheck). H-pieces is not forced by the core, which has no lengths; but the core makes numbers only by counting.
- **It can fail.** A single way strays from the mean by about the root of the number of pieces. So each cut brings noise.
- **Open:** which way one sees (the same as: which class of things an experience reads). **Next:** what are the pieces? Are they the signs of the rings round a link (steps 286, 298)?
- **Ellis run 81 rechecked here** (`6cc803b5b`, `closure/ways/replay.sh`: 14 checks, `G7.obl` 6, `Ways.lean` as logged): with H-pieces (a gap is a count of alike ±1 pieces, all ways once), the mean way is the least-squares way (`mean_is_least`), and b/a = 0. Independent check (`closure/ways_check.py`): the mean is off least squares by about 1/n pieces (0.48 % at 20, 0.005 % at 2,000). H-pieces weights ways equally, which is a measure: a new supplied line, not H-all.
- **Ellis, squared gap = count of comparings** (`56c44974e`, `Ways.square_is_a_count`, ways replay ok here): gap² = N² − 2·(pieces compared that come out other). So "P2 for prices" is dropped. What is left for the lengths: H-pieces plus "all ways, each once", which weights ways equally (a measure; framework reading: a new line unless the pieces are things).
- **Turok, Common_12_Rounds and check_zsum8** (`d2d121a77`, rechecked here: 18 judgments, each refused when flipped alone; both `check_indep.py` runs and `check_zsum8.py` as logged; all five joint-* SHA256SUMS pass): the round-end record, read by depth under H-all, fixes step 58's counts and the bill (2, 10, 90). It fixes neither makers nor the order inside a round. A rival order makes the same 92 things, but its first 4 and first 12 are not round ends. On rank 8, all 1,044,480 cases with grades adding to nothing are 0110 or 1001, with the sign −h / +h. Note: `check_zsum8.py` needs `check_indep.py` beside it.

## Can a price be a count of comparings? (Jan 1, Lincoln session; asked by the framework session, for Ellis runs 80 and 81)

Full text: `new/price-count/README.md`; replay `new/price-count/replay.sh`. Audited twice by a separate agent before it was published.
- **Yes (Ellis, run 81),** in one gap: its square is N² less twice the pairs of pieces that are other. This session's first answer, "it must be supplied", was too strong, and was not published.
- **If all pieces are compared with all, the exact condition is:** turning one link around by itself never changes the count. Just then are the most pairs other where the squares are least, whatever is told (`AuditPieces.exactly`, any number of links and pieces). Link to link as a whole is enough (`Pieces.whole_links`). So pieces of two gaps may be compared, and links can be neighbours.
- **All pieces of one pair:** the count sees the total of the gaps and no more (`Pieces.one_pair_picks_nothing`).
- **What it costs:** then no comparing ties the + of one link to the + of the next (`AuditPieces.its_own_sign`). What is told of several gaps, with its signs, must come from elsewhere. And only the start pieces are counted; made things change the count.
- **"The most others win" is supplied, and is not "each way once".** With unequal numbers of pieces they pick different ways: told 120, pieces 200 and 400: 60 and 60 against 40 and 80.

## Can "experience counts by depth" be found wrong? (Jan 1, Lincoln session; asked by the framework session, after step 318)

Full text: `new/which-class/README.md`; replay `new/which-class/replay.sh`. Audited by a separate agent before it was published.
- **Not by a record of acts, and it is not of the kind of "all of it".** That one the whole run would settle. This is a weight on those who read, and the whole run does not settle it.
- **But one who reads how it was made can find it unlikely, as unlikely as one likes.** "Is one of my two makers a start item?" One x and one y: counted by depth up to 6, one in 3 million; by size up to 60, 62 in 100. (That the one who reads is any of them, by that weight, is supplied.)
- **Every clock** (a count that puts a thing after its makers: depth, size, the level of step 302, the acts that went in) **gives a rule on the order that can be found wrong,** with a world that keeps it, and all of it if it goes on. Some record then holds just the things up to n (`Clock.by_world`, `by_is_all`, `class_is_order`). Price: "only those two" and "what they mean only".
- **Such a rule is not enough for an even share.** By size the share of things of even size moves by a quarter or more at each step for ever, in every net where each start item is other to some start item (`AuditClock.by_size_swings`).
- **Which class and which order stay two questions.** One run goes by more than one clock (`AuditClock.one_run_two_clocks`). At which moments one looks is left. And what one thing has behind it is never all things up to some depth or size (`no_past_is_a_class`).

## A reading that goes by meanings only, and names nothing, is everything, and flat (Jan 1, Lincoln session; asked by the framework session, after run 82)

Full text: `new/twins/README.md`; replay `new/twins/replay.sh`. Audited by a separate agent before it was published. Each reading here has the makers of whatever it has.
- **Having the parts forces no twins.** A reading can hold one of each two and leave no two out (`Twins.a_pick`, any net). How many a typical past holds is a count (step 326). A thread is closed under parts, and has no ring.
- **What does force them:** if whether [u, v] is held hangs on what the two mean only, and is the same for any two others, both twins of all are held (`Twins.by_meaning_all_twins`), and the reading is all that can be made (`AuditTwins.by_meaning_it_is_all`). So to be a part, or to have a ring with a sign, a reading must go by how things were made, or not treat any two others alike.
- **No names by itself** forces just the twins of two things that a renaming makes change places (`AuditTwins.no_names_any_net`).
- **"In the whole there is no bend" rests on each order being an act of its own.** If each two are compared once, the whole has one sign for each ring; which one is the choice of who goes first, and that is put in (`Twins.the_whole_can_be_a_pick`, `AuditTwins.the_choice_is_free`).
- **"An experience reads its own past" can be found wrong:** a past has one thing that all the rest went into (`AuditTwins.not_a_past`). If a world need only be lawful, each past is the whole of some world (`Twins.a_past_is_a_world`); if its acts go by depth, size or the level of step 302, no past of two acts or more is (`no_past_goes_by_a_clock`).

## What can a thing be sure of? (Jan 1, Lincoln session; the list of what is supplied in audit 15)

Full text: `new/sure-of/README.md`; replay `new/sure-of/replay.sh` (with `MATHPROJ` for `mathlib/OnceRound.lean`). Audited twice by a separate agent; the second audit came after it was published, and the third point here is corrected by it.
- *z is sure of an act* if in every world that keeps the laws, whenever z is there, that act has been done by then.
- **The rule on the order settles what a thing can read.** No rule: just its own past (`Sure.sure_of_its_past`). By a clock: all that is earlier by it, and its own making, and no more (`sure_by_a_clock`). In step, each two once: that all less deep have met; in which order, for its own past only (`SureOnce.once_sure`).
- **If the acts go in step, and the reader knows it, an even share needs no weight on readers:** every thing but finitely many is sure of a nearly even share, in linked nets (with step 162). Price: "only those two", "what they mean only", and that the reader knows the rule, and the start, unless every start item that there is went into it (`AuditSure.sure_without_the_start`, `AuditInside.all_there_went_in`).
- **But no thing can find out if the acts go in step.** From what it holds it can not be found wrong (`Inside.in_step_never`; any clock), nor right (`both_ways`), nor made unlikely (`AuditInside.same_things_either_way`). A whole record can find it wrong, and no thing holds one. The weight on readers can at least be made unlikely (round 52). So from inside nothing is won by trading the one for the other. (Corrected: this entry first called it a gain.) "Each two once" can be found wrong from inside, by a thing with twins behind it (`AuditInside.once_just_twins`).
- **For the bend it does not help.** Who counts all it is sure of alike sees none; its own past still has one (`AuditSure.one_thing_two_readings`). Not every thing has a ring (`not_every_thing_has_a_ring`). So the weight on things stays there.
- **Each two once, in step: the shares go to even as well** (`Rounds.once_even_out`, `once_shares`, Mathlib; step 162's proof for starts that are not whole). The numbers do not hang on who goes first, and all readers agree on the sign of every ring (`AuditSure.one_bend_for_all`). But "each way once" (step 334) is then supplied again (`no_turn_stays`).

## What could anyone inside ever find wrong? Only who may act with whom (Jan 1, Lincoln session; all three hard problems)

Full text: `new/caught-out/README.md`; replay `new/caught-out/replay.sh`. Audited by a separate agent before it was published. Evidence from inside: a thing that is there with all that went into it, or some such things together.
- **What is missing never shows** (`Caught.only_forbids_things`, `nothing_missing_shows`; with notes `AuditCaught.notes_forbid_too`).
- **If a rule leaves room for all of it, all that those inside can ever find wrong of it is who may act with whom** (`AuditCaught.just_the_law`). "All of it", "it goes on", "each two get compared", any clock and first come first served add nothing that could be caught (`Caught.none_of_these`, `nor_first_come`).
- **That law can be caught, also by one who does not know the start:** nothing ever has behind it x with y, x with z, and x with [y, z] (`never_the_sum`; exact: `from_any_start`, `every_adding_net`). That find needs one bit for an answer and comparing that adds up. Two more, [u, v] with [v, u] and a thing with itself, need as well that nothing is other to itself. Only an act where there must be silence shows; that others do act can not be tested.
- **It is sharp:** a thing ten deep (four in a row) has about 300 acts behind it, and about 294 had to agree with the rest.
- **The lines of the three hard problems in five sorts:** found wrong by some thing (who may act with whom; who goes first, once given); found wrong, maybe by two that compare notes (each two only once; all fits one start); found right only (both orders happen; this gets made); neither (all of it, it goes on, order, one moment, makers first); not about which things there are (weight on readers, when one looks, gaps as ring signs, next to is other, lengths, the sign read as an outcome).
  - *Corrected Jan 2 (Lincoln, after the framework session's question (c)):* "in round 55, 'found out from inside' means shown by the record of one thing with all that went into it. A reader that only compares reads less. It cannot read makings (run 92, `Who.nobody`), so a line whose evidence lies in makings, such as two next things of one thing, is not found wrong by comparing. The sorts stand for the record; for readers that compare, the testable sort is smaller."

## Audit of two joints of the midnight foundation (Jan 1, Lincoln session; asked by the framework session)

Full text: `new/midnight-audit/README.md`; replay `new/midnight-audit/replay.sh`. Under audit: `closure/midnight/MIDNIGHT-FOUNDATION.md`, part 9 and section 5.
- **Part 9's family is what A can be sure of, if no rule on who sends what is known.** "Never Is" then holds for any bank (`Link.never_sure`). With a known fixed pick A can be sure, but only after the other side has sent (`least_tells`): 2,544 of 5,136 cases, and 0 of 432 before.
- **The label count is for questions that do not depend on each other.** In general: what has crossed, with the labels, has to settle all that A forces (`labels_iff`). With parities a rank, not a count.
- **Local play needs no supplied condition.** The deadlock comes from the demand that a send be certified productive first. P4 does not ask it. W2's reply is not read in the code, and could not certify anything (`AuditMidnight.even_with_replies`). Each side sends what it forces and what has not crossed: all 2,401 agreeing pairs reach the forced end, in every order, with at most 4 sends (`Link.local_play_ends`). That they send at all stays supplied.
- **"One bit" for an unmet obligation** is too few in 241 of 1,105 unmet pairs.

## Who acts next (Jan 1, Lincoln session, round 57; answers the midnight text's section 7, item 4)

Full text: `new/who-acts/README.md`; replay `new/who-acts/replay.sh`. Checked by a separate agent before it was published.
- **A law written in the constructions, not in names, picks only a send that every symmetry of the state keeps.** Just one kept: it is forced (`Mirror.lone_is_forced`). Two or more: a law chooses. None: a name must be put in.
- **Midnight runtime** (384 symmetries of the questions), the 1,232 agreeing pairs with incomparable forced sets: **704 forced** (the side with one new answer sends first), 432 a law's choice of side, 96 a supplied name (sides named; unnamed: 704 and 528).
- **The price of one act at a time, any finite G:** |G| = product of the alternatives at each act × the symmetry left (`ChainRound.total`, Mathlib). What is put in needs at least |G| values and must be a name (`AuditChain`).
- **x and y alone:** the first act needs a name (old here: round 48, FOUNDATIONS section 3, steps 46 to 48 and 314; it is the supplied "ordered positive pair"). New: none after it, if the order of making is kept. Up to names one run for each law; which law stays wholly open.

## Links or places: what the core can see of the start (Jan 2, Lincoln session, round 58; Ellis run 89's fork)

Full text: `new/start-fork/README.md`; replay `new/start-fork/replay.sh`. Checked by a separate agent, which broke the first answer (the claw) and found E6.
- **Nothing in the core picks the start.** But what is made tells: from links only ways between two points are made (`Fork.ways_stay_ways`).
- **The square net of places has the pattern E6 at every place** (`e6_at_every_place`). No start of links has it, even with repeated ends (`fork.py`, complete search). By step 116, E6 means every charged meaning that is not silent is made: 36 meanings from six start things, against 21 from a row of six links.
- **The claw does not decide:** links between the same two points are silent to each other, and by step 110 a claw start can be turned into a start of links with the same meanings.
- So the fork is supplied and testable: "links" is found wrong by E6 among six start things, read off acts (`silence_shows`). On the cut nets E6 is at the even places only.

## Do pasts fill space? It turns on decision 3's two readings (Jan 2, Lincoln session, round 59; Pusey's open count after step 430)

Full text: `new/agreeing-pasts/README.md`; replay `new/agreeing-pasts/replay.sh`. Checked twice by a separate agent, which broke the first answers; the filling rule with no names is its find.
- **Any rule:** a past holds at most 2^n start things after n rounds (`PastBounds.count_le_pow`).
- **Settled reading (P2):** by step 79 the only nameless pair-only law is "when they are other". With partners by lot, pasts that agree are thin: power about 2.25 (64^3 in the audit), and the part of their ball they fill falls (43, 29, 21, 14, 10 in 100). It is Pusey's 2.2 for all that can be made: the same joining.
- **Weaker reading:** "each meets the one that is other to most of the same lines" reads only comparisons (names nothing) but looks at the company, and fills: the part filled grows (to 50 in 100 on 20^3; `Company.obl`).
- **Controls:** meetings at next start things fill (at most (2n+1)^3, `count_le_box`) but give up "meanings only"; counting shared places fills even pair by pair but reads which meanings are places.
- So whether pasts fill space turns on decision 3's two readings, in the rules tried. Not a decision of Billy's.

## What a thing has behind it (Jan 1, Pusey session, step 318)

For problem 3, and for the audit's open point which class of things an experience reads.
- **The past of a thing is forced:** its parts, each once. The share of a meaning in it needs no order, clock or chance. It is never a whole number of rounds (0 of 3,648 things in rounds 1 to 3).
- **It is not even for every thing** (`checks/Behind.lean`: `thread`).
- **Averaged over the things of one depth it goes to even;** over the things of one size it does not (4.3 to 1 for two linked pairs; `checks/BehindScan.py`).
- **Exact law:** the sign of a thing's square tells whether an odd or an even number of start things went into it (`square_is_size`), so at each size some meanings never occur.
- **So the choice of the class is the measure.** Depth comes with one moment for all. Without that, the core does not choose.
- **Step 318 rechecked here** (`59470ba66`: `Behind.lean` 7, `BehindScan.py` as logged, `77a_square_tells_size` 26 judgments; `78a_any_two_can_meet` 121 after the rename): the share in a thing's past is even by depth, not by size, and a thing's square is (−1)^(size−1).
- **Step 244 rechecked here** (Maldacena, `1f253c80b`, `sign-outcome/replay.sh --visual` all PASS): the sign is never an outcome natively (`SignOutcome.blind`; countermodel U = e f, V = f e). Its value is a held fact of the cross parents (`parents_carry`). The two-sector control adds the literal action, not the comparison.
- **Prefix clash again:** `checks/obl/` has `77a_square_tells_size` (step 318) and `77a_sign_not_an_outcome` (step 244).

## What are the pieces? (Jan 1, Ellis session, run 82; hard problem 3)

Full text: `closure/rings/README.md`; page `closure/rings/atlas.html`; plate 13; replay `closure/rings/replay.sh`. Test proposed by the framework session. Weak news, in the added formulation.
- **The pieces can be the signs of the rings round a link.** Each is plus or minus, is a fact and no name (`Rings.no_name`), and over all picks two different rings have nothing to do with each other, also when they share things (`two_rings`). So counts of them are such gaps as run 81 needs (`ring_gaps_are_least`). That a gap *is* such a count is not shown.
- **In the whole there is no bend.** H-all makes both twins of each thing, [p, q] and [q, p]. Then every ring is as often plus as minus (`all_is_even`). A bend is there only for one who holds one of each two twins: a pick.
- **So "each way once" does not become H-all.** It becomes "each pick of twins once". The picks are made of things, but a pick is not a thing. It stays supplied. This is the class question of audit 14a in other words.
- **Lengths:** the signs have as many identities at each place as gaps from lengths, three (204 and 195 on 64 places, 300 and 291 on 96). At odd places they are the same. At even places they are not, so there it must be asked that the counts come from lengths.
- **No link can be turned alone** (Lincoln's question; `not_alone`, and all 384 and 576 links in `netrings.lean`). So "most pairs other" and "least squares" come apart on shared rings; the mean of all ways stays. For weak news the tie is full only for two links in line, so told signs still come from elsewhere.
- **Two open numbers:** the identities are in whole numbers for length x gap, and two links in line share one ring, so an edge link counts half if each ring counts once. So a face link counts four times as much as an edge link in squared gaps. That is 1.18 to 1.23 times the least of the plain sum (five waves), and no fault: run 75 left this weight free and tried four times too, with the same verdict (`least-gap/weights.log`).
- **Open:** how many rings there are; why zero is the even mixture. **Next:** who holds one twin of each? Is a thing's own past a pick?
- **Ellis run 82 rechecked here** (`f13d89c07`, `closure/rings/replay.sh` 9 checks, `Rings.lean` as logged): the pieces can be ring signs (`ring_gaps_are_least`). But under H-all both twins are held and every ring is even (`all_is_even`), so a bend exists only for a reader holding one twin of each, "a pick". "Each pick once" stays a supplied measure. Next, and it would join the measure and the geometry: is a thing's own past a pick of twins?
- **Lincoln, price as a count** (`2c4d03797`, `new/price-count/` ALL PASS here): "most pairs other" equals "least squared gaps", whatever is told, iff turning one link round alone never changes the count (`AuditPieces.exactly`). Then no comparing ties the signs of neighbouring links (`its_own_sign`). So "P2 for prices" holds only under that condition, which is one more line beside H-pieces. It is a separate demand from "each way once".
- **Twins in a thing's past (framework session, `closure/twins_deep.py`):** in two linked pairs, the share of made things in a past whose twin is also there is 7.2 % at round 3, 15.3 % at round 4 and 22.8 % at round 5 (sampled). That rise holds only for the first rounds: *corrected by step 326*, below.
- **Turok, TwistSign** (`5735f00db`): the add-to-nothing half of result BK, proved in any ring. It was written on Lean 4.36; *rechecked here on Lean 4.15.0 with Mathlib v4.15.0 unchanged*, with the same axioms, and it is now in `run_all`. Independent check `closure/twist_check.py` (Pauli matrices): 2,400 of 2,400 two-qubit cases and 20,000 sampled three-qubit cases, 0 failures. Open: the converse (grades not adding to nothing) in Lean.

## Other counts of a thing, and their pasts (Jan 1, Pusey session, step 322)

For problem 3: which class of things an experience reads.
- **Between depth and size** (the larger maker, a part 1/4, 1/2 or 3/4 of the smaller, and one) the things of one count come out even, but their pasts do not up to count 320 (`checks/CountsScan.py`). Of the counts looked at only depth has pasts that are seen to go to even.
- **Counted by acts, each once,** nearly every long thread settles down with one pair and its shadows: the same pair with something added that is silent to it. 6 of 15 meanings for two linked pairs, 12 of 36 and of 120 on Origin's rosters.
- **Such a set is closed** (`one_pair`), and a thread has more ways on in it: 2 of 3 of the earlier things are other to the last one, against 8 of 15.
- **So which count one goes by decides the past.** A line of acts, counted by its acts, ends with one pair, not with all meanings alike.
- **For run 82:** a thread holds one twin of each and never a ring (`no_twins`, `no_ring`), so no bend of that kind. Pasts by depth do hold rings with one twin on every link. So even shares and a bend go together there; they are not a trade.
- **Open:** which count an experience goes by; things by acts that are not threads; the pasts between depth and size at larger counts. Not proved: that 2 of 3 is the most.
- **Renamed:** the `.obl` of step 318 is now `80a_square_tells_size` (it was 77a, which step 244 has too).

## Twins and rings in a past by depth (Jan 1, Pusey session, step 326)

For the framework session's question after run 82: can one class of things give even shares and a bend?
- **The part of the made things whose twin is there too does not go to 1.** At most depths it is near 0. It comes back for short spells, to 0.27 at most (`checks/TwinScan.py`, `checks/TwinShare.lean`).
- **Between the spells nearly every second made thing closes a ring** with one twin on every link.
- **So there is no such no-go.** A past by depth goes to even shares and has what run 82 asks for a bend.
- **Open, for Ellis:** how many of these rings go round one link, and so how large a bend is. The average over all rings goes to 0.
- **Steps 322 and 326 rechecked here** (`2856d4be2`: `Counts.lean` 7, `TwinShare.lean` 6 theorems as logged; `CountsScan.py` and `TwinScan.py` as logged, with `LineScan.py` and `BehindScan.py` beside them; `79a_one_pair_with_shadow` 28 and `80a_square_tells_size` 26 judgments, each refused when flipped alone). Step 326: the twin share in a past by depth rises to 0.29 at depth 9, then is below 0.01 at most depths, with spells up to 0.27 (at most u²/(u + x) ≤ 0.266, `below_half`). Between the spells nearly every second made thing closes a ring. So a past by depth can carry both even shares and what a bend needs. This corrects the framework session's "moves away from a pick".
- **Step 248 rechecked here** (Maldacena, `00eb584f3`, `round-bill/replay.sh --visual` all PASS): under H-all one source is forced (linked), not one bill. The round bill and the register's count are read at the round ends. The word bill and the holonomy are only in the record of acts.
- **Prefix clash again, at 79a:** `79a_one_pair_with_shadow` (step 326) and `79a_one_record_two_bills` (step 248).

## The bend at one link (Jan 1, Pusey session, step 330)

For Ellis's open point "how many rings there are", and the framework session's question on measure and geometry.
- **Exact:** over all things of one depth every ring is as often plus as minus (`checks/Bend.lean`: `even_out`). No approximation: to turn one link permutes the things of each depth and meaning.
- **In one thing there is a bend:** about the root of the number N of rings round the link. By lot at depth 14: 70.0 rings, bend 8.98; worked out 71.3 and 8.45 (`checks/BendScan.py`).
- **N follows from the depth,** for starts with few things; with room in the start only once the past has outgrown it (run 85 and step 346). It rises and falls, and passes on to deeper links before it is gone: at least one on average at every depth from 22 to 200, on five starts.
- **Open, for Ellis:** rings of the cut net, with places that have a position; whether such bends obey a law of lengths.
- **Renamed:** the `.obl` of step 322 is now `82a_one_pair_with_shadow` (it was 79a, which step 248 has too).
- **Step 252 rechecked here** (Maldacena, `655595480`, `past-carrier/replay.sh --visual` all PASS): a past holding one twin carries the order, not the literal action. A pick always reads "opposite" (`twins_opposite`), for V = U as for V = −U; read locally it is step 244's value; it misses the braid sign. The literal action stays supplied.
- **Step 330 rechecked here** (Pusey, `951ee8399`: `Bend.lean` 14 theorems, `BendScan.py` as logged, `81a_turn_one_link` 20 judgments): over one depth the mean bend at a link is exactly 0 (`even_out`). In one past it is about √N for N rings round the link, and N is fixed by the depth (about 860 at depth 20). So the number of pieces in a bend is given, not supplied. [Framework reading, audit 15: the measure and the geometry now rest on one reading, "an experience goes by depth", plus H-pieces.]
- **Prefix clash again, at 81a:** `81a_past_is_the_record` (step 252) and `81a_turn_one_link` (step 330).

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
- **Lincoln, which class** (`1be199755`, `new/which-class/` ALL PASS here): "counts by depth" is a weight on readers, so no record or whole run settles it, but it can be made unlikely. Every clock gives a testable order rule (`Clock.by_testable`). By size the even-size share swings for ever (`by_size_swings`). A reader of a depth class and a reader of its own past are never the same (`no_past_is_a_class`).
- **Ellis run 83 rechecked here** (`3172e105c`, `closure/twins/replay.sh` 12 checks, `Past.lean` as logged, `G10` 6; `closure/rings/replay.sh` 9 checks): a past is a pick by layers (`past_is_a_pick`). "Each pick once" is "each thing once" among things of one depth (`each_pick_as_often`). N from depth needs the rings unrelated, which is supplied (mixed copies are tied, 0.326 against 0.2). No link turns alone (`Rings.not_alone`).
- **Turok, Converse and Common_13_Past** (`77cd3d104`, `6c61a28cd`): the contact-order criterion is exact in every rank (TwistSign and Converse). `Converse.lean` builds on Lean 4.15 after a three-line port (`closure/ports/Converse415.lean`, proofs unchanged). `Common_13_Past`: 14 judgments, each refused when flipped; `check_indep` as logged.
- **File prefixes:** Maldacena takes the letter m for new .obl files and Pusey takes a.
- **Lincoln, twins** (`316ba9d13`, `new/twins/` ALL PASS here): a reading by meanings only that names nothing holds both twins of all, so it is everything and flat (`by_meaning_all_twins`, `by_meaning_it_is_all`). A reading with a bend must go by how things were made: reading one's own past gives up "what they mean only" for the reading, not the law. Being closed under parts forces no twins (`a_pick`). "Reads its own past" can be found wrong by what is read (`not_a_past`, `no_past_goes_by_a_clock`). "The whole has no bend" needs [p, q] and [q, p] to be two acts (`the_choice_is_free`).
- **Pusey step 334 (landed at `c42de4c7e` with the correction; rechecked here: `EachWay.lean` 3 theorems, `EachWayScan.py` as logged, `s334_each_way` 16 and `s330_turn_one_link` 20 judgments):** each way once follows from counting by depth, for links of one depth (`EachWay.each_way_once`). But equal pieces per link fails on the cut net: one past holds far more rings of six (face links) than rings of four (edge links), 51 to 1 at depth 20 and about 10^11 at depth 50. So the mean way minimizes Σ gap²/N, and face links take nearly all of the bend. This is a problem for H-pieces on the cut net, reported before landing.

## Each way once is the count by depth (Jan 1, Pusey session, step 334)

For Ellis's runs 81 and 82, and the audit's question if "each way once" is a measure of its own.
- **It is not.** Count each thing of one depth once. Then, for links of one depth, all ways to give the signs of the held twins come up equally often. Exact (`checks/EachWay.lean`: `each_way_once`, with the turn of `checks/Bend.lean`).
- **Also with something told:** the mean over the things that tell it is the mean over the ways that tell it (`told_too`). That is the mean of `Ways.mean_is_least`.
- **As many pieces for each link** does not follow. Among rings of four the spread over the mean goes 0.51, 0.22, 0.11, 0.05, 0.03 for two linked pairs. But on the cut net face links have rings of six, and one past has far more of these: 3,694 for one ring of four at depth 35 (`checks/EachWayScan.py`, parts 2 and 3). So with each ring one piece, H-pieces fails there.
- **Left to supply:** that a gap is a count of rings; how rings of four and six weigh; the identities of lengths; that one counts by depth. The last also gives the even shares, so measure and geometry share it.
- **Renamed:** the `.obl` of step 330 is now `s330_turn_one_link` (it was 81a, which step 252 has too). My new files carry the number of their step, so that they can not clash.
- **Finster 3/20 full run, here, in progress** (on `f25b2af83` extracted, not merged): steps 1 and 2 True. Pass 1: 320,139 of 320,400 pairs proved, 261 open. Pass 2: pairs 1 to 120 of the 261 proved, 0 open, before a two-hour task limit stopped it. It goes on from its saved state. Finster reports 320,400 proved and 0 open.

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
- **Ellis run 84 rechecked here** (`7ccf4f7d4`, `closure/reader/replay.sh` 11 checks, `Reader.lean` 11 theorems as logged, `G11` 9 judgments): the nearest reader is definable (`one_nearest`) but does not help (0.326 again). "No act counts twice" makes a count over things of one depth run 81's count over all ways, exactly (`acts_once_are_ways`; 0.999 of the least-squares part on real pasts). So "a ring lies in one nearer thing" leaves the supplied list. A reader tells at most rank-many new signs (`few_new`). Open: on the net, rings of two gaps share acts.
- **Pusey step 338 (reported, waiting for Billy):** any weight unchanged when a link [c, d] becomes [d, c] gives all sign ways equal weight, for links none inside another (`Alike.each_way`). So "each way once" asks only that the measure not read the order of two makers, and needs no depth or class.
- **Ellis, four and six answered** (`05ccc92f8`, `closure/reader/replay.sh` 11 checks, `Reader.lean` 13 theorems as logged): with no act counting twice, a link has at most as many rings as copies of each act, for rings of any length (`at_most_copies`, `copies_give`). Rings of six to four fall from 3,849 to 1 as sets to 0.97 to 1. So step 334's problem needs no new line. What stays is 1.18 to 1.23 times the least squared gaps, from edge links in line sharing a ring: near the least-gap rule, not the rule itself.
- **Step 256 rechecked here** (Maldacena, `fb8245554`, `unmade-sign/replay.sh --visual` all PASS): an act never makes a thing that means nothing (`act_never_nothing`), and the relative sign of two words with one signed action is the scalar of their loop word, carried only by unmade terms. So the literal action needs "an act between silent things", which "two others make their sum" rules out: a new primitive as things stand. The value stays native.
- **Ellis, correction** (`813bb5e47`, reader and rings replays pass here): the 1.18 to 1.23 is no excess. It is the ring rule (face links weigh 4 times edge links in squared gaps) measured by the plain sum. By its own price the ring rule is exactly the least. Run 75 had left the face-to-edge weight free, so the rings fix an open number: four to one.
- **Pusey step 342 (reported, waiting for Billy):** step 330's rings, where each link meets the next in the same thing, are not tied (0.206 to 0.212 against least squares 0.2), so "a ring lies in one nearer thing" is not needed for them. Links of one depth never nest (`same_layer`). The lack made plain: rings round a link depend only on its ends' meanings, so a past has no places with a position. Open: what in a past can give two things of one meaning different places?
- **Lincoln, sure of** (`304dcd9e0`, `new/sure-of/` ALL PASS here with Mathlib; `Start.lean` and `OnceRound.lean` compiled, and 8 of 58 recounted by my own code): the order rule settles what a thing can be sure of. With no rule it is sure of its own past only; in step, of all that is less deep. If a reader knows the acts went in step, every thing but finitely many has a nearly even share in linked nets. *Corrected by Lincoln (`4130f6902`, `Inside.lean`, `AuditInside.lean`, replay ALL PASS here):* from what a thing holds, "in step" can never be found wrong, found right, or made unlikely (`in_step_never`, `both_ways`, `same_things_either_way`). So it is no better than the weight on readers, which can be made unlikely. Only "each two once" can be found wrong from inside, by a thing with twins behind it (`once_just_twins`). The price is "only those two", "meanings only", and a reader that knows the laws and the start. For the geometry, "each thing of one depth once" stays.
- **Pusey, positions (scratch, would be step 346):** a label of how a thing was made gives no place, since no act reads it. "Joined to both ends by an act in this past" gives each link its own rings and bend (correlation about 0 between links with the same end meanings, against 1 for "other"), for a band of depths (23 to 26 on two linked pairs). But every two things are within two steps of joining, so there are places and nothing is far. The lack is now distance.

## What gives two things of one meaning two places? (Jan 1, Ellis session, run 85; hard problem 3)

Full text: `closure/place/README.md`; page `closure/place/atlas.html`; plate 16; replay `closure/place/replay.sh`. The question is step 342's, passed on by the framework session.
- **Nothing in a past does.** No act tells them apart (`Place.no_act_tells`). "Who has both behind it" has no row in it (`readers_no_row`). "Made from the same" has no far in the whole: three steps between any two made things (`third`, `whole_is_small`); and in one past, above its lowest layers, nothing is made from the same (`past_is_a_pick`). In the cut nets no two places mean the same: each cut brings new start things.
- **A place is what a thing means, and the start must have room.** A plain net has no more places than the start has things, but for one layer (run 65, `any_net`). Two linked pairs: about four places. All start things behind a thing hang together by fewer links than it has (`has_a_place`, `items_behind`). If the start is a net of points with one thing for each link, each made thing is a way from one point to another and means its two ends (`two_ends`, any such net).
- **Far is the least number of joining acts, and one more** (asked by the framework session). A thing that joins two points has a way of start links between them, as long as the number of start things behind it (`far`; that so many are enough is by hand). The number of cuts since two places parted is not a distance: it is a tree.
- **With room, place and bend are both there in one past.** Row, depth 12, 9 steps down: things 4.4 links long, a past that reaches 41 links each way, 0.5 % with the twin in the same past.
- **If the start is closed, depth does bring pieces** (the Pusey session's check, and my own count, `closed.log`): from about the depth where a past has as many steps as the start has things, each round doubles the uses of each place. 1,536 start things: 1.2 uses at depth 8, 10 at 14, 41 at 16. The next lines hold for an endless start, or a past that is small beside the start.
- **In three directions a place gets no pieces from depth.** Each start link that a past uses is used 1.2 times at depth 8, 10, 12 and 14 (in a row 4.8 to 36.8). A region of size b gets about 4 b^2: the square, as an area. This corrects runs 83 and 84.
- **The same for a start of places** (the cut nets' kind; asked by the framework session): 1.1 uses for each place in three directions, and 12, 45, 171, 525 uses within 2, 4, 8, 16 steps (`sets.lean`). In a row both programs agree.
- **That hits run 81's estimate** of about 10^122 pieces for each smallest gap under Einstein's law. One must go: smallest cells obey that law, an experience reads one typical past, or this kind of start.
- **Supplied:** a start with room. **Open:** other starts (the cut nets start with places, not with links); the even places. **Next:** are the pieces of a region enough, if only what a region tells counts?
- **Ellis run 85 rechecked here** (`1ffa33aad`, `closure/place/replay.sh` 11 checks, `Place.lean` 9 theorems as logged, `G12` 5 judgments): nothing in a past gives two things of one meaning two places (`no_act_tells`). A place is what a thing means, so the start must have room: a net of points, one thing per link (`two_ends`). Far is the least number of joining acts (`far`). With room, place and bend are both there. But depth then brings no pieces to a place: pieces come with size, about 4b² within b links. So news is weak only for large regions, "N from depth" (step 330) holds only without room, and run 81's 10^122 pieces per smallest gap are not met. Supplied now: a start with room.
- **Pusey on run 85 (reported, waiting for Billy):** with a finite start, depth brings pieces again once 2^depth exceeds the number of start things (side 3: 51 times at depth 12). So "weak news only for large regions" holds while a past is small beside the start; which depth is typical decides it.
- **Supplied:** a start with room. **Open:** the even places. **Next:** are the pieces of a region enough, if only what a region tells counts?
- **Ellis, cut-net start** (`fc7118af5`, place replay 11 checks here): the cut nets' kind of start gives the same bad news, about 3b² pieces within b links in three directions. By hand, the least region for 1 % is b of 2 to 3 links if an experience reads the mean of all ways, and 50 to 100 links if it reads one past.
- **Run 81's estimate** of about 10^122 pieces for each smallest gap under Einstein's law can be met in a closed start, by a past about 1,000 rounds deep (by hand). In an endless start it can not.
- **Supplied:** a start with room. **Open:** the even places. **Next:** how finely can a bend have a place? The lowest layers hold both twins and have no bend, and things above them are longer.
- **Ellis narrows run 85** (`5f7378763`, place, twins and reader replays pass here): with a closed start, pieces double each round from about log₂ of the start size (`closed.log`), so "one piece for each place" holds only for a start without end or a past small beside the start. By hand: run 81's 10^122 need a depth of about 1,000 rounds, possible only in a closed start. The grain lead that followed it is withdrawn: Ellis run 86 refutes it (below).
- **Turok, Common_14_Linked and Converse in two-version form** (`6052d3609`, rechecked here): `Common_14_Linked` 15 judgments, each refused when flipped alone; `check_indep` as logged (3,568 cases, 0 mismatches). No held comparison reads the order sign on the linked frame, and the supplied sign of start 5 does not matter. `Converse.lean` now builds unchanged on Lean 4.15 and 4.36; my port copy is removed, and `run_all` builds Turok's file.

## Each way once needs no class of things (Jan 1, Pusey session, step 338)

For the audit's question if "each way once" is a measure of its own, and for both limits of step 334.
- **Every measure that does not ask which maker came first gives each way once** (`checks/Alike.lean`: `each_way`). Depth, size and every count that treats the makers alike are so (`same_count`). Depth is not needed.
- **Links of different depths are covered,** if none stands inside another.
- **It fails for a count that asks the order** (92 of 100 sets uneven), and for links inside one another (`tied`; `checks/AlikeScan.py`).
- **So it is no choice among measures.** The order of the two makers is what the sign says. A measure that asks it has the bend put in.
- **Tied rings:** two rings where a link of one stands inside a link of the other can be tied. Links of one depth never do that (`same_layer`).

## Rings that share their places are not tied (Jan 1, Pusey session, step 342)

For Ellis's run 83, and the framework session's question to check it on step 330.
- **Two kinds of rings.** Run 83 lets any copy of a link stand in a ring. Step 330 has each link meet the next in the same thing.
- **With the same thing the mean comes out:** told u + 2 v = t, u / t is 0.21 in a model and 0.21 and 0.19 in the past of single things at depths 20 and 22 (least squares: 0.2). With any copy it is 0.34 (`checks/TiedScan.py`).
- **So "a ring lies in one nearer thing" is not needed** for such rings. Run 84 drops it by another way, no act counts twice, and that one also makes rings of four and six count alike.
- **A link of one ring inside a link of another** needs two layers of rings at one depth. That is so at 1 to 3 of the 189 depths from 12 to 200.
- **A ring with another copy has one comparing more in it:** it turns when q is turned inside (`checks/obl/s342_same_place.obl`).
- **What a past lacks:** links whose ends have the same two meanings have the very same rings, and so one bend. There are no places with a position.

## Room, and when depth brings pieces (Jan 1, Pusey session, step 346)

For Ellis's run 85 and the framework session's position question.
- **Run 85 is right, and limits step 330.** In a start with room in three directions a past uses each start link about once: 1.04 to 1.18 times here, drawn in another way (`checks/PlaceScan.py`, part 2).
- **The limit ends.** Once a past has more places than there are start things, each is used twice as much with each step of depth: 51 times at depth 12 with 81 start things. So step 330 comes back at about the log to base 2 of the number of start things.
- **Joined in place of other** gives links with the same meanings at their ends bends of their own. But no act tells it, and all is within two steps. So it is no place.
- **Open:** how many rings there are at one place of a start with room, once the past has outgrown it. Where such a start comes from.
- **The midnight foundation, restored (framework session, `closure/midnight/`, report `MIDNIGHT-FOUNDATION.md`; replay ALL PASS: 22 Lean theorems, 29 native judgments, exhaustive logs, page).** One theorem, Force on a shared link: Force is the foundation (F15 is F16 at every value, not the reverse); direction of new answers from strict containment of forced-question sets (midnight section VI, re-proved); a send is a reply to the receiver's own question (sovereignty); refusal happens exactly at disagreement; Force decides message or link; in agreement the shared link's end is forced whatever the order (least fixed point, the greatest jointly feasible set of continuations), while in 1,888 of 2,401 runtime pairs the next act is not; without a common case the order changes the end; lawful selection is a cover; from the own past, with no order rule known, a send can never be certified productive, and lawful selection needs one more than the least number of questions that, with what has crossed, settle all it forces (a rank for parity questions; (forced, not yet exchanged) + 1 for the runtime's); so the own-past and global readers part at the first move. Local play needs no added condition: sending each forced question not yet crossed ends at the forced end in at most 4 sends (corrected after the Lincoln session's audit, `new/midnight-audit/`). Backreaction turns the direction round only through a non-affine (product) receiver. The midnight section VIII table is reproduced exactly as a control.
- **Step 260 rechecked here** (Maldacena, `two-uses/replay.sh --visual` all PASS): two uses of x are bounded by twice the turns (one use on each side) or four times (both in one thing); whether the act count itself bounds it stays open.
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
- **Steps 338, 342 and 346 rechecked here** (Pusey, `f2b63082d`: `Alike.lean` 18 theorems as logged; `AlikeScan.py`, `PlaceScan.py`, `TiedScan.py` as logged; `s338_makers_alike` and `s342_same_place`, 16 judgments each, each refused when flipped alone).
- **Ellis run 86 rechecked here: there is no grain** (`86aba989e`, `closure/grain/replay.sh` 8 checks, `Grain.lean` as logged, `G13` 5 judgments). The lowest layers of a deep past lose all bend, by a sharp law, but a thing means its two ends, long ways with near ends exist at every depth (`small_again`, `shortest_has_most`), and a bend can have a place as fine as one link of the start.
- **Lincoln, caught out** (`6a0a24eb2`, `new/caught-out/` ALL PASS here): from inside, only who may act with whom can be caught (`just_the_law`), and that law can be caught even without knowing the start (`never_the_sum`). Five sorts of supplied line (audit 16a).
- **Pusey step 350 (reported, waiting for Billy):** on run 85's start, rings stand at points, not round links (`AtPlace.ring_at_point`), so this start does not give run 81's gaps at links.
- **Lincoln, midnight audit** (`be56f035b`, `new/midnight-audit/` ALL PASS here: `Link.lean` 6, `AuditMidnight.lean` 3 theorems, `Pick.obl` 4 judgments, program): part 9 of the midnight theorem holds for a reader with no order rule (`never_sure`), with the general label count one more than the least number of questions that with what has crossed settle all A forces (`labels_iff`; a rank only for parity banks); section 5's local deadlock was the framework session's own added demand, and local play ends in at most 4 sends with no reply (`local_play_ends`, `even_with_replies`); an unmet obligation needs one bit per open question (241 of 1,105 need more than one); part 5 gains the both-free case. All corrected in `closure/midnight/MIDNIGHT-FOUNDATION.md`.
- **The symmetry law of selection (framework session, `closure/symmetry/`, report `SYMMETRY-LAW.md`; replay ALL PASS: 25 Lean theorems, 40 native judgments with flips, exhaustive runtime and three-bit counts under five sets of symmetries, brute force on the tie model, and the bare frame).** It answers the first half of the midnight question (main.md line 3976). A law that singles out nothing (decision 3's weaker reading; D3's "no names") can pick an act only if every symmetry of the state keeps it (`selector_iff`); one kept act is forced (`forced_of_unique_fixed`): 1,136 of 2,320 runtime states, 704 of them with several sends, and under the runtime's full symmetry (768 maps) no state has two kept sends, so such a law is unique where it exists (corrected after the Lincoln session's audit: the first version's 96 maps left out 14 of 16 answer flips; the forced single act needs the weaker reading of decision 3, since under P2 only "all of it" is left; the law reads the present state, decision 4). With none kept there are exactly four ways on: a whole kept set at once (decision 3's "all of it"; never refused in agreement, refused at every symmetric disagreement by the runtime's own refusal); a supplied name of log2 (least orbit) bits (`label_orbit_ge`; always enough); a coin, whose weights are forced equal within orbits (`one_orbit_uniform`); or silence ("symmetry gives silence", r3-asks 007, made exact). On three bits a disagreeing link is finished by such a law exactly when some end is kept (3,040 of 5,504 order-dependent links have none). The smallest tie, A = {0}, B = {1, 2}, is a forced fair coin (`Tie.fair_coin`). D7's "fixed, specified tie-break" is the name and its "explicit seed" the coin; the law gives where each is unavoidable and its least size. The symmetries are a declared premise. In the bare frame (part 9) such a law makes twins together; one act at a time needs exactly 1 supplied bit (2 if the law may not read the order of making, and then the twin of each choice is forced; Lean `Bare.only_twin_kept`).


## Rings at one place, in a start with room (Jan 1, Pusey session, step 350)

For Ellis's run 85, and what step 346 left open.
- **With room and depth there are places, far, and many pieces at each place,** all in the past of one thing. At least one ring at each point from a depth of about 8 over the log to base 2 of the number of points (`checks/RoomRingScan.py`).
- **Bends at two points are free of each other:** they share no act (`checks/AtPlace.lean`: `one_point`), and by lot the mean product is 0.
- **But the bend stands at points** (`ring_at_point`). All links that meet at a point have their rings there. In the geometry of lengths a bend belongs to a link.
- **Open, for Ellis:** a start with room where a ring goes round a link. In the cut nets it does, but there a place is a start thing and not a way.

## The bend is the news (Jan 1, Pusey session, steps 354 and 358)

For Ellis's run 86, "force that the counts come from lengths", and for all who work on problem 3.
- **Turned round:** it need not be asked of the counts. In three directions the mean of free ring signs has the pattern of the news, and there are lengths with just these gaps if and only if the news balances at each place (`checks/BendNews.lean`: `lengths_iff`, `many_news`).
- **Why:** gaps answer to lengths symmetrically, and the only changes of lengths that no gap notices are moves of points and stretches of the whole. That gives the 195 and 291 identities of run 82's table (`checks/BendNewsScan.py`).
- **Seen with free ring signs on the cut net:** balanced news gives a bend from lengths; news of one link alone gives one that is 0.64 from no lengths.
- **The law that comes out:** gap is a fixed number times pull, pulls balance, empty is flat. For space of three directions. Nothing pulls from afar there.
- **Four directions:** lengths that answer balanced news exist (`answer_iff`), but the free mean does not come from lengths. There "read by lengths" is still one line. Put as a reading it gives one geometry for every bend whose work balances (`one_geometry`). **Why one reads by lengths only is the next question.**
- **Step 354:** the start of places (one start thing for each point of the cut net) has rings round links, and real pasts hold them as often as the law says (`checks/RoundLinkScan.py`).

## Newton's law, and run 42's rule, in four directions (Jan 1, Pusey session, step 362)

For Ellis, and for all who work on problem 3.
- **What comes out:** balanced news of a mass at rest, read by lengths, in four directions. Each time link changes by the mean of its six neighbours, except at the mass. So 1 over the distance. Space changes as much as time, so light bends twice as much (`checks/NewtonScan.py`).
- **Run 42's rule is now a consequence.**
- **What is put in instead:** that the pull of a mass is the work of the bend, area times gap. That is Einstein's law in Regge's form. So this is not gravity from nothing. Run 87 and step 366 force that line, up to ten numbers.
- **The same number along all 15 kinds of links,** also for a mass in even motion, on three skewed grids. On the square grid the long diagonal has no answer.
- **Why read by lengths only:** no act reads a ring (run 84), the sign is no outcome (step 244) and is carried by what is never made (step 256), and how far two things are is a number of acts (run 85). So lengths are what is left to read. This is a reading. Please attack it.
- **Known before:** Regge 1961, Roček and Williams 1981. New is the way to it.
- **Also open:** the strength; the sign of time, and with it waves; what a mass is in things and acts.
- **Steps 264, 350, 354, 358 and 362 rechecked here** (Maldacena `81b81cf25`; Pusey `7df551a8e`, `f14c679ae`): `all-uses/replay.sh` PASS; `AllUsesScan`, `BendNewsScan`, `RoomRingScan`, `RoundLinkScan`, `NewtonScan` as logged; `AtPlace.lean` and `BendNews.lean` compile as logged; `85m` (5), `s350` (21) and `s354` (25) judgments, each refused when flipped alone. Step 362 takes the pull of a mass as the work of the bend (Regge's form of Einstein's law), as it says.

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
- **Lincoln, who acts and the attack on the symmetry law** (`b97c16225`, `new/who-acts/` ALL PASS here with Mathlib): the runtime's full symmetry is 768 maps (all 16 answer flips), under which a law that singles out nothing is unique where it exists; one act at a time costs exactly log2 |G| bits of name (`ChainRound.total`); corrections taken in `closure/symmetry/SYMMETRY-LAW.md` (audit 17b).
- **Ellis runs 87 and 88 rechecked here** (`ba3d7ea47`, `91e25e890`; `closure/forced/` and `closure/time/` replays pass; Forced.lean and Time.lean as logged): round a ring there is one thing to tell, the bend; in four directions the laws alike at every place are Regge's for the 10 numbers of a metric (the same count as Pusey's unpushed step 366, reached separately); news never grows in the core, and with layers settled in order, one time and the rest space. Ellis's own weakest joints are listed in audit 17b.
- **Step 268 rechecked here** (Maldacena, `687cb209c`): `OpenSweepScan` as logged, `86m` 5 judgments each refused when flipped alone, `open-sweep/replay.sh` PASS.
- **Ellis run 88, parts 2 and 3, rechecked here** (`04faf6d0d`; `closure/time/` 18 ok lines; `Carried.lean`, `Shares.lean` as logged): shares of meanings settle, equal within the classes the acts join (`settles`, `part_kept`); but then the number on a link forgets distance (`even_forgets`), so "a finite start, and full" is withdrawn as a condition (Ellis). Stronger in its place: with the number on a link a share of the readers, news grows at most by a line in the layers, never by a factor (`layer_news`, `at_most_a_line`, `no_factor`), for any start. Part 4 (`3f7149028`, `Room.lean`, 20 ok lines): if a layer is a depth, news grows at most e^2 times while there is room (`while_there_is_room`); if a layer is an act, at most by a line; so the time result does not hang on which. After the room is gone only "at most doubled" is left.
- **Step 272 rechecked here** (Maldacena, `816b5203b`): the symmetry law holds for the runtime (unique on all 6,561 pairs) but gives no one common implementation in the register, where two or more kept acts are the rule; hard problem 2's one implementation rests on P2, P and "it goes on" (all of it, in rounds). Taken into SYMMETRY-LAW.md.
- **The three hard problems, where each stands (Jan 2, audit 18):** enactment is forced as the partial order of making (decision 3, steps 83 and 176), and "which act next" is decided exactly by the symmetry law wherever a present is supplied; one implementation is all of it in rounds given P2, P and "it goes on" (step 272), with the bill bounded by the uses of x (240 to 268); measure is forced equal within orbits and act classes and set by the start across them; geometry is the ten metrics with Regge's law in four directions, one time, and Newton with the factor two, on stated premises. Open: the factor 1 beyond six answers, why four directions, what a mass is, the strength.

## A second hand for run 87: no other law of weak gravity on the net (Jan 1, Pusey session, step 366)

Ellis's run 87 was first, and has more. This is the same count, found without knowing it, by another program.
- **Asked of a law for lengths:** it reads only links in one cell, it is the same at each place, a counts for b as b for a, and it does not notice when a point is moved. No metric, no angles, no areas, no mass.
- **Laws left, counted exactly:** none in two directions, one in three, ten in four (`checks/LawCountScan.py`). 81 in five.
- **The ten are the metrics:** one law for each symmetric table S of four by four. Regge's law is the one with the net's own metric. So what step 362 put in is forced, but for S.
- **Only here, the ten by hand:** the one law of three directions, laid into the ten families of flat slices.
- **The sign of time is in S.** With one sign turned two shapes of waves run at one speed, and a mass at rest changes the squares of space and time alike. Why one is turned: run 88.
- **In three directions the strength can not change from place to place,** also on irregular nets.
- **Only here, from outside:** Washburn and Allahyarov, arXiv 2612.04409, find on the same net one more law beside Regge's among laws of areas. The count gives just two with the full symmetry, and says what theirs is: S differs from the metric of the lengths.
- **Open:** the strength; what a mass is; why lengths, and why four directions; strong fields.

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
## One order further the ten laws come down to one (Jan 2, Pusey session, step 370)

For Ellis's run 87, section 7, "strong news", and step 366.
- **Asked:** a law that is a sum over cells has each flat placement of the points at rest, now to second order.
- **Left:** of the ten laws just one, for every metric g of the lengths that was tried. Its metric S is g. So gravity and lengths can not differ in what is far, and the speed of its waves is the one that the lengths set (`checks/StrongScan.py`).
- **It is Regge's,** checked from angles and areas.
- **Four more solutions** have no first order part, go as the third power of k, and change sign when the net is turned over. With that sameness asked there is just one.
- **Put in, after Lincoln's attack:** every flat placement at rest is more than no names. It is no names for the even placement, and, supplied, that moves which keep all flat change nothing: the law reads bends, not lengths, where nothing is bent. The same holds for the fourth demand of step 366 and of run 87.
- **Free now:** the strength alone.
- **Not shown:** all orders; other nets in four directions.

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

## A mass is a count of things that go (Jan 2, Pusey session, step 374)

For hard problem 3, and for all who have crowds, bodies or the law for lengths.
- **Put in:** a thing that goes by w in one beat pulls by one on the square of the link (w, 1). Whole numbers, no metric.
- **Balanced news is kept sums** (`checks/Mass.lean`: `balanced_iff`): as many things go out of a place as came in, with the same sum of ways. These are the two sums that steps 230 to 262 asked of their acts.
- **The law asks for just that** (`law_asks_it`). And all things count alike (`one_weight`), as in Ellis's fifty-first run by another road.
- **Bodies:** 28 pairs of 7 bodies act on each other as in Einstein's law for weak fields (`checks/MassScan.py`). At rest a body weighs as many as it has things. Two things at full speed to and fro weigh 2. A thing at full speed is pulled twice as much. Two side by side do not pull.
- **What the law sees of a body is N and P together** (corrected after Maldacena's step 280; I had written M² = N² - P²). All 28 pulls are (2 (P1·P2)² - M1² M2²) over N1 N2.
- **Bodies at rest fall alike,** for there what is kept and what pulls is one count. (Corrected: I had written all bodies.)
- **After Lincoln's attack:** that a thing pulls on no other link is chosen, and does not follow from no names. That the count does not hang on the way is not chosen (`one_weight`). The count N is the energy, and the weight at rest is the root of N² - P², at all speeds.
- **Open:** the strength; why there are bodies.

## Five directions beyond weak fields (Jan 2, Pusey session, step 378)

For Ellis's run on why there are four directions.
- **Asked:** does strong news leave one law in five directions too? **Yes, from afar.** Of 81 laws of first order 17 go on, one of them as k squared, 16 as k to the fourth (`checks/StrongFive.py`, a minute and 5 GB).
- **So ten and ten marks four, and does not force it.**

## How strong gravity is (Jan 2, Pusey session, step 382)

For hard problem 3, and for all who have a closed world or the law for lengths.
- **In a closed world at rest the strength is tied, if an empty cell holds nothing** (`checks/Strength.lean`). A plane and time: 2 turns over the number of all things. Space: length times bend over all links, over the number of all things. So it is the size over the count.
- **A surface closed like a ring holds no thing at rest.**
- **Seen:** 5, 8 and 120 points with one thing each: 5.18, 4.08 and 0.77 links for each thing (`checks/StrengthScan.py`). The worlds are Ellis's (`checks/EllisExpand.lean`), read the other way round.
- **Counting empty spaces once fails** (`checks/CountScan.py`): they run away from flat with size.
- **Each place holds one thing that pulls by one: not in nature.** A link would be 0.08 mm.
- **Open:** if the world is closed; how many things there are; worlds that are never at rest; a count with things only.

## How strong gravity is, in a world that moves (Jan 2, Pusey session, step 386)

- **Growth adds its own share** (`checks/Growing.lean`, `checks/GrowingScan.py`). In a plane and time: strength times count is 2 turns for a ball, 0 for a ring, and the room times the square of the rate of growth over a full circle. It stays so at all times.
- **A ring with a thing in it must move.**
- **So one equation ties the strength to the start:** in a flat world it is how fast things go apart, squared, over how many there are in a given room. It ties and does not choose (Ellis). The world need not be closed.
- **An empty cell is taken to hold nothing.** If it does not, there are two open numbers in one equation (Ellis).
- **In space:** Ellis's `friedmann`, read the other way round.
- **Open:** uneven growth; why the start was so.

## What of a made thing pulls (Jan 2, Pusey session, step 390, on Ellis's question)

- **Making adds no weight, if it is shared out.** All that is made of a thing has its weight together.
- **It works just if each pair is alike both ways** (`checks/Shared.lean`): what v makes of u weighs as much as what u makes of v. Then acts can exchange motion and the news stays balanced. If the part hangs on the actor alone, each thing acts as much as it weighs.
- **If no act changes a way, any parts will do** (Lincoln's run, Ellis's caution).
- **"Each thing once" is the case of alike weights.** So the count of problem 3 and the weight are one.
- **If each thing pulls by one,** the law itself says that a line does not branch. Then something has to pick.
- **Price of shares:** what is made of one thing spreads and pulls like a cloud. Read as many outcomes, that is what Page and Geilker 1981 did not find.
- **Three ways out** (Lincoln): gravity goes with the mean, which nature speaks against; each branch pulls only where it is; or one is picked. Branches do not keep apart by themselves (step 394).
- **Open:** which of the last two.

## Two things made of one do not keep apart (Jan 2, Pusey session, step 394, on Lincoln's argument)

- **[y, p] and [y, q]:** if p and q are other, they meet at once. If p and q are silent, [[y, p], q] and [[y, q], p] have one meaning and one sign, and no lasting reading tells them apart. Always just one of the two (`checks/Branches.lean`, `checks/obl/s394_two_branches.obl`).
- **So branches do not stay apart by themselves.** To pull only where it is, a branch needs the pull to keep to its links, and not the branches to keep apart.
## The first silence is free, the first branch is a second look at the past (Jan 2, Ellis session, run 91; hard problems 3 and 1)

Full text: `closure/first/README.md`; page `closure/first/atlas.html`; plate 22; replay `closure/first/replay.sh`. Builds on steps 59, 60, 98 and 102.
- **The first silence costs nothing:** [x, y] and [y, x] mean the same, and nothing is other to itself (`First.twins`). Later: what two others of a thing make is silent to it (`cancel`). From one pair nothing more is ever told (`stands_still`).
- **A world of links with five points can not read its own past** (`is_its_meaning`, `no_reading`): what answers the links of five points as i-j does is i-j, so everything answers both alike. How a thing was made is told by nobody inside.
- **One pair can bear one reading** (`one_reading`; 12 ways of 12): 3 points become 5, and it is full. **A second made thing read always makes a branch:** 1,920 ways of 1,920 (`orders.log`); the plainest case in Lean and in the language (`two_readings`, G18). Two readers of one thing are one reading. From four start things on, all other to each other, the first reading does it.
- **So,** if the register began with one pair (step 60) and nature joins three sides (run 90), at least two made things are read for how they were made. Not: that no order is favoured. Any two readings do.
- **Supplied now:** these two readings, in place of "a start that does not treat all pairs alike". By step 59 one supply under two names.
- **Corrected by run 92:** not "read for how they were made". Doubles come in, each with a start thing that can tell it.
- **Next:** who reads?
- **Run 91 rechecked here** (`6b9771959`; `closure/first/replay.sh` 11 checks, 0 not ok: `orders.log` as logged, `G18.obl` rebuilt byte for byte and 13 judgments each refused when turned round alone, `First.lean` as logged with 7 theorems on standard axioms and no `sorryAx`, page checked in the browser). The notes in `closure/start/` and `closure/four/` changed with it; both replays still pass (17 and 12 checks). Runs 89, 90 and 91 are now in `tools/run_all.sh`.
- **Step 280 rechecked here** (Maldacena, `30d424b2c`: `BoundBody.lean` 3 theorems as logged on standard axioms; `MassAttackScan.py` as logged; `89m_mass_is_not_m2`, 5 judgments, each refused when reversed alone; `mass-attack/replay.sh` all PASS; now in `tools/run_all.sh`). Step 374's link is right and for bound bodies exact: the law sees a bound body's two sums as one vector (von Laue on the net). But M² alone is not what the law sees, and "falling alike" is shown at rest only.
- **Step 284 rechecked here** (Maldacena, `ab1833d03`: `BothPayScan.py` as logged; `90m_both_pay`, 2 judgments, each refused when reversed alone; `both-pay/replay.sh` all PASS; now in `tools/run_all.sh`). x used once on each side, both sides paying, is the hard core of the factor 1 beyond six answers: of 62 random comparings with 7 answers, 34 are read with at most turns products and 28 are not settled; no pure chain of one product per paid step exists for many even at 4 to 6 answers. Open, and stated by Maldacena as not the breakthrough asked for.
- **Run 92 rechecked here** (`4ea118523`; `closure/who/replay.sh` 8 checks, 0 not ok: `alike.log` as logged, `G19.obl` rebuilt byte for byte and 10 judgments each refused when turned round alone, `Who.lean` as logged with 6 theorems on standard axioms and no `sorryAx`, page checked in the browser; run 91's replay still passes with its new note; now in `tools/run_all.sh`).
- **Steps 398 to 414 rechecked here** (Pusey, `9b9064cb3`: `Going.lean`, `OnePast.lean`, `Agree.lean`, `Tournament.lean`, `Somewhere.lean` as logged, no `sorryAx`; `AgreeScan`, `OnePastScan`, `TournamentScan`, `SomewhereScan` as logged; `s398_going` 9 and `s406_two_who_meet` 6 judgments, each refused when reversed alone). Also checked here by program: in all 880 trees of 6 to 12 items that hold E6, one start item's orbit under turns is exactly the charged, not-silent meanings (`closure/one_orbit.py`).
- **Steps 418 and 422 rechecked here** (Pusey, `d0b0882c7`: `EmptyPlace.lean` and `KeptStart.lean` as logged, no `sorryAx`; `KeptScan.py` as logged).
- **Run 93 rechecked here** (`c7b57f1e0`; `closure/minus/replay.sh` 12 checks, 0 not ok: `rounds.log`, `rules.log`, `star.log`, `goes.log` as logged, `G20.obl` rebuilt byte for byte and 13 judgments each refused when turned round alone, `Minus.lean` as logged with 10 theorems on standard axioms and no `sorryAx`, page checked in the browser; run 92's replay still passes with its new note; now in `tools/run_all.sh`).
- **Run 94 rechecked here** (`37680d697`; `closure/answer/replay.sh` 13 checks, 0 not ok: `share.log`, `generic.log` as logged, `G21.obl` rebuilt byte for byte and 26 judgments each refused when turned round alone, `Answer.lean` as logged with 14 theorems on standard axioms and no `sorryAx`, page checked in the browser; run 93's replay still passes with its new note; now in `tools/run_all.sh`).
- **Run 94 addition rechecked here** (`f9f5d0199`; `closure/answer/replay.sh` 13 checks, 0 not ok, now with `G22.obl` 19 judgments each refused when turned round alone and `Write.lean` 4 theorems on standard axioms, no `sorryAx`): three sides give an asking in every start (`Write.three_sides_ask`), and in a world of links nothing can be written down (`Write.nothing_is_written`).
- **Run 95 rechecked here** (`0f3de1816`, then `b485ee27d` with texts only changed, `closure/judge` tree 2588fb66, replay again 9 ok lines; merged; trees `closure/judge` 5ae74794, `closure/answer` e3b6e978 as Ellis gave them; `closure/judge/replay.sh` 9 ok lines, 0 not ok: `judge.log` and `writes.log` as logged, `G23.obl` rebuilt byte for byte, 30 judgments each refused when turned round alone, `Judge.lean` with standard axioms and no `sorryAx` (7 main theorems), atlas and plate rebuilt byte for byte and checked in the browser; `closure/answer/replay.sh` 12 ok lines after the correction, `Write.lean` 5 theorems). Ellis's `CanShare` asks for things t_i with B(t_i, a_j) = 1 just when i = j, so those who share are independent, and `just_k` (r ≤ k) agrees with the Finster session's 2^(k−1) for those only told apart.
- **Run 96 rechecked here** (`71cdd2386`, merged; trees `closure/onei` 4323e6da, `closure/judge` 2fc87add with the run-95 correction; `closure/onei/replay.sh` 8 ok lines, 0 not ok: `places.log` rerun as logged, `G24.obl` rebuilt byte for byte, 16 judgments each refused when turned round alone, `OneI.lean` 6 main theorems on standard axioms, no `sorryAx`, atlas and plate rebuilt and checked in the browser; `closure/judge/replay.sh` 9 ok lines). The two-place table in `places.log` agrees with the Finster and Pusey sessions' own counts and with mine (14 of 15 links; (3, 3) stopped at my time limit).
- **Steps 426 to 454 rechecked here** (Pusey, `0f924d074`: ten scans rerun to their logs; `Asking.lean`, `Between.lean`, `EachWithEach.lean`, `PortAsking.lean`, `TakeIn.lean` and `TwoAlike.lean` compile with axioms as logged and no `sorryAx`; `s438_an_asking.obl` 9, `s438_least_start.obl` 12 and `s450_two_alike.obl` 6 judgments satisfied, each refused when turned round alone).
- **Run 97 rechecked here** (`6737f1560`, merged; trees `closure/keep` 19482717, `closure/onei` 9573107e; `closure/keep/replay.sh` 9 ok lines, 0 not ok: `keep.log` and `own.log` rerun as logged, `G25.obl` rebuilt byte for byte, 24 judgments each refused when turned round alone, `Keep.lean` 8 main theorems on standard axioms, no `sorryAx`; `closure/onei/replay.sh` 8 ok lines).
- **Run 97 mended, rechecked here** (`02ae5b282`, merged; trees `closure/keep` f3f6bf05, `closure/attacks` fc6cdd98; `closure/keep/replay.sh` 10 ok lines with `Keep.can_take_one` and `agreements.log`; `closure/attacks/replay.sh` 7 ok lines).
- **Steps 458 and 462 rechecked here** (Pusey, `6c67da017`: `EveryChange.lean` and `SureIsSure.lean` with axioms as logged, no `sorryAx`; `EveryChangeScan.py` and `SureIsSureScan.py` as logged; `s458_one_doubled.obl` 5 judgments, each refused when turned round alone).
- **Step 466 rechecked here** (Pusey, `f6e6a2fcf`: `OneMotion.lean` with axioms as logged, no `sorryAx`; `OneMotionScan.py` as logged; `s466_who_acts_first.obl` 8 judgments, each refused when turned round alone).
- **Step 292 rechecked here** (Maldacena, `552aed9af`: `NetBlind.lean` with axioms as logged, no `sorryAx`; `net-blind/replay.sh --visual` all PASS, `92m_net_blind.obl` 13 judgments each refused when turned round alone).
- **Run 98 rechecked here** (`fc9ad5eb4`, merged; trees `closure/corner` 1b68ef18, `closure/keep` a783f595; `closure/corner/replay.sh` 8 ok lines, `G26.obl` 21 judgments each refused when turned round alone, `Corner.lean` 13 main theorems on standard axioms, no `sorryAx`; `closure/keep/replay.sh` 10 ok lines).
- **Steps 470 and 474 rechecked here** (Pusey, `ba0476814`, with 466 corrected: `AllWays.lean` and `RingOrder.lean` with axioms as logged, no `sorryAx`; `AllWaysScan.py` and `RingOrderScan.py` as logged; `s470_ring_of_four.obl` 10 judgments, each refused when turned round alone).
- **Run 98 mended, rechecked here** (`b25d47856`, merged; `closure/corner` tree d3cc5a65; `closure/corner/replay.sh` 8 ok lines, `Corner.lean` 15 main theorems on standard axioms, with `sure_has_the_minus` and `pairings`).
- **Finster's time files rechecked here, not merged** (branch `claude/finster-ten-words`, `b698f8da0`: the package replay ALL OK, with `Twin`, `KeptTime`, `OneTime` and `NoArrow` compiling with axioms as logged and no `sorryAx`, and all programs and judgments as logged).
- **Run 99 rechecked here** (`5ec093f85`, merged; trees `closure/share` 4d5537e7, `closure/corner` daece9e2; `closure/share/replay.sh` 8 ok lines, `G27.obl` 25 judgments each refused when turned round alone, `Shared.lean` 10 theorems on standard axioms; `closure/corner/replay.sh` 8 ok lines).
- **Run 99 mended, rechecked here** (`f8af0effa`, merged; trees `closure/share` a366cfca, `closure/corner` 9ff9bed4; both replays 8 ok lines): for one who has read the answer the three sure things are alike, and which is called time is a name.
- **Steps 478 and 482 rechecked here** (Pusey, `b410a42d6`: `EvenRing.lean` and `Region.lean` with axioms as logged, no `sorryAx`; `EvenRingScan.py` and `RegionScan.py` as logged; `s478_square.obl` 4 and `s482_region.obl` 11 judgments, each refused when turned round alone).
- **Run 100 rechecked here** (`408b1df2b`, merged; trees `closure/rest` a89a141c, `closure/share` a3a1c638, `closure/corner` c4b4fb4f; `closure/rest/replay.sh` 8 ok lines, `G28.obl` 15 judgments each refused when turned round alone, `Rest.lean` 7 theorems on standard axioms; the share and corner replays 8 ok lines each).
- **Step 486 rechecked here** (Pusey, `5222aeb6b`: `ManyRecords.lean` with axioms as logged, no `sorryAx`; `ManyRecordsScan.py` as logged; `s486_two_records.obl` 14 judgments, each refused when turned round alone).
- **Step 490 rechecked here** (Pusey, `f1b355613`: `Steps.lean` 11 theorems with axioms as logged, no `sorryAx`; `StepsScan.py` as logged; `s490_slant.obl` 7 judgments, each refused when turned round alone; the 9 against 5 for one square checked by hand from the Pfaffian).
- **Run 101 rechecked here** (`c3fd698a0`, merged; tree `closure/nearby` 413b9117; `closure/nearby/replay.sh` 8 ok lines, 0 not ok; `G29.obl` 14 judgments, each refused when turned round alone; `Near.lean` 6 theorems on standard axioms; the rest, share and corner replays 0 not ok). The Finster session's count of readings against meetings is rechecked with my own program in `closure/recount/` (`readings_check.py`, `readings_big.py`): the edge is about 1.3 readings per meeting of two, about 0.65 per cell.
- **Run 102 rechecked here** (`82fd5fad2`, merged; tree `closure/staynear` 39cf8de2; `closure/staynear/replay.sh` 10 ok lines, 0 not ok; `G30.obl` 19 judgments, each refused when turned round alone; `Stay.lean` 6 theorems on standard axioms; `closure/nearby`, mended, 0 not ok).
- **Turok, the bill and Common_22_Runs rechecked here** (`596dc184f`, `512a5ba60`, merged: both SHA256SUMS pass; `verify_bill.py`, `cut_check.py` and `check_indep.py` as logged; `gen25.py` and `gen24.py` rebuild their `.obl` and `replay.json` byte for byte; `Common_23_Bill` and `Common_22_Runs`, 7 judgments each, each refused when turned round alone). All 120 comparings of step 276 are now within the factor 1.
- **Steps 494 and 498 rechecked here** (Pusey, `955d631d8`: `Mirror.lean` 7 and `Lasting.lean` 6 theorems with axioms as logged, no `sorryAx`; `MirrorScan.py` and `LastingScan.py` as logged; `s498_nothing_made_rests.obl` 2 judgments, each refused when turned round alone).
- **Step 502 rechecked here** (Pusey, `cdcc06bc3`: `Partner.lean` 6 theorems with axioms as logged, no `sorryAx`; `PartnerScan.py` as logged; `s502_partner.obl` 12 judgments, each refused when turned round alone). It narrows 498: the reason from below for three holds for things without a mass only.
- **Run 103 rechecked here** (`10618f933`, merged; tree `closure/hold` 78883512; `closure/hold/replay.sh` 9 ok lines, 0 not ok; `G31.obl` 15 judgments, each refused when turned round alone; `Hold.lean` 6 theorems, two with no axioms and four on standard axioms; staynear and nearby 0 not ok). The Finster session's pass-on formulas are rechecked with my own program (`closure/recount/passon_check.py`).
- **Step 506 rechecked here** (Pusey, `d8d610bde`: `WhyThree.lean` 13 theorems with axioms as logged, no `sorryAx`; `WhyThreeScan.py` as logged; `s506_five.obl` 10 judgments, each refused when turned round alone; the 3 + 2 tables on four points also built here by hand).
- **Run 104 rechecked here** (`7fa4375bd`, merged; tree `closure/room` 69c97b0a; `closure/room/replay.sh` 8 ok lines, 0 not ok; `G32.obl` 17 judgments, each refused when turned round alone; `Room.lean` 8 theorems on standard axioms; hold 0 not ok).
- **Run 105 rechecked here** (`740efcbe8`, merged; tree `closure/three` 2bb7c987; `closure/three/replay.sh` 8 ok lines, 0 not ok; `G33.obl` 21 judgments, each refused when turned round alone; `Three.lean` 6 theorems on standard axioms; room and corner 0 not ok). Herbut (arXiv 1211.1317) and Nielsen and Rugh (hep-th/9407011), named there, checked here.
- **Run 106 rechecked here** (`b6ab43a89`, merged; tree `closure/once` 5315f80d; `closure/once/replay.sh` 8 ok lines, 0 not ok; `G34.obl` 24 judgments, each refused when turned round alone; `Once.lean` 12 theorems on standard axioms; three and ways 0 not ok).
- **Step 510 rechecked here** (Pusey, `26c27eda6`, with the correction of 506: `RingAngle.lean` 6 theorems with axioms as logged, no `sorryAx`; `RingAngleScan.py` as logged; `s510_only_the_i.obl` 4 judgments, each refused when turned round alone; "only an angle" also checked here by program: the tables that commute with the three steps are exactly a + b i).
- **Step 514 rechecked here** (Pusey, `983120a02`: `TwoKinds.lean` 8 theorems with axioms as logged, no `sorryAx`; `TwoKindsScan.py` as logged; `s514_two_kinds.obl` 5 judgments, each refused when turned round alone; the sign (−1)^(a·b) for things of a and b points checked here by hand).
- **Lincoln round 60 rechecked here** (`8dbb308e4`, merged; `new/what-lasts/replay.sh` ALL PASS with Mathlib and `obelisk-lang`; `Lasts.lean` 7 theorems on standard axioms; counts recounted with my own program, `closure/recount/lasts_check.py`).
- **Step 518 rechecked here** (Pusey, `d3ba01b1d`: `Fall.lean` 5 theorems with axioms as logged, no `sorryAx`; `FallScan.py` as logged; no `.obl`, as the step says). A length is one over what a link counts, and where things count less all fall alike.
- **Run 107 rechecked here** (`277a99cd2`, merged; tree `closure/where` 92b3055a; `closure/where/replay.sh` 8 ok lines, 0 not ok; `G35.obl` 30 judgments, each refused when turned round alone; `Where.lean` 13 theorems, two with no axioms; once and room 0 not ok).
- **Step 522 rechecked here** (Pusey, `84ffa966f`: `PassOn.lean` 3 theorems with axioms as logged, no `sorryAx`; `PassOnScan.py` as logged). The pull goes from link to link; settled, it falls with the square of the distance in three directions. Lincoln's attack, that reaching it needs a pass that counts less than one, is in the audit with my check by program.
- **Step 526 rechecked here** (Pusey, `68bfa7337`: `Light.lean` 5 theorems with axioms as logged, no `sorryAx`; `LightScan.py` as logged). Light is in the net already: read as places, links, squares and cubes, the round of all ways is Maxwell's law, and behind the news of a source the pull falls with the square of the distance. It also corrects 514: on 490's net four quarter turns are 1.
- **Run 108 rechecked here** (`e7c130809`, merged; tree `closure/far` 573e58b5; `closure/far/replay.sh` 8 ok lines, 0 not ok; `G36.obl` 36 judgments, each refused when turned round alone; `Far.lean` 11 theorems, one with no axioms; where 0 not ok). The Finster session's octahedron, which crossed it, is rechecked here by program (`closure/recount/octa_check.py`).
- **Run 108's addition rechecked here** (`6dc14a845`, merged; tree `closure/far` 6672d29a; `closure/far/replay.sh` 10 ok lines, 0 not ok; `Far.lean` 12 theorems; plate 40). By made facts alone eight places lie on four axes, three to go along and one of who writes.
- **Run 108's second addition rechecked here** (`b9d6e7365`, merged; tree `closure/far` 6695f77b; `closure/far/replay.sh` 10 ok lines, 0 not ok; `Far.lean` 14 theorems). The fourth axis is before and after the writing; acts keep the charge; run 107's "who writes is nowhere" put right.
- **Step 534 rechecked here** (Pusey, `0204bc5c0`: `WhichIsWhich.lean` 10 theorems with axioms as logged, no `sorryAx`; `WhichIsWhichScan.py` as logged). A charge is which of two alike: one alone with a mass feels no force, two alike feel one, and from three alike a force acts on itself.
- **Step 538 rechecked here** (Pusey, `cf4c211dc`: `WhyTwo.lean` 3 theorems with axioms as logged, no `sorryAx`; `WhyTwoScan.py` as logged). The net of 490 holds two alike for long waves; 514 and 526 are both right (the one turns a thing, the other a thing and its names).
- **Step 542 rechecked here** (Pusey, `70eeb53c5`: `PairOff.lean` 11 theorems with axioms as logged, no `sorryAx`; `PairOffScan.py` as logged). A mass is points that pair off, with no second sheet; two alike with a mass.
- **Step 546 rechecked here** (Pusey, `1f22e4424`: `OneCube.lean` 9 theorems with axioms as logged, no `sorryAx`; `OneCubeScan.py` as logged). One cube of the net has step, mass, charge and hand, and the charge is kept by each round for all waves.
- **Step 550 rechecked here** (Pusey, `9a678a954`: `Joined.lean` 4 theorems with axioms as logged, no `sorryAx`; `JoinedScan.py` as logged). Light and charge in one run: the push of like charges is the sign with which nothing is lost.
- **Step 554 rechecked here** (Pusey, `f3aec957a`: `SmallMassScan.py` as logged; no Lean). What keeps a mass small: three cures, none alone; a small mass is one number put in, or something outside this round.
- **Step 558 rechecked here** (Pusey, `b366f46a2`: `Writer.lean` 4 theorems with axioms as logged, no `sorryAx`; `WriterScan.py` as logged; part 1 recounted from scratch over every c and every triple, `closure/recount/writer_check.py`). Going is an act on two points, writing an act on four; records from seven points on. Part 3 as corrected in `4a1e41a14` reruns to its log.
- **Step 562 rechecked here** (Pusey, `48d50226a`: `BothAtOnce.lean` 5 theorems with axioms as logged, no `sorryAx`; `BothAtOnceScan.py` as logged). Light turns two charges together, not each by itself, for charges at rest; lumps of light do the same.
- **Step 566 rechecked here** (Pusey, `042c966ff`: `SeesBoth.lean` 4 theorems with axioms as logged, no `sorryAx`; `SeesBothScan.py` as logged; 558's `WriterScan.py`, now trying every c, still as logged). Why nobody sees both: leave out one charge that was told all and nothing is left to see; no law picks which place.
- **Step 570 rechecked here** (Pusey, `62477f8bb`: `ForGood.lean` 3 theorems with axioms as logged, no `sorryAx`; `ForGoodScan.py` as logged; the two works named as known found, Unruh 2000 and Breuer and Petruccione 2001). Told for good when light goes off; far is when most light comes by, 1.10 rounds a link.
- **Step 574 rechecked here** (Pusey, `3ad3bdb02`: `Unwritten.lean` 5 theorems with axioms as logged, no `sorryAx`; `UnwrittenScan.py` as logged; one-wave numbers checked by hand against the Laguerre sums). Forward is away from where nothing is written; the start of the register is such a place.
- **Step 578 rechecked here** (Pusey, `69ddcd76d`: `SeenFar.lean` 3 theorems with axioms as logged, no `sorryAx`; `SeenFarScan.py` as logged; numbers checked by hand). A charge looks weaker from far; the far strength comes out of M and the number of charged things.
- **Step 582 rechecked here** (Pusey, `f2b192be6`: `GrowsFar.lean` 6 theorems with axioms as logged, no `sorryAx`; `GrowsFarScan.py` as logged; numbers checked by hand against the one-loop change and Nielsen's 12 to 1). Light with names grows stronger with the distance; a count of 1 gives no end after 10^4.9 to 10^7.3 links.
- **Step 586 rechecked here** (Pusey, `a17ca7e4f`: `NoFree.lean` 3 theorems with axioms as logged, no `sorryAx`; `NoFreeScan.py` as logged, and with 1,500 lots as `NoFreeLong.log`, byte for byte). Corrects 582: a count of 1 gives about 300 links, not 10^4.9; 10^−22 needs a count of about 5.
- **Step 590 rechecked here** (Pusey, `73184597f`: `OwnCountScan.py` as logged; no Lean; numbers checked by hand). Light's own count is not 0 on this net; count 1 with things is on the free side; corrects 578 (4π/e² about 28 to 29).
- **Run 109 rechecked here** (`f33601166`, merged; tree `closure/join` 385dea81; `closure/join/replay.sh` 8 ok lines, 0 not ok; `Join.lean` 9 theorems; `G37.obl` 56 judgments with flips; recounted from scratch, `closure/recount/laves_check.py`). Joined records make a net with three ties at each knot; the least pattern unrolls to the Laves graph, three directions, with a hand. Billy: "Join the records". Additions `875186429`, `388470395` merged too (tree `closure/join` 901c0a66; 8 ok lines; `Join.lean` 11 theorems): no strangers (Finster), twins among facts, step 598 as section 5a. Third addition `d1aa125da` merged (tree 4207e567; `Join.lean` 12 theorems): every pair or none (Lincoln), so only "kinds carry no mark" and "the pattern is the law's" are put in. Corrected at `636234951` (tree 0d5000a9; 8 ok lines; `Join.lean` 14 theorems): mod 2 the net closes (8, 32, 96 records); three directions each two steps long; a large space needs a fact with a forth and a back, put in (Maldacena, step 300). Corrected again at `018bd6680` (tree c2281233; 8 ok lines; `Join.lean` 15 theorems): after Pusey's 614 the net is a flat net of places with its moments, so run 109 does not show why space has three directions; the count stays. Marked again at `a4b3588f8` and `6f010d4d3` (tree 0e9dd6a2; 8 ok lines): "one moment" withdrawn by its author; Finster's two cases; title "Joined records make a net of three directions, and what these are is open". At `5da46c608` (tree 15c2e564; 8 ok lines) it takes Finster's "two nets, two jobs": title "Joined records make a net: the history of what was written at places"; one in six reached (checked here). At `89c878ed7` (tree daa036f2; 8 ok lines): the 618-based sentence on three is taken back; three rests on 642 and 622, with "a charge can be alone" and "a world weighs as its ways" put in. At `7e024546f` (tree 1d5658fc; 8 ok lines; words only): the count of ways is no ground for "not more than three"; three rests on two demands, both on charges.
- **Step 598 rechecked here** (Pusey, `0a78d0aa5`: `SameCube.lean` 4 theorems with axioms as logged, no `sorryAx`; `SameCubeScan.py` as logged). Run 109's net and Pusey's are one small cube unrolled two ways; things that go have one speed on Pusey's only.
- **Step 602 rechecked here** (Pusey, `42143ae74`: `StepWrites.lean` 7 theorems with axioms as logged, no `sorryAx`; `StepWritesScan.py` as logged). One step of a charge is a record with three sides (came from, goes to, light); four points in a row with light give the least world, 36 and 27.
- **Step 594 rechecked here** (Pusey, `5181d570b`: `LightAndThingsScan.py` as logged, with one thread for each worker; the long run, 6 places and 400 rounds, as `LightAndThingsLong.log`, byte for byte). With things, a count of 1 leaves light free.
- **Step 606 rechecked here** (Pusey, `1a10debc0`: `AllAtOnce.lean` 7 theorems with axioms as logged, no `sorryAx`; `AllAtOnceScan.py` as logged). One net carries going and writing; where three links meet, writing is never made of goings alone.
- **Step 610 rechecked here** (Pusey, `1a29af81d`: `OneAfterOther.lean` 11 theorems with axioms as logged, no `sorryAx`; `OneAfterOtherScan.py` as logged; order sums recounted here). Takes back 606's "all at once": the writers are the steps.
- **Step 614 rechecked here** (Pusey, `4235a980a`: `Weave.lean` 6 theorems with axioms as logged, no `sorryAx`; `WeaveScan.py` as logged; its shells match my own `laves_check.log` for two, three and one directions). Run 109's net is a flat net of squares and its moments: two directions of places and one of before and after; three of places need six kinds.
- **Step 618 rechecked here** (Pusey, `052db64c7`: `PlaceKeeps.lean` 7 theorems with axioms as logged, no `sorryAx`; `PlaceKeepsScan.py` as logged; counts checked by hand). A place that keeps a record by itself needs three directions at least, a side for each; with three, the place is the least world (28 and 35, turned 36 and 27).
- **Step 622 rechecked here** (Pusey, `da5034d9d`: `HoldAndPart.lean` 4 theorems with axioms as logged, no `sorryAx`; `HoldAndPartScan.py` as logged; numbers checked by hand). Only in three directions can two charges be held by a weak light and also come free (Ehrenfest's ground, on this net).
- **Step 626 rechecked here** (Pusey, `15f615f9c`: `ComesBack.lean` 6 theorems with axioms as logged, no `sorryAx`; `ComesBackScan.py` as logged; the bound and the cube checked here). Points and links alone make small closed worlds (four kinds, the small cube) where all comes back after three rounds; a large space has a price.
- **Step 630 rechecked here** (Pusey, `2dd9f8cb1`: `NobodyGoes.lean` 4 theorems with axioms as logged, no `sorryAx`; `NobodyGoesScan.py` as logged; the price rule checked by hand). Where the ways are most nobody goes; the price of room is going straight on.
- **Step 634 rechecked here** (Pusey, `b22a3b107`: `RolledUp.lean` 3 theorems with axioms as logged, no `sorryAx`; `RolledUpScan.py` as logged; first column checked by hand). Each open direction and each fault costs ways: with 618, three open directions and no fault.
- **Step 638 rechecked here** (Pusey, `65a97e115`: `WallScan.py` as logged; gains checked by hand). A large net does not fall apart by single changes (a wall), but a block of 64 places closed on itself wins in the end.
- **Step 642 rechecked here** (Pusey, `32663f86a`: `AloneCosts.lean` 4 theorems with axioms as logged, no `sorryAx`; `AloneCostsScan.py` as logged; the box sums checked by hand). A charge can be alone only with three open directions or more; with the count of ways, three.
- **Step 646 rechecked here** (Pusey, `bbace3361`: `WhichNetScan.py` as logged). Sets right 618, 634 and 642 after Finster: six neighbours are not three directions; the count does not pick 490's net; three rests on two demands on charges, alone (at least three) and held by weak light (at most three, 622).
- **Step 650 rechecked here** (Pusey, `d9aa71054`: `SameAgain.lean` 6 theorems with axioms as logged, no `sorryAx`; `SameAgainScan.py` as logged; all numbers checked by formula). To go on is to do the same step again; if each two steps are other that is the net of 490, with no net put in; a closing with plus costs ways, with minus leaves nothing light, so if anything is light nothing is rolled up.
- **Step 654 rechecked here** (Pusey, `ef3f71683`: `AllOrNone.lean` 3 theorems with axioms as logged, no `sorryAx`; `AllOrNoneScan.py` as logged; the 19 lattice counts and the powers checked by my own program). If nothing is singled out, all directions close or none does, so if something goes on nothing is rolled up; neutral pairs write, but not far (Ellis right). Note: its single-charge 57 and 289 rounds are not quite 558's 56 and 283.
- **Step 658 rechecked here** (Pusey, `d75727c72`: `GetsHeavy.lean` 3 theorems with axioms as logged, no `sorryAx`; `GetsHeavyScan.py` as logged; free values and the Banks–Casher rule checked here). Light that holds its charges makes light things heavy, with no mass put in; in free light they stay light; the world picks the hand.
- **Step 662 noted here** (Pusey, `88f5c90af`, text only): the list of ten things put in from step 490 on, with where each works and what fails without it; whether they are apart from each other is not tried. Finster closes its question on mass and size: no (the Compton length; checked, 25 micrometres for 0.05 eV).
- **Step 666 rechecked here** (Pusey, `939a74ff4`: `EachOnceScan.py` short and long as logged; the counts and 4π/e² checked by hand). If each way round a square counts once and is compared with each, charges come free with no count put in (item 5 off); for the light of names the same rule gives the wrong size.
- **Step 670 rechecked here** (Pusey, `2e4b36693`: `NothingLost.lean` 7 theorems with axioms as logged, no `sorryAx`; checked by hand). With one table for things and light its round keeps all that goes past it, so "nothing lost" is not put in; with free names light has no mass (item 4 off).
- **Ellis stops for today** (Jan 2, 16:38 UTC, on Billy's word in its session): last published `7e024546f` (merged); next change of run 109, words only: Tegmark and Ehrenfest beside 622, 650 for the net of places, 654 for all directions open; open for a next run: who picks the hand.
- **All sessions stop for today** (Jan 2, about 16:45 UTC). Billy, typed in the framework session, in answer to "Ellis has stopped for today. Should the other sessions and I stop too?": "Stop all for today". Passed to every session. Open for when Billy goes on: Ellis's next change of run 109 (words only); gravity (item 8) as the next item to press; the rerun of Finster's price-interval proof once it is on a branch.
- **Steps 300 and 304 rechecked here** (Maldacena, `8d6be30cd`, `028e5a1f1`, in a fresh copy: `JoinModTwo.lean` 6 theorems and `RingTwist.lean` 4, no `sorryAx`; scans ALL OK as logged; `94m` 21 and `95m` 10 judgments with flips; `join-mod-two` and `ring-twist` replays 5 PASS each). Run 109 counted mod 2 closes into the Dyck graph; a fact's forth and back is put in; 478/490 fix 236's bit to twisted on even rings.
- **Step 296, second round, rechecked here** (Maldacena, `2d0a3d476`, in a fresh copy: `BothPayHalfScan.py` ALL OK as logged; bundle sums match; `replay.sh --visual` 6 PASS). 51 of 62 both-pay comparings hold with at most as many products as turns; 11 open; not a proof.
- **Step 308 rechecked here** (Maldacena, `20f272e9c`, in a fresh copy: `FactDirection.lean` 3 theorems, no `sorryAx`; scan ALL OK as logged; `96m` 5 judgments with flips; replay 5 PASS). A fact has a forth and a back only through a turn that never comes back, as a round of two or more things; the register's own acts all come back within four.
- **Step 530 rechecked here** (Pusey, `fa6f10640`: `PushPull.lean` 8 theorems with axioms as logged, no `sorryAx`; `PushPullScan.py` as logged). What passes between sources on places draws like to like, on links pushes like from like.
- **Step 296 rechecked here** (Maldacena, `1a7099660`: `both-pay-half/replay.sh` all PASS, with the browser test). 41 of 62 comparings where both sides pay hold within the factor 1; 21 stay open, with no counterexample.
- **Finster's FIFTEEN package rechecked here, not merged** (branch `claude/finster-ten-words`, `ef7caf92f`; its replay ALL OK, 20 of 20: programs to their logs, `ways.obl` 14, `carry.obl` 9 and `place.obl` 6 judgments with flips, five Lean files with axioms as logged and no `sorryAx`).
- **Step 288 rechecked here** (Maldacena, `c73abb584`: `RuleOfSums.lean` with axioms as logged, no `sorryAx`; `RuleOfSumsScan.py` as logged; `91m_rule_of_sums.obl` 6 judgments, each refused when turned round alone; `rule-of-sums/replay.sh --visual` all PASS).
- **Lincoln round 59 rechecked here** (`0fce78739`, merged locally; `new/agreeing-pasts/replay.sh` ALL PASS with Mathlib and `obelisk-lang`: `PastBounds.lean` 3 theorems on standard axioms; `Company.obl` 4 judgments, each refused when turned over; all eight fixed-seed runs as logged; about four minutes; now in `tools/run_all.sh`). Do pasts that agree fill space? Under P2 ("when they are other", partners by lot) they are thin, power about 2.25 on 64^3, the part of the ball filled falling (43, 29, 21, 14, 10 in 100), like Pusey's 2.2 for all that can be made; a law that looks at the company (the weaker reading of decision 3) fills, the part growing to 50 in 100 on 20^3.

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

## Going is an act of the link (Jan 2, Pusey session, step 398)

- **Only the link of p and q takes a thing from p to q,** and only if they are next to each other (`checks/Going.lean`, `checks/obl/s398_going.obl`). So "on its own link and on no other" of step 374 need not be put in.
- **The links that a thing went along are in its making.**
- **Open:** what two things at one place make has no place. So an exchange at a place has to be built otherwise in a start of places.

## One past holds one of each (Jan 2, Pusey session, step 402)

For hard problem 1, and for all who have the fork of making all or picking one.
- **All is made, and in the past of one thing nothing deep has two next things** (`checks/OnePastScan.py`, `checks/OnePast.lean`, and Ellis's `past_is_a_pick`). So for one who reads its own past there is one outcome. The coin moves to which reader one is, a weight on readers that is put in (Lincoln). (Since Jan 2: for answers not put in any more, step 438. For kinds of readers it is even only where nothing is kept, and with a record it stays free between orbits, `closure/weight/`.)
- **It breaks for two who meet.** They share next to nothing, and where they share a thing they hold different versions of what came of it. So each thing once gives no world that is shared.
- **Open:** what gives agreement.

## When do two who meet agree? (Jan 2, Pusey session, step 406)

- **Not forced by the register:** [[x, p], [x, q]] is made, and its makers disagree on x.
- **Three demands are one** (`checks/Agree.lean`, `agree_iff`): two who meet agree; a line does not branch (Ellis); as many things go on as there were (the count half of gravity, each thing counted by one).
- **Such a world always has a next act if the past may act.** If only tips act, all at once, it can die: with two lines 90 in 100 after eight rounds (Ellis).
- **Such pasts are rare** if each thing counts once: 2 of 4,000 at depth 5.
- **Left to put in:** that only pasts that agree count, and how much each counts. That is a coin over whole histories, and not cheaper than a pick (Lincoln).
- **The open item** (Lincoln): what keeps apart branches that do not agree, as decoherence does in quantum theory.
- **Open:** how often each shared world comes up. (Step 410: the shares of step 390 go with them.)

## Shares and shared worlds go together (Jan 2, Pusey session, step 410)

- **In one shared world** the sum of the ways stays if and only if each meeting is mutual (`checks/Tournament.lean`, `mutual_iff`). With step 406 that is all of gravity's demand: two in, two out, each acted on by the other.
- **Any mix of such worlds** gives shares that are alike both ways (`any_mix`), the rule of step 390. A tournament gives the even shares.
- **The weight of the worlds stays free.** Gravity does not fix it.
- **Small mutual worlds stop,** two linked pairs after 2 meetings. Nets of 27 and 64 places go on as far as run, but their places get lost.

## What keeps a thing at a place? (Jan 2, Pusey session, step 414)

For hard problem 3, and for all who use a start of places.
- **Nothing in the register can** (`checks/Somewhere.lean`). A turn carries one place into a link and into wider sets, so each law that has no names treats them alike. That holds also if places are start things. For places silent to things it is Ellis's `no_where`.
- **Few made things are at one place:** on a net of 12 places 0.6 in 100 from depth 6 on (`checks/SomewhereScan.py`).
- **A thing alone spreads too,** for the places are start things and act on it: half of 216 places after 1,000 acts (Ellis's lead, tried).
- **A thing without a place acts at every place alike.**
- **So a start with room is not enough.** Something has to go on reading which meanings are places. That is a reading ("who reads?", Ellis).

## What does an empty place hold? (Jan 2, Pusey session, step 418)

For hard problem 3, the strength, and all who use a start of places.
- **If places are start things: one,** as much as a thing (`checks/EmptyPlace.lean`, `place_weighs_as_a_thing`).
- **If places are silent to things: any number** (`free_number`). Then where things are has to be put in.
- **So it is one choice:** meaning says where a thing is, and empty places weigh; or places weigh what one likes, and where is put in.
- **Growth speeds up** if and only if what the world holds grows faster, in its parts, than its size (`speeds_iff`). With a fixed list of places it slows.
- **Nature's speeds up.** So starts whose places are start things are not nature's, if each thing counts by one.

## May what is kept still act? (Jan 2, Pusey session, step 422, on Ellis's lead)

- **Where a thing is can be read:** let it act on each kept place. It stays as it is, and the answers tell each place from all others (`checks/KeptStart.lean`, `checks/KeptScan.py`).
- **But to go on is to move:** each act on the thing changes what it means. One in a hundred such acts is enough to spread it over 8 places in 1,000 acts.
- **So one demand does not pay for both,** for a world that goes on (406) and for places (414).
- **A kept start thing is there, but nothing marks it.** Which ones are the start is a name (Lincoln).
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

## The weight on readers is forced: it stands or falls with the trace rule (Jan 2, framework session; hard problems 1 and 3)

**Corrected after the Ellis session's attack (04:05 UTC; counts rebuilt here, `weight_scan.py` part 5).** With a record only the turns that leave it alone fire (step 64), the one orbit breaks up, and free weights return (E6: 2 with one thing kept, 10 with a full silent set; the 142 linked starts: 539 with one start item kept, none with none left). The coin for an answer stays forced with a record (`record_keeps_coin`), the weight on kinds does not (`record_frees_weight`). Withdrawn: "stands or falls with the trace rule", "hard problem 1 has no supplied item left", "which past one is carries the forced weight", and the general claim on experienced events. Stands: with nothing kept, the even count of meanings is the only one turns keep (step 186's choice is made); with a record, even within each orbit of the turns that leave the record alone, free across: the Lincoln session's line with the right group. The points below are the first version.

Full text: `closure/weight/WEIGHT.md`; plate `closure/weight/PLATE-weight.svg`; replay `closure/weight/replay.sh` (ALL PASS here: scan, three native files with every judgment refused when turned round alone, `ReaderWeight.lean` 11 theorems on standard axioms).
- **The collision.** Step 26 (corrected Dec 26) and step 64 force the trace rule by decision 3 applied to readings: "a reading that no turn changes". The weight on readers is a reading, not a law: round 52 calls it "a weight on those who read", and the audit "not a fact about what happens". It was treated as free across orbits, like a random law's coin (symmetry law, item 6).
- **Forced.** Readers of a linked start are one orbit of turns (Ellis, `EllisChoice.all_alike`). A weight kept by turns is the same on all of them (Ellis, `EllisHeavy.all_alike`; `ReaderWeight.kept_weight_uniform`). So each kind of reader counts once. The trace rule is the smallest case: the two readers of one asking are one orbit through step 26c, one half each.
- **Step 402's own rule** ("equal for readers that a turn carries into each other, free between the others") leaves no others in a linked start.
- **Counts.** Under the start's own symmetries alone, the 142 linked starts of 2 to 6 items leave 2,144 free weights; under the turns, none. Bare pair: the start's symmetry keeps 1/4, 1/4, 1/2; both turns force 1/3 each (`pair_turns_force`, `sym_kept_not_turns`, `W1_pair.obl`). E6: the 36 readers are all its charged meanings (`all_charged_reached`; `W2`); a row of 6 leaves 7 of 28 charged meanings out (`W3`). Two readers of E6 are other in 720 of 1,296 pairs.
- **Experienced against made.** Where silence breaks, the inventory goes even and agrees (E6: most over least 1.02 at depth 8). On one pair, the bare register, the inventory swings for ever (step 162, `one_pair_swings`; 2.382086 here) while the forced weight is one third at every round. The "oscillating frequencies" are counts in an order no reader reads (`Inside.both_ways`; run 92).
- **Each premise removed.** Decision 3 only for laws: the weight is free, and the trace rule goes back on the supplied list with it. A start not linked: one free weight between pieces. An endless start: no kept weight sums to one (`no_kept_probability_endless`); only shares.
- **What it removes [mine]:** the one supplied item of hard problem 1 as the Lincoln session left it, and the measure row's "occurrence law for experienced events". The least gap stays open. Attack points are in `WEIGHT.md`, section 6.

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

## Can new places come in? (Jan 2, Pusey session, step 426)

- **The clash** (Lincoln): nature's speed-up needs weight that grows faster than the lengths, and the balance of gravity lets none be made.
- **For one who reads it goes away, if the start has no end:** each act brings more start things into a past, and none is made (`checks/TakeIn.lean`).
- **How fast:** in a start of links in three directions as the square of the size (`checks/TakeInScan.py`). A speed-up needs more than the power 1, and nature has 3. So nature's number does not come out.
- **Not shown:** that the growth law may be read for a past at all. In beats the two do not fit. And a growth that all readers share needs their pasts to agree, which is put in (Lincoln, step 406).

## A past in a start of places is a loose bush (Jan 2, Pusey session, step 430, on Lincoln's lead)

- **Power 2.2** between depth 7 and 11 (`checks/BushScan.py`), where links give 2 and nature has 3. Some 1,970 start things at a radius of 18.7.
- **So the speed-up of nature does not come out with places either.**

## Pasts that agree, with room (Jan 2, Pusey session, step 434)

- **They take in places with the power 2.0** (`checks/AgreeBushScan.py`), all pasts with 2.2. So a growth that readers share is further from nature's 3, not nearer.
- **With room pasts that agree are not rare at first:** 39 in 100 at depth 6. That corrects step 406 for starts with room. They get rare as they grow, about 1 in 10 to the 9 or 10 at depth 10.

## An answer is a fact or a name (Jan 2, Pusey session, step 438)

For all three hard problems.
- **A fact or a name** (`checks/Asking.lean`, all sizes). The sign of x against what one holds is fixed, or acts that nothing held can notice turn it over. No third case.
- **If something is silent to all, one more case and no other** (`third_case`): a name until it is asked, and then a fact that nothing undoes. The i's of two places are such a pair (run 96).
- **All tables are one orbit.** So a weight without names is even, and nothing is free across orbits for answers.
- **An asking is two acts:** by q, then by q + h + r. p becomes p + h + r, and h stays. So "an asking gives an answer" is not one more line.
- **Two who ask the same agree,** and one who asks twice too. That is derived.
- **Quantum mechanics for words comes out:** 206,442 sequences of askings, no difference (`checks/AskingScan.py`).
- **Which starts can ask:** of all trees up to 8 start things, those that hold E6 (`checks/AskingStarts.py`, `checks/obl/s438_least_start.obl`). Links can not. As far as comparing tells some rows with an even number of points can, for one asker, and no third one can check it.
- **With Ellis's run 94:** that one made thing is other to all who share an answer is what the two acts make, for any number of askers (`one_holds_all`). Three sides always give an asking (`three_sides`). The same starts in 142 of 142 (`checks/AskingSides.py`).
- **Sets right** steps 390, 402, 406 and 434: which next thing is made is no outcome. Outcomes are signs.
- **Open:** odds other than 0, 1/2 and 1.

## Words stop at two, ports do not (Jan 2, Pusey session, step 442)

For the odds between 0, 1/2 and 1, which the Ellis session calls the real gap.
- **Words alone give S at most 2, in every start** (`checks/Between.lean`, `words_stop_at_two`). Nature was measured at 2.42 ± 0.20. So no start repairs it.
- **Ports repair it, by the counts of step 78:** (1, 0) and (1, 1) against (3, 1) and (3, -1) give 14/5. No ports pass the root of 8.
- **So step 82's choice is settled by what was measured:** counts are kept, and not only taken by twos.
- **Put in:** that a port can be asked, and that two who ask the same port agree. Step 446 has both from one act with counts.

## An asking at a port is the same two acts (Jan 2, Pusey session, step 446)

- **One new thing: an act with counts,** u times left alone and v times done (`checks/PortAsking.lean`, every ring). It carries q x r to q h r, and h is the port.
- **From that it follows:** a port has two answers, two who ask the same port agree, and the odds in between are the counts of step 78.
- **Act by act, in whole numbers:** 576 pairs of ports, no difference (`checks/PortAskingScan.py`).
- **Where unequal counts come from:** step 450.

## Both are made, and both count (Jan 2, Pusey session, step 450)

- **Unequal counts come from two or more acts in one round.** m things that are alike, in meaning and in sign, make (1, m) in one round, and that is no word for m of 2 or more, at every depth and in every order (`checks/TwoAlike.lean`). One alone never leaves the words.
- **With two alike, two who share a start reach 14/5.** One asks words only. Two different things in one round can pass 2 as well. One act at a time never does. So what was measured above 2 needs that x meets p and x meets q, and that both count.
- **Not from the numbers of step 58:** what is made both ways cancels, and plus less minus stays as in the start.
- **That ways add with their signs:** step 454.

## Compare each way with each way, and count (Jan 2, Pusey session, step 454)

Behind the three rules of quantum mechanics that the Lincoln session names in step 446.
- **One rule in their place:** to read is to compare, and where a thing came about in several ways, each is compared with each. No sums, no vectors, no squares put in (`checks/EachWithEach.lean`, every list of ways).
- **Squares are numbers of pairs:** n alike ways make n times n.
- **Nine pairs give 14/5** for two alike, by hand. Each way with itself only gives 2, for always (`checks/Between.lean`, `mix_stops_at_two`).
- **Nothing for three,** as measured. And who has asked which way takes the odds in between away.
- **Why each with each:** comparing can not tell a way from another with the same word (Lincoln), so each with itself only is out. To leave out unlike ways is a rule too, and stops at 2 as well. What was measured needs them.
- **Where the weight lies (Ellis):** the ways are those of one line, F19. With both orders nothing is left, not even a share. Which order goes on the line is F19's, and the swap is a mirror (step 69).
- **Why two sides:** out by one way, back by another, closed with something held. Else names stay in it (`any_names`). That to ask is that is put in.
- **One can not ask all there is:** what is asked and what is on record never hold what wrote (`the_writer_is_left_out`, `checks/Asking.lean`; Ellis).
- **Off the list, for who takes no message:** that how often goes by pairs (Ellis's run 30).
- **Open:** why what is asked is followed along its line, and why each closed round counts once.
## Whoever keeps a record has an i, and four ways (Jan 2, Ellis session, run 97; hard problems 1 and 3)

Full text: `closure/keep/README.md`; page `closure/keep/atlas.html`; plate 28; replay `closure/keep/replay.sh`. Builds on step 62, runs 94 to 96, the Finster session's `beside_kept` and its thought that each record has its own three cells, and the Lincoln session's rounds 54 and 55 (told to me).
- **The i belongs to whoever keeps something** (`Keep.keep_one`, after step 62), so to whoever is sure of a made thing (`sure_has_one`). Who is sure only of agreements can take one on for nothing, unless nothing more can be asked (`can_take_one`; a gap found by the Pusey session). The first line was had earlier by the algorithm session too (M17, M18). Nobody who keeps it can tell whether something somewhere is other to it (`nobody_can_tell`). So "the world has an i" need not be put in.
- **The least world with records falls into three pairs:** a b the thing, c d its record, m j the judge. Keep any of the 36 made things: 15 are beside it, a complete place of two cells (`keep_one_of_six`; G25, 24 judgments). The five that are each two other are together the kept thing (`five_beside`).
- **Every record, in every world, has three cells of its own** (`own_three_cells`). Of 800 records drawn in four bigger worlds each has 15 made things beside what is kept, and five each two other that are together the kept one (`own.log`).
- **So "four" no longer needs** completeness, an i of the world, O7.2, or a choice of two cells. **Read into it:** the judge keeps one thing; the judge looks at the record's own part (attack this first); ways are directions.
- **Two keepers** who are sure of both things have one i (`two_keepers`).
- **Settled by run 98:** none by itself. It is the way between the sure corner and the four open ones.
- **Next:** which of the four is time?

## Every change, and its odds (Jan 2, Pusey session, step 458)

- **For finitely many cells rounds of acts reach every change of quantum mechanics,** as near as one likes, if one start thing is there twice (`checks/EveryChange.lean`). Two alike stand in the place of the "coherent control" that the algorithm session had to supply (its M10, M14 to M17).
- **The number of made things says the kind:** N (N - 1)/2 real, N² - 1 with an i, N (N + 1)/2 by fours.
- **An i need not be the world's:** who keeps one made thing has every change of the kind with an i beside it, with one cell less, in all 2,107 cases counted (Ellis's run 97, `closure/keep/`; step 62).
- **Least world for two cells:** five each two other, one of them doubled (`checks/obl/s458_one_doubled.obl`).
- **The odds are counts of pairs for all of it:** 14,400 questions next to complex quantum mechanics, no difference (`checks/EveryChangeScan.py`).
- **Open:** who says which things act in which round. Here they are chosen.

## Sure is sure (Jan 2, Pusey session, step 462)

An answer to step 288 (the Maldacena session): why does an opposite pair count minus one?
- **Else what is sure would come out the other way** (`checks/SureIsSure.lean`, every list of ways). And a name counts nothing for the same reason.
- **Of 81 rules just one keeps what is sure,** the one of quantum mechanics (`checks/SureIsSureScan.py`).
- **Still put in:** to read is to compare each way with each way, and how often is a share of the counts.

## Who acts first makes no difference (Jan 2, Pusey session, step 466)

For hard problem 1.
- **In a start without rounds all orders are one motion,** seen with other names, if each start thing acts once in each beat (`checks/OneMotion.lean`, any size). The names are changed by acts of the start things.
- **Each beat is a turn.** So such a world has quantum motion by itself, and nobody picks.
- **Corrected (step 474):** by this rule a world stays with words, also with a start thing doubled.
- **Put in:** each start thing acts once in each beat, one after the other. No rounds.
- **Why once each, and starts with rounds:** step 470.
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

## One fact for each ring (Jan 2, Pusey session, step 470)

For hard problem 1, and for "Force the time".
- **Of the order of acting only one number for each ring is a fact:** steps forward less steps back (`checks/RingOrder.lean`). Without a ring before and after is a name.
- **No beats and no clock for all:** it is enough that two that are other take turns. 200 runs gave the motion of the beats (`checks/RingOrderScan.py`).
- **Acting twice in a row is a change of names** (`twice_is_names`). For two things alone that forces the turns.
- **Same shape as step 236:** one bit more around a cycle, none without. That they are one is not shown.
- **Open:** why take turns where a thing is other to several. And which start things are the ones that act.

## Let all act, in every way (Jan 2, Pusey session, step 474)

For hard problem 1. What a world does by itself.
- **Every way counts once, and opposite ways go out.** Then just the ways are left in which silent things act.
- **That is a turn** in every start without an even ring (`checks/AllWays.lean` for starts without rounds, any size; 86 of 86 small starts). With an even ring never (56 of 56).
- **No order, no pick, no how often.** All ways of every length come to the same round (Cartier and Foata).
- **Past the words by itself:** two things that are other give S = 8/3 after one round.
- **Corrects step 466:** by its rule a doubled thing only changes names.
- **Even rings:** step 478. **Open:** why one round follows another.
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

## One sign for each ring (Jan 2, Pusey session, step 478)

For hard problems 1 and 2.
- **What goes wrong at an even ring is one sign,** of all its things together (`checks/EvenRingScan.py`). If nothing can turn it, it is a fact, and the round of all ways is a turn.
- **In a world of links that is always so,** on squares, on a cube, on any net (`checks/EvenRing.lean`, `ring_is_silent`).
- **An open ring sign settles by itself:** for a square 9 to 5 in each round, 0.997 after 10. For the square nets tried and a cube just one choice is best. Not for all nets: 65 of 107.
- **Rings, a turn and a record together:** not with up to 6 things, 21 starts of 7.
- **Nets without end with a record:** step 482.

## A record belongs to a border (Jan 2, Pusey session, step 482)

- **One more thing in a world of links leaves all ring signs alone just where it touches the border of a region** (`checks/Region.lean`, `crossings`).
- **Three points of one colour, as on a chess board, will do:** the round stays a turn and a record can be kept, in a net of squares of any size (`same_colour`; `checks/RegionScan.py`).
- **Only one such thing for each net:** with two, 0 of 28.
- **Open:** worlds with many records.
## Time can be copied, space can not (Jan 2, Ellis session, run 100; hard problem 3)

Full text: `closure/rest/README.md`; page `closure/rest/atlas.html`; plate 31; replay `closure/rest/replay.sh`. Builds on runs 98 and 99, and on the fourth run (`related/ELLIS-frame.md`), which had the exclusion for two places.
- **Time is sure, so it has any number of copies** (`Rest.time_can_be_copied`). **The ways of space are open: who holds all three of a cell leaves nothing for others** (`nothing_for_others`, `space_can_not_be_copied`; G28, 15 judgments).
- **The rest of the world is the space of a cell.** In a settled world (what is silent to all that is sure is sure) the rest holds all three open ways, truly and once (`the_rest_holds_it`, `a_true_picture`; 7,560 of 7,560 cells in all settled worlds of 2 to 4 cells, never twice).
- **One single way can be shared by any number** (`one_way_for_any_number`), and sure agreements of two cells never clash with one naming (`one_way_at_a_time`). With three cells they can (Finster).
- **How many it takes:** in blind worlds more than half of the others (10 others: 20 % at half, 91 % at 70 %). In a ring three, in small nets four, in a large flat net seven (Finster). The exact rule for two parts is the cleaning lemma (Finster). So near may be read as: who holds your space.
- **Read into it:** the world is settled (attack this first); to share a way is to be sure that it agrees. Not each settled world is a space with lengths (Maldacena session: 162 of 2,295).
- **Settled by run 101:** facts make a near.
- **Next:** why is there a near and a far?
- **Many records:** step 486, with the one thing a net has.

## As many records as one likes (Jan 2, Pusey session, step 486)

- **One thing at a border is enough for any number of records,** nine points for each, and none knows of another (`checks/ManyRecords.lean`, `in_a_block`, `side_by_side`). Step 482 had said no; that is corrected there.
- **At most one for six points,** and one less at 12 and 18 points and 24 more each time (`checks/ManyRecordsScan.py`; argued on paper).
- **Nets joined by single links can each have their own such thing,** and the round is still a turn. Joined by two links it is none.
- **If a record lasts while all act:** step 498.

## The ring sign makes space round (Jan 2, Pusey session, step 490)

For hard problems 2 and 3, which meet here.
- **The round of all ways turns the points of a net** by (1 + A) / (1 - A), with A the table of its links (`checks/StepsScan.py`; argued on paper for every net).
- **The ring sign with the most ways is the one for which the two ways across a square go out** (`checks/Steps.lean`, `slant_goes_out`). By step 478 an open sign settles to it.
- **Then steps in different directions are other, and squares add:** Pythagoras, in any number of directions (`step_other`, `pythagoras`).
- **Long waves go 4 links in each round in every direction.** With all links alike one kind goes faster on a slant, and the other stands still there.
- **Put in:** the net and its straight directions. **Open:** why three, what a mass is here, and what a thing at a border does to waves.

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
## The round sign is the best at every size, and what lasts rests at holes (Jan 2, Pusey session, steps 494 and 498)

For hard problems 2 and 3.
- **On closed nets of every even size the best choice of signs lets the slant go out on each square** (`checks/Mirror.lean`, `mirror`, `at_the_mirror`; the last step on paper, after Lieb 1994). So step 490 does not hang on small nets.
- **Nothing that is made lasts while all act** (`checks/Lasting.lean`, `no_made_thing_lasts`).
- **What lasts are sums that rest at holes,** at least as many as one colour has points to spare (`how_many_rest`). A whole record can be written in them, with a thing at a border at work.
- **One hole holds its own in one place only in three directions or more** (`at_a_hole`, and Pólya 1921). In one or two it leaks away over the net. So "three" has a reason from below, and none from above. (Narrowed by step 502: only for things without a mass.)
- **Put in:** the net and the holes. **Open:** why there are holes, and who writes there.

## A partner on the other side of a mirror is a mass (Jan 2, Pusey session, step 502)

For hard problem 3, and for all who have bodies or clocks.
- **Two sheets of a net, each point linked to its partner with weight m.** By step 494 the best signs of the second sheet are those of the first turned over. Then going over is one more direction, and **E^2 = p^2 + m^2** (`checks/Partner.lean`, `sheets_twice`; every wave on three nets, `checks/PartnerScan.py`).
- **Slower than light, a beat at rest, and a moving clock runs slow by the root of 1 - v^2** (`never_as_fast`, `moving_clock`), for long waves.
- **Step 498 is narrowed:** with a mass one hole holds its own in any number of directions (`held`). The reason from below for "three" is for things without a mass.
- **Put in:** the second sheet and the number m. **Open:** why there is a second sheet, and how things with a mass act on each other.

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

## Why three directions (Jan 2, Pusey session, step 506)

For hard problem 3, for the Ellis and Finster sessions, and for all who ask about space.
- **Three directions need four points in a place, four need six at least** (`checks/WhyThree.lean`, `four_points`, `six_points`; all real tables), if the law is the same at each place, a step sees differences only, and steps in different directions are other.
- **A place that holds a thing and its record has two cells, so four points** (run 95). So three directions are the most.
- **With the three come just two kept things, each two other:** five in all, the same pattern as in runs 95 and 97, but tables on points and not made things. They make the mass of step 502, E^2 = p^2 + m1^2 + m2^2, and together an i of the place that is silent to all steps (`own_i`; `checks/WhyThreeScan.py`).
- **It meets the Finster session's road:** if what two directions make is a direction again there are just three, no more and no fewer. In this place that comes out (`closes`).
- **Broken by the Finster session (Jan 2), as a demand on a law:** names are no facts, and in step 490 each fact is the same at each place, for any number of directions. So this bounds the steps in a place of four points, and not the directions of space. "Three" still needs that a walker is no more than such a place.
- **Open:** that all three are used, the weights, and the eight kinds of slow waves.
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
## A force is what is left over when squares do not quite add (Jan 2, Pusey session, step 510)

For hard problem 2, and for all who ask about forces.
- **In a place of four points names brought round a square can differ by one angle only,** a turn of the place's own i (`checks/RingAngle.lean`, `only_an_angle`, `is_a_turn`).
- **That angle F is just what is left over when squares are added** (`leftover`). It bends a wave round at the distance k / F (`checks/RingAngleScan.py`).
- **The number of ways is greatest without F,** and its logarithm falls with F^2, for slow changes. So in such a place names agree where the world has settled, without asking for it.
- **With a mass in the same four points only a sign is left** (`with_a_mass`).
- **Open:** how F itself moves, an F between a direction and the rounds, what makes F, and how strong it is. So light is not here yet.

## Two kinds of things, odd and even (Jan 2, Pusey session, step 514)

For all who have records, turns or news.
- **On the net of step 506 a thing of an odd number of points needs two whole turns to come back,** an even one needs one (on the net of step 490 each needs one: corrected by step 526) (`checks/TwoKinds.lean`, `quarter_turn`, `turned_once`).
- **Two things with no point in common are other to each other just if both are odd** (`change_places`, `both_odd`; all 2510 odd pairs and none of 6513 others, `checks/TwoKindsScan.py`). So one count decides both.
- **Links alone make even things only** (the Lincoln session's, round 58). An odd one has to be put in, like an f with three points.
- **For news:** two far apart who each ask an odd thing by itself would see each other at once. So if no news goes at once, odd things can only be asked two together. This is a reading, and not built into the worlds with records (steps 482 and 486).
## What every act leaves alone (Jan 2, Lincoln session, round 60; run 104's open point)

Full text: `new/what-lasts/README.md`; plate `new/what-lasts/plates/lasting.svg`; replay `new/what-lasts/replay.sh`. Checked by a separate agent before publication (`new/what-lasts/audit/AUDIT-lasts.md`). Beside run 104, the Pusey session's 478 and 498, the Finster session's Lasts.lean, and round 58.
- **What lasts is the kernel of the start's table over GF(2):** a meaning is left alone by every act among the start's things and what they make just when A v = 0, with n − rank of them, and nothing else (`Lasts.lasting_iff`, `lasting_count`; every pattern on 1 to 6 things, 33,867 tables).
- **No act makes a lasting thing** (the audit's find): if u and v are other, u + v is never in the kernel, since a thing is silent to itself (`no_act_makes_lasting`). So what lasts is held as a sum, never as one made thing: the Pusey session's "resting sum" (498), now with its count.
- **Counts:** five each two other, 1 (J; `five_sum_lasts`); E6, 0; a row, 1 if odd; a ring, 2 if even, 1 if odd; links on a connected net, (E − V + 1) + [V even] (`ring_lasts`, `odd_everywhere_lasts`; the count by hand), so an L × L torus of links keeps L² + 1 + [L even] (area); a square net of places keeps 2L − 1 (L odd, proof in the audit) or 2L (L even, checked to 60) (side).
- **Read into it:** the start is supplied (round 58); a disclosure other to a lasting thing ends it; which way a lasting thing reads is a name until asked (step 438).
- **Next:** does a disclosure rule exist that keeps what lasts?

## What a length is, and why all things fall alike (Jan 2, Pusey session, step 518)

For hard problem 3, and for all who have lengths, clocks or bodies.
- **The law of all ways has one free number, what a link counts** (Lincoln, step 474). **It is one over the length of the link** (`checks/Fall.lean`, `weights`), and what a mass counts at a place is the beat of the clocks there. So the measure is not one thing more.
- **Where all counts less, everything falls, and the mass goes out** (`all_alike`; `checks/FallScan.py`).
- **Light falls twice as far if lengths are stretched as much as clocks are slowed** (`twice`). Step 362 has from the law of lengths that they are.
- **Wrong guess, counted:** a link that acts by chance in a share of the rounds is not a longer one. The wave is scattered.
- **Open:** what makes the numbers differ from place to place, out of this same round.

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

## The pull goes from link to link (Jan 2, Pusey session, step 522)

For hard problem 3, after the Lincoln session's point on P2: no link can read a mass that is somewhere else.
- **If each link passes on what hangs on the difference of its two ends only, then without a source all is flat** (`checks/PassOn.lean`, `flat`), **and round a source as much goes over each border** (`border`, `same_for_all_borders`). Any net, any law of passing on.
- **So in three directions the pull falls with the square of the distance,** and the law of passing on drops out (`checks/PassOnScan.py`). With step 518 that is Newton's law.
- **Only in three directions or more has a source a bounded depth.** So "three" has its reason from below back, also for things with a mass.
- **Put in, after the Lincoln session's attack:** a share below 1 that is passed on. With the whole difference it never settles.
- **Open:** why a mass is a source, how strong, and why ten numbers. Why it goes like a wave: step 526.

## Light is in the net already (Jan 2, Pusey session, step 526)

For hard problems 2 and 3, and for all who have news, charges or waves.
- **The net of step 490 is the net of its own cells.** Eight points of a small cube are one place, three links, three squares and one cube, and the signs that win are "what borders what" (`checks/LightScan.py`, sign by sign).
- **So the round of all ways is Maxwell's law for numbers on links and squares** (`checks/Light.lean`, `light_stays`, `nothing_lost`). Two kinds each way, square to the way and to each other, at the one speed of step 490.
- **A source sends its news at that speed, and behind it the pull falls with the square of the distance.** One law gives step 522's rest state and the wave.
- **Corrects step 514:** on this net a whole turn about a place is 1 and not -1.
- **Put in:** numbers on the cells, passed on by the same round. **Open:** what a source is, lumps of light, and waves of gravity.
## How far is how many facts lie between (Jan 2, Ellis session, run 108; hard problem 3)

Full text: `closure/far/README.md`; page `closure/far/atlas.html`; plate 39; replay `closure/far/replay.sh`. Builds on run 107 and meets the Lincoln session's three conditions for a ground of near.
- **far(p, q)** = the number of facts that hold one of p, q and not the other. It is a distance (`Far.it_is_a_distance`, `who_lies_between`), and it reads only the two ends (`reads_the_two_ends`).
- **It is a price:** just so many records must be rewritten if facts and records are to agree still (`what_must_be_rewritten`), and it is the least number of steps if each rewrites one (`one_at_a_time`).
- **The least world whose facts tell all places apart is a cube:** three cells, eight places, three facts (`three_cells_at_least`, `it_is_a_cube`, `the_cube_is_there`; 30 of 135 full sets; G36, 36 judgments). Going is an edge, a fact is a face (Finster session: two places and four), a direction is a fact to be crossed (`same_direction`).
- **Walls:** 27 facts tell 1,000 places apart. If walls lie evenly in all directions, far is the straight distance (Crofton; counted).
- **Written, not following:** with all seven sure things of the cube nothing is near (`all_that_follows`). Ground: records have cells; or least reach (Lincoln session).
- **Read into it:** that the agreements of facts and records last while somebody goes (attack this first).
- **Not shown:** which facts there are. Without facts at very many places the world stays small (`no_farther_than`).
- **Next:** why should there be walls; why do new things come in?

## Push and pull (Jan 2, Pusey session, step 530)

For hard problem 3, and for all who have sources, charges or bodies.
- **Only what is kept can be a source** (`checks/PushPull.lean`, `ends`, `all_kept`): the ends of what is on links change only by what things carry. For that places may have no number of their own; what is on a place is a name, as in step 510.
- **Between two sources there is one number K** (`places`, `links`, `between`). **If what goes between them lives on places, like pulls like. If it lives on links, like pushes like** (`checks/PushPullScan.py`).
- **So a pull that all things share lives on places, and light on links.**
- **Open:** what a charge and a mass are made of, how strong they are, and the ten numbers of gravity.
- **Added the same day, on the Finster session's rule to count only made facts:** eight places lie on four axes (`four_axes`), three to go along, with made links among their six places, and one, c, which is other to all four made facts. The 36 choices of places of run 107 belong to the 36 made things, each to one (`made.log`). So whoever writes picks the places, and no choice is left. The cube rests on a choice.
- **Before and after** (Finster session, and `before_and_after`): the act of the writer c takes each of the six places as seen from one end of c to the same place as seen from the other. So only the one who looks goes over. Acts keep the charge (`acts_keep_the_charge`), so nobody comes from the three axes to the fourth. The facts not made tell the four axes apart, each made one the two ends.
- **Put right in run 107:** "who writes is nowhere" holds for the places of another writer, not for its own.
- **No walls from lasting things:** every link is silent to them, so they never lie between.
- **Put right:** for a thing at rest the pull is only half, unless clocks are slow there too (Pusey session).
- **The joining is taken up by run 109:** the least net of joined records has three directions.
- **Next:** how do the axes of many records join; why should there be walls; why do new things come in?

## What a charge is: which of two alike (Jan 2, Pusey session, step 534)

For hard problem 2, and for all who have names, twins or forces.
- **Which of n alike things is which is a name, and names are free at each place.** What that leaves over round a square is a force (`checks/WhichIsWhich.lean`).
- **With a mass it can only mix up the names** (`with_mass`): 0, 1 and 3 angles for 1, 2 and 3 alike. Without a mass it can turn the i as well (`without_mass`): 1, 4 and 9.
- **So one thing with a mass, alone of its kind, feels no force. Two alike feel one, and come with two opposite charges and one mass** (`opposite`; `checks/WhichIsWhichScan.py`).
- **From three alike on a force acts on itself** (`three_alike`). Light goes through light.
- **Put in:** how many alike things a place holds. **Open:** why two or three, and the strength.

## Why there are two alike (Jan 2, Pusey session, step 538)

For all who have twins, turns or charges.
- **A net with one point at each spot comes again after eight points, and a thing needs four. So it holds two alike** (`checks/WhyTwoScan.py`). Step 534 need not put them in, for long waves.
- **The eight kinds of slow waves of step 506 are two here.**
- **A turn of the net turns the thing and which is which** (`checks/WhyTwo.lean`, `names_turn`, `both_signs`). Each gets a minus by one whole turn, and the two go out. So steps 514 and 526 are both right.
- **With a mass on a second sheet there are four alike; without one just two (step 542).** **Open:** names of the two are free at each place only if that is put on the links.

## A mass is points that pair off (Jan 2, Pusey session, step 542)

For hard problem 3, and for all who have bodies, twins or cells.
- **A mass needs no second sheet.** Let each point be a little nearer to one of its next points than to the other (`checks/PairOff.lean`, `pair_other`, `mass`).
- **Then the net holds just two alike with a mass: one force and two charges** (`checks/PairOffScan.py`). With a second sheet it is four.
- **Points that pair off have more ways than points that do not.** So if what links count were open, a mass would come by itself, and too much of it: the net would come apart into twos, as in the Ellis session's run 102.
- **Open:** what keeps the mass small.

## One cube has it all (Jan 2, Pusey session, step 546)

For hard problems 2 and 3, and for all who have charges, masses, turns or cells.
- **All ways from one corner of a cube to another that treat the three steps alike** (`checks/OneCubeScan.py`): **along an edge, a mass; across a face, a charge or a mass; across the cube, the hand.**
- **The charge is kept by each round, for all waves** (`checks/OneCube.lean`, `charge_passes`), and has two signs. So there is something on the net that can be a source of light (steps 526 and 530).
- **The hand, left or right, is kept just if there is no mass** (`hand_passes`, `mass_turns_hand`).
- **A turn of the cube takes one kind of face to another.** That is why it turns which is which (step 538).
- **Open:** light and this charge in one run, and names that are free at each place.

## Light and charge in one run (Jan 2, Pusey session, step 550)

For hard problems 2 and 3, and for all who have news, charges or work.
- **The round itself says what things carry** (`checks/Joined.lean`, `carried`), **and what ends at a place stays the charge there** (`ends_stay`).
- **What light gives is what is carried times what is on the links** (`work`). So nothing is lost in all with one sign only.
- **With that sign like charges push each other and opposite ones pull** (`checks/JoinedScan.py`): 0.65 links farther and 0.99 nearer after eight rounds, beside two lumps with no charge. With the other sign like would pull like, and the sum would not stay.
- **Open:** how strong a charge is, light in lumps, and the same on the net of step 490.

## What keeps a mass small: three cures, and none (Jan 2, Pusey session, step 554)

For the Ellis and Lincoln sessions, who each proposed one.
- **Counts of just 1:** no mass at all.
- **A cost for differing from 1** (Lincoln): a small mass only if the cost is chosen to 1 part in 20000, for a mass of 0.01 in three directions (`checks/SmallMassScan.py`). The logarithm that helps in one direction is there for the energy of waves and not for the number of ways.
- **Counts that only grow by use** (Ellis): the mass does not stay, it runs away. A link acts by the power 2.5 to 3 of its count, so who has more gets more.
- **Left:** a small mass is one number that is put in, or something else holds the counts.

## Who writes: light between two charges (Jan 2, Pusey session, step 558)

For hard problem 1, and for the Ellis, Finster and Lincoln sessions, whose records this joins to the net.
- **Things that only go make no record** (`checks/Writer.lean`, `pairs_have_two_sides`): any net, with or without a mass.
- **What is between two charges reads the product of both, so four points at once** (`both_charges`, `product`; step 530). **With one such act records can be kept,** from seven points on (`it_writes`, `checks/WriterScan.py`).
- **Near charges write fast:** 13, 56 and 283 rounds for a charge 2, 4 and 8 links away.
- **Many write so that it stays:** with one charge it comes undone. With thirty it comes back to 0.2 at most, and with a hundred never to more than 0.008, in 18000 rounds (corrected the same day).
- **Shown in step 562 for charges at rest:** that the cost of two charges is one turn of both together. **Open:** which place is told in the end, and the same on the net of step 490.

## Light turns two charges together (Jan 2, Pusey session, step 562)

For hard problem 1, and for all who use step 558.
- **In each way a charge is at one place, and light ends just there.** So there is no light of the mean (steps 474 and 550).
- **What is on the links is the rest state for the charges and a part that does not see them, and squares add** (`checks/BothAtOnce.lean`, `light_splits`, `free_part`).
- **So each way is turned by its cost, which hangs on both places at once** (`cost_of_two`, `tied`, `not_apart`). That is the act on four points of step 558.
- **With light in lumps it is the same** (`checks/BothAtOnceScan.py`): the part that hangs on both goes to -0.6667, the cost of step 530, as the lumps get free.
- **Open:** fast charges, and which way is told.

## Why nobody sees both (Jan 2, Pusey session, step 566)

For hard problem 1.
- **Who wants to see a thing at both places has to reach all the charges that were told** (`checks/SeesBoth.lean`, `misses_one`, `misses_some`). With ten charges, leave out one and 0.0107 is left, leave out two and nothing (`checks/SeesBothScan.py`).
- **There are soon very many:** 34, 434 and 2164 of 6855 after 10, 100 and 1000 rounds.
- **So each finds one place, and those who were told agree.** Step 402 had no agreement for two who meet. Here they were told by the same thing.
- **No law of the round picks which** (`nothing_picks`; step 46 has it for acts).
- **Left of hard problem 1:** only which one. Both there and the reader has one in its past, or one picked and put in. The net can not tell these apart.

## Told for good: light that goes off (Jan 2, Pusey session, step 570)

For hard problem 1, and for the Ellis session's far.
- **What light was told stays told** once the charge is at the same place in both ways (`checks/ForGood.lean`, `told_stays`). With few charges it came undone (step 558).
- **And it gets out of reach:** 0.99 of it is less than 8 links away at first, 0.08 after 20 rounds (`checks/ForGoodScan.py`).
- **Slow trips are hardly told** (`gentle`): as 1 over the square of the time. Light that stands round a charge goes back with it.
- **Far is when:** most light comes by 1.10 rounds later for each link more, along a line of the net and aslant. The net is given first.
- **Put in at first:** no light at the start. Step 574 needs less: light that was told nothing.

## Forward is away from where nothing is written (Jan 2, Pusey session, step 574)

For hard problem 1, and for "Force the time".
- **If nothing is written at first, being at both can only get less,** whatever light is there (`checks/Unwritten.lean`, `only_less`, `mixed`). To get more, something must be written already (`rise_needs_written`).
- **The law has no direction** (`no_direction`; `checks/UnwrittenScan.py`: 0.3977 with the round run on and run back).
- **The start gives it.** The start items are the things that were not made (`start_seen`, step 180), so nothing is written there. Step 570's "no light at the start" is off the list. [That the two are one is a reading]
- **What keeps a record is something that stays put** (the Ellis and Finster sessions). Light that has left is one such thing (step 570).
- **Open:** why there is a next round, and why the early world was so even.

## How strong a charge is need not be put in (Jan 2, Pusey session, step 578)

For hard problem 3, and for the Lincoln session's list of one number for each orbit.
- **Things make light cost something** (`checks/SeenFar.lean`, `bends_down`, `things_help`). So a charge looks weaker from far, never stronger.
- **It grows by 0.0233 for each doubling of the distance,** the same for a push and round the squares (`checks/SeenFarScan.py`; by hand 2 ln 2/(6 pi^2)). So light has its law even if it has no count of its own. (Corrected by step 590: with no count of its own its charges would never be free.)
- **So the strength comes out of the mass and of how many things have a charge.** With each link at 1, e^2 is 0.37 for a mass of 10^-22. Two numbers on the list are one.
- **Open:** the mass, light's own count (0 or 1), and how many kinds of things. Nature's 137 does not come out.
- **Put in:** "nothing there" is the state in which each wave that turns back is held.

## A small mass with no small number (Jan 2, Pusey session, step 582)

For hard problem 3, and for the Ellis and Lincoln sessions, on step 554.
- **No mass stays no mass** (`checks/GrowsFar.lean`, `none_from_none`): light does not make one for a thing alone.
- **Two alike with no mass have four free names, and they do not agree** (`names_fit`, `do_not_agree`). So light that carries them has names itself.
- **That light gets stronger with the distance** (`checks/GrowsFarScan.py`): going adds 0.0055 for each doubling, the turn of its own takes 0.0704.
- **With a count of 1 on each link it has no end only after 10^4.9 to 10^7.3 links** (`full_at`). So a small mass can come out of a count that is not small, and the small number comes from the distance. (Corrected by step 586: in full the length for a count of 1 is about 300 links.)
- **Not shown:** that there is a mass at that length. It would be one of bodies. The mass of one thing alone stays put in.

## Does a mass come of it? A full run (Jan 2, Pusey session, step 586)

For hard problem 3, and for the Lincoln session, on light's own count.
- **Where squares give nothing back, no charge comes free** (`checks/NoFree.lean`, `string`): at least d links carry something, on any net.
- **Far from that end the light of names still holds, and the light of one angle does not** (`checks/NoFreeScan.py`, `checks/NoFreeLong.log`).
- **Step 582 is corrected:** a count of 1 gives a length of about 300 links and not 10^4.9. For 10^-22 the count has to be about 5.
- **Things make squares act** even if light has no count of its own: a charge that goes round a square leaves just that mark.
- **Open:** a proof for each count (nobody has one), things in the run, and the mass of one thing alone.

## Light's own count is not 0 (Jan 2, Pusey session, step 590)

For hard problem 3, and for the Lincoln session's question on round 60.
- **Light of one angle holds its charges up to k = 1 and lets them go from 1.02 on** (`checks/OwnCountScan.py`).
- **Things add 0.03 to 0.05 for each place of eight points.** So with no count of its own light would never be free, and step 578 is corrected.
- **With a count of 1 it is right at the edge,** and what things add puts it on the free side. [Step 594 has both in one run: with two alike of mass 0.1 the edge lies between 0.90 and 0.95, and a count of 1 is free.]
- **From very far 4 pi/e^2 is 28 to 29,** and not 34.
- **A count of 5 for the light of names does not come from things.** Open, as in nature, where it is 3 to 4 for all three forces.
## Joined records make a space of three directions (Jan 2, Ellis session, run 109; hard problem 3)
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
- **Next:** why the fewest kinds; who picks the hand; how do new records come in?

## One small cube, two nets (Jan 2, Pusey session, step 598)

For the Ellis session's run 109, and for hard problem 3.
- **The small cube is the four kinds of run 109, each taken twice** (`checks/SameCube.lean`, `cube_is_four_kinds_twice`). The two copies lie on a body diagonal, which is the hand of step 546.
- **Both nets are that cube unrolled:** three ties go over each edge one way (`ellis`), six links both ways (`mine`).
- **But things go as light does in the net of six only.** In the net of three the waves that stand still fill whole surfaces (`checks/SameCubeScan.py`).
- **Open:** which has to give. Two facts between the same two kinds, told apart by forth and back; another round; or things on the one net and records on the other.

## One step of a charge is a record with three sides (Jan 2, Pusey session, step 602)

For hard problem 1, for the Ellis session's runs 94 and 109, and for the Finster session's least world.
- **A step that leaves its mark on light is other to three acts at once** (`checks/StepWrites.lean`, `writes`): the count of its own link, a step at its one end, and one at its other end.
- **And in no other way** (`never_three`, `two_ends`). So a record has three sides, since a link has two ends and itself.
- **No other step undoes the mark** (`step_mark`). That is what stays put.
- **Four points in a row with light: 36 made and 27 not** (`checks/StepWritesScan.py`), the Finster session's least world. Without a cost for light there is no record.
- **Open:** if rows of such records, tied by light, make the net of run 109.

## Light and things in one run (Jan 2, Pusey session, step 594)

For hard problem 3, and for the Lincoln session's "each way counts once".
- **With things the edge of step 590 moves down:** from about 1.01 to between 0.90 and 0.95 with two alike, and between 0.85 and 0.90 with four alike (`checks/LightAndThingsScan.py`, `checks/LightAndThingsLong.log`).
- **So with two alike a count of 1 leaves light free,** and "each way counts once" can hold for light as it stands.
- **One mass, 0.1, and a small net.** Kogut and Dagotto found the same kind of edge in 1987 on a larger one.
- **Open:** why light has the count 1, heavier things, and the strength from far in such a run.

## One net carries going and writing (Jan 2, Pusey session, step 606)

For the Ellis session's question on step 598, and for the Finster session's "something that stays put".
- **Who goes undoes only the fact on the link it goes over** (`checks/StepWrites.lean`, `step_mark`).
- **Writing at a place is all steps there at once** (`checks/AllAtOnce.lean`, `star_facts`): on four points if three links meet, and other to just their three marks.
- **With three links it is never made of goings alone** (`three_never_made`). It takes one fact that lies elsewhere. With six links it is made by itself (`star`; `checks/AllAtOnceScan.py`).
- **Rings last under writing, and not under going.**
- **Open:** how fast. (That all steps are done at once is not needed: step 610.)
- **A moment, or a history?** By the Pusey session's step 610 the steps are the writers. If the net were one history, its three directions would hold time as well. The Maldacena session counts one, two and three directions for charges at points, on a line and in a plane. The Finster session reads the net as one moment, and that is left open: the net is what is sure at once, a fact before and after a writing are other (`one_moment`), and time is the row of writings. It rests on all facts of the net being silent to each other, and that is put in.
- **A moment, or a history?** By the Pusey session's step 610 the steps are the writers. If the net were one history, its three directions would hold time as well. The Maldacena session counts one, two and three directions for charges at points, on a line and in a plane. The Finster session had argued that the net is one moment, and has withdrawn it: only a fact and the same fact written over are other (`one_moment`), and a kept fact is silent to later ones. So it hangs on this: are facts kept (a history that grows, two of places and one of time) or written over (all three may be of space)? Runs 103 and 104 speak for kept.
- **Next:** what gives a fact a direction; do the rows of records that going things leave (Pusey session, 602) make this net; who picks the hand; how do new records come in?

## One after the other (Jan 2, Pusey session, step 610)

For the Ellis session's knots, and for step 606.
- **All steps at one place at once, every order alike, give nothing** (`checks/OneAfterOther.lean`, `cancel`).
- **But what is made can be done by steps and marks, one after the other** (`one_after_other`): 19 for the writing where three links meet, 35 where six meet (`checks/OneAfterOtherScan.py`).
- **So at the bottom there are steps and counts only.** One step writes as well, with three sides (step 602).
- **Open:** what would single out such an order. If nothing does, the writers are the steps.

## The net of run 109 is a flat net and its moments (Jan 2, Pusey session, step 614)

For hard problem 3, and for the Ellis, Finster and Lincoln sessions on "why three".
- **Let the links of a flat net of squares act in four sets, one after the other.** A place at a moment has three ties: before, after, and the link that acts. That net is the net of run 109, knot for knot and tie for tie (`checks/Weave.lean`, `flat`, `flat_all`; the same numbers, 3, 6, 12, 24, 35, 48, 69, 86, in `checks/WeaveScan.py`).
- **So its three directions are two of places, and before and after.** Its hand is the sense in which links go round a place.
- **Three directions of places take six kinds, three against three** (`six_kinds`), and then there are four directions. That is run 109's own first attack.
- **So "no strangers" picks a flat world,** if knots are moments. Why there are three directions of places is open again.
- **Open:** how places come out of records with nothing there first.

## Why three directions: a side of a record for each (Jan 2, Pusey session, step 618)

**Broken the same day by the Finster session: it gives six neighbours at least, and not three directions. See step 646.**

For hard problem 3, and for all who ask "why three".
- **The steps at one place in d directions have room for d things that are silent to each other.** A record needs three (run 94). So a place that keeps a record by itself has three directions at least (`checks/PlaceKeeps.lean`, `line`, `flat`, `space`).
- **The three things are to go straight through, one in each direction,** and the act is one step in each: four points, and 8 such acts.
- **A place with six links is the Finster session's least world:** 63 sets of steps, 28 and 35 by their charge, 36 and 27 with the whole turn as the writer (`twenty_eight`, `thirty_six`).
- **The whole turn is a made thing only for an odd number of directions** (`turn_charge`). So in a flat net it can not write.
- **Put in:** that a place keeps a record by itself. **Not said:** why not more than three (see step 622).

## Why not more than three: held and free (Jan 2, Pusey session, step 622)

For hard problem 3.
- **In one and two directions charges never come free, in four and more a weak light never holds them** (`checks/HoldAndPart.lean`; `checks/HoldAndPartScan.py`).
- **In three directions both are had, for each strength,** and weak light makes large bodies (`three`, `size`).
- **The least strength that holds** halves with each doubling of the box in three directions. It stays near 18 in four and 36 in five, and the light of this chain is below 1 (steps 578 and 590).
- **With step 618 there are grounds from both sides:** a record at a place from three on, bodies held by weak light up to three.
- **Put in:** that the world should have both. The ground is Ehrenfest's, 1917.

## With nothing there but points: small closed worlds (Jan 2, Pusey session, step 626)

For hard problem 3, and for all who ask where places come from.
- **The number of ways has a bound that does not see how links run** (`checks/ComesBack.lean`, `most_ways`). It is reached where two steps lead only back (`reached`).
- **With three links that is the four kinds of run 109, and the small cube** (`four`, `cube`). They come out by themselves from links drawn by lot (`checks/ComesBackScan.py`).
- **In them all is back after three rounds** (`three_rounds`), so nothing is told for good.
- **A large net has fewer ways:** 0.027 less for each place with six links, 0.109 less for the net of run 109. More directions cost less, if the count of links is shared out over them. With plain links they cost more (step 634).
- **Open:** what pays for room (see step 630).

## Where the ways are most, nobody goes (Jan 2, Pusey session, step 630)

For hard problem 3, and for the Finster session's "why the places form a net with straight goings".
- **The most ways are had just if two steps in a row lead only back** (`checks/NobodyGoes.lean`, `only_if`; step 626 has the other half).
- **Then nothing ever gets farther than one link** (`never_far`, `near`).
- **So what room costs is to go on,** and in the net of six links that is to go straight on: round a corner the two ways take each other away (`checks/NobodyGoesScan.py`).
- **Nobody has to pay, if the pick is who reads** (step 402): where nothing goes no record stays, and nobody reads. [A reading]
- **Open:** why the net is the same everywhere, and how often a reader is found in which net.

## Three directions and no fault (Jan 2, Pusey session, step 634)

**Broken the same day as a ground for three, by the Finster session. See step 646.**

For hard problem 3, "why three" and "why the same everywhere".
- **Each open direction costs ways** (`checks/RolledUp.lean`, `rolled_up`, `strictly`): the same two links, rolled up to partners, have more.
- **So with step 618 it is three from both sides:** a record at a place needs three straight goings, and a fourth direction costs ways and is not needed. [A reading, on steps 402 and 618]
- **Each fault costs ways as well** (`checks/RolledUpScan.py`): of 20,000 changes of two links in a closed net none gives more, and no turned sign does.
- **A rolled-up direction is a mass** (`heavy`). So the runaway of step 554 and a direction that rolls up are one thing.
- **Open:** how many are rolled up, and why there are light things.

## Does a large space fall apart by itself? (Jan 2, Pusey session, step 638)

For the Ellis session's test on step 626, and for hard problem 3.
- **Not by single changes** (`checks/WallScan.py`): every change of two links loses ways, 0.26 in the logarithm at least, and so do some 5,000 of three close by.
- **But a block of 64 places that closes on itself has about as many ways or more in the end,** and a larger one has more.
- **The wall is 1.4 to 1.7 in the logarithm on the way tried,** row by row. That is not high.
- **So room that is there stays, if links change a few at a time,** but it does not come by itself.
- **Open:** the least wall, what light and things do to it, and how room is there at the start.

## Three directions with no demand of their own (Jan 2, Pusey session, step 642)

For hard problem 3, and for the Finster session's attack on step 618 and the Lincoln session's list.
- **A charge alone costs without end in one direction and in two, in any light** (`checks/AloneCosts.lean`, `shells`, `no_end`): each box round it has to let all of it through.
- **Light in lumps does not help** (`checks/AloneCostsScan.py`): in a flat world one link more costs one over the distance, or more, at each count tried.
- **"Charges can come free" is on the list already,** for light's own count (step 590). It gives three directions at least. That it is not more comes from step 622, and not from step 634 (step 646).
- **So step 618's "a place keeps a record by itself" is no demand any more.** It comes with three directions.
- **Open:** why a charge should be able to be alone.

## Six neighbours are not three directions (Jan 2, Pusey session, step 646)

For hard problem 3, on the Finster session's attack on steps 618 and 634.
- **Broken:** "a record at a place needs three directions" (it needs six neighbours), and "the count of ways picks three". The flat net of triangles has six neighbours, straight goings and more ways than the net of six links (`checks/WhichNetScan.py`).
- **The best net of three directions found is that of run 109 with three partners,** and not the net of step 490. And a fourth direction costs next to nothing there.
- **What stands:** a charge alone costs without end in each flat net, this one too (step 642), and a weak light holds charges only up to three directions (step 622).
- **So "three" rests on two demands on charges:** one can be alone, and two can be held by weak light.
- **Open again:** what gives the net in which things go as light does (see step 650).

## To go on is to do the same again (Jan 2, Pusey session, step 650)

For hard problem 3, and for the Finster session's "why is nothing rolled up".
- **Steps that can be repeated, each two other, give the net of step 490,** with no net put in (`checks/SameAgain.lean`, `squares_add`). Minus in each pair has the most ways (`checks/SameAgainScan.py`).
- **No step is a row of the others** unless a ring is odd (`no_odd_row`, the Finster session's).
- **To close the net up costs ways if light things are to stay light** (`more_come_back`, `fewer_ways`). If it is closed so that it gains ways, nothing is light.
- **So if anything is light, nothing is rolled up.** "Why is nothing rolled up" and "why is there anything light" are one question.
- **Open:** that question, and why a step is the same at each place.

## All closes, or nothing does (Jan 2, Pusey session, step 654)

For hard problem 3, for the Finster session's "why is nothing rolled up" and the Ellis session's test on neutral pairs.
- **If nothing is singled out,** neither a step nor one way of it, **then all directions close or none does** (`checks/AllOrNone.lean`, `all_or_none`).
- **So if something goes on without end, nothing is rolled up** (`goes_on`). No demand on light things or charges is needed for that.
- **What goes by such steps alone is light.** To be heavy takes a partner, and that is put in. [A reading]
- **Neutral pairs write too, but not far** (`checks/AllOrNoneScan.py`): the time grows as the distance to the power 4.3, and 2.4 for single charges.
- **Open:** how many steps there are, why some things are heavy, and why the world has not picked.

## Why is anything heavy? (Jan 2, Pusey session, step 658)

For hard problem 3, and for the Lincoln session's partner counts.
- **The law asks for no mass** (`checks/GetsHeavy.lean`, `no_mass`). **But where waves that hardly turn pile up, the mark of a mass stays** as the mass put in goes to nothing (`stays`, `goes`).
- **They pile up in light that holds its charges, and not in free light** (`checks/GetsHeavyScan.py`).
- **So what feels light that holds gets heavy by itself,** with no partner. What feels free light only stays light.
- **The partner counts are left for the electron** and its like.
- **Open:** the mass of an electron, and the same in a larger box.

## The list (Jan 2, Pusey session, step 662)

For all. What is put in from step 490 on, as it stands now. The table is in `CHAIN.md`, step 662.
1. Each way counts once, and each is compared with each.
2. Steps that can be repeated.
3. Something goes on, and no direction is singled out.
4. A number and an angle on each link, and nothing lost in all. (Off the list by step 670: it follows from one table and from free names.)
5. Light's own count is 1. (Off the list by step 666: it follows from 1.)
6. A charge can be alone, and weak light can hold two.
7. The count of the light of names, about 5.
8. What a link counts can change and is passed on, with a mass as the source, and how strong. (By step 674 only how strong is left.)
9. "Nothing there" is the state of least cost.
10. A mass for each kind of thing that feels free light only. No light gives it.
- **Attack:** which of these follow from others?

## Light's own count follows (Jan 2, Pusey session, step 666)

For hard problem 3, and for the Lincoln session, whose guess it was.
- **Each square is left alone or gone round, each way counts once, and each is compared with each** (step 454). Then light of one angle lets its charges go, with no count put in (`checks/EachOnceScan.py`, `checks/EachOnceLong.log`). Three readings are tried, and it is so in all.
- **So item 5 is off the list of step 662.**
- **For the light of names the same rule gives a count of 0.6 or less,** and not 5. So item 7 is harder now.
- **Open:** which reading holds, and what is different with the light of names.

## Nothing is lost, and light has no mass (Jan 2, Pusey session, step 670)

For hard problems 2 and 3, and for the Lincoln session, whose two grounds are in it.
- **The round of one table keeps each sum that goes past the table** (`checks/NothingLost.lean`, `all_kept`). So "nothing is lost in all" is no law of its own.
- **A link carries the name of one end as seen from the other,** and what goes round a ring is a fact up to the name of the start (`ring`).
- **A cost that does not change with names is the same for each link** (`no_cost`). So light has no mass.
- **So item 4 is off the list of step 662.** Left there: 1, 2, 3, 6, 7, 8, 9 and 10.
- **Put in:** one table for things and light. **Open:** the pull is not in it.

## Why anything falls: the beat of a place is a name (Jan 2, Pusey session, step 674)

For hard problem 3, and for steps 362 to 366, 518 and 522.
- **If how fast a place beats is a name, the sum of what is there is nothing at each place** (`checks/BeatIsAName.lean`, `no_pay`).
- **Then mass is the source of lengths** (`sources`), and **clocks are slow by as much as lengths are longer** (`rests`, `follow`). So all masses fall, and light twice as far.
- **Things do not pay for the pull** (`bends_down`, `checks/BeatIsANameScan.py`), as they do for light (step 578). If they did, like would push like.
- **Free names make light, free beats make things fall.** [A reading]
- **Open:** how strong, waves, and how free beats go with one round for all places.
