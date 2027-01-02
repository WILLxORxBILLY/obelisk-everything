# F-outside-001: the phantom-codes study (B03a)

Claim ids below are short: "005" means F-outside-001-005.

## What this pack is

One outside problem, studied in folder `b03a-frontier-20261220`. It holds AI-written reports, proofs, reviews and Lean notes, plus a saved copy of the paper it answers (Mao, Sun and Zhang, arXiv 2609.16542, 15 Sep 2026) and a checker's help page. The study files carry no dates of their own. I dated them 2026-12-20 from the folder name; the text mentions a check of December 18 to 20.

## About the Obelisk algorithm

This pack says nothing about what the algorithm is or how it works. It also does not say how it was used on this problem. The one mention is the "Obelisk library", as a store of earlier results (002). I add nothing about the algorithm.

## The problem

A "phantom" code is a quantum code where every logical CNOT gate can be done just by relabelling qubits. The question is how short such a code can be for k logical qubits and a target error distance (004). The paper proves that with bounded check size and large k, distance above that size forces very large length (037). Its Problem 6.2 asks whether that length can actually be reached (038).

## Items: claim, status, correction

1. **Problem 6.2, reachability.** Claimed answered (005). My reading, not stated as such in the text: the Lean interval family with check weight five, square-root distance and length about 2 to the order k squared already does this without outside assumptions (033). The full best tradeoff stays open. At c = 1/2 the best exponent is only known to lie between 7/8 and 1 (006).

2. **Near-linear distance for general CSS codes.** Lean theorem with two published inputs left as assumptions (007, 008). Status: conditional.

3. **Weight-five symmetric reduction.** Written proofs, not Lean (026). The hardest case, three arms permuted together, has a written proof plus a finite computer check (027, 028, 009).

4. **Ordinary hypergraph product converse.** A paper proof that this narrower class needs more length (001, 010). Its review says it extends to every distance at least 2 (015). At distance 1 there is a counterexample (016). Status: reviewed by an AI, not formalised. Lean covers only the arithmetic (019).

5. **Intrinsic weight five (stronger version).** Holds, as claimed, for k at least 3 and distance at least 6 (023). It had less review than item 4 (024). A second review found no gap (020). It extends to five layers only with two centres; the one-centre case is open (021, 022).

6. **Sparse logical fixing and the product transfer.** Lean results (029, 031), with stated limits: no existence, growth or hardware claims (030, 032, 034).

7. **Cubic graph length bound.** Already known from earlier internal work (035). A logarithm gap remains (036).

## Later corrections

- Priority: the leading threshold and the existence of an exponent near one were already in the Obelisk library (002). Earlier work also had the cubic bound (011, 035).
- The converse's original proof needs one added condition: "equal-size projected supports" (017). Whether `Converse.md` was edited to include it, I could not tell from the pack.
- The converse's closing scope sentence was too strong and should be softened (018).
- A sparsity-free earlier Lean theorem is superseded by the routed one (031).
- Verification: one checker crashed and another rejected the file; other checkers were used (014).
- Novelty rests on a search, not a priority certificate (013).

The latest overall statement is `Report.md`. The strongest later claim inside it is the intrinsic weight-five result (023).

## Contradictions

I found no direct contradiction between files. Two things to keep straight:

- "Both budgets" differ by route: eight for the Lean conditional theorem, five and six for the written reduction, five for the interval family.
- "No Lean proof" (items 3 to 5) sits beside "verified" logs. The logs cover only the Lean parts.

## Note on the outside paper

Its authors say the results came mainly from ChatGPT and another AI system (039). I labelled its speaker "unclear".

## What I did not read or could not settle

- I read every line of the pack.
- Not in the pack, so not read: `Converse.md`, `Five.md`, the Lean sources, the logs and scripts. Several of these are in the same repo folder. The pack also points to `frontier-closure-20261220` (HLL.md, B03a.md) and `open-probs/...` studies.
- I ran no proof, script or check. All "passed" and "proved" statements are the study's own.
