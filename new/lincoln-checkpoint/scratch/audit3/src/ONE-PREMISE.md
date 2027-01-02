# One premise: what the checks show (Dec 24, corrected after audit)

Agent-written, 2026-12-24. The first version of this file (rounds 1 to 3, in git history before this commit) claimed that one premise, "an expression continues as itself", forces the quarter turn, the 29 classes and the fair weights. An independent audit (`../audit-20261224/B.jsonl`, B-01 to B-19) found that claim wrong. I re-ran the key points myself. This file states only what holds.

## The premise was my relabel

- "Require a repeated question to remain itself" (gamma-logic, line 56) is a condition on one two-input contact F(x, y): a partner meeting a copy of itself stays itself. It is not a condition on readings over time.
- The source derives the crossing inside a supplied language ("No fixed nonzero parameter, conditional branch or other gate."), and without reversibility two rules survive: "Removing reversibility permits x."
- "Zero Idle State" (.obl README) says every state has two distinct ends. It does not say change never stops.
- My round-1 conditions (every run of equal readings has length at least 2; both readings recur) are my own. They are close to the Beal 10:02 conditions.

## Round 1 (Beal's model): a restatement, with the record size put in by hand

- With a record of exactly the last two readings, one rule of 16 meets my conditions: (a, b) → (b, not a). Beal already derived this from a minimum two-reading record (`ov-beal-011`, `q5-001`).
- Reachability and reversibility come from the record size, not the conditions. Checked (`../tools/one_premise_check.py`): with three readings 12 rules survive, and none is reversible or reaches every state.
- Minimality is still assumed: F22 calls the future-equivalence machine "the minimal one", and choosing two readings is the smallest record.
- The open premises Beal named were "two consecutive distinctions" and reachability (`q6-017`). Round 1 assumes the first and gets the second only through it.

## Round 2 (29 classes): the counts are confirmed; the premise link is not

- My rebuild from the study's own tables reproduces every count, for both wirings (`../tools/twentynine_check.py`): 97 states, 119 sends, 79/14/4, pairs 9,409 → … → 761, 29 classes, the whole-fibre test, 24 single choices.
- The study's premise is its own: "The extra premise here is operational." and "This explicitly supplies indefinite continuation as the regime."
- The eight recurrent four-cycles and the H,I alternation are already in the study (lines 70, 110, 124). H and I are commuting XOR flips, so their order does not matter. The 0011 bit pattern only looks like the quarter turn; it follows from alternating any two XOR writes.

## Round 3 (weights): they do not follow from the premise

- The theorem assumes a strictly positive weight, pairs read from a stated origin by a supplied reader, reproduction in every window, and finite rank. F22 does not give finite rank ("A finite number of cells at each instant and unbounded rank coexist.").
- The 0011 law from round 1 fails the theorem's own test. Checked: at three pairs it emits 010 and 101, words it gives weight 0.
- Checked (`../tools/weights_check.py`): the fair law reproduces itself under the pair reader; the five other laws tried do not. The source's own check is larger.

## What stays open

Which step occurs, and why, from the primitives alone. Every route found so far adds a duty, a record size, a reader or a measure.
