# One premise: what the checks show (Dec 24, corrected after audit)

Agent-written, 2026-12-24. The first version of this file (rounds 1 to 3, in git history before this commit) claimed that one premise, "an expression continues as itself", forces the quarter turn, the 29 classes and the fair weights. An independent audit (`../audit-20261224/B.jsonl`, B-01 to B-19) found that claim wrong. I re-ran the key points myself. This file states only what holds.

## The premise was my relabel

- "Require a repeated question to remain itself" (gamma-logic, line 56) is a condition on one two-input contact F(x, y): a partner meeting a copy of itself stays itself. It is not a condition on readings over time.
- The source derives the crossing inside a supplied language ("No fixed nonzero parameter, conditional branch or other gate."), and without reversibility three rules survive (x, y ⊕ s(x ⊕ y), and the crossing); the source names x: "Removing reversibility permits x." (corrected Dec 28, audit L1-44)
- "Zero Idle State" (.obl README) says every state has two distinct ends. It does not say change never stops.
- My round-1 conditions (every run of equal readings has length at least 2; both readings recur) are my own. They are close to the Beal 10:02 conditions.

## Round 1 (Beal's model): a restatement, with the record size put in by hand

- With a record of exactly the last two readings, one rule of 16 meets my conditions: (a, b) → (b, not a). Beal derived this twice: from reachability with two readings (`ov-beal-011`) and from minimum predictive memory (`q5-001`). (corrected Dec 28, audit L1-46)
- Mutual reachability (one cycle through all states) and reversibility come from the record size, not the conditions. Checked (`../tools/one_premise_check.py`, check 8): with three readings 12 rules survive, and none is reversible or has one cycle through all eight states. Two of the 12 still reach every state from some start, through a path that runs into a cycle of six. (corrected Dec 28, audit M4a-15)
- Minimality of the record is still assumed (a selection principle, `q5-004`). F22's "the minimal one" is a theorem about the quotient, not this premise. (corrected Dec 28, audit L1-45)
- The open premises Beal named were "two consecutive distinctions" and reachability (`q6-017`). Round 1 assumes the first and gets the second only through it.

## Round 2 (29 classes): the counts are confirmed; the premise link is not

- My rebuild from the study's own tables reproduces every count, for both wirings (`../tools/twentynine_check.py`): 97 states, 119 sends, 79/14/4, pairs 9,409 → … → 761, 29 classes, the whole-fibre test, 24 single choices.
- The study's premise is its own: "The extra premise here is operational." and "This explicitly supplies indefinite continuation as the regime."
- The eight recurrent four-cycles and the H,I alternation are already in the study (lines 70, 110, 124). H and I are commuting XOR flips, so their order does not matter. The 0011 bit pattern only looks like the quarter turn; it follows from alternating any two XOR writes.

## Round 3 (weights): they do not follow from the premise

- The theorem assumes a strictly positive weight, pairs read from a stated origin by a supplied reader, reproduction in every window, and finite rank. The register does not give finite rank (F7: it "follows from finite U (OF.2) or must be assumed"); a study shows that finitely many cells and unbounded rank can coexist ("A finite number of cells at each instant and unbounded rank coexist.", `3-studies/memory-and-records/continuation-readout/recursive-storage/README.md`, line 75). (corrected Dec 28, audit L1-43)
- The 0011 law from round 1 fails the theorem's own test. Checked: at three pairs it emits 010 and 101, words it gives weight 0.
- Checked (`../tools/weights_check.py`): the fair law reproduces itself under the pair reader; the five other laws tried do not. The source's own check is larger.

## What stays open

With nothing adopted, whether a step occurs, and which, is Free. The register fits both the static model, where nothing is enacted, and any model that executes (D6; the Settlement, `obl-settlement-20261220/Settlement.md`, l.113: "Static comparison admits a model with a supplied menu and no occurrence."). That is a result, not a gap. What stays open is whether the frame forces its own law of enactment. The register itself splits that question in F22 (O22.1: "Realizability (weak)" against "Necessity (strong, as stated)"). Every route found so far adds a duty, a record size, a reader or a measure. (corrected Dec 28, audit M4a-33)
