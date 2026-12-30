# The six steps run as an executor: an attempt, refuted (Dec 29; rewritten Dec 30 after audit N5)

Agent-written, 2026-12-29 and 30 (UTC). Billy: "keep going". Check: `../tools/algorithm_executor_check.py` (log beside it). Audit: `../audit-20261228/N5.jsonl` (18 findings: 8 high, 7 medium, 3 low; all applied here).

## What version 1 claimed
Version 1 ran the record's Dec 18 six steps (`7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28`, l.10706 to 10711) as the executor of a contract. It concluded three things:
- **(a)** Run on its own start, with "the target the record itself allows", the algorithm can carry out only the meaning version, and it ends with forced counts.
- **(b)** The item version is beyond it, since "the algorithm's own least-first rule" starves owed pairs.
- **(c)** The algorithm is "a finite refinement, not endless enactment".

All three are withdrawn.

## Why it is withdrawn
- **The order was supplied, not the algorithm's.**
  - Step 3 orders nothing. In step 5 "least" is the size of the repair: "5. Derive the least additional distinction that separates them." (l.10710). The record also says: "Establishing the smallest additional distinction that repairs an information collision." (`src/46` l.2305).
  - Version 1 moved "least" to a lexicographic order over owed pairs.
  - .obl's invariant 5 fixes which witness a refutation reports, not which act is done. Using it to choose acts is the reading that audits M1-19, M2-08 and M5-07 flagged (`OBL-TIEBREAK.md`).
- **"Beyond it" came from that order.** Under I, every order owes pairs for ever.
  - The lexicographic order starves the pair (j, a + j).
  - The colexicographic and least-index-sum orders perform it in every start (check below). OBL-TIEBREAK already says so: "The colexicographic order is fair" (l.60).
  - These are fixed, specified orders, just like the lexicographic one.
- **"Finite, not endless" generalized from one reading.** Under I the same mapped algorithm runs for ever. M is finite because the start is finite (ledger S5) and meanings are finite.
- **The target is not one in the text's sense.**
  - In the text, the requirement is a map t from the possibilities, and its required distinctions are the pairs it separates. F15 says: "Equivalently `Δq ⊆ ΔR`, where `Δq = {(x,y) : q(x) ≠ q(y)}`". Pairs that no target separates form an equivalence relation.
  - The owed positive comparisons are not such a set: silence is not transitive on closure meanings in 166 of 202 starts, nor on start items in 179 (N5).
- **No collision in the text's sense.**
  - In .obl a collision is `(i₀, j₀) = min {(i,j) : i<j ∧ W(i)=W(j) ∧ q(i)≠q(j)}` (`DICTIONARY.md` l.44): equal records, different targets.
  - If the table supplies the records, as l.10685 allows, two items with one profile compare silently. So no owed positive pair has equal records.
  - The real collisions under that record are silent same-profile pairs, and `produce` cannot separate them.
- **Roles merged.**
  - Version 1 named no admissible set and no record map, so steps 1 and 2 were never carried out.
  - One act served as record update, composition and admission of new alternatives. The text warns against this: "But we cannot silently eliminate these roles merely by giving them the same name."
- **The statement chosen.**
  - The Dec 18 six steps are "The only text that says 'least' and 'repeat'" (prior test `pt-algorithm.jsonl`, pt-algorithm-013). Newer statements give a collision search and a minimum repair, with no loop. The deep pass's own write-up says: "No overnight file writes the algorithm out as numbered steps" (WRITE-UP l.386).
  - The passage gives the steps as following from the static recovery theorem: "The entire algorithm follows." (l.10704).
  - The collection puts collision search in the observation layer, and says of enactment and selection: "This last layer is not implied by any of the first five" (`drive:THE-OPERATIONAL-SPINE.md` l.32).
- **The Palomar line** answers "Must the bare static algebra initiate execution or authorize a particular next action?" (`src/17` l.14705). It is about the static algebra, not about this run, so version 1's "agrees" is withdrawn.
- **Counts versus shares.** Version 1 called shares "counts". Reading shares as weights uses the counting convention S2.

## What holds, with every ingredient named
- **Ingredients:**
  - the owed set: positive comparisons between present meanings (M) or present items (I), each owed once;
  - an owed pair taken as "a collision" (a reading);
  - an order of owed pairs, supplied: lexicographic, colexicographic or least index sum;
  - each new item takes the next index. OBL-TIEBREAK: "Adding new items at the next index of a growing domain is a convention added here. Result 2 depends on it." (l.12);
  - recording an owed pair means performing `produce` on it (reading W and the act form);
  - new items may act (enlistment, reading I);
  - a finite start (S5).
- **Check** (`algorithm_executor_check.py`, every start up to 6 items with an edge, 202 starts):
  - **M, lexicographic.** Ends in 202 of 202, after as many acts as the closure has positive meaning pairs. The final counts are the start count plus the number of positive meaning pairs that produce the meaning, in 202 of 202.
    - The counts are the same in every order: proof in `CONTRACTS.md` (K4); N5's random orders agree in 606 of 606 runs.
    - Counts: one qubit 2, 2, 1; triangle 2, 2, 2; path of 4: 4 on the start meanings and 3 on the others (34 items).
    - As shares, counting all items: one qubit 2/5, 2/5, 1/5. Counting only the items the acts add: 1/3 each (`CONTRACTS.md` §3 and §4).
  - **I, lexicographic.** In 202 of 202, every step is led by the first actor a, and the pair (j, a + j), owed after the first act (a, j), is never performed within 300 acts. The proof is OBL-TIEBREAK result 2, which depends on the next-index convention. With new items placed first, one leader holds in 0 of 202 starts (N5).
  - **I, colexicographic and least index sum.** The pair (j, a + j) and every positive pair of start items are performed, in 202 of 202 starts for each order, by act 17 (colexicographic) and act 20 (least index sum) at the latest.
- These are K4 and K3 of `CONTRACTS.md`, run in particular orders. Nothing here is new beyond `CONTRACTS.md` and `OBL-TIEBREAK.md`.

## What this leaves
- **One qubit.** Under M (K4), derived items act, and the shares counting all items end at 2/5, 2/5 and 1/5, not 1/3. STATE and `NO-ADOPTED-LAW.md` said equal weight on one qubit held under "every tested reading in which derived items act". They are corrected (N5-14).
- **The construction.** Running the six steps as an executor is a construction made here, with a supplied act, order and enlistment. The collection says collision search does not imply enactment or selection.
