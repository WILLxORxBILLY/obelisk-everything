# Symmetry along runs: what holds, and what it does not give (Dec 29, corrected after audit N3)

Agent-written, 2026-12-29 (UTC). Billy: "yes keep going. aggressively and rigorously. do a breakthrough". Check: `../tools/curie_check.py` (log beside it). Audit: `../audit-20261228/N3.jsonl` (23 findings, 8 high; all applied here).

## Withdrawn from version 95
- **"What no adopted laws forces."** Version 95 read "no adopted laws" as "rules that commute with every isomorphism of records" and did not say this was a reading. That class is itself a set of laws. It admits any symmetric criterion, and it excludes D7's seed and records that keep an order. The settled verdict stands: with nothing adopted, every question about what happens is Free (N3, like N2-01; the deep pass had called this step "my reading", `SYMMETRY-PREMISE.md` l.92).
- **"Nothing beyond symmetry is forced."** False. A deterministic rule that does nothing once does nothing for ever. Under `produce`, 5 of the 15 nonzero meanings of the path of 4's space never appear, and they lie in 3 symmetry classes. The in-place rule cycles from all 202 starts, the 8 starts with no symmetry included (N3).
- **"New here."** The idea is the collection's own:
  - the Two-Matching Rigidity Theorem, proved in Lean (`3-studies/exchange-and-witnesses/SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/lower-bound-lean/synthesis/internal/first-event/mutual/emergence/Report.md` l.11 to 21). It shows that a predicate invariant under every bijection commuting with the structure is kept along any path of a parameter-free rule;
  - the Settlement's sufficiency by transport (l.111);
  - the Blueprint's relabelling rule;
  - D7 and F13 as symmetry breakers were already in `OBL-TIEBREAK.md` and `ENLISTMENT.md`.
- **"Any history of single acts needs a total order."** False. On the star with 3 leaves, one supplied name drives 60 single acts with no total order, and the claim fails in 131 of 194 symmetric starts (N3). The Settlement's own selection meets D7 with a symmetric tie rule: "Return all tied minimizers without buying" (l.100), which acts on none of the tied ones. D7 also allows a seed kept in the record ("Probabilistic selection is admissible only as an explicit seed in the record").
- **"Symmetry never shrinks"** as a general statement. It fails when the record keeps only the present state: there the whole symmetry group went 4, then 1,296, then 48 on one start. It also fails for turns taken one after another: on F2's minimal pair every order breaks the swap.

## What holds
- **Fact (finite model theory; correct, N3).** On a finite structure, a relation is definable in first-order logic without parameters exactly when every automorphism preserves it.
  - *Proof.* List the elements a_1, ..., a_n. For a tuple whose entries are a_π(1), ..., a_π(k), the formula "there are distinct y_1, ..., y_n that exhaust the universe, satisfy exactly the atomic facts of a_1, ..., a_n, and have x_l = y_π(l)" defines its orbit, since a satisfying assignment of the y's is an automorphism. An invariant relation is a finite union of orbits. ∎
  - The formula depends on the structure.
- **Theorem (the collection's idea, in this setting; N3 confirmed it here).** Suppose the record keeps every item and its derivation, the acts need no order (additive `produce`, or in-place updates done all at once), and the rule commutes with every isomorphism of records. Then every automorphism of a record extends to an automorphism of the next record, and agrees with it on the old items.
  - *Proof.* The rule's choice is carried to itself. The act semantics is equivariant: a new item made by act α goes to the item made by g(α), and comparisons of new items are fixed by bilinearity (F8). ∎
  - Consequence: under these conditions, meanings that a start symmetry exchanges keep equal numbers of items at every step.
- **Check** (`curie_check.py`, 202 starts up to 6 items; 194 have a nontrivial symmetry):
  - the five symmetric rules (repeat rounds, once per pair of item classes, all in-place turns at once, the shared-partner rule, nothing) keep every start symmetry. These zeros are the theorem; they test the code;
  - a supplied lexicographic order breaks a start symmetry in 188 of 194 starts with this labelling of items (140 to 194 under other labellings, N3);
  - **symmetry alone makes the whole closure one class, so it forces full equal weight, in only 6 of 202 starts.** The equal weight that repeat rounds reach on 126 starts comes from that dynamics, not from symmetry.

## What this leaves
- Symmetry gives forced consequences only under named conditions: a record that keeps every item and its derivation, order-free acts, and a rule that commutes with isomorphisms. Each condition is a choice, and the theorem is the collection's.
- The open question is unchanged. Does anything force a law of enactment and an obligation? Nothing found today does. The register (D6), the Settlement ("intrinsic-origin question") and the conversation record ("Requires a foundational decision", `conversation/main.md` l.1025) all say so.
