# Report: L-withheld-003

## What this pack is

Requests and answers from three December Codex sessions. All messages are dated 2026-12-18. The text was recovered from the saved session files that were hidden as [withheld].

- Session 22, "Locate the Obelisk algorithm" (about 14,000 lines of the pack, key 22.1.x).
- Session 23, "Reduce Obelisk blueprint to foundations" (one answer, 23.1.283).
- Session 27, "Synthesize sessions with Obelisk" (four answers, 27.1.x).

Almost all of it is Billy asking the AI to use "the native Obelisk algorithm" to attack P versus NP. The "S4" and "T+Q" targets are finite test problems for a 32-AND lower bound. The answers are AI text. Billy's own words are short commands (claims 001, 013, 018, 026, 039, 062, 063).

## What it says the algorithm is

There is no single list of steps. Three layers show up.

1. **A tool.** "Native Obelisk" is a pinned 12-source executable with a Boolean evaluator, SAT counting, force compiler, force graph, phase fold and finite recovery (claim 003). Every call returns a SHA-256 receipt and is replayed with the receipt as "expected" (004). Asymptotic claims are separate written deductions, not run by the tool.
2. **A recovery procedure.** Find two cases that the record cannot tell apart, then compute the minimum extra information and the optimal probe set (016).
3. **A working loop from Billy.** Reduce, compile, compose and falsify until a breakthrough emerges, drawing on all work since 12/11 (026). Later he asks for compile, compose, compact, weave, and reduce or expand by overlap or orthogonality (062).

Core pieces restated in the answers:

- Otherness is XOR, the signed comparison is AND, the named true bit gives negation (019).
- Completeness: a question belongs to the double orthogonal complement when it respects every distinction invisible to S (020). Billy's two quoted interventions on Dec 11 are in 021 only as quoted text.
- Cost of a target is the smallest extra function space that regenerates itself from the affine inputs by products. This allows free reuse and cancellation (008, 009).
- Determinant law: one circuit gives one invertible operand matrix, so all moments must agree at once (043).

## Foundations answer (session 23)

This answer reduces the blueprint to a few steps.

- Otherness on two answers is forced to be XOR (052).
- Positivity alone does not force differences. It must mean some comparison is positive (053).
- Charge is "the organization of recursively generated comparisons" (054).
- Recovery asks whether something can differ while all available records stay the same (055).
- Recovery alone cannot explain computation. Collections of possibilities must be compared too (056).
- The smallest four-case cancellation gives the same four-charge algebra and pairing as the original charge comparison (057). The answer says this was proved in Lean.
- The blueprint is cut to three inputs: possibility, otherness, composition. The law of composition is not derived (058).

## What it adds, changes or corrects (latest last)

Order is by time on 2026-12-18.

- Early (about 00:20 to 02:05 UTC): the answers claim "proved" results that are all linear or only coefficient counts, then show that a polynomial-size shared circuit defeats each counting route (005, 006, 007, 010, 011, 012, 014, 017). Each turn ends "I have not established the requested superpolynomial separation."
- 02:33: Billy asks whether the Dec 11 to 12 completeness theorem was used (018). The answer recovers it and ties it to P versus NP through eventual agreement of fixed tests (022, 023). It warns that obstruction size is not construction cost (024).
- 03:34 to 03:40: a better shift-family bound is claimed (027) and a target is falsified (028). Then the mask-sum program fails on every distribution tried (031, 032, 033). Parity gives only a linear bound, and the answer states the stopping point (034, 035). The NP not in P/poly implication is stated, not proved (036).
- 06:33 to 09:58: the S4 / T+Q 31-AND work. Pattern: a construction is announced, then a later turn breaks it. Example: ten gates built (041), then "already incompatible" at the first three (042). Another: a rank method is shown insufficient by a counterexample (044).
- 15:00 to 18:47: the answers correct the other Codex thread (046) and eliminate larger families of charts (047, 048). Each time the scope is "conditional on inherited assumptions" and not formalized in Lean (049).
- Latest in session 22 (21:43): last orbit 9222 closed; the answer calls it a "candidate breakthrough" for the finite S4 problem only (050, 051).
- Sessions 23 and 27 (16:24 to 20:10): foundations reduction (052 to 058), grand-synthesis passes, and the statement that earlier P-versus-NP arguments needed correction (060, 064).

The latest statement of status is 065: the unrestricted 31-AND problem and P versus NP are still open.

## Contradictions and self-corrections

- 041 versus 042: ten gates reported as built, then the first three shown wrong. 042 is later.
- 028 retracts a proposed route claimed viable in the same answer as 027.
- 031 and 046 are explicit self-corrections (a wrong distribution, a dropped column).
- 064: a witness mask was 29, not 77 as stated.
- 022 gives Dec 12 as the date of the completeness paper. This pack does not show the paper.
- Several "Proved" tables list written arguments only. Claim 038 says a failed Lean log is not counted as proof.

## What I did not read, or could not settle

I read the whole pack in order, from line 1 to the last line (14,626).

I could not check any math, any Lean file, any receipt hash, or the many linked files (Synthesis.md, Atlas.html, Foundations.lean and others). They are not in this pack.

The first answer in the pack is cut off at the start, so claim 002 has no message key. Several answers refer to Billy's pasted attachments and screenshots, which are not shown. The "request before it" in answer headers is sometimes truncated.

Billy's own messages are mostly short commands. One of them contains a slur. I did not quote that part (063).
