# The Obelisk algorithm run on this pass's own results (Dec 26)

Agent-written, 2026-12-26 (UTC). Billy: "Literally follow the math and logic and geometry of obelisk and do so forcibly using obelisk algorithm". So the results of this pass are put through Obelisk's own test. A question is recoverable from a record exactly when it is constant on the record's fibres (D4, F15), and the force judgment (F16) says what the record forces.

Check: `../tools/obelisk_on_itself.py` (log beside it). It implements the two .obl words as `fundamental-9d56c052/DICTIONARY.md` defines them:
- `covers(W, q)`: for every i < j, W(i) = W(j) implies q(i) = q(j); it returns "Determined" or the least collision (i₀, j₀);
- `force(W, w, q)`: it scans the fibre of w in order and returns Infeasible, ForcedFalse, ForcedTrue or Free, with least witnesses.

## The cases, the record, the questions

- **Cases (a `case` domain at rank 4, in canonical order).** Five starts: the full start; a symplectic basis; a generic basis (corrected Dec 26: the first version used a start that was not a basis; with the true basis 1, 2, 4, 9 every verdict is unchanged); F2's minimal two items; one item per member of the 10-member closed family. Three laws: the bare law of decisions 1 to 4, and two one-anchor priorities. That gives 15 cases.
- **The record.** What the four decisions fix: whether the law is bare.
- **The questions.** Each is computed by running the process in each case: does a step happen; is there no last step; is every meaning reached; is the weight equal on what is reached.

## What the algorithm returns

| Question | Record "bare law" | Record "priority" |
|---|---|---|
| a step happens | ForcedTrue | Free |
| no last step | ForcedTrue | Free |
| every meaning reached | Free (least witnesses: symplectic basis no, full start yes) | Free |
| equal weight on what is reached | Free (symplectic basis no, full start yes) | Free |

- **On the bare record, a step and no last step are forced.** That is decisions 1 to 4 at work.
- **With a priority, even a step is free.** A priority can admit nothing from some starts (a basis start with the priority "both other to w"). This is how a formulation can break decision 1.

**What would settle the free questions?** `covers`, within the bare record:
- with the extra bit "does the start hold every meaning?": reach is Determined; equal weight gives a least collision, symplectic basis against the 10-member family;
- with the extra bit "is the start one item per member of a closed family?": equal weight is Determined; reach gives a least collision, full start against the 10-member family.

So each free question has its own coarsest extra record (F15: the partition by the question itself), and they differ:
- reach needs "the start holds every meaning";
- equal weight needs "the start is one item per member of a closed family".

At rank 2, the Born route's sampling weights 1/3 are Free on the bare record and Determined by the start bit.

## So (my reading)

Run on itself, the algorithm sorts this pass cleanly:
- **Forced by what is recorded:** that a step happens, and that there is no last step.
- **Not forced:** everything about weights and reach. Each is fixed by one more recorded bit about the start: whether it holds every meaning, and whether it is one item per member of a closed family.

The register does not record the start; F1 says only "`U` is the collection of available items". So the one thing the frame still needs recorded, to fix its weights, is what the starting collection is.

## Limits

15 cases at rank 4, and 2 at rank 2. The verdicts are relative to these cases, as the force judgment always is relative to its fibre; more starts could split a bit further.
