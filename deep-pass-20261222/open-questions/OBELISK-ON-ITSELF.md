# The Obelisk algorithm run on this pass's own results (Dec 26)

Agent-written, 2026-12-26 (UTC). Billy: "Literally follow the math and logic and geometry of obelisk and do so forcibly using obelisk algorithm". So the results of this pass are put through Obelisk's own test. A question is recoverable from a record exactly when it is constant on the record's fibres (D4, F15), and the force judgment (F16) says what the record forces.

Check: `../tools/obelisk_on_itself_check.py` (log beside it). It implements the two .obl words as `fundamental-9d56c052/DICTIONARY.md` defines them:
- `covers(W, q)`: for every i < j, W(i) = W(j) implies q(i) = q(j); it returns "Determined" or the least collision (i₀, j₀);
- `force(W, w, q)`: it scans the fibre of w in order and returns Infeasible, ForcedFalse, ForcedTrue or Free, with least witnesses.

## The cases, the record, the questions

- **Cases (a `case` domain at rank 4, in canonical order).** Five starts: the full start; a symplectic basis; a generic basis (corrected Dec 26: the first version used a start that was not a basis; with the true basis 1, 2, 4, 9 every verdict is unchanged); F2's minimal two items; one item per member of the 10-member closed family. Three laws: the "bare law", and two one-anchor priorities. That gives 15 cases. The "bare law" is the session-built round law: every positive pair not yet performed is performed, all in one round (S0, S1, S4 in `../PREMISE-LEDGER.md`), with readings W, I and P1 and the premise P2 (corrected Dec 28, audit M4b-25: it said "decisions 1, 2 and 4"). It is not the register's law; the register has none (F12, F20). (corrected Dec 28, audit L3-20) The script lets each performed pair of items leave two traces; the ledger's S3 uses one. Rerun with one trace per pair, every verdict below is the same (corrected Dec 28, audit L3-23).
- **The record.** Whether the law is the session round law. (corrected Dec 28, audit L3-20: this said "what the four decisions fix")
- **The questions.** Each is computed by running the process in each case: does a step happen; is there no last step, in the sense "never stops" (still growing in round 8; sense named Dec 28, audit M4b-24); is every meaning reached; is the weight equal on what is reached.

## What the algorithm returns

| Question | Record "bare law" | Record "priority" |
|---|---|---|
| a step happens | ForcedTrue | Free |
| no last step (never stops) | ForcedTrue | Free |
| every meaning reached | Free (least witnesses: symplectic basis no, full start yes) | Free |
| equal weight on what is reached | Free (symplectic basis no, full start yes) | Free |

- **On the record "session round law", a step and no last step (never stops) are forced on these cases.** That is because the round law is built into every such case, not because of readings W, I or P1. (corrected Dec 28, audit L3-20; corrected Dec 28, audit M4b-25: it said "Billy's decisions") Under the register's ordered traces "never stops" is not forced: an act at every step needs a law of enactment, a selection and a progress obligation, and the register supplies none of them (D6, D7; `SEQUENTIAL-TRACES.md`). "Never stuck" (some act is always admitted) holds if repetition is admitted or new items may act (`OBL-TIEBREAK.md`, result 1), and it makes no act happen. (corrected Dec 28, audit M4b-24: the sense of "no last step" was not named)
- **With a priority, even a step is free.** A priority can admit nothing from some starts (a basis start with the priority "both other to w"). This is how a formulation can perform nothing. Reading W excludes that, but reading W is a reading, not forced: "Static comparison admits a model with a supplied menu and no occurrence" (`obl-settlement-20261220/Settlement.md`, l.113). (corrected Dec 28, audit M4b-25: it said "This is how a formulation can break decision 1")

**What would settle the free questions?** `covers`, within the bare record:
- with the extra bit "does the start hold every meaning?": reach is Determined; equal weight gives a least collision, symplectic basis against the 10-member family;
- with the extra bit "is the start one item per member of a closed family?": equal weight is Determined; reach gives a least collision, full start against the 10-member family.

**These two bits do not generalise (corrected after audit H).** The first version said that reach "needs" the first bit and equal weight "needs" the second. That held only on the five bare starts. Three more bare starts break both (`covers` returns a least collision for each):
- the full start minus one meaning, and the 10-member family plus one item, reach every meaning without holding every meaning;
- the closed set x, y, x+y, z, with z silent to the other three, is one item per member of a set closed under positive thirds, but z never grows, so the weight is not equal.

In general the coarsest record for each free question is the question itself (F15): "does the start's positive closure hold everything?" and "does the process stay uniform from this start?". Both depend on the start and on the comparison table. `covers` now returns the dictionary's least collision (it returned the least second index before; same results here). The rank-2 line about the Born weights was removed: with two cases and two different bit values, `covers` could not fail.

## So (my reading)

Run on itself, the algorithm sorts this pass like this:
- **Forced by what is recorded:** that a step happens, and that there is no last step in the sense "never stops", on all eight starts under the session round law. Both are built into that law (corrected Dec 28, audit L3-20). Under the register's ordered traces "never stops" is not forced. "Never stuck" holds if repetition is admitted or new items may act (`OBL-TIEBREAK.md`, result 1), and it makes no act happen (`SEQUENTIAL-TRACES.md`). (corrected Dec 28, audit M4b-24: the sense was not named)
- **Not forced:** reach and weights. They depend on the start, which the register does not record (F1 says only "`U` is the collection of available items"), and on the comparison table, which these cases held fixed. The families section finds that which family the process lives in is a fact about the supplied comparison table. So there is one unrecorded thing, the start, its comparison table included (see the update below). (corrected Dec 28, audit L3-21: this said "two unrecorded things, not one")

## Limits

15 cases at rank 4, plus eight bare starts for the corrected bits; the rank and the comparison table are fixed. The verdicts are relative to these cases, as the force judgment always is relative to its fibre; more starts could split a bit further.

## Update: the whole fibre (Dec 26)

`whole_fibre_check.py` runs the same judgment over every starting otherness table up to 6 items, not hand-picked starts. It also corrects two things here. The "equal weight" question above compared shares after a fixed number of rounds; over every starting table up to 6 items, under the session's round process and share map (S1 to S6), equal weight is ForcedTrue in the limit whenever the reach hangs together and has more than 3 meanings (checked, not proved). (corrected Dec 28, audit L3-22) Dec 31: proved for every such start of the fibre, for the exact round process, without S6 (`CONVERGENCE.md` §6); and answered on the night of Dec 31, on stated terms (the processes' ingredients), for every start whose reach is connected, told apart by comparison and has more than 3 meanings: Report 37's written proof, with the limit in Lean for the framework's round process; not rerun here (`../BACKFILL-20261231.md` §8). And the comparison table is not a second unrecorded thing: by F7 and F8 it is the start's own table. See `MEASURE-FROM-THE-PROCESS.md`, last section.
