# The chain in .obl

Agent-written, 2026-12-24. Billy asked how the chain is rooted in `.obl` and the theory itself. This folder re-roots it. Each step that the language can state is written as `.obl` judgments, using only the 32 dictionary words. Every judgment is decided by `obelisk-lang`, not by me.

## Result

**13,989 judgments in 26 files. `obelisk-lang` satisfies all of them** (`all_satisfied: true` in every receipt in `receipts/`).

| File | Steps | Judgments | What it states |
|---|---|---:|---|
| `01_four_distinctions_and_charge.obl` | 1, 6 | 48 | One other pair has four distinct profiles. `produce` shows which pairs are other. Fusion is `other`, with unit `other(a, a)`. |
| `03_crossing_law.obl` | 3, 44 | 3,600 | T_a T_q T_a = T_{T_a q} for every a, q and x on two other pairs. |
| `04_turn.obl` | 4 (form), 32, 33, 46, 47 | 720 | A turn is an involution. It fixes exactly the silent targets and moves each other target x to x + a. So the turn by the target moves every enabled actor a to a + x. |
| `07_force_statuses.obl` | 7 | 4 | `force` returns forced 1, forced 0, free or infeasible: the four subsets of {0, 1}. |
| `08_signed_words.obl` | 8, 26, 28, 39 | 150 | The signs of all one-cell products, both bracketings of every triple, the squares, and the i-lifts. |
| `10_30_recover_derive.obl` | 10, 19, 30 | 4,352 | `covers` and `derive` agree for every two-column record and every question on four cases. |
| `21_cost_2inputs.obl`, `21_cost_3inputs.obl` | 21, 29 | 520 | Every function of 2 and 3 inputs is built at its least number of paid crossings, and refused one below. |
| `24_order.obl` | 24, 43 | 3,600 | Turns by other actors do not commute; turns by silent actors do. |
| `31_identity.obl` | 31 | 3 | Two ports with the same comparison row get the same profile, and no comparison can tell them apart. |
| `35_38_communication_conservation_gauge.obl` | 35, 37, 38 | 9 | Joint records force XOR. A transcript restores a lost distinction. The Wilson loop recovers the gauge class. |
| `65_cells_forced.obl` | 65 | 547 | For each of the 20 planes on two pairs, exactly three meanings are silent to it, and they form a plane: one named cell forces the other. The ledger t + u + v and W lie in the complement of the start pair. A planted false judgment was rejected. |
| `75a_same_table_same_turns.obl` | 75 | 5 | On one pair, for all 256 pairs of two-item lists: same table exactly when some shared turns carry one list to the other. On one pair each half of the table gives the other. |
| `75b_two_turns_are_enough.obl` | 22, 75 | 3 | On two pairs, any nonzero item goes to any other in at most two turns, and one turn is not always enough. |
| `75c_only_charged_items_act.obl` | 75, 23, 61 | 5 | On two pairs, if only charged items act, the table is not enough; the table and the charge are. |
| `77a_made_is_a_sum.obl` | 77 | 2 | On one pair, an item is left alone by every turn that leaves x and y alone exactly when it is a sum of them. |
| `77b_one_given_item.obl` | 46, 48, 77 | 3 | On two pairs, nothing made from one item alone is other to it. |
| `77c_pair_leaves_its_sum.obl` | 53, 77 | 4 | Two other items, neither first, leave nothing or their sum. |
| `77d_all_at_once.obl` | 46–48, 77 | 3 | If all rewrite at once, two items become one exactly when at least two of the three counts are odd. |
| `77e_one_after_the_other.obl` | 46–48, 69, 77 | 4 | From one a and one b, rewriting in either order leaves one other pair, and the comparisons cannot tell which went first. |
| `81_law_counts.obl` | 81 | 6 | On one pair, over 36 records: the pair alone recovers the law that makes every comparison, and does not recover one that refuses copies or counts the company. One added count, of u + v, recovers the one that refuses copies. |
| `83_firing_adds.obl` | 83 | 3 | One a and one b: the turn of a by b is a new item. a and that item are both present, their sum is b, and the turn means what `produce` makes. |
| `89_a_copy_is_unseen.obl` | 85, 89 | 11 | p and q are both made by the firing of a and b. The cases [a, b, p] and [a, b, p, q] give `covers` (F15) and `force` (F16) the same five verdicts: a copy is seen by no judgment. |
| `91a_turns_exchange_places.obl` | 91 | 6 | On three planes, the turn by the edge j1 and then by j1 + d + x1 exchanges the places d and x1 and keeps x2 and x3. |
| `91b_uncharged_joint_on_two.obl` | 91 | 2 | On two planes, with the uncharged joint item xx, four firings make jj, which is other to both places. |
| `56_start_fixes_pairs.obl` | 56 | 379 | A firing (`produce`) adds only sums, on every pair of two-pair profiles. From the first pair, nothing outside {a, b, a + b} appears. A mutually other five reaches all 15 meanings in one round. |

`gen.py` (and `gen_75_77.py` for steps 75 and 77) writes the `.obl` text and nothing else. Where a judgment's mode (`prove` or `refute`) depends on a value, the script states its own expected value, and `obelisk-lang` then decides. A disagreement fails the run. No step relies on the script's answer alone.

## The one caveat: the stand-in `obelisk-core`

`obelisk-lang` needs the `obelisk-core` crate from `obelisk-v8`. That crate is not in the collection or on GitHub; it is probably on the Mac mini. `../checks/obl/receipts/obelisk-core-STANDIN.rs` provides the two items `obelisk-lang` imports.
- `receipt`, a JSON wrapper.
- `otherness::Space`, the comparison on profiles. It follows the dictionary's definition, B(s, t) = m(s)ᵀ D m(t) on profiles, with turn(a, x) = x + B(a, x)·a.

Files 01, 03, 04, 24 and 31 use `compare` and `turn`, so they depend on this stand-in. As a check, the stand-in passes all 40 judgments in the language's five shipped examples (`fundamental-9d56c052/examples/`), including three that use `compare` and `turn`. The other files use only case banks, reads, `covers`, `derive`, `force`, `build` and `word`/`enact`, which do not touch the stand-in. When the real crate is here, rerun every file against it.

## Which steps the language states, and which it does not

**In `.obl` (run above):** 1, 3, 4 (the form), 6, 7, 8, 10, 21, 24, 26, 28, 30, 31, 32, 33, 35, 37, 38 (that loops recover the class), 39, 43, 44, 46, 47. Steps 2 and 17's finite-1 checks are in `../checks/obl/` (80 earlier judgments).

**Partly in `.obl`:**
- 19: `covers` states recovery, but the language has no permutations, so "invariant under every R-preserving permutation" cannot be stated.
- 29: `build` and `derive` always include the constant (`Aff(V) = span(V ∪ {1})`, and `derive` adds it). So "without the constant you get only the 0-preserving functions" cannot be stated.
- 36: `covers` states a message recovering a row, but the minimum over messages is a quantifier the language lacks.

**Outside the language:** no word or judgment states these.
- 4 (uniqueness), 5, 22 (generation) and 23 (charge forms): these quantify over all maps, all terms, or all quadratic forms. `.obl` judges given objects, not classes of objects.
- 9, 12–18, 27, 40 and 41: real numbers, probability, entropy, Fisher information, temperature, determinants and growth rates. The dictionary has exact rational and Gaussian-rational numbers, but no judgment over them.
- 25: the Clifford action on matrices. Words carry the signs (step 26); matrices are not a value type.
- 11, 20, 42 and 48–50: the seven-port receiver and its candidate laws. They need a supplied guard (degree rule, viability). `compile`'s transforms are only `turn`, `produce` and `compose`.
- 38 (the count 2^(E − V + 1)), 45: the count, and "for every name-independent bit", are quantified statements.

## What re-rooting shows

1. **The core of the chain is the language.** The comparison, the turn, the crossing, charge as `other`, the Force statuses, recovery as `covers`, derivation as `derive`, cost as paid `change` in `build`, and signs as `enact` are all native words and judgments. The language decides them, and the results agree with the Lean proofs.
2. **In `.obl` the constant is given, not derived.** `bit(1)`, `build` and `derive` all hold the constant from the start. So in the language C1 is settled one way: the constant is primitive. The derivation of step 2 (from the parity of K_n) is a fact about the comparison, not about how `.obl` works.
3. **In `.obl` the program text supplies what fires.** No word chooses which turn happens; `turn(a, x)` is applied where the author writes it. So the firing gap of steps 44–50 is exactly the author's choice of word. The language is consistent with the chain's verdict that the gap is a genuine primitive: in `.obl` it is the program itself.
4. **Most of the geometry, entropy, probability and physics lies outside the language.** Those steps are mathematics laid onto the record. The Lean proofs check that mathematics, but `.obl` does not state it. Given Billy's view that the language is the logic is the math, this list marks where the record's mathematics goes beyond its language.

## Rerun

```sh
python3 gen.py
for f in *.obl; do obelisk-lang run "$f" > "receipts/${f%.obl}.json"; done
```
