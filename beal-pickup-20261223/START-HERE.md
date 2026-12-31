# Start here

Agent-written, 2026-12-25. Folder `beal-pickup-20261223`, branch `claude/charming-lamport-jwhw0a`.
What this folder is, what holds, what rests on what, and how to continue.

## What this folder is

It began as a pick-up of the Beal and Fork Codex sessions (records in the recovery zips). It
then went down to the primitives of the theory. Three files carry the content:
- `NEW-RESULTS.md`: the results, sections 1 to 14u, with the open list (section 6) at the end.
  Later sections correct earlier ones, and each correction is flagged where the earlier claim
  stands.
- `ROOTS.md`: for every section, what it rests on (primitives, the invariant, Billy's decisions)
  and what it supplies.
- `LEDGER.md`, `FORK-LEDGER.md`: every result of the two records, and its status here.

## Readings Billy chose, and their status now (corrected 31 December, NEW-RESULTS 38)

Billy, 28 December: "force everything with math and logic there are no adopted laws". So none of the
four below is a standing law. Each is a named ingredient: a result that uses one must say so.
1. **Reading W** (chosen 24 December): F2's "witnessed positivity" means a comparison with outcome 1
   was actually performed. It is not forced by the register or .obl (deep-pass audit M, 28 Dec).
2. **Reading I** (chosen 24 December): a performed trace is a new item, a derivation compared through
   its profile (invariants 13 and 14 applied to F21's trace). That the derivation then acts later
   (enlistment) is supplied, not forced.
3. **P2, no anchor beyond the pair** ("no priority in the bare frame"). Billy's 24 December answer was
   conditional: "As long as it's grounded in obelisk framework and .obl". The audit of 25 December
   found the grounding needs P2 itself, so the condition was not met, and he did not adopt it
   afterwards. It was never a standing decision.
4. **P1, the law reads profiles only** ("Present state only", 26 December). After 28 December it is an
   ingredient like the others.

What the Lean theorems say stays true: `no_last_step` and `endless_chain_of_new_steps` hold for
the session-built round process, given reading I, P1 and P2 (14m, 14u). They are not theorems of
the register. Its traces are ordered single acts (F20), and its D7 requires a fixed tie-break. The
deep pass's `open-questions/OBL-TIEBREAK.md` (branch `claude/modest-ramanujan-xt1cwm`) shows there
is no last step even without P2, given a supplied tie-break, an obligation to act and enlistment.

## The spine: what follows from what

- **The turn (F18) is derived** (14e to 14g). The earlier `Boundary.rigidity` gives it for any
  selector from the add-or-not form and kept comparisons. This folder's route follows from:
  - decision 1;
  - the closed grammar with leaves anchored at the pair (D3, F3, F8; the pair-only part is P2);
  - erase nothing (F15, invariant 5);
  - neither stays neither (F6).
  Kept comparisons then follow. Proved for every carrier in Lean given the two-leaf update form
  (14h, 14i; the form is checked to N = 64, 14f, 14u), agreeing with three earlier proofs in the
  register. Under reading I the process adds the turned target as a new item; the rule that
  produces it is proved to be the turn under stated conditions (14v), closing deep-pass F-01.
- **What is performed is every positive comparison** (11b): decision 1, with P1 and P2; proved
  in Lean for pair-anchored, profile-reading laws (14i, 14m).
- **The turn and "perform every positive comparison" are one law** (14e).
- **Steps never stop** (11, 11b): decisions 1 to 4 (P1, P2, reading I); proved in Lean for
  every carrier, with every step new (14j, 14o). Under history-reading selection a stop would be
  consistent (14m); Billy chose present-state selection. A formulation that supplies a priority
  or a history-reading policy can stop them (14p, Lean).
- **A step adds a distinction** (10; claims 2 and 3 proved in Lean on the register kernel, 14q):
  F22, self-silence, identity of indiscernibles; narrowed to
  the F22 state class (14c).
- **The quarter turn 0011** (8 to 8d, native in `rooted/`): F16 fibre by fibre plus step 5
  (declared as least turns and least window) force it. For every binary reading the step
  s(i+2) = not s(i) is proved in Lean, both ways (14l, `conditions_of_law`). In every carrier
  only three independent, connected actors can produce it (14r, Lean), and the start and the
  reading cannot both lie in their span (14s, Lean): a fourth participant is needed. With it they
  do produce it. In every nondegenerate carrier this is an if-and-only-if (14t, Lean). Answer
  side only (14d).
- **The algorithm, run literally** (15): from F2's one witness and erase nothing, its six steps
  force F5's two-by-two (charge plane, record compare-u and compare-v), then under reading I a
  record for every trace, without end, kept beside the comparison space (F20, F21). The meanings stay
  in one charge plane (15c: the sources treat the record as a port or trace, not a comparison; 15b's
  contrary reading is withdrawn). A second plane, and with it the quarter turn, needs a formulation:
  a richer admissible set (step 1 is a formulation component, F12) or an adjoined partner (15c).
- **B16 at p = 7** (16): the first collisions, found by looking where the record is blind
  (symmetric pairs). The first is at m = 39. The eighth mean is the least added distinction.
  Every m of 150 or more has a collision, so only finitely many lengths are forced.
  16b: an exhaustive lattice method; shorter collisions (48 in class 6, 71 in class 1, 142 in
  class 2); every length from 136 up has a collision. No symmetric collision at 17 open lengths
  from 23 to 58 (including 32), nor at any open class-2 length up to 121. For every prime, the
  Hilbert-Kamke principle (Wooley 2022) suggests the same finiteness. p = 11 has no symmetric
  collision up to 214.
  16c (derived, not searched): symmetric lists make the difference of power sums an even
  function, so means 1..p-1 equal force means 1..p equal, and the parity law gains a power of 2.
  For symmetric pairs the protected class is 2 (2^p - p·t, by Fermat), not 1. At p = 7 this is
  exactly the class-2 gap up to 121. At p = 11, no symmetric collision below 207.
- **Entropy and the critical binary exponential** (17): the parity theorem is the recovery
  theorem with a binary alphabet. J means force lengths below about 2^J/n, each mean doubles the
  reach, and Fermat names the protected class (1 general, 2 symmetric). Test: two more equal means
  moved the first symmetric collision from 39 to 146 (Lean-checked), about the predicted factor 4.
- **Rigor pass** (18): "every length from 136 up has a collision" is a Lean theorem
  (`B16Seven.lean`). The lattice method agrees with plain enumeration (8 of 8) and with a direct
  model (46 of 46 decided). The length-39 partner is unique.
- **p = 7 down to 17 open lengths** (19): an exhaustive method for pairs that are not symmetric
  found collisions at 37 (class 2). Lean theorem: every length from 65 up has a collision
  (`B16SevenAll.lean`). Forced, proved: below 21, and 22, 25, 29, 36, 43, 50, 57. Open: 23, 24,
  26, 27, 30, 31, 32, 33, 34, 38, 40, 41, 45, 47, 52, 54, 64.
- **Pruning and the search for the 17** (20): root-of-unity tests on the short list alone (all 13
  known collisions pass). A scan of larger short lists is running; no collision yet at 23, 24, 26.
- **32 and 64 proved forced at p = 7** (21), by a 2-adic argument in central form, each checked
  over all residue patterns. Classes 1 and 4 are complete; 15 lengths open. Conjecture: a power of
  two 2^k is forced exactly when k <= p - 1. It holds at p = 5 and 7. At p = 11, 2^7 to 2^9 are
  proved forced, 2^11 is not excluded, and 2^10 is undecided.
- **27 proved forced at p = 7; the class-forcing lemma** (22): at m = l^k with k(l-1) <= p-1 the
  long list lies in one class mod l (proved for every prime l). With a 3-adic central test this
  gives 27 (p = 7) and 243 (p = 11). Tests sound on 26 known p = 5 collisions. Open at p = 7:
  23, 24, 26, 30, 31, 33, 34, 38, 40, 41, 45, 47, 52, 54.
- **Joint search** (23): short and long list both unknown, one solve per window. New collisions
  at 31, 38, 41, 45, 52, 54 (Lean-checked); Lean theorem with a threshold per class
  (`B16SevenFinal.lean`). Open at p = 7: 23, 24, 26, 30, 33, 34, 40. 47 is a collision length by Wooley's theorem as read (existence only; NEW-RESULTS section 40). None of the seven has a local obstruction (section 41).
- **p = 11** (24): one collision would make its forced set finite. Joint and symmetric joint
  searches built and validated; none found yet (300 to 450 undecided at 40 minutes each).
- **Local-global picture** (25): Wooley's principle (m >= 42 at p = 7) predicts that lengths from
  42 up are forced only by local obstructions. The data agree: 43, 50, 57 and 64 are 2-adic, and
  47 is predicted to have a collision with a larger short list. Large samplers running.
- **Not rooted in the primitives** (ROOTS.md):
  - B16, which is number theory on a supplied moment record;
  - B05 probabilities, which use a supplied measure (the measure-free form is section 13);
  - entropy and amplitudes;
  - the cylinder.

## Rules this work keeps

- Root every claim in the primitives and the invariant, and say what is supplied. Prefer a
  native `.obl` program (`rooted/`), checked with `rooted/obl_native.py`, which agrees with the
  engine's own output on 111 of 111 judgments.
- Open the source file for every quote. Summaries have dropped conditions before.
  `check_drive_quotes.py` checks the Drive quotes against the repository copies.
- Build on the proofs already in the register. Find them, rerun them (Lean 4 via elan works in
  this container), and say how a new result agrees with them.
- There is no clock in the theory. Order is the order of what each step needs.
- Check the Drive folder `obelisk` against `DRIVE-READ.md` (files not yet read), not only
  for new files.
- Weigh material by logic, mathematics and elegance, not by who wrote it.
- When a later result changes an earlier claim, flag it at the earlier claim too.

## How to rerun

`RUN.md` gives the exact command for every saved output. Most scripts need no arguments.

## Where to go next (my assessment, in order)

1. Done on 2026-12-25: 14g proved for every space (14h); the 23 December syntheses copied
   into `5-conversations/20261223-drive-recovery-syntheses/` at Billy's word, quotes checked.
2. Done on 2026-12-25: the grammar step and no priority (14i) and no last step (14j) in Lean.
   The readings theorem of 8d in Lean for every binary reading (14l), and which word types
   realize it (14n). Corrected the same day: no priority and no last step rest on P1 and P2
   (14m).
3. Decided on 2026-12-26: selection reads the present state only (14o). What a formulation
   adds is proved (14p): a priority or a history-reading policy can stop the steps; the bare
   frame cannot. Next: the four-anchor generality of 14p (every law with a third anchor, every
   dimension), and the B16 and B05 sections rooted further.
4. **Write sections 10 (claim 1) and 11 (the stopped-world test) as native .obl.** They are
   the two spine pieces still checked only in Python.
5. **Join with the deep pass on `claude/modest-ramanujan-xt1cwm`.** It holds WHY-A-STEP and
   SYMMETRY-PREMISE, and this folder builds on both.
6. **The measure question.** Section 13 shows what is forced without a measure. Whether a
   weight on the invariant set can be forced at all (the register says probability "demands
   richer data") is open.
