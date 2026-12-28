# Does anything force a derived item to act? (Dec 28)

Agent-written, 2026-12-28 (UTC). The version 92 report named this the hinge: with derived items acting, the session's machine reaches its closure and its weights; without it, most of that fails. Billy: "keep going". Check: `../tools/enlistment_check.py` (log beside it). Nothing below is adopted. Every result names its conditions.

**In short.**
- **Nothing forces it.** With nothing adopted there is no law at all, so nothing acts (D6). But it is not a separate ingredient. The collection's own theorems show it is anonymity carried over to derived occurrences: a rule that reads only a pair's comparison, the same way for every occurrence, admits a derived item once one positive pair is admitted. Refusing the derived item needs a rule that reads origin.
- **That anonymity also rules out the session's "each pair once".** That rule reads history. The law that anonymity gives, with no tie-break, performs every positive pair every round, repeats included.
- **Under that law the weight results come back.** Every family tested with more than 3 meanings goes to equal weight, at the spectral rate the deep pass already had. The 3-meaning families sit on the boundary: they swing for ever between two states unless the start is symmetric.

## 1. The question
Two parts:
- (a) **Permission:** may a derived item act?
- (b) **Admission:** does the law let it act?

## 2. What the record says
- **Permission is in the foundations.** Invariant 4, "Recursive closure": "Constructed queries can participate in further admissible constructions." (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Foundations.md`, l.1485).
- **The algebra does not see origin.** Comparison and the turn are defined on every profile (F8, F18). .obl's `turn` and `produce` take profiles (`fundamental-9d56c052/DICTIONARY.md`, words 12 and 14). But .obl's checker keeps a generated profile from being a line end without an explicit step: "generated profiles are not boundary ports" (`fundamental-9d56c052/rust/src/checker.rs`, l.558).
- **Admission is a matter of law.** The implementation edition (`obl-complete-edition/Implementation.md`, l.99) says: "A generated profile is a denotation. An admitted actor is an occurrence with permission. The Palomar admission study supplies two concrete laws that agree on all original-actor calls and differ on admission of the generated child. A positive pair-locality theorem derives child admission only if the law is the same function of the internal comparison table and a positive pair has already been admitted." The Palomar study's own files are not in the collection; I searched for "pair-locality", for "child" with "admission", and for "palomar" with "admission". Only the lines that cite it are here.
- **The Permission Theorem** (`3-studies/otherness/A-Theorem-01a267c5/A-Theorem.md`, l.316): "With an anonymous pair-local rule, a positive prerequisite and at least one grant on distinct endpoints, there is only one permitted positive two-point type. These extra conditions force $P=D$ there."
- **The Dec 23 synthesis** (`drive:CROSSINGS-CONTINUITY-AND-ADMISSION.md`, §5, l.44 and l.48) says: "A derived profile is not self-admitting", and "A roster supplied by the compiler is not a derivation of enlistment."
- **With nothing adopted, nothing acts:** D6, "Neither is a consequence of static comparison alone"; the Settlement (`obl-settlement-20261220/Settlement.md`, l.113), "Static comparison admits a model with a supplied menu and no occurrence."

## 3. Forcing over the fibre
- **With nothing adopted:** admission is Free, because there is no law (D6).
- **Over admission rules** (check (a)), consider the 64 rules that read a pair's comparison bit and the origin of each end:
  - with the positive prerequisite and one grant, 4 rules remain;
  - of these 4, 2 admit a positive pair with a derived end and 2 refuse it, and all 4 agree on every pair of original items. That is the Palomar pattern in miniature;
  - only 1 of the 4 reads no origin, and it admits.
- **So enlistment is the anonymity premise, P2, carried over to derived occurrences.** It is not a separate ingredient. The other half of reading I, that a performed act leaves a new derivation, is F13.
- **Refusing the derived item needs a rule that reads origin:** either a roster, which names who may act, or the derivation, which is history. Either way, the refusing rule needs more supplied structure than the anonymous one. This compares what each side needs; it does not force a choice.

## 4. A consequence: "each pair once" reads history
- The anonymous rule, with the positive prerequisite and a grant, admits every positive pair (the Permission Theorem's P = D). With P1 (only the present profiles are read), it cannot see which pairs were already performed.
- **Check (b):** over every run of up to 3 acts from every labelled start of 2 to 4 items, 160 configurations in 25 of 71 starts have the same present profiles but different "each pair once" menus. "Every positive pair" never differs in this way (0 cases).
- **Example:** the path 3–0–1–2, with present profiles 1, 2, 5, 10, 10, 11, 15. After acts (0,1), (0,3), (1,4) the menu still holds the meaning pair (1, 11). After acts (0,1), (0,3), (3,5) it holds (5, 15) instead.
- So the session's round process (ledger rows S1, "every positive pair not yet performed", and S3) is not a law that reads only the present. It uses history, against P1, which the same results also use. This tension was not marked before.

## 5. What the anonymous law does
- **Selection.** An anonymous rule cannot pick a single act when a symmetry swaps the acts. The Settlement (l.111) says: "A symmetry swapping the only two actions rules a singleton out." D7 asks for a fixed tie-break, which is a priority. Without one, an anonymous step can only be a union of whole symmetry classes of admitted acts. With P = D and nothing else read, the step that needs no further criterion is the whole block of admitted acts. (Choosing some classes and not others needs an extra criterion, anonymous but supplied.) For `produce` the block is order-free, since acts only add items (F13: "the same DAG admits several orders"). The implementation audit names this option: "prove the authorized concurrent block has equivalent required observations, decisions and canonical traces" (`obl-blueprint-20261220/implementation/Source-Audit.md`, l.90).
- **So**, given a law of enactment and an obligation to act (both still supplied; D6, Settlement), the anonymous execution under P1 is **repeat rounds**: every positive pair of present items, every round, repeats included.
- **Check (c)**, shares per meaning:

| Family (start) | Meanings | Spectral ratio | Repeat rounds |
|---|---|---|---|
| one qubit (F2's minimal pair) | 3 | 1 | exactly 1/3 from round 1 |
| triangle | 3 | 1 | exactly 1/3 from round 1 |
| path of 3, star of 4, square | 3 | 1 | a permanent two-round swing (path of 3: 0.3466, 0.3067, 0.3466 and 0.3195, 0.3611, 0.3195) |
| path of 4 (edges on 5 marks) | 10 | 0.6667 | equal weight; measured late ratio 0.6667 per round |
| complete 4 | 10 | 0.6667 | exactly 0.1 from round 1 |
| path of 5 (full family, rank 4) | 15 | 0.5000 | equal weight; measured 0.5000 |
| path of 6 (edges on 7 marks) | 21 | 0.6000 | equal weight; measured 0.6000 |

- **Why.** Near equal weight, one round maps a departure e to (1/m) A e, where A is the comparison graph on meanings and m is the number of positive pairs per meaning. `contraction_ratio_check.py` already had this for the session's round process. The same map governs repeat rounds, because its counts grow by a quadratic term that soon dominates. For 3 meanings, (1/m) A has eigenvalue −1, the boundary: a departure flips sign each round and does not shrink. The exact reason is short. On a 3-meaning family each meaning is produced by the other two, so the quadratic term gives meaning i the amount x_j x_k = (x_1 x_2 x_3)/x_i. One round therefore maps the shares to their reciprocals, renormalized, and two rounds map them back. Once the quadratic term dominates, the shares alternate between x and 1/x for ever, and the two phases have the same geometric mean for all three meanings. This is the earlier "reciprocal swing", now exact.
- **So the weight results do not need "each pair once".** They return under the anonymous law, at the same rates. The 3-meaning swing becomes a permanent two-state cycle.

## 6. What this changes
- **The ingredient list shrinks.** Enlistment is P2 carried over to derived occurrences. The machine needs:
  - reading W (a grant: some positive pair is admitted);
  - P1;
  - P2, across all occurrences;
  - a law of enactment and an obligation to act (supplied; D6);
  - for weights, a counting rule (here, counts per meaning).
- **The session's round process uses history, against P1.** The anonymous law under P1 is repeat rounds, and the weight results hold for it too.
- **Still open:** whether anything forces the law of enactment and the obligation. This is O22.1, and the Settlement's "intrinsic-origin question". It is not answered here.

## Limits
- (a) covers rules that read only the comparison bit and the two origins.
- (b) covers starts up to 4 items and runs up to 3 acts.
- (c) covers 22 rounds on the families listed. The contraction argument is the linearization near equal weight, not a proof for every start.
- The Palomar study is cited through the implementation edition only.
