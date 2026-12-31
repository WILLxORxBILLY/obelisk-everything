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
| **E. Lengths and cells** (Ellis, runs 1–72) | A net of places with lengths (the added formulation), cubes cut into five cells | Area × gap; cuts by pairs in thirds; one tick for all | Energy of the waves (least energy, or the undo rule of run 72) | The whole added formulation, which is Billy's to keep or not |
| **F. Action** (Finster, its own branch) | A causal fermion system | Its action principle | The action | The causal action itself |

## What does not match

1. **Three different sources.** A starts from one pair. B allows any world. C and E put things on a net with places. A net with places is not yet made from one pair: step 156 counts paths on a supplied net, and step 242 shows one comparison cannot say both what a thing is and where it is.
2. **Four different answers to "what happens next".** A has every ready pair in beats. C has an order of rows that is supplied, or chance. D has one act at a time or beats. E has one tick for all. This is Billy's point 1 in another form: in each version, whether and when the act happens is put in.
3. **No common bill.** B has two counts that no bound joins, and step 220 says where they part: a comparing of two things that both carry the input. So a common bill has to say how such a comparing is charged; that is where the computation side and the language side must agree. C counts nothing. E counts energy. A counts nothing. A single realization needs one bill. Choosing it is a hypothesis until the math picks it, and B shows that the math does not pick it alone.
4. **The measure.** Step 132 gets equal weight from "no comparison favoured" (one act at a time by even chance). Lincoln's round 42 shows that even chance, one act at a time, stops one of two worlds for good. Step 254 and its successors use chance orders in runs. E's measure is chosen (least energy) or forced by the undo rule. So where equal weight comes from depends on the version.

## What one shared realization has to fix

- **One source:** one start, and how places come from it, or a statement that places are supplied.
- **One rule for the next act:** what record forces it (point 1). Pusey takes this from the acts, Lincoln from the record.
- **One bill:** what is counted (point 2). Maldacena takes this from the computation side, Turok from the language side (one `.obl` model as the common source).
- **One law that gives the measure,** not a chosen distribution (point 3). Finster takes this from the action, Ellis from the lengths.

When each line has given its answer, the table above should collapse to one row. Until then, a result proved in one row is not a result of another.

## First results, as reported (not yet on the branch, not yet rechecked here)

- **Point 1, from the acts (Pusey session, `Happened`, Lean).** For a law that can be undone on finitely many states, no reading of the state can tell that an act has happened (`tells_nothing`, `undone_tells_nothing`). It can be told only against a start that is not itself an after (`tells_iff`, a precise form of the known "past hypothesis"). Counting acts needs room (`room`). Where what is made stays, the act is its own record (`kept_counts`). My reading: the two halves of the chain sit on opposite sides of this. The crowds of steps 230 to 266 act on a fixed set of places, so there "it has happened" must be supplied. The bare register keeps what is made (step 56), so there the evidence of an act is the new thing, and what is open is only what forces the next one.
- **Point 2, from the language (Turok session, `Common_1_Source.obl`, one model, one bill; run here on `obelisk-lang`: hash `1978ec2f…` as sent, 25 judgments, all satisfied, each flip refused; not on the branch).** Source: dimension 2, start (1,0); continuations: two acts, each idle or a turn by (0,1), (1,0), (1,1); bill: acts that moved the state. The 16 chosen two-act histories leave 9 traces of what happened. Memory, recovery and cost all fit on the 9 (corrected by that session: end state plus the last act that moved recovers the middle state). The choices add only what no result sees and no record of what happened can recover: a chosen turn that does not cross "exists without happening" and leaves no trace. One end state is reached at bill 1 and at bill 2, so the bill belongs to the path; the extra unit comes from comparing the two acts with each other on a state that carries the input (B(x1, q2) = B(x0, q2) + B(q1, q2) = 0 + 1), which is where step 220 says acts and products part. **Corrected by the Maldacena session:** same end at two bills is F13 and step 95 (`CostUnseen`); the split is where a product is born (with the acts chosen by an input s1, s2, the end read against a is 1 + s1·s2, step 216 in its smallest form). But step 220's parting of acts and products cannot show in dimension 2 (rank 2 holds at most one product): the common model needs dimension 4 and a judgment that compares two states that both carry the input. And since no probe reads the bill, a common bill has to be kept in a record: there point 2 meets point 1. Pushed only on Billy's word to that session.
