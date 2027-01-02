# Brief: a reader that only orders passages (tracker #50)

```text
tracker: #50        owner: quintus-prime        reviewer: starscream (to be named by the head; never the owner)
from: the head session "Obelisk head", 2026-10-27
worktree: .claude/worktrees/obelisk-head-handover-a8d468 (HEAD 8b77aa7 when received)
rules: do not commit; do not write the tracker; write only inside records/runs/20261027-pairwise-reader/;
  do not edit records/runs/20261022-ratification-reader/PROTOCOL.md (v3.7, awaiting Will; one writer).
  Other agents work in this worktree.
```

The brief as received (wording kept; lightly reflowed):

**Context.** The real-motion scope (records/runs/20261027-real-motion-scope/SCOPE.md, §2.2–2.5, §7
questions 1, 5, 6, 8) found that the present reader (reader protocol v3.7, §4: height in tenths 0–9,
departure 0–4, two signed items −3..+3 for direction) gives rounding blur of about 0.029 of the cone's
height against Will's bar W-032 (theory/APPROVALS.jsonl: quote it word for word from the file).
Question 8's "next" option is a reader that places on a fine scale. The identifiability result (#29,
records/runs/20261025-ident-test-v4/RESULTS.md) says what blur buys.

**The question.** Can a reader that only *orders* passages (pairwise: "which of these two is more X on
this axis") give fine-scale positions with blur at or under a hundredth, and at what cost in calls?
Comparative judgement is known to be more reliable than absolute rating; a paired-comparison model
(Thurstone case V or Bradley–Terry) recovers a continuous scale from the orderings; precision improves
with the number of comparisons per item.

**Deliver (no model calls; simulation only).**
1. DESIGN.md: the reading as pairwise comparison on each axis (height, departure, the two direction
   items) — what the reader is asked, how position is recovered, how the scale is anchored (the anchor
   passages and shown provision text already in the protocol; the scale's ends), how blur is measured
   (repeat comparisons, split halves, paraphrases, as SCOPE §2.4 lists), what this does not fix (the
   conversion of scale units to cone units, SCOPE §7 Q5, stays a declared choice; a shared bias of both
   readers is not removed by more comparisons; the rounding of the present reader is replaced by the
   comparator's own error).
2. A simulation (`pairwise_sim.py`, standard library only, deterministic seeds): N passages with true
   positions on a unit scale; comparator error model P(correct order) = Φ(Δ/s) (Thurstone) with
   declared s ∈ {0.05, 0.1, 0.2} of the scale; m comparisons per passage ∈ {2, 4, 8, 16, 32}, pairs
   chosen at random and, as a second arm, adaptively (nearest neighbours in the running estimate);
   recover positions by maximum-likelihood Bradley–Terry/Thurstone (simple iterative fit you write
   yourself); report the sd of (recovered − true) in scale units, and converted to cone-height units
   under the conversion the scope uses (height s/10 for tenths; say exactly what conversion you apply
   and that it is declared, not adopted). Also report the call count for N = 60 and N = 200 passages
   per axis. State before running, in `predictions.md`, the blur you expect at each (s, m) and the m at
   which a hundredth is reached, if ever; STOP and report to the head after writing predictions.md and
   the script; the head commits them, then tells you to run. The script prints the sha256 of
   predictions.md at start.
3. A blur-study design for SCOPE §7 question 1 (the cheapest first step): which passages (from
   probes.jsonl and the topic assignment rule), how many repeats and paraphrases, what is measured (the
   six parts in SCOPE §2.4), the stop rule, the call budget as a count (no prices), what result would
   say "stop, too blurry" and what would say "build the fine reader". A plain-words question for Will
   with the head's likely pick (cheapest first) at the end, following CLAUDE.md principle 4 (no labels,
   his own words quoted).
4. RESULTS.md after the run: §1 plain words; tables; what it establishes and what it does not; what was
   not run. Cite tracker #50 everywhere. End with `STATUS: <state>, <paths>, <what was not run>`.
