# What makes progress unavoidable?

**[Safe learning from the current answers alone](Learning.md)** In the majority model one product can be forced at every step forever. A complete classification for 16 meanings has a [solver-independent check](verify_log.py).

**[Exact threshold for progress](Blocks.md)** Every feasible four-step block can recur with bounded gaps on one unsettled run. One rank-five block suffices if the report survives. [Construction](blocks.py)

**[The exact power of any fixed schedule](Backward.md)** Only ten of the 31 attainable binary reports on the seven sources can be guaranteed without feedback. [Lean](Backward.lean) · [Replay](replay.sh)

## A complete tour that learns nothing

Use the [seven original labels and full signed menu](../Unique.md). The question law is the archived Futures.next. One question is applied to every surviving candidate for a given transcript. A report always means a guaranteed function of the original label. The finest starting answer is A, B, C, D, E, F, C on A through G.

**Each consecutive 527 questions can contain every permitted question exactly once. Every answer string can remain possible from every source, all seven states changing each time, while every original report remains obtainable.** Even the six-way answer may be deferred forever. This is global coverage of questions, with no requirement about the bank at which each question is asked.

[The tour](tour.py) starts 24, 256, 1007, 917, … and ends 362, 331, 297. The short deterministic generator gives the full cycle and checks each adjacent pairing including the wrap. Every consecutive pair has B = 1. Initially 24 is free on all seven and safe by the [signed witness](../Selection.py). Each next charge is other to the previous common one. Hence it is free for every source and replaces the previous charge on every support. For either reply the [transport lemma](../Families.md) gives an invertible relabeling of the entire family. This proves the claim for arbitrary reply sequences by induction. For an explicit periodic example answer alternately 0,1. Every question receives both signs every 1,054 steps. From just after the first answer the entire signed bank first returns after 4,216 steps. The transcript itself keeps growing.

**Swap 256 and 1007 in the first round.** On the all-zero branch all seven labels again survive to the end. In the new bank the following pairs agree on the signs of every common charge.

    AC AD AG BC BD BG CE CF CG DE DF EG FG

By the [pair theorem](../Agreement.lean) a report must agree across each such edge. This graph is connected. Every guaranteed report is therefore constant. The original tour with the same all-zero replies preserves all six answers. The two programs differ only by an adjacent transposition. This also separates keeping all labels possible from keeping their distinctions recoverable.

## Which changes are irreversible?

Track the labeled bank, ignoring the transcript. Write K for the space of charges forced with the same sign by every survivor, d for its dimension.

* **Some legal continuation returns exactly to the old bank iff d did not grow.** The only nonidentity case at equal d is a transport by c other to common k. For each old support L put J = L ∩ c-perp. The new support is J plus the line of c. Ask k with its old sign. This retains exactly J with its old signs and reinstates k. Fusion restores all of L and its signs. The converse follows from monotonicity of d. Reversing a finite path at constant d gives the same result.
* **A strategy guarantees exact return against every reply iff the bank is already unchanged.** Dropped labels cannot reappear. Otherwise choose a label whose signed state differs. A forced question leaves it unchanged. A free question has two different successor states, so at least one avoids that label's target. Maintain this choice for that same label forever. In particular every step in the tour defeats guaranteed reset despite the exhibited possible return.

These two tests concern actual legal questions. They distinguish a possible undo, a controller able to undo, and a change of coordinates in a proof.

## Replay

Run here with Python 3.12.14 and B from [REPLAY](../REPLAY.md), which uses the consolidated stand-in for the unavailable original v8 dependency.

```sh
PYTHONPATH=.. python3 -B tour.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
```

Both exited 0. The script checks both next replies and possible immediate return at each step on the periodic example, then checks the four all-zero programs in [Order.obl](Order.obl) against signed updates. For second questions 256, 1007, 31, 16 the survivor counts are 7, 7, 6, 5 and common space sizes 2, 4, 4, 4. Only the first retains the six-way report. The evaluator checked five supplied judgments and rejected each individual reversal. The collisions are rows (0,1) and (1,2). The graph and general proof do not rely on the evaluator inferring the signed dynamics.
