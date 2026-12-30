# The item reading with a finite record (Dec 30; corrected after audit N7)

Agent-written, 2026-12-30 (UTC). Billy: "keep going". Check: `../tools/item_reading_check.py` (log beside it). Builds on `CONTRACTS.md`. Audit: `../audit-20261228/N7.jsonl` (15 findings: 4 high, 5 medium, 6 low; all applied here).

## The question
- `CONTRACTS.md`'s K4 owes each pair of present meanings once. That reads "distinction" as a pair of meanings, which is a reading.
- F2's distinctions are pairs of items: "`D : U × U → {0,1}`" (F2 l.3).
- The register lists a finite U as an open assumption, for the decidability of `recover`: "**OF.2 Finite U.**" (F4 l.21). Keeping the record bounded while acts happen is this file's choice, not OF.2's.

So: read a distinction as a pair of items, keep the record bounded, and see what once-per-distinction duties force. "Force" means the same in every execution (every order and direction of acts), as in .obl's `force`.

## Already in the collection
- **In-place exchange:** "The native exchange x→y replaces y by x+y when B(x,y)=1. ... Either can win." (`3-studies/exchange-and-witnesses/admissible-operations/Interference.md` l.3). Also a pending set in which "A fired contact is consumed" (l.7).
- **A once-per duty with in-place replacement, every order searched:** "Keep x and replace y by x XOR y. Each triple is used exactly once for a complete run." (`admissible-operations/orders/RESULT.md` l.9).
- **Rules that fix who acts:** "Use the repeated charge as the actor. ... The rule is an added predicate on the current graph" (`Serial.md` l.3).
- **An in-place rule whose result does not depend on order:** the twin guard, in which "Either orientation is allowed." (`generation/replay/order-gate/RESULT.md` l.66). Its "Convergence proof" shows that "any two ordered choices in it give isomorphic successors" (l.68). The kernel covers "the abstract induction and diamond lemma" (l.78).
- **Items as positions:** "Here a contact is a pair of continuing positions, so a change of charge at a position does not rename the contact." (`Onset.md` l.5). The same line calls acting in either direction "a dynamical assumption".
- **Directed writes and fresh contacts:** "Updating $j$ by $i$ replaces $G(j,k)$ by $G(j,k)\oplus G(i,k)$." (`3-studies/otherness/Reduction-01a28995/Derivations.md`, D22–D28, l.768).
- **The deep pass:** in-place turns taken one after another depend on order (`NOTHING-SUPPLIED.md`, check (2): 42 of 42 small starts).

So that in-place turns depend on order, also under once-per rules, is the collection's own finding, and so is a guarded in-place rule that is order-free up to isomorphism. New here: the three duties below, counted over every start up to 5 items, and the table of four pairings.

## Readings this file uses
- **The turn read as acting in place.** F18 gives the turn but says: "It is a candidate *ingredient* of the execution law (A1), but not yet a law: nothing so far says which turns may occur, when, or what record they leave." (F18 l.22). Reading the turn as replacing its target, so that no item is added, is an act reading (`NO-ADOPTED-LAW.md` lists "the F18 turn replacing its target" among them).
- **Items as positions.** An item keeps its identity while its value changes (as in `Onset.md`). The register ties identity to derivations instead: "a query's _profile_ is its meaning; its _derivation_ is its trace" (F13 l.16).
- **The rest:**
  - the duty (once per distinction) and the fairness clause;
  - a record that keeps which distinctions were witnessed, which is history;
  - reading W (a witnessed comparison is an act);
  - a finite start (S5);
  - for the adding rows, reading I with enlistment (new items may owe and act);
  - for "Infeasible", a bounded record.

## Two act forms
- **Adding (`produce`).** Old items stay as they are, and one item is added.
  - With enlistment, the item-pair duty K3 is never stuck: after an act on (i, j), the pair (i, i + j) is owed (`OBL-TIEBREAK.md` l.45). So the record grows for ever.
  - On a record bounded at any size that keeps every item, an owed pair therefore stays owed for ever. No execution meets the fairness clause, so the duty is **Infeasible**.
  - Without enlistment, the same item reading is K2 (each pair of start items once). It ends, with the same final counts in every order (`CONTRACTS.md`).
- **Turning, read in place.** No item is added, so the record keeps its n start items.

## Three duties with the turn
- **KT.** Each positive pair of items, once; either item may turn the other.
- **KT2.** Each ordered pair of items, once (s turns t).
- **K4T.** Each positive pair of present meanings, once; any two items with those meanings, either direction.

**Termination depends on item identity.**
- With items as positions, each act witnesses a distinction not witnessed before, and there are finitely many. So every execution ends: KT within C(n, 2) acts, KT2 within n(n − 1), and K4T within P, the number of positive meaning pairs of the closure. This is proved; for KT and KT2 the check cannot exceed these bounds by construction.
- With identity by derivation (F13), a turned target is a new item. Its pair with the actor is owed again, since B(s, t + s) = B(s, t) + B(s, s) = 1. So the duty is never stuck, and no execution ends. On the minimal pair, x and y become x and x + y, then x and y, and so on.

## Results (items as positions)
Every start up to 5 items with an edge, up to isomorphism (47 starts). Every execution is explored where at most 300,000 states are needed, otherwise 300 random executions. A Free verdict is certain either way, because two different outcomes witness it. Every Forced verdict below comes from a full exploration. For sampled starts, the bound and the closure are checked along the sampled runs only.

| Duty | Explored fully | Every execution ends within its bound | Closure kept at every state visited | Number of acts | Final meanings by item | Their multiset | Multiset up to the start's symmetries |
|---|---|---|---|---|---|---|---|
| KT | 40 of 47 | 47 | 47 | Forced in 6, Free in 41 | Free in 47 | Free in 47 | Forced in 13, Free in 34 |
| KT2 | 20 of 47 | 47 | 47 | Forced in 6, Free in 41 | Free in 47 | Free in 47 | Forced in 6, Free in 41 |
| K4T | 24 of 47 | 47 | 47 | Forced in 7, Free in 40 | Free in 47 | Free in 47 | Free in 47 |
| KT, direction fixed | 47 of 47 | 47 | 47 | Forced in 6, Free in 41 | Forced in 13, Free in 34 | Forced in 13, Free in 34 | Forced in 13, Free in 34 |
| K4T, direction fixed | 32 of 47 | 47 | 47 | Forced in 14, Free in 33 | Forced in 6, Free in 41 | Forced in 6, Free in 41 | Forced in 6, Free in 41 |

**Direction and order.**
- Under KT and K4T, an execution chooses who acts as well as the order. Both least witnesses below are choices of direction.
- With the direction fixed (the lower-index item acts), KT ends with the same record in every order in 13 of 47 starts, and K4T in 6 (audit N7-05; checked here).
- KT2 owes both directions, so its outcome depends on order alone.
- A rule that fixes the direction is supplied: an order on items, or a predicate on the current state (as in the collection's `Serial.md`).

**The least witnesses, on F2's minimal pair x, y.**
- Under KT there is one act. If x turns y, the record ends as x and x + y. If y turns x, it ends as x + y and y. So the multiset is Free. The start's symmetry swaps the two outcomes, so up to symmetry it is Forced there.
- Under K4T, the record can end as x and y (after 2 acts or after 3), or as x and x + y, or as x + y and y (after 3). Up to the swap these are two different classes, so it is Free even up to symmetry.

## The closure is kept
Checked at every state visited, for every duty.
- F19 gives "T_a T_x = T_{T_a(x)} T_a" (l.5). So replacing x by T_a(x) leaves the group generated by the record's turns unchanged.
- The record's meanings also stay in one orbit: T_a(x) and x = T_a(T_a(x)) are carried to each other by T_a, which is in the group, since a stays in the record.
- So the closure, the group's orbit of the record's meanings (`CONTRACTS.md` §4), never changes.

This is standard, and the collection has the identity: "The identity T_(T_r a)=T_r T_a T_r shows that the turn about a reached vertex can itself be traced using the original labels" (`3-studies/otherness/Otherness-Actuality/Completeness/README.md` l.50).

## The four pairings, with enlistment and items as positions
| | each pair of items once | each pair of meanings once |
|---|---|---|
| adding (`produce`) | never stuck; never ends on an unbounded record; Infeasible on a bounded one (K3) | ends for a finite start; final counts the same in every order (K4); needs a record of n + P items |
| turning, read in place | ends within C(n, 2) acts; closure kept; final multiset Free in 47 of 47 starts (Forced up to the start's symmetries in 13) (KT) | ends within P acts; closure kept; Free in 47 of 47 starts, even up to symmetry (K4T) |

- Of these four pairings as defined, only adding with meaning pairs (K4) ends with an outcome that is the same in every order.
- Without enlistment, adding with item pairs is K2, which also ends with an order-free outcome.
- Under identity by derivation, turning with item pairs never ends.
- Other in-place rules can be order-free: the collection's twin guard is, up to isomorphism. The table covers once-per-distinction duties only.

The reasons: adding acts commute, since each only adds an item; with meaning pairs, the set of acts is fixed by the closure; and turns overwrite, depend on who acts, and do not commute (F19). The witnessed set under the turn duties itself depends on the execution: the number of acts is Free in 41, 41 and 40 of 47 starts.

## What this shows
- **The item reading with a bounded record.**
  - With the turn read in place and items as positions, every run ends and the closure is kept. The final multiset of meanings is Free in all 47 starts. The number of acts is Forced in 6, 6 and 7 starts (KT, KT2, K4T), and the multiset up to the start's symmetries in 13, 6 and 0.
  - With identity by derivation (F13's), the turn duty with item pairs never ends.
  - With adding and enlistment it is Infeasible. Without enlistment it is K2.
- **The meaning reading with adding** (K4) is, with enlistment, the only pairing here whose result needs no order. That does not make it forced. The duty, the act form, the identity of items and the readings are all choices. This shows what each choice buys.

## Limits
- Starts up to 5 items; some starts are sampled, as stated in the log.
- The readings and ingredients are listed above.
