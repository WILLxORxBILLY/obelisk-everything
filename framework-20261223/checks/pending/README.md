# Pending: under independent audit

Agent-written, Dec 26. These three Lean files came from the nested Lincoln session (`related/LINCOLN.md`). At its request they are saved and rechecked here, but no result from them is recorded in `CHAIN.md` or elsewhere until its independent audit ends.

- `Whole.lean`, `Lift.lean`, `OneLaw.lean`: each matches the sha256 the session gave, and each compiles with Lean 4.15.0 core (exit 0, no `sorry`; logs beside them).

They are not run by `tools/run_all.sh` while pending.

## Audit result (Dec 26)

The auditor's own files are now here: `Audit.lean` (matches its sha256, compiles here, exit 0, no `sorry`; `main` uses `Classical.choice`, the others only `propext` and `Quot.sound`) and `AUDIT.md`, verbatim. Its paths (`SYMMETRY-PREMISE.md`, `FORMULATIONS.md`, `NEW-RESULTS.md`) are not in this branch; they are on the other working branches where Billy's decisions are recorded.

The proofs hold, but the headline does not. **The lift does not replace P1 and P2.**
- On one pair, once all three meanings occur, the lift and "every positive comparison counts the same" are equivalent (`lift_iff_same`). So the lift restates the conclusion; it is not a weaker premise.
- It does not cover the start {is, isn't}; it covers P2 only for laws written as w(i, j), which already ignore what else is present; it forces P1 on positive pairs only; it fails on two pairs; and the suggested grounding in F4 fails (F4's wholes are XOR).
- What stands, as the session gives it: on one pair, with signed items, traces as items, and a count per ordered pair that does not read what else is present, "the lift holds and the signed total never changes" is equivalent to "for one n, every positive comparison leaves n traces and every silent one none". That is a characterization of the firing rule. P1 and P2 stay Billy's choices.
- `Whole.lean` stands (the total is kept exactly when silence leaves nothing and actor and target are alike, under the conditions it states).
- The comments "One law, two choices gone" and the header lines of `OneLaw.lean` and `Lift.lean` overstate the result. The files are kept exactly as sent, so their hashes still match; read this note in their place.

## Motion (Dec 26, audited)

`Motion.lean` came from the same session after a second audit (the auditor's `AUDIT2.md` and three Lean files are not here yet). It matches its sha256 and compiles here (exit 0, no `sorry`). It is kept as sent; four of its comments claim too much: "drives" means only that the total and the last news fix the next news; "the clock" should read *rhythm*, since the project has no clock here; theorem 4 proves only that S² is negative when S is not nothing; and "Obelisk's own start" is not settled (the start is listed as open in the session's working files).

**What the audit lets stand (bookkeeping, no physics by itself):** take any finite list of signed words where other words anticommute and silent words commute. Perform every positive pair once ever, in both orders, and let the target keep the trace. Then the signed total S never changes, and what is new in any part is half the commutator of S with what was new the round before. On one pair with all meanings squaring to −1, every part that moves turns by a right angle each round and never stops.

**Premises it needs** (the keeper premise is now step 69: F19 fixes it as the target by definition; a global swap is a mirror): each pair performed once ever (if every pair repeats each round, the turn is 54.74 degrees, not 90); and the target keeps the trace. No source found says the target keeps it; a trace with two parents gives no motion at all. The core already has the mechanism with the motion assumed (`2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/Games/Commutator.lean`, lines 52–54).

**Withdrawn:** that the ledger's "generator with a time" splits (it does not: the generator is the signed start, and the time law is in the weights), and that this is the usual quantum evolution (only when all meanings square to −1).

**One gain from the auditor, not yet checked here:** if all words have the same square s and the trace of two other words is a word, then s = (PQ)(PQ) = −s·s, so s = −1, for any number of pairs. So treating all words alike gives "every word squares to −1".

**Second audit files.** `General.lean` (the auditor's; core Lean, hash-matched, exit 0, no `sorry`) proves the total-kept and motion identities for *any* operation that distributes over adding and gives nothing on (P, P), so they are bookkeeping facts. `MotionExtra.lean` (= `Motion.lean` with the auditor's block; hash-matched, exit 0) proves the right angle, the reversal, that motion never stops, and that a balanced start never moves. The auditor's report `AUDIT2.md` (sha256 73d16431…) and `Models.lean` (sha256 4d58affc…) were sent but are not saved here; the report's verdicts are summarized above. Its key line: "The step from the process to quantum mechanics is carried by what is put in, not by the process."

**Keeper (Dec 26, the session's follow-up, not audited, not recorded as settled).** Who keeps a trace is not decided by anything in Obelisk: for every other pair, x turned by a equals a turned by x, so target or actor is only a direction (one orientation bit, like step 47's). Whether anything moves depends on reading a trace as one thing that was turned (F18) rather than as having two makers (F13).

**Third audit (keeper).** `AuditKeeper.lean` (the auditor's; hash-matched, core, exit 0, no `sorry`) proves the mirror for any run, and that 'a product-keeping map carries the target onto the trace' is the same as 'the actor squares to −1' (so it does not give the sign rule). Step 69 in `CHAIN.md` uses it.

## LawReads (Dec 26; audit done: claim withdrawn)

**Withdrawn by the Lincoln session after its audit (Dec 26).** The claim that the definitions settle it (a law of performing cannot look at what else is present) fails. D7 gives the execution law the whole record: "The law must be a function of (record/trace, interaction) with no unspecified choice." F20: "presumably `𝒜` as a function of h". `LawReads.lean` assumes one fixed expression for every state, which is the conclusion in other words; a family of expressions, one per state, is not excluded and can count. The collection had already withdrawn this argument on Dec 25 (`SYMMETRY-PREMISE.md`, line 52: "But the restriction is the premise itself, not a consequence of the grammar."). Quotes as relayed by the session; not rechecked here. Status: open. "Every positive comparison is performed" needs one more premise: either the law is one fixed expression about the pair, or the session's list holds (no names, no copies, nothing allowed waits for ever, order does not matter, and one of the two starts). `LawReads.lean` still compiles and is true of a single fixed expression; use it only with that premise stated. Nothing in `CHAIN.md` relied on the withdrawn claim. The session also reports a reach result (after n complete rounds, a part's signed total ignores start items more than n links of otherness away; traces can use items up to 2^n − 1 links away); its `AUDIT4.md` and `Reach.lean` were not sent and are not here.

The original note follows.

`LawReads.lean` (Lincoln session; hash-matched, core, exit 0, no `sorry`) reads the register's closed grammar: D1 "The language has a single syntactic category. Everything else must be built from queries." (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D1/text.md`, line 11) and D3 "Syntax is closed: no names, literals, constants or binders." (`.../spec/D3/text.md`, line 17); both quotes checked here. With a leaf reading one comparison between two named anchors, plus `other` and `change`, no expression changes its answer when the items are put into a larger company that keeps their comparisons (`company_unseen`), so "only while fewer than four are present" cannot be written (`cannot_count`). With no anchor beyond the pair, the only laws are "never" and "when they are other" (`only_two_laws`, `every_positive`; already in the chain as `bare_laws` and `witnessed_performs_every_positive`). So a law of performing cannot look at what else is present, unless a formulation adds counting as a model assumption (D7). "No priority" stays Billy's decision 3, because a named third anchor is still grammatical. The weight is on whether this grammar is the right reading of a law of performing; that is what the audit is checking.
