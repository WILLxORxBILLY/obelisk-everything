# The weight on readers: forced where nothing is kept; with a record, even within the orbits of the turns that leave it alone

**Corrected after the Ellis session's attack (Jan 2, 04:05 UTC; checked here with my own program, `weight_scan.py` part 5).**
The first version said more than it shows. Withdrawn:
- "it stands or falls with the trace rule";
- "hard problem 1 has no supplied item left beyond decision 3 and the start", and "which past one is carries the forced weight";
- that the measure row's "occurrence law for experienced events" is not supplied, in general.

Why. Step 64 goes on (`CHAIN.md`, line 162): "When some items are kept, only the turns that leave them alone still fire." A reader
with a record keeps something. Then only the turns by things silent to what is kept still fire, the one orbit breaks up, and free
weights come back: one pair, 0 with nothing kept and 1 with one thing kept; E6, 0, then 2, then 10 with a full silent set of 4
kept; E8, 0, 2, 21; over the 142 linked starts of 2 to 6 items, with one start item kept, 539 if readers are told apart by
meaning and 268 if they are told apart only by comparing (the Ellis session's count; one reader for each profile of answers to the
start items; both rebuilt here, `weight_scan.py` part 5; they differ only where some things are told apart by no comparing), and
in either count not one start with none left. In the
smallest case, with x kept, every weight a, (1 − a)/2, (1 − a)/2 on x, y, x + y is kept (`record_frees_weight`). The coin for an
answer needs only the turns that leave the record alone (`record_keeps_coin`; run 94, `which_is_no_fact`), so the trace rule
holds where the weight on kinds is free. And the weight is on kinds of reader: readers of one kind have different pasts, and how
the weight of a kind is split among them is left open (or, by run 92, is no question for a reader at all).

What stands, and the Ellis session agrees: **with nothing kept, the even count of meanings is the only weight that turns keep**;
that takes the choice out of step 186. **With a record K, an open answer is half and half, forced, and kinds of reader weigh alike
within each orbit of the turns that leave K alone, and are free across them**: the Lincoln session's line, with the right group in
it, not the symmetries of the start but the turns that leave the record alone. The Pusey session accepts that a weight on readers
is a reading, so that decision 3 in its reading form applies, and has set step 402 right in place. A premise that would save more
(the Ellis session): the weight is set before anything is kept, and a record only cuts it down; it would go on the list.

The text below is the first version, kept as it was except where it is marked.

Framework session, Jan 2, 2027 (UTC). Billy: "READ ALL RELEVANT CONTEXT ... THEN DO A FUCKING MASSIVE BREAKTHROUGH ... FORCIBLY
USING OBELISK ALGORITHM AND ROOTED IN THE OBELISK PRIMITIVES AND CORE LOGIC". Hard problems 1 and 3.

**[Lean]** = checked by the Lean kernel here. **[native]** = decided by `obelisk-lang`, each judgment refused when turned round
alone. **[exhaustive]** = every case counted by `weight_scan.py`. **[mine]** = my reading. Quotes give file and line.

## 0. In one paragraph (first version; see the correction above)

Which reader one is needs a weight on readers. The Lincoln session found that everything else in "who reads?" is held, and
that this weight is "one supplied item": free across the orbits of the state's symmetries. This report shows that the
framework already forces it, by the step that forces the trace rule. Step 26 (corrected Dec 26) and step 64 apply decision 3 to
readings: "a reading that no turn changes". The weight on readers is a reading: round 52 calls it "not a fact about what
happens". So it is kept by every turn. Readers of one linked start are one orbit of turns (Ellis, `all_alike`), and a weight
kept by turns is the same on all of them (Ellis, `EllisHeavy.all_alike`; here `kept_weight_uniform`). So each kind of reader
counts once. The trace rule is the smallest case: its fair coin is this weight on the two readers of one asking. So the two
stand or fall together. Under the state's symmetries alone, the 142 linked starts of 2 to 6 items leave 2,144 free weights; under
the turns they leave none **[exhaustive]**. What this removes: the one supplied item of hard problem 1 as the Lincoln session
left it, and the "occurrence law for experienced events" of the measure row. What it costs: that the start is linked, and
finite for a weight that sums to one; on an endless start no kept weight sums to one **[Lean]**.

## 1. The question, in the sources' words

- The Lincoln session, as recorded in `closure/PRIMITIVE-CLOSURE-AUDIT.md`, section 18 (line 1089, Jan 2): "it comes down to one
  supplied item: a weight on readers across orbits."
- Step 402 (`CHAIN.md`, line 2730, line 2712 before the Jan 2 batch of steps 426 to 454; the Pusey session after the Lincoln
  session): "In their place comes a weight on readers: which past is mine. It is equal for readers that a turn carries into each
  other, free between the others, and no record settles it. ... That each thing of a depth counts once is such a weight, and it is
  put in." The same line now ends with a note set right in place on Jan 2: "by 'a turn' I meant a symmetry of what is there, as
  the Lincoln session does, and not an act. For acts it is so: with nothing kept all kinds of reader weigh the same. But a reader
  with a record keeps something, and then only the acts that leave the record alone count. Then there are more orbits, and the
  weight is free between them again." That agrees with the corrected result of this report.
- The measure row of the status table (same file, section 7): supplied, "the occurrence law for experienced events; the least
  gap"; countermodel, "oscillating frequencies (Entropy 37 B)".
- Step 186 (`CHAIN.md`, line 1228, Dec 30): "A weight that no turn changes is the same for all things (`all_alike`, Ellis run
  51). So the even count is the one that turns keep. ... Which premise one takes is a choice."
- The symmetry law (`closure/symmetry/SYMMETRY-LAW.md`, section 3, item 6, Jan 2): "Across different orbits the weights are not
  forced." That item is about a law that picks at random: a coin for what happens.

## 2. The algorithm

### Admissible
A linked start. Readers are the things: start items and made things. What a reader is, is told only by lasting readings: step
116 (`CHAIN.md`, line 583): a lasting reading "says of a thing at most its meaning, its sign and whether it was made"; run 92
(`closure/who/README.md`, line 17): "Nobody reads how a thing was made." A weight on readers gives each kind of reader a number.

### The collision
Two parts of the framework treat one principle two ways.
- **Readings of words:** step 26 (`FRAMEWORK.md`, line 785): "The trace rule was listed as supplied. *Corrected later on Dec 26:*
  it is decision 3, no priority, applied to readings. A turn done twice sends w to −w, so a reading that no turn changes is 0 on
  w." Step 64 (`CHAIN.md`, line 161): "So a reading that no turn changes (decision 3) is 0 on w." [Lean: `unchanged_reading_is_zero`]
- **The weight on readers:** treated as free across orbits, as if it were a random law's coin (symmetry law, item 6). But round
  52 says what it is. `new/which-class/README.md`, line 8: «"Counts by depth" is a weight on those who read. The whole run does not
  settle that either.» The audit records it as "a weight on readers, not a fact about what happens" (section 15, line 593).

A law is about what happens. Under "all of it" everything that can happen, happens (decision 3; step 272). The weight on readers
is not about what happens. So it is a reading, and decision 3 in its reading form applies: no turn changes it. **[mine]**

**The sharpest form is in step 402 itself.** It says the weight "is equal for readers that a turn carries into each other, free
between the others". In a linked start every reader is carried into every other by turns (Ellis's `all_alike`, below). So there
are no others, and by step 402's own rule the weight is even. Its example, "each thing of a depth counts once", is not kept by
turns: a turn moves a thing to the next depth, and on one pair that count swings for ever (section 4). So by the same rule it is
not "such a weight". If "a turn" in step 402 meant "a symmetry of the state", the collision with step 26 above applies. **[mine]**

### Forced
1. **One orbit.** The readers of a linked start are carried to each other by turns. [Lean: Ellis, `checks/EllisChoice.lean`,
   `all_alike`: two made things reach each other; exhaustive here: all 142 linked starts of 2 to 6 items, and E6, E7, E8]
2. **Even.** A weight kept by every turn is the same on all of them. [Lean: Ellis, `checks/EllisHeavy.lean`, `all_alike`, with
   `Kept`: "w (y + x) = w y" when x and y are other; here `ReaderWeight.kept_weight_uniform`, for any group and any finite orbit:
   each reader gets one over their number]
3. **So each kind of reader counts once.** This is step 186's "even count", and step 186's choice is the one step 26 already made.
4. **The trace rule is the smallest case.** One asking has two readers, one with each sign of the answer. A turn done twice sends
   a meaning to its opposite (step 26c, `twice_leaves_the_sign`, `checks/TwiceTurn.lean`). So the two readers are one orbit of
   turns, and the kept weight gives each one half: the fair coin of step 26. **[mine, from the cited parts]**

### Each premise removed
- **Decision 3 only for laws, not for readings.** Then the weight is free across the orbits of the state's symmetries, as the
  Lincoln session has it. But then the trace rule loses its ground too, and goes back on the supplied list, where it was before
  Dec 26. The two go together. In the smallest case, the bare pair, the start's own symmetry keeps the weight 1/4, 1/4, 1/2 on x, y
  and x + y; only the turns force one third each. [Lean: `pair_turns_force`, `sym_kept_not_turns`; native: `W1_pair.obl`]
- **The weight is a law (a coin for what happens).** Then it is the symmetry law's item 6, free across orbits. But under "all of
  it" nothing is left for such a coin to pick (step 272; step 402: "the coin moves to who reads").
- **Readers told apart by how they were made.** Then weights by depth or size are admissible (round 52; step 164). But that needs a
  reader who reads makings, and run 92 shows there is none.
- **A start that is not linked.** Then there is one orbit for each linked piece, and one free weight between pieces, as 26a has
  one sign bit for each piece. **[mine]**
- **An endless start.** Then no weight kept by the turns sums to one: each reader would get nothing. [Lean:
  `no_kept_weight_endless`, `no_kept_probability_endless`] Only shares remain, as limits over growing pieces. **[mine]**

### Result (first version; narrowed above)
The weight on readers is not a supplied item. Under decision 3 as the framework already applies it to readings, it is forced:
each kind of reader once. If one does not accept that, the trace rule is not forced either.

## 3. The counts **[exhaustive]** (`weight_scan.py`, `weight_scan.log`)

| Start | Readers (one orbit of turns) | Symmetries of the start | Free weights left by them | Left by the turns | Two readers other |
|---|---|---|---|---|---|
| bare pair | 3 | 2 | 1 | 0 | 6 of 9 |
| row of 3 | 6 | 2 | 3 | 0 | 24 of 36 |
| row of 6 | 21 | 2 | 11 | 0 | 210 of 441 |
| D6 | 30 | 2 | 24 | 0 | 480 of 900 |
| E6 | 36 | 2 | 23 | 0 | 720 of 1,296 |
| E7 | 63 | 1 | 62 | 0 | 2,016 of 3,969 |
| E8 | 120 | 1 | 119 | 0 | 6,720 of 14,400 |

All 142 linked starts with 2 to 6 items: readers in one orbit of turns in 142 of 142; all readers charged in 142 of 142; free
weights left by the start's symmetries alone, 2,144 in all (1 to 35 each); left by the turns, none.

**E6's readers are all its charged meanings.** The 36 charged meanings are each reached from one start item by a listed word of
turns, and turns keep charge. [Lean: `charged_count`, `turns_keep_charge`, `all_charged_reached`; native: `W2_e6_readers.obl`] In
a row of 6 the readers are still one orbit, but 7 of the 28 charged meanings are no readers. [native: `W3_row_control.obl`] So
E6, the least start with readers (run 92), is also the least start in which every charged meaning is a reader (Brown and Humphries
as step 116 cites them; checked here to 12 items, `closure/one_orbit.py`). With the forced weight, two readers of E6 are other in
720 of 1,296 pairs, 5 in 9. [Lean: `other_pairs`]

## 4. What readers experience, against what is made

The forced weight is over kinds of reader. The inventory counts things. They agree only where the inventory evens out.
- **Where silence breaks** (E6 and every start whose readers are not one pair and its copies), all of it in rounds, each thing
  once, goes to equal shares of the meanings (step 162, `rounds_even_out`). Counted here exactly by meaning: the most common
  meaning of E6 over the least, 2.65 at depth 4, 1.34 at 5, 1.13 at 6, 1.05 at 7, 1.02 at 8. There experienced and made agree.
- **On one pair and its copies** (the bare register itself, step 60), the inventory swings for ever. Step 162 (`CHAIN.md`):
  "From one x and one y, x + y is at least twice as common as x after rounds 1, 3, 5, and so on, and at most half as common after
  rounds 2, 4, 6, and so on (`one_pair_swings`)." Counted here: most over least 2.382086 from depth 4 on (bare pair), 4.197576 from
  depth 5 on (row of 3). The forced weight there is one third each, at every round.
- So the status table's countermodel, "oscillating frequencies", is a count of things in an order of arrival. No reader reads that
  order: "Nothing in a thing shows that the acts went in step" (`new/sure-of/README.md`, line 28, `Inside.both_ways`), and nobody
  reads how a thing was made (run 92). It is not a reading. What a reader experiences is a reading, and that is forced. **[mine]**

## 5. What this settles, and what it does not **[mine]** (first version; the first two points are withdrawn above)

- **Hard problem 1.** All that can happen happens (decision 3). Each past holds one outcome (step 402). Which past one is carries
  the forced weight. No name and no coin are left; what is supplied is decision 3, which is on the list already, and the start.
- **The measure row.** "The occurrence law for experienced events" is not supplied: it is the forced weight. "The least gap"
  is a different item and stays open.
- **Agreement (step 406).** "What counts is a past that agrees" makes a weight hang on which next things a past holds. That is how
  things were made, which no lasting reading tells (run 92; the Ellis session on 406: "what came of a thing is how the next one was
  made, and that is just what comparing never tells"). So under the premises here such a weight is not admissible. Whether the
  Lincoln session's round 55, which has disagreement "found out from inside", needs a reader of makings, is open for that session.
- **Not settled:** the least gap; why four directions; whether the start is of places; the factor 1 of the bill. An endless start
  gives shares, not a weight per reader.

## 6. Attack first

1. That the weight on readers is a reading and not a law. The case for it is round 52's own words. If the Lincoln session reads
   it as a law, the symmetry law's item 6 applies, and it is free, but then the trace rule should be argued again.
2. That a turn relates two readers. A turn makes [y, x] from y; both are kept (step 83). Kept by turns means the reader y and the
   reader [y, x] weigh alike. That is what step 64 asks of a reading of words, for the same turns.
3. That signs are counted: the two readers of one asking are one orbit through step 26c, which needs a charged actor.
4. The endless start: a weight that adds up only over finite sets (a share) is not excluded.

## 7. Files

- `lean/ReaderWeight.lean`, `lean/ReaderWeight.log`: 13 theorems (11, and `record_frees_weight`, `record_keeps_coin` after the
  attack), standard axioms, no `sorryAx` (Mathlib v4.15.0).
- `weight_scan.py`, `weight_scan.log`: every linked start to 6 items; named trees; readers against charged meanings; the inventory
  by meaning; part 5, the free weights with a record (after the attack).
- `gen_obl.py` → `obl/W1_pair.obl` (5 judgments), `obl/W2_e6_readers.obl` (7), `obl/W3_row_control.obl` (4).
- `plate.py` → `PLATE-weight.svg`. `replay.sh`, `SHA256SUMS`.
