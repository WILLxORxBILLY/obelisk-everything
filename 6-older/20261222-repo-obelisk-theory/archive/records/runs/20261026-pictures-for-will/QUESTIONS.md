# Questions for Will, one at a time, in plain words (tracker #36)

Written by the head session on 2026-10-26; revised the same day after the review (`review.md`, findings
1-7 and 13-15). Each question goes to Will on its own, in this order, with the matching evidence from
`EVIDENCE.md` attached in plain words. Will's rule (2026-10-22): no shorthand, jargon or conventions he
did not make up himself; his own words quoted for his earlier rulings, and the wording of a question or a
recommendation he answered kept apart from his answer. The labels in square brackets are for the record
only and are not shown to Will. Each answer is recorded verbatim as a W- entry in `theory/APPROVALS.jsonl`
before the next question is put. "The three drawings" are always named by what they do: the tent (each
cell casts a straight tent down to the cone), the one that keeps each cell's region within the cell's own
distance from the top point, and the one that hangs a copy of the cone from every point between the top
point and the cell.

Already put: the drawing (answered 2026-10-26, W-031, Will's message: "Keep the tent as the working
default; let a test on real motion decide the drawing."); how blurry the positions may be (put
2026-10-26; the correction in §0 sent; Will answered "Idk, you?", the head recommended a hundredth with three
hundredths only at five looks in a row, Will: "Ok"; recorded as W-032). One sentence in that blur question was wrong and must be corrected with Will
before anything else: it said that without the clock "every row is ten to a hundred times worse". The
measured record says: about a hundred times worse at a blur of three thousandths of the cone's height,
about ten times at a hundredth, about two times at three hundredths, and about one and a quarter times at
a tenth.

## 0. Correction to the blur question (to be sent first)

In the question about blur I said that without the clock every row of the results is ten to a hundred
times worse. That was wrong. Without the clock the test is about a hundred times more often wrong when
positions are known to three thousandths of the cone's height, about ten times more often at a hundredth,
about twice as often at three hundredths, and only a little more often (one and a quarter times) at a
tenth, where both are close to guessing. Two more corrections to the same message: the "five looks" figures
(about four in a thousand at a hundredth, about six in a hundred at three hundredths) are five looks in a
row at the same cell, not five different cells; nothing measured five different cells. And the row I
called "a thirtieth" is three hundredths of the cone's height. The blur question itself stands.

## 1. [scope Q3] May the test use how fast cells move, or only which way they go?

*Put 2026-10-27 with the head's pick ("let it use speed, but report the route-only answer beside it every
time"); Will: "go". Recorded as W-033.*

When we watched one cell move in our test worlds, most of what told the three drawings apart was the
cell's speed, not its route. Near the top point, under the drawing that keeps the cell within its own
distance from the top point, the cell creeps; under the drawing that hangs copies of the cone below it,
the cell rushes. With the clock running, one look at one cell is wrong about two times in a hundred when
positions are known to a hundredth of the cone's height. Without the clock, using only the shape of the
route (not where the cell lands), the same look is wrong about one time in five; where the cell lands,
taken alone, is wrong about one time in seven.

But the speed comes from a rule you left to us as our own declared choice for test worlds. On 2026-10-24
you were asked "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule
for test worlds?" and you answered "okay agreed". The recommendation that came with that question said
that how fast a cell moves along that motion is a separate choice that stays explicit and is not
defaulted. If a real-motion test leans on speed, its answer leans on that choice too. If it should not,
the test uses routes and landing places only and gets much harder.

Question: when the real-motion test comes, may it use how fast cells move, or only which way they go?

## 2. [scope Q4] Should a cell's activation set its speed?

*Put 2026-10-27 with the head's pick (keep it out for now; return to it with real data); Will: "we can
determine later". Deferred, not ruled; activation stays out as W-030 recorded. Recorded as W-034.*

Right now activation does not move cells at all. The recommendation you agreed to on 2026-10-24 ("okay
agreed") said the software leaves activation out of the motion unless told otherwise. What the research
found since: if every cell's activation were the same number, letting it set speed would only change the
clock, not the routes or where cells land; it is exactly the same film played faster or slower. If cells
have different activations, a busy cell slides faster than a quiet one, and when cells of different
activation pull on each other their routes change too, so the "how fast" evidence above would be unusable
unless each cell's activation can also be seen. One more thing the research
found: the current reading multiplies the change in the drawn region by the activation; if activation also
set the speed, it would be counted twice, unless that is what you intend.

Question: should a cell's activation set how fast it moves, or stay out of the motion as now?

## 3. [scope Q5] Do you want neighbouring cells tested too?

*Put 2026-10-27 with the head's pick (lone cells only for the first real-motion test; pairs later as their
own test); Will: "ok". Recorded as W-035.*

The research proved that two cells under this motion never push each other apart; they only pull
together or leave each other alone. At the one start tried (both cells at six tenths of the cone's height,
two cone-heights from the axis), cells within about thirty degrees of each other around the axis meet
before either lands under the drawing that keeps each cell within its own distance from the top point,
and within about twenty-five degrees under the tent and under the drawing that hangs copies of the cone
(those two were tried only at three spacings). Pairs that start forty or sixty degrees apart were run all
the way to landing only under the first of those drawings, and landed apart. Telling the drawings apart
from where a pair ends up is hard: at the sixty-degree start the three drawings end within about two
degrees of one another, at the forty-degree start within about five degrees. Testing pairs properly would
take most of a day of computer time (eight to seventeen hours).

Question: should the real-motion test watch pairs of cells too, or lone cells only?

## 4. [H1] Leave the surface as it stands, or make a rule about single cells?

*Put 2026-10-27 with the head's pick (leave it as it stands). Will did not answer it; he asked for five
hours of unattended work with no further questions. Nothing recorded: "no rule either way" and the
hypothesis stand unchanged, which is the status quo and needs no ruling. Questions 5-8 below are not yet put.*

*Answered 2026-10-27 night: put again by the new head in one line with the pick ("leave it") as the first button; Will: "Leave it". Recorded as W-036 in theory/APPROVALS.jsonl. Status quo confirmed; nothing changes.*

Your earlier words: "1, no rule either way. my hypothesis is that the surface is an asymptotic limit".
So the theory has no rule on whether the extra room the drawn region adds around the cone ever reaches
nothing, and your hypothesis, not asserted, is that it only ever gets closer. That hypothesis is about the
whole extra room, not about each cell. In the form you approved on 2026-10-15, "the extra room is never
nothing", it holds exactly when, at every moment, at least one cell is still off the surface, so under it
a single cell may reach the surface while others stay off it (the link between the extra room being
nothing and every cell sitting on the surface is checked in Lean for the tent).

Our declared test motion lands single cells on the surface in finite time. The recommendation you agreed
to on 2026-10-24 ("okay agreed") said that declaring the test motion does not touch your hypothesis, and
that if you later want the two reconciled, that is a separate choice about how speed dies away near the
surface. The research since found what each of the two speed choices in our software does: with speed
equal to the pull, a cell lands in finite time; with speed equal to the pull times the cell's distance
from the surface, a cell never lands and its distance from the surface falls like one over the square of
the time (proved for the tent and for the drawing that hangs copies of the cone below each cell, for cells
sliding along the floor; computed for the own-distance drawing).

Question: do you want to leave this as it stands ("no rule either way", your hypothesis about the whole
extra room unchanged, the test motion landing cells), or do you now want a rule about single cells, one
way or the other?

## 5a. [straight-down] A cell lowered straight down.

Picture one cell lowered straight down, keeping its distance from the axis, with other cells around it
staying put. Under the drawing that hangs copies of the cone below each cell, the extra room the drawing
adds around the cone can never grow on this move, whatever the other cells are. Under the tent and under
the drawing that keeps each cell within its own distance from the top point, it can grow: put a neighbour
just beyond the cell along the line from the top point, so the cell adds nothing on its own, and lowering
it then adds new room. The research proved that, for all three drawings, "lowering a cell straight down
never grows the extra room, whatever the other cells" is the same as "the straight line below each cell
lies inside that cell's own region or the cone".

So if you rule that lowering a cell straight down must never grow the extra room, that keeps only the
drawing that hangs copies of the cone and drops the tent, which you prefer as the working default, and
the own-distance drawing. If you rule that it may grow, all three drawings stay in play. You ruled on
2026-10-26 that a test on real motion is to decide the drawing, so this question may be left to that
test.

Question: when a cell drops straight down, must the extra room around the cone never grow, may it grow,
or should this be left to the real-motion test?

*Later result (2026-10-27, tracker #42, Lean, not a ruling):* what this question's second paragraph said in prose is
now checked in Lean (`Obelisk/NeverRaisesInstances.lean`, registered as `never-raises-instances`, starscream review
pass with changes on wording only): for the tent and the own-distance drawing, lowering a cell straight down can
grow the extra room (an explicit arrangement is given: a cell halfway up and two cone-heights out, a neighbour
just beyond it, the cell lowered to the floor); for the cone-hanging drawing it never can; and for all three the
"never grows" property is the same as the "straight line below each cell lies in its own region or the cone"
property. The research also found, for the straight pull toward the cone, that the tent and the cone-hanging
drawing never grow the extra room on that move while the own-distance drawing can. None of this selects a
drawing (W-031). Nothing in the question changes; the head's pick stays: leave it to the real-motion test.

## 5b. [doubling] A cell slid to twice its distance from the top point.

Picture one cell slid straight out from the top point to twice the distance, keeping its direction. When
you were asked whether this move, which changes nothing about the cell's direction from the top point,
should count as measured change, you said: "Well yes L3 will have measurably changed but that's the
point". The research proved
what each drawing does to the cell's extra room on this move: the tent doubles it exactly; the
drawing that keeps each cell within its own distance from the top point multiplies it by eight when the
doubled distance is still within about one and four tenths cone-heights of the top point, less beyond;
the drawing that hangs copies of the cone below the cell multiplies it by something between two and one
and one seventh, depending on where the cell started. All three grow with distance from the top point;
they differ in how strongly.

Question: on this move, should the extra room double, grow eightfold, grow by an amount that depends on
where the cell started, or is this too to be left to the real-motion test?

*Head's pick, to go with the question (2026-10-27; Will accepts a pick or says otherwise):* leave it to the real-motion test; all three drawings grow with distance, so no ruling here is needed to keep going.

*Answered 2026-10-27 night: Will asked "what do you suggest?", the head gave the pick with its reason, Will: "leave it". Recorded as W-037 in theory/APPROVALS.jsonl. Left to the real-motion test.*

## 6. [two stretches] Do the readings of two stretches add up?

Picture the extra room shrinking by half a unit in one stretch of time, then by half a unit again in the
next; over both stretches together it shrank by one unit. Your earlier ruling on how a change becomes a
reading: every reading gives nothing for no change, rises when the change rises, and stays between minus
one and one; you said of that recommendation "your recommendation is correct", and of your own first
candidate, the fixed cylinder, "the cylinder itself is a chosen cutoff". The research proved that with
any reading that stays between minus one and one for every possible change, the two stretch readings
added together cannot always equal the reading for both stretches as one. A further observation (ours,
reading your ruling, not a research result): under your cylinder cutoff the possible changes are bounded,
and a reading that simply scales the change would then add up within that cutoff, at the price of making
the cutoff part of the theory rather than a chosen cutoff.

Question: should the reading over two stretches in a row equal the two stretch readings added together?
Yes means either the "stays between minus one and one" rule gives way, or the cylinder cutoff becomes
part of the theory. No means a reading belongs to its stretch and is never added to another.

*Head's pick, to go with the question (2026-10-27; Will accepts a pick or says otherwise):* No. A reading belongs to its stretch. That keeps your "stays between minus one and one" ruling and keeps the cylinder a chosen cutoff, as you said it is.

*Answered 2026-10-27 night: Will: "No". Recorded as W-038 in theory/APPROVALS.jsonl. A reading belongs to its stretch; no carrier change required.*

## 7. [clusters] What is a pair of cells that have met?

The research proved that two cells under our test motion never push apart. At the one height and distance
tried, pairs that start close enough around the axis meet before either lands; after they meet, our
software holds one of the two in place by its own convention, which is not part of the motion rule. In
four runs with three cells at two starts, the close pair met and then moved and landed together under
that convention, while the third cell, ninety degrees or more away, went its own way; nothing is proved
for three or more. On 2026-10-22 you were asked "agent = cluster of cells, or retired?" and answered
"Unsure".

Question: is a group of cells that have met and move together something the theory should have a word
for, or is it just several cells near each other?

*Head's pick, to go with the question (2026-10-27; Will accepts a pick or says otherwise):* no new word for now: several cells near each other, until real data show a group behaving as one thing in a way single cells do not. Your "Unsure" stands.

*Answered 2026-10-27 night: Will: "No new word (yet)". Recorded as W-039 in theory/APPROVALS.jsonl. Deferred; may be reopened when real data show group behaviour.*

## 8. [near/far side] Parked unless you have a meaning in mind.

The research found that the inside of the cone can be accounted from a cell in two mirror-image ways: the
adopted way removes the part of the cone across from the cell, the other removes the part next to it. The
two parts are the same size exactly, and every number read so far from the inside of the cone is the same
under both. No reading distinguishes them. Nothing to decide unless you want the two sides to mean
different things.

*Head's pick:* leave it parked.

## Added to the queue on 2026-10-27 (not in the handover's list)

- Which drawings stay in play (records/runs/20261026-carrier-integration/RESULTS.md; the two lists in records/runs/20261027-theory-place-fix/RESULTS.md). Head's pick: the four the theory text names stay in play; the reach stays in the register as a witness, not a candidate; nothing else is added without a source.
- The sixteen prior-art references (tracker #35). Head's pick: list them.
- The test plans onto the tidied files, and count or rerun (tracker #39). Head's pick: move the plans and count the earlier results. The rerun under the new plan was done unattended on 2026-10-27 (tracker #45, in review): both tests gave every number bit for bit the same as before (over twenty-one million values compared; only status strings and run times differ), the motion test passed 77 of 77 again, and the gate rule's cache check matched.
- How a paragraph that asks for the Constitution to be changed is measured (reader plan decision D7; advice and a drafted question with a picture in records/runs/20261027-change-request-advice/ADVICE.md §6). Head's pick: measure it by whether what it asks for could stand beside the text as written, and say in the results that this is what the plan aims at, not what the readers are guaranteed to do.
- The reader plan's other decisions D1-D6 and whether to keep the readers-agree check (PROTOCOL.md §11). Head's pick: cheapest options; keep the readers-agree check only if the second reader costs nothing extra.
- The real-motion test's eight questions (records/runs/20261027-real-motion-scope/SCOPE.md). Head's pick on the first: measure the blur before building anything.
- The seventeen old hypothesis entries pointing at the other repository (tracker #48). Head's pick: keep them as pointers.
