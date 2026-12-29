# Contracts as obligations: what each one forces (Dec 29)

Agent-written, 2026-12-29 (UTC). Billy: "keep going". Check: `../tools/contract_check.py` (log beside it).

**Why this.** With nothing adopted, what happens is Free (D6; the Settlement; `NO-ADOPTED-LAW.md`, `CURIE.md`). The collection's newest syntheses name the target that remains: "a compositional primitive contract that itself forces the relevant observation family, selection/persistence criteria, weighting and compatible joint realization" (`drive:THE-OPERATIONAL-SPINE.md` l.100). This file does not claim a contract is forced. It states four candidate contracts precisely and computes what each one forces over every execution it allows.

## 1. The setting
- **A contract** says which acts the present record owes. An execution satisfies it if it performs only owed acts, one at a time, and every act that stays owed is eventually performed.
- **Ingredients used, each named:**
  - the act is `produce` on two items, adding u + v;
  - derived items may act (enlistment);
  - the record keeps every item, its derivation, and which pairs were witnessed.
- **The four contracts:**
  - **K1, existential witness.** F2's "At least one distinction exists" read as an obligation: positive pairs of start items are owed until one is witnessed.
  - **K2, each distinction between start items, once.**
  - **K3, each distinction between present items, once.**
  - **K4, each distinction between present meanings, once.** One act on any two items with those meanings witnesses the pair. This reads "distinction" as a pair of meanings: F13 says "Equality of meaning is profile equality".

## 2. Results
Over every comparison table up to 5 items with an edge, up to isomorphism (47 starts). Every execution is generated where feasible, otherwise 300 random ones. `force` is taken over the executions.

| Contract | Ends | Number of acts | Meanings reached | Final counts per meaning |
|---|---|---|---|---|
| K1 existential | Forced: after 1 act | Forced: 1 | Free in 27 starts, Forced in 20 | Free in 34, Forced in 13 |
| K2 start distinctions once | Forced | Forced | Forced | Forced (47 of 47) |
| K3 present item distinctions once | never ends (proved; no run of 60 acts ended in 47 of 47) | none | eventually the whole closure (proved; random runs of 60 acts reached it in 22 of 47 starts) | not final |
| K4 present meaning distinctions once | Forced | Forced | Forced: the whole closure | Forced: start count plus the number of positive meaning pairs of the closure that produce the meaning (47 of 47) |

**Proofs.**
- **K3 never ends.** After an act on (i, j), the new item t = i + j compares positively with i, since B(i, t) = B(i, j) = 1. So (i, t) is a new owed pair.
- **K3 reaches the closure.** Every owed pair is eventually witnessed. By induction on the closure's construction, every closure meaning eventually appears.
- **K4 ends.** The closure is finite, so it has finitely many meaning pairs, and each is witnessed once.
- **K4's final counts are forced.** Every positive meaning pair of the closure eventually becomes owed and is witnessed exactly once, in any order. Each witness adds one item with the produced meaning, so the final count of a meaning is its start count plus the number of positive meaning pairs that produce it.

**K4's forced final weights** (shares of all items at the end):

| Start | Meanings | Items at the end | Final shares |
|---|---|---|---|
| one qubit (F2's minimal pair) | 3 | 5 | 0.4, 0.4, 0.2 |
| triangle | 3 | 6 | exactly 1/3 each |
| path of 3 | 3 | 6 | 0.5, 0.3333, 0.1667 |
| path of 4, complete 4 | 10 | 34 | 4/34 on the 4 start meanings, 3/34 on the other 6 |
| path of 5 | 15 | 65 | 5/65 on the 5 start meanings, 4/65 on the other 10 |

## 3. What this shows
- **A contract can force what the bare frame leaves Free.** K2 and K4 force that runs end, how many acts happen, which meanings appear and the exact final counts, in every execution. K3 forces that runs never end and that every closure meaning eventually appears, which is a form of fairness.
- **What counts as a distinction decides everything.** Between items (K3), the obligation renews itself and runs never end. Between meanings (K4), it is finite, runs end, and the final weights are forced exactly. They are unequal: start meanings carry one extra item, and the shares approach equal only as the family grows.
- **The session's two processes are two contracts.** K3 acted out in symmetric blocks (all owed acts together) is the session's round process, "every positive pair not yet performed" (ledger S1, S4). It reads the record of witnesses, which K3 keeps, so it needs no P1. "Every positive pair, every round" (repeat rounds, `ENLISTMENT.md`) is the contract that owes every comparison every time and keeps no witnesses. Under both, connected starts with more than 3 meanings reach equal weight. Under K4 the weights are forced, exact, and unequal.
- **Against the syntheses' target.**
  - A contract does fix its observation family: the owed comparisons.
  - It fixes its persistence: witnesses are kept.
  - In K2 and K4 it fixes the weighting exactly.
  - In K3 it does not fix the weighting; that needs a further choice, such as symmetric blocks.
  - No contract here is forced by the frame. Each is a declared obligation.

## Limits
- Starts up to 5 items. K3 is checked on random runs of 60 acts.
- The act form, enlistment and the record's content are named ingredients.
- "Contract" here means an obligation on acts. The syntheses' word may mean more: joint realization is not treated.
- Novelty: searches of the collection for obligations of this form (witness every distinction, owed answers) found none. The A Theorem says "To compel its survival, the system must still owe an answer that depends on it", which is the same direction of thought.
