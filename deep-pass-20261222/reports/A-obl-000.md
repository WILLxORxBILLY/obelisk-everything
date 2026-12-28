# A-obl-000: the Dec 20 .obl conversation and the 32-word dictionary

IDs drop the `A-obl-000-` prefix. Proof labels are the text's own. I reran nothing.

## What the pack is
The `obelisk-obl-foundations` repo: a main session and two forks (2026-12-20 18:04 to 12-21 00:40 UTC), progress notes, READMEs, the Dec 20 blueprint, an A1/A2 note, two runtime documents, a "Duties" study and `DICTIONARY.md`. All of the conversation is after Nov 26.

## What it says the algorithm is
The pack invokes "the Obelisk algorithm" (010, 011) but has no single numbered statement of it. The working pieces are these.

1. Fix the formulation: cases, readings, target, legal actions, cost, required equality (060).
2. Test recovery. A record determines a question when equal records give equal answers (058). Otherwise there is a collision pair.
3. On one retained value, force gives: infeasible, forced 0, forced 1, or free (024).
4. Build the answer from `input`, `other` (XOR) and `change` (AND) (023).
5. On failure, find the minimum added distinction (021).
6. To act, keep actions under which every possible reply still leaves success within budget (064, 022). One sufficient action is forced only if fulfilment is mandatory.

A wider lifecycle is proposed: formulate, compute, justify, choose, enact, record, verify, transfer, continue (059).

In the determinism run, the "actual algorithm" meant the `.obl` evaluator, Obelisk Core, a local compiler and Lean (019, 020).

## What it adds, changes or corrects, in order
- Information-gain selection was proposed (063), then withdrawn (033).
- Force logic was restored as central, not a by-product of the minimal grammar (025).
- An added "accept an obligation" layer was withdrawn. One launch is one sovereign expression (008, 034, 035).
- Interaction is defined at a shared port. Pairwise comparison bits alone fail as state when later meetings can be probed.
- 00:11: the comparison graph alone does not force the next graph (041). The positive turn's resulting profile is forced in either direction (042).
- 00:40, latest: existing asymmetry can settle direction, so a separate direction bit is withdrawn (036). The latest open question: must one next distinction be forced, or is the whole set of available interactions the result (061)?

Backing: Lean is claimed for query determinism (040), the turn's uniqueness (045) and the direction results. The crossing-memory theorem is written proof only (046).

## Contradictions and limits
- Dictionary demands an active two-ended state with no idle (062). The A1 note and blueprint allow no invocation or abstention (044).
- The dictionary calls the 32 words a closed set (030). Other text says they are not primitives (027), not the whole language (026), and a candidate only (028, 029).
- `model(...)` is rejected for live agents but remains the compiler's file header (032). `recover` is retired as a token (031).
- F23-F24 are rolled back (039).
- Charge "is" is 10 while probe replies are 01: basis versus evaluation.
- Force verdicts are not the four charges (053).
- Not established: universal computation, cross-machine conformance (047). Source-to-proof matches were 0 of 224 (048). 91 of 99 older translations still need review (049).
- Claimed Rust defects (050). Only a finite two-owner room is demonstrated as a live run (054).

## The 32 words
1 `model`: scope of carrier, ports, cases, laws. 2 `port`: boundary atom or ring direction. 3 `line`: state on two distinct ports. 4 `case`: ordered finite domain. 5 `word`: signed operator string to normal form. 6 `bit`: constant. 7 `read`: supplied reading i. 8 `compare`: symmetric self-silent comparison. 9 `other`: XOR. 10 `change`: AND, the paid product. 11 `branch`: choose yes or no by a read. 12 `turn`: x XOR B(a,x)a. 13 `braid`: (turn(a,x), a). 14 `produce`: B(x,y) times (x XOR y). 15 `witness`: tests attachment to a shared port. 16 `compose`: remove shared port, join ends. 17 `compile`: minimal future-equivalence quotient. 18 `enact`: signed-word action L W R, or dual swap. 19 `covers`: does a record determine q, else least collision. 20 `force`: verdict on one fibre. 21 `switch`: 3-CNF feasibility as a force verdict. 22 `perp`: pairs the reads cannot separate. 23 `cancel`: even-weight parity obstructions. 24 `derive`: build a formula or return a twin pair. 25 `reuse`: record survives a next step. 26 `reversible`: two-sided congruence. 27 `build`: circuit within k products. 28 `encode`: cost with a width-w record. 29 `decide`: uniform decision within time t. 30 `perp_inf`: eventual blindness. 31 `prove`: emit and check a Lean certificate. 32 `refute`: certify the negation.

## Not read or unsettled
I read all 6,213 pack lines. The pack omits repeated paragraphs. PDFs, programs, Lean files, the register (D1-D7, F1-F22), screenshots and original chat logs are not in it. Pinned binaries and frozen repos are not archived (055). The word "cone" does not appear.
