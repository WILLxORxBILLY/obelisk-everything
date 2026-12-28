# What the parked work proves, and what is put to Will (tracker #237, #239)

Agent-written by the head session `d1e4e452`, 2026-11-15 (UTC). **Adopts nothing.** Every "pick" below is the head's recommendation and nothing more; only Will moves a result into the approved text. Sources: the candidate records on `main`, the three independent readings in this folder (`intake-225.md`, `intake-226.md`, `intake-234.md`, by starscream), the head's own compiles (`checks-226.md`, `LEAN-BUILDS.md`).

*Note 2026-11-15: written before Will's rule of that day that his latest word on the model governs. Two things here do not stand under it: the "bar" below is the head's and is not a gate on his word; and where this page marks #225's cylinder notes down as resting on something W-092 ended, his later words (13 and 14 November: the cylinder "emerges naturally from the primitive obelisk structure") say otherwise.*

## The bar used here

The six results already in the approved text ("Proved results under stated encodings", W-103) are each a Lean theorem, stated with the setup it was proved in, and none is a law of the theory. Will's typed direction of 2026-11-11 is to "have a high bar for what gets adopted and importantly HOW it gets adopted and HOW it becomes authoritative" (ledger `dec-20261111-tight-ship-watch-and-order`). So the head applies the same bar and does not ask him to lower it: **a result is put to him for the approved text only when it is (1) compiled in Lean by the repository's own build with only the standard axioms, (2) independently reviewed, and (3) worded with the setup it rests on.** A hand proof checked by exact arithmetic is good evidence and is not that.

A second thing holds for every item below: each is proved in a setup that agents built (a landing rule, a store rule, a board of cells, a table for a place, a wave with a wall). None of these setups is Will's, and the approved text says how the fields and the boundary behave is to be derived from nature and tested, with no law chosen (W-105). Entering the approved text therefore means "this is proved about that setup", never "this is how the model behaves".

## A. The overnight records on `main` (C-086 to C-095)

| Record | What it says, in plain words | The setup it rests on | Footing | Head's pick |
|---|---|---|---|---|
| C-086 | If a place's sending lights the whole stretch of surface between its two arms, the surface keeps how much flows downhill past each point and forgets every swirl. | The "whole stretch" landing: an agents' reading of Will's what-if of 2026-11-10, not a ruling. One flat slice. | Item 1 (the running total) is Lean, for whole-number patterns. Items 2 to 4 are by hand, checked in exact arithmetic. Reviewed. | Not yet. Only its first line meets the bar, and that line alone is a bookkeeping identity. |
| C-087 | The two ways of landing (two end points; the whole stretch) are blind to equally many patterns; what both miss is exactly the little plus-minus-minus-plus squares. | Both landings, one flat slice. | By hand, checked exactly; one item checked only. The review spot-checked it and raised nothing; no line-by-line proof review. | Not yet: no Lean, proofs not reviewed. |
| C-088 | One trip out to the surface and back loses everything the surface could not see, for good; whatever rests is fixed by what lands. The number of lost patterns is the same for every such landing, so it does not set the switch. | Any rule in which sending acts on the next step only through what lands. | Items 1, 2, 4, 5 by hand, checked; item 3a rests on existing Lean. Reviewed. | **Worth bringing up to the bar.** Its first item is general and short, and answers one reading of Will's question of 2026-11-12 (the record separates two readings). Needs Lean. |
| C-090 | When every place settles at one pace, two numbers per band (arrivals and stores) say everything the surface will see next; at unequal paces they do not, by a stated amount. | The storing-surface instrument only. | By hand, checked; the closure itself is not in Lean. Reviewed. | Not yet, and low priority: it is about the instrument, which the approved text says is not the model. |
| C-092 | One stored quantity under a steady drive has exactly one resting state unless its reflection falls steeply as it fills; memory needs that, or the outside answering what comes back. | An agent's store rule; one stored quantity. | Items 1 to 4 by hand (item 4 rests on Lean); sweeps and item 5 checked only. Reviewed. | **Worth bringing up to the bar** (items 1 and 2): for one stored quantity under an agent's store rule, a second resting state needs reflection that falls steeply as it fills, or an outside that answers. Needs Lean. |
| C-093 | Anything that winds round the centre line must vanish on it; the cone's shape alone does not empty the top point. | Item 1: only a continuous single-valued field that turns round the centre line a whole number of times, not zero. Items 2 to 4: a wave with the cone as a wall, a candidate picture. | By hand; computed exponents; no Lean. Spot-checked only. | **Item 1 worth bringing up to the bar** (it needs only such a field, no cone and no rule of behaviour, and bears on the top point, W-099). Needs Lean and a proof review. |
| C-089 | Why the instrument's threshold drifts as the surface is cut finer, and that spreading the landing stops the drift. | The instrument, three spread profiles chosen by agents. | Open: items 1, 2 and 6 are proved by hand; the limits in items 3 to 5 are numerical only. | Stays a candidate. |
| C-091 | For one smooth model boundary of a given thickness, reflection is one formula: more contrast reflects more, more thickness less. | One wave, one particular smooth step. A candidate picture of a boundary. | Open: the formula (item 1) is a classical result, checked, not rederived; items 2 to 5 are proved by hand from it. | Stays a candidate. |
| C-094 | In one scratch model, an inside that reflects more as it builds settles; one that reflects less tips. | A scratch model; every rule made for the test. | Open: numerical only. | Stays a candidate. Nothing to adopt. |
| C-095 | One yes-or-no reading is a shadow of a point of the cone; two very different points cast the same shadow. | The three-answer reading of the cone (C-082), itself not adopted. | Open: parts 2 and 3 are exact statements, checked by script and resting on existing Lean (C-082's module) where named; the rest are recorded readings. | Stays a candidate; #225 holds the fuller derivation. |

**So, of the overnight records, nothing meets the bar today.** Three short statements are worth the Lean work: C-088 item 1, C-092 items 1 and 2, C-093 item 1.

## B. Tracker #225 (branch `claude/stokes-hermitian-cone-c382c2` at `72fb6aa9`)

The independent reading: pass with changes; 26 headline statements, 16 hold as stated, 10 need narrower wording, none unestablished. Almost all of it is known mathematics under other names, as the lane says. The Lean build results are in `LEAN-BUILDS.md`.

What it proves in Lean (three modules, 90 + 15 + 15 theorems), in plain words:

1. **A place written as a two-by-two table.** Such a table is valid exactly when its arrow is no longer than its total; the cone's side is exactly the tables of the simplest kind; five regions, exactly one holding. With total = depth below A and arrow length = distance from the centre line, the table's least value is minus half the departure. *Setup: last week's encoding of a place as a table, not adopted.*
2. **Two different 45°s.** The angle between two components doubles in the arrow.
3. **What one reading hides.** The uncertainty one reading axis sees is never less than the table's own; the gap is zero exactly when the arrow lies along the axis, and one bit exactly for a full-length arrow at right angles to it. *Lean proves this for the two "coin" numbers; that these are the measured and the table's own entropies is by hand.*
4. **Arms and mirror as tables.** The two arms, their half-sum and the mirror image, written as operations on the table.
5. **A partial view has an exact law of its own exactly when the full law never lets what the view cannot see leak back into what it can.** (Known as lumpability.) Proved for one linear law and a view that drops some directions, with exact prediction; no time, no approximation. The same criterion is used, by hand, in #225's last stage, in #226, and in C-088 and C-090. "View" is the mathematics' word; the Lean file itself says no view is read as a thing of the theory.
6. **The fold forgets depth.** Folding adds up each column; what it cannot see is exactly the patterns whose column totals are zero (finite case).
7. **No canonical bridge.** A table-valued reading passes through the fold exactly when it is constant on what the fold glues together. Separately, and not about the fold: no rule that respects mixtures, keeps tables valid and keeps the amounts on the diagonal can make a "both at once" part from amounts alone; that part has to be put in, or come from a rule that does not respect mixtures (such rules exist and do produce one). *These are statements about two-by-two tables, but need no identification of a place with a table.*
8. **Fold-shaped maps on tables:** the averaging map that folds a ball to a disc fails the test a physical map must pass.

What it does not prove in Lean, and holds on written proof or numbers: that folding two sheets onto one loses at most one bit (0.979 of a bit for a level 45° surface); that a boundary rule keeps the inside valid (written proof; an attack by the reviewer did not break it); the push-and-spread fold numbers (inside a chosen candidate rule); the leak sizes; everything in the two cylinder notes.

What must not be carried to Will as findings (the reading's major findings): the lane calls two of its own quantities "the two L3 sentences on your page" (neither is the approved L3 nor his sentence of 13 November); it reads activation as an arrow's length (the approved text excludes computing activation, W-055); it says "your typed request" where the ledger records the message as not his wording; one section reads his energy sentence as a law; the two cylinder notes rest on a thing W-092 ended; the word "breakthrough".

**Head's pick:** items 5, 6 and 7 are the ones that do not need a place to be written as a table and say something Will has asked about (what a partial view can predict; what the fold cannot see). They meet the bar: the merged tree builds (`LEAN-BUILDS.md`). Items 1, 2, 3, 4 and 8 rest on the table encoding, which is not adopted (item 2's angle doubling lands on the two-by-two tables too); they stay candidates until Will says whether a place is to be written that way.

## C. Tracker #226 (branch `claude/obelisk-breakthrough-ff14e7` at `f73a5c0c`)

The independent reading: pass with changes; 56 statements, 53 hold, 3 need narrower wording. All three exact-arithmetic suites pass and catch their planted errors (one of the reviewer's own planted errors in part 2 was not caught). The classification theorems are proved by hand and checked exactly; only 18 small lemmas are in Lean, in two files outside the repository's Lean tree.

In plain words:
1. On the records' board, it lists exactly which rules let a one-number-per-band summary of the surface predict itself, and shows that if the summary keeps the two halves apart, nothing crosses between them.
2. Crossing and self-prediction can go together only if the observer also keeps a depth profile: about two numbers per band.
3. Near-right forecasts over a fixed time need only a few numbers at any size; over long times the cost grows again.

All of it is about one instrument (amounts on the cells of the records' board), cut before W-105; its "boundary" and "interface" are a row of that board and its mirror half.

**Head's pick:** nothing for the approved text. It is careful work about the instrument and belongs on `main` as a filed record with the reading beside it; its one general sentence is item 5 of #225.

## D. Tracker #234 (session `783014d6`; no branch, a snapshot only)

The independent second look: pass with changes, as candidate mathematics; 33 statements, 13 hold, 17 need narrower wording, 3 are not established or are analogy. Every script reran byte-identical, and a separate implementation by the reviewer reproduces the cone's memory numbers to every printed digit.

Holds: the fold carries no quantum structure (coherence is put in by a choice, not produced by the fold), which sits beside #225 item 7; and **the cone's shape alone does not cause memory**: straighten the cone and the memory stays. It comes from motion that keeps its depth when it steps sideways, meeting a slanted side nothing passes through.

Does not hold as worded: the memory time is set by the test wave and one rate, not by the cone; finite-duration memory does not single out the cone (random gaps of a fixed physical size give about the same); the summary's "the reason is geometric" contradicts the lane's own result. It moves "content" between cells placed inside the cone, pictures W-105 ended.

**Head's pick:** nothing for the approved text. Its negative result (the cone's shape alone does not cause memory) is the useful part; it is proved by hand and checked exactly, and not in the repository's Lean. Its memory-time numbers are numerical. It needs filing in the repository before it can be reviewed there.

## D2. The synthesis session's output (tracker #240; outside git, read from a snapshot taken 2026-11-15 02:53Z)

The independent reading (`intake-synthesis.md`): pass with changes, as candidate mathematics about test particles on #226's board; 18 stated results, 11 hold, 5 need narrower wording, 2 are not established.

What it proves (by hand; checked by the reviewer in about 2,800 exact cases, worst case at 0.95 of the bound): for test particles that never overtake one another in depth without meeting, and whose starting places are not positively correlated, the numbers of particles in r thick slabs of depth forecast the expected count on the far side of a line with a squared error of at most a 1/r share of a fixed yardstick, at every later time. In typical size that is an error of about 1/√r of the yardstick, not 1/r. The proof is complete. Its core is standard mathematics (approximating a rising curve by steps of equal weight, with two known properties of such particle systems); the session's own literature note says so.

What it does not establish: its two companion statements (that order is needed, and that the 1/r rate cannot be improved) are proved only in limits, with no error term at finite size.

**It is not about the cone.** It assumes every place at one depth behaves alike, which is exactly the case in which shape cannot matter; "cone-shaped or straight" in its summary follows from that assumption and is not a finding about the cone. #234's cone memory lies outside its assumptions. So it does not answer the question it was set (whether the cone's geometry gives a memory law distinct from a straight-sided shape); it steps past it. Its summary also speaks of particles drifting toward a boundary, which is content moving, a picture W-105 ended; the particles are test objects and say nothing of the model.

**Head's pick:** nothing for the approved text. Filed as a held source with this reading beside it.

## E. What this adds up to

Three sessions, steered from one chat (ledger row 605 records Will relaying follow-ups drafted there to each) but working separately, came to two things. Because they shared a steering hand, their agreement is weaker evidence than it would be from sessions truly apart.

- **What a partial view can predict exactly.** A view that drops some of the picture has an exact law of its own only when what it drops never leaks back. The general criterion is a Lean theorem (#225 item 5); its uses in #226, C-088 and C-090 are by hand. Nothing here says the theory's boundary is such a view.
- **The fold and the cone's shape do less than hoped.** The fold cannot see depth (#225 item 6, Lean); no mixture-respecting rule makes a "both at once" part from amounts (#225 item 7, Lean); the cone's shape alone gives no memory (#234, by hand, checked exactly) and does not empty its top point (C-093, by hand). In one setup with a single stored quantity, a second resting state needs reflection that falls steeply or an outside that answers (C-092, by hand); #234's memory is a different mechanism.

Neither says how the model behaves. Both say what candidate behaviours of these kinds would have to respect.

## F. The order in which this goes to Will, one item at a time

1. Whether the two finished lanes (#225, #226) go on `main` as filed, unadopted records with these readings beside them. The note at the top of `CLAUDE.md` naming this session head is a rules-file edit and is put to him by name, not counted in a general yes.
2. #225 item 5 (what a partial view can predict exactly), for the approved text.
3. #225 item 6 (what the fold cannot see: the kernel statement only, not the bit), for the approved text.
4. #225 item 7 (no mixture-respecting rule makes a "both at once" part from amounts), for the approved text.
5. After Lean work: C-088 item 1, C-092 items 1 and 2, C-093 item 1.

Each yes needs its own approvals row tied to the ledger row of his words and a change record holding the words (`TESTING.md`, the two rules).

*Section D2 added 2026-11-15 after the synthesis output was read independently (`intake-synthesis.md`).*

*Corrected 2026-11-15 after independent review (`review.md` in this folder, starscream; 3 must-fix, 6 should-fix, 3 notes, all applied): item 6 no longer lists the one-bit bound as Lean; item 7 no longer says the fold "does not produce" a both-at-once part; item 2 is no longer picked as free of the table encoding; section E no longer says the bundle is proved in Lean or that the sessions worked apart; his words of 2026-11-11 are quoted exactly; the footing of C-089, C-091, C-095 and #234 is given as the records and readings give it.*
