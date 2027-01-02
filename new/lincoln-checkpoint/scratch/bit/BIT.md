# How much freedom does the law have? One bit: go or stop

Agent-written, Dec 28, 2026. Corrected after an audit (`audit13/AUDIT13.md`). Go or stop is taken further in `start/START.md`.

**The question.** `CHAIN.md` steps 79 and 81: which law is Obelisk's? "Every other pair acts" was known to follow from decision 1 with P2 ("the law uses no anchor beyond the pair it decides"). P2 is a premise; its condition was not met (`STATE.md` line 9). With the weaker reading, "nobody is singled out", step 81 left every rule on four counts, for one pair.

**Premises here**
1. **Names do not matter.** Relabel the world and the pair by one turn (F18; it keeps every comparison), and the law answers the same. This is the weaker reading of decision 3. It fits F1 ("they may be specified entirely by their relationships").
2. **The law sees which meanings are present** (decision 4 as recorded in 14o: "reads the meanings (profiles) of the present state, not derivations"). It does not see how many items have a meaning. [My reading: 14o does not say "how many" either way, and the sessions disagree: `SYMMETRY-PREMISE.md` line 90 lets the law see counts. **This premise does the work in result 4:** given no names and one act, it is the same statement as "every other pair acts, whatever the counts" (audit, Lean). For why it holds see `start/START.md`]
3. The world is **closed**: what an other pair of present meanings makes is present by meaning. And it **hangs together**: otherness joins any two of its meanings. So no item is silent to everything, and none has the meaning 0. (Otherwise read each result part by part: audit, `one_bit_per_part`.)

## Results
**1. The turns carry any other pair to any other pair.** In a closed world that hangs together, turns by its own members take any ordered other pair to any other, and swap the two places. [Lean, any size, any number of pairs: `partners_alike`, `flip`, `all_alike`] Known before for the full space (step 46, `WHY-A-STEP.md`; `Enact.lean` `dichotomy` in 3-studies) and for one pair (step 81).
**2. One bit.** So there the law acts on every other pair, both ways round, or on none. [Lean: `one_bit`]
**3. Both sides exist.** "Every other pair acts" is go. Step 79's `noCopy` is stop. Both are nameless. [Lean: `every_nameless`, `noCopy_nameless`, `go_or_stop`]
**4. If the start already holds all its meanings, decision 1 settles it.** One act makes every other pair act, in every round, for ever: by meaning the world never changes, so the answer never changes. [Lean: `forced_for_ever`] No P2 is used.
**5. From F2's least start, x and y:** decision 1 makes x and y act, both ways round. Then x + y is there and the world is closed. So exactly two laws are left: go for ever, or stop there. [Checked by listing them all: 4 laws, 2 act at x, y]

**If the law may also see how many,** "every other pair acts" is the only choice other than "none", in every round, exactly when (finite reach that hangs together, each pair of items once) the start holds each reached meaning equally often. [One direction is `one_bit`. The other is a written proof: from some round on all reached meanings are present; if all other pairs are alike under symmetries that keep the counts, then so are all meanings, because x, y, x + y form a triangle; so the counts are equal; the counts are the start's plus an equal number for each meaning; so the start's are equal. Checked: 54 starts on one pair, 312 on two pairs, rounds 0 to 4, no exceptions]

## What is left of the question
Go or stop, on a closed world. No judgment of meanings can tell them apart (step 81). The two are not alike in what they read: go needs only the pair's own comparison; stop must also ask whether the sum is there (`chain-obl/81`: one added bit, needed and enough). By the least added distinction, go. D7 asks the extra reading to justify itself. [My reading. This is P2's content again, but now only for this one bit, and it is stop that needs the extra]

**With `forced/FORCED.md`:** pick one act at a time, and symmetry lets you make at most two new things. Take all that symmetry cannot tell apart, and in a closed world that is everything, and it never runs out.

**Limits.** In an open world the law can still have real choices (which kind of pair first). If the world falls into parts that do not hang together, there is one bit for each kind of part. [Checked: 208 closed worlds, up to 6 generators; the number of kinds of pair under the members' own turns is the number of parts; two alike parts share one bit] "Act" at every step is not derived: a law may stop. "Retain the invariant set" (Blueprint) does not say "perform it".

Files: `Bit.lean`, `orbits.py`, `bit.obl` (6 judgments, 1 planted error caught).
