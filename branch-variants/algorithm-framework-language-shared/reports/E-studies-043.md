# E-studies-043

## What this is
One nested chain of AI-written studies on a "pair game" on the hypercube. Question throughout: for the best sign choice, does the squared scaled quantum signal tend to 1/e, or can entanglement beat it? No billy-typed text. No file dates; internal paths point to mid-December 2026 work. Statuses below are what the text says. I did not recheck them. Numbers in [ ] are claim ids.

## Bearing on the algorithm
My reading: these studies do not state or change the Obelisk algorithm. They use it as a closing step: a record, a target, a collision, the smallest extra label. Targets were computed beforehand and the engines only checked them [003, 004]. Often the one-bit repair is the target itself or a chosen index [026, 048]. The most general statements are in Synthesis.md: the recovery theorem [037], its limits [038, 039], fix target and operation order first [040], sufficient record versus cost of getting it [041].

Supplied everywhere: cube, Pauli representation, independent signs, pair law. Five-direction numbers also assume flat signs, not shown optimal.

## Studies (question; result; status; extra supplied)
1. leading: are uniform edges optimal? Yes asymptotically; finite product optimality false [001, 002]. Proved (Lean, parts written).
2. blocks: can entangled blocks help? Not at polynomial size. Proved (Lean) [005]; wider range written only.
3. both: does full depth in both bases settle it? No [006]; coherent sums with subexponential cost excluded. Proved/written.
4. extremal: better ceiling and circuit? sqrt(e) (Lean) [007]; all-pair circuit gain vanishes (written) [008].
5. returns: Bound, Paths: ceiling strictly below sqrt(e) (written) [009]; square signs are the minimal future record [010].
6. prefix, Cubic: do signs cancel? Not the aggregate at leading order; cubic-phase family stops at product value. Written plus Lean pieces [011]. One numerical budget corrected [012].
7. simultaneous: sparse states reach exactly 1/e [013]. Written; supplied: a list of strings.
8. prediction, mixed: can bits be forecast? Global test refuted [014]; adaptive final list helps in small cases [016, 017]. Sufficient condition unproved.
9. diagonal, positive: two-copy Bell test. New necessary condition [018]; shortcut from near-optimal energy refuted [019]; 1/8 withdrawn [020]. Finite enclosures computed.
10. multiplicity: trace bound, sharp limit of that method; unit diagonal bound fails on real input [021].
11. conditioning: local records miss global entropy [022]. Written, finite checks computed.
12. pressure: at least 0.028397 nats per site saved [023]; count and moment record sizes, lower bounds only on comparison spectra [024].
13. filters, block_transfer, actual_prefix, next_block, product: short filters fail [025]; block norm just restates the problem [027]; per-step strict cancellation refuted [028]; a failed Lean file was fixed [029].
14. conditional: which interference terms matter; exact gauge-record size 2M-2 bits [030]. Written; finite run computed.
15. alignment (Proof, Local, README, Synthesis, Coverage): leading scale readable from four-bit entries [031]; B < 1.64847 [032]. Open: size of those correlations.
16. alignment/pairing/Crossover: return-word sign crossover theorem, written [046, 047].

## Latest position
Open. Squared constant lies in [1/e, 2.7174533409] [033]. No advantage found, no end-to-end Lean proof [034]. A vector relaxation cannot close it [035, 049].

## Contradictions and corrections
- Upper endpoint moves sqrt(3), sqrt(e), (1-1e-10)sqrt(e), 1.64847. Older files still state older values; this is succession.
- 1/8 to 0.0979 [020]; error budget [012]; failed Lean [029].
- Synthesis.md reports an earlier eight-charge witness rounded too high and a later written optimum of 23.8716% [042, 043]. That study is not in this pack.

## Not read or not settled
- I read every line of the pack.
- Not in the pack: Lean and Python files, receipts, Dialogue.md (32 user entries) [045], Turns.tsv, Threshold.md, and the v6, v7, v8 and frontier trees under /Users/will/Developer. Dialogue.md is worth finding for Billy's own words.
- The other-session search was keyword-only [044].
- Which study is latest is inferred from folder nesting.
- Heat, finite enclosures and asymptotic claims are unverified here.
