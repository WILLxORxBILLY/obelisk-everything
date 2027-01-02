# Audit 25 of EVERY.md and EveryRun.lean

Dec 30, 2026 (UTC). Agent-written. Rebuilt: no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
- **Sections 1 and 2 hold.** The alarm rule and the shuffled blocks are real.
- **Section 3 is right for the question it asks ("may it be passed over *now*?"), and its bold conclusion says more than that.** If the two settle *how long* a comparison may wait, and not whether it may wait now, chance stays and no run leaves anything out. What rules this out is decision 4 (no past) and the answer on the odds, not "only those two" by itself.
- **The drawn wait escapes only if the drawn number counts as part of what is there.** Told by acts alone, it leaves something out in some run, by the note's own words.

## The points asked

**1. Do the Lean statements say it?**
- `deadline`, `deadline_enough`: yes. "Fixed by the record at that moment" must mean everything the rule reads (waits, blocks and so on), not only the things that are there. Something must always be able to happen next: a run that stops is not looked at.
- `never_full`: yes. It gives one m for each record. If m is itself drawn, pick any m that may come: same result.
- `none_may_wait`: true, but it **hides that the run is legal**. `rest` is any list without [x, y]; nothing asks that its things are ready, or may go. And the premises are asked also of comparisons that are not ready. I proved it with nothing hidden (`none_may_wait'`): a rule says which batches may go; every beat of the run is such a batch; the premises are about ready ones only.
- *Choices that hang together* (exactly one must stay): **no problem.** Only one comparison has to be passed over for ever. "May be passed over now" means: some batch that may go is without it. Then the run takes such a batch each time.

**2. Is section 3 refuted?** Not as stated for "now". But this rule uses only the two, with no names, and lets each be passed over: "each ready one may wait at most d beats", d one number for all. When it goes within that is left to chance. Every run makes everything: a thing n deep is there after (d + 1) n beats (`bounded_wait`). It is no counterexample to `none_may_wait`, since its answer to "now?" changes with how long it has waited. It is one to the sentence "with 'only those two' and 'every run', nothing that is ready may ever be passed over".
 *What excludes it:* how long it has waited is past. Decision 4, as recorded: "A policy that reads history belongs to a formulation, like a priority or a stop" (NEW-RESULTS.md 1519-1520). For chance, also the Dec 30 answer: the age would change the odds (step 168). Whether "only those two" covers how long has not been asked (CHAIN.md 115).

**3. The drawn wait.** `drawn_wait`: every run ends its wait, and for each d some run waits longer. So no deadline, as the note says. But look at acts only (F20's trace). After any number of beats "still waiting" may come next. So the endless path "it waits for ever" goes through what may happen at each step. By line 5 of the note that is a run, and it leaves the comparison out. The drawn wait escapes only if the number is on record from the start. D7 allows that for a selection ("an explicit seed in the record"). Decision 4 excludes it from the bare rule: the number is not what the two mean.

**4. An endless start.** Section 1 needs finitely many possibilities, and with endlessly many ready ones there are not. Example: at the first beat one of an endless list stays behind, say the n-th; then p waits n beats. No run leaves p out, and p has no deadline. If what can happen to one comparison in a given number of beats hangs on finitely many others only, the deadline comes back (compactness). [paper] Rounds are not touched.

**5. Already in the chain?**
- Step 168: with one chance c for all, "every run" leaves only c = 1, rounds. That is the chance half of section 3.
- Step 154: beats are supplied, shared or local; c = 1 needs no chance. Step 90: any order that leaves nothing out gives the same things. Step 150 has waits drawn on a clock, not this point.
- Step 172 is not on the branch yet (18:32 UTC); decision 3 says it is about how long two things wait.
- **Decision 3 is corrected by section 2.** It says: "in every run such beats, where all that is ready goes, must come again and again". The alarm rule shows this is not so.
- New: the deadline, the alarm, the blocks, the drawn wait.

## New wording
- Section 1, add: "Record here means everything the rule reads. With an endless start this need not hold, since endlessly many things may be possible at one beat."
- Section 2, first lines: "... must be able to call a full beat. **It must come in the run in which a comparison is passed over whenever it may be. It need not come in every run.**"
- Drawn wait: "This holds if the drawn number is part of what is there. Told by acts alone, 'it still waits' may come next at every beat, and then there is a run in which it waits for ever."
- "Each of the three keeps or reads something beyond **what the two mean now**: how long one has waited, its block, its drawn wait."
- Section 3: "**Ask anew at each beat whether a ready comparison may be passed over, and let the answer look only at what the two mean, not at how long it has waited (that is past: decision 4). Then with 'every run' none may be passed over: all that is ready goes at each beat, and nothing is left to chance.**"
- Section 3, add: "If instead one number d says how long any two may wait, chance may choose when, and still no run leaves anything out. Billy has not been asked whether 'only those two' covers how long."
- What this settles: "Settled, given those answers, **decision 4**, and that the rule is asked anew at each moment: ..."

## Proved here (`Audit25.lean`, core only, no `sorry`)
`none_may_wait'`, `bounded_wait`, `drawn_wait`; with `turn_twice`, `ready_turn`, `new_meaning`.

## One slip of mine
I ran one `git fetch` in the repository while looking for step 172. It moved some remote-tracking refs (for example origin/claude/charming-lamport-jwhw0a, 79e1a764 to f4aa3b1c). No branch, file or commit of the working copy was changed, and nothing was sent. I left the refs as they are.
