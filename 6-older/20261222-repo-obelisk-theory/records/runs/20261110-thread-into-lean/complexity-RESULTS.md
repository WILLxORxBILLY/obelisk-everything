# Simple rules on the outside, order on the inside: results

Agent-written 2026-11-10 by the Claude Code session `62d1a55c` (prover for the T4 item of `brief.md`). No tracker issue (the brief says so). Everything here is the agent's candidate encoding and its research consequences; nothing is adopted, nothing is Will's except the quotations. Nothing committed. Revised after `complexity-review.md` (pass with changes, none blocking; findings 1 to 8 applied to docstrings, header and this file; no statement or proof changed).

Lean: `theory/proofs/lean/Obelisk/OutsideComplexity.lean` (outside the build root). Axiom report: `theory/proofs/lean/check/OutsideComplexityAxioms.lean`.

## His words this answers to (verbatim, `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md` line 337)

T4: "the outer is the space where even a simple set of rules leads to inevitable complexity, whereas the inside is the space of order"

The full sentence: "well what if i told you i believe all of the outer cone space is equally computational as the inner ordinal, but that the outer is the space where even a simple set of rules leads to inevitable complexity, whereas the inside is the space of order?"

The theory defines no measure of complexity. Every measure below is the agent's choice and is labelled a candidate. Note his own framing: both sides are "equally computational"; the contrast he draws is complexity against order, not more computing against less.

**Read this first.** What is proved separates updates that read other cells from updates that read nothing. It does not separate the outside from the inside as such. The inside is encoded as a record that accumulates by a join, so its order (same result in any order, only grows, no spread) holds by construction, from the join laws alone, not from anything about the cone's inside. And `newer_chain_order_dependent` shows that a join-like rule (taking the newer version, a `max`) becomes order-dependent as soon as cells read each other. An inside encoded with cell-to-cell propagation by that rule would be order-dependent by the same witness.

## The picture first

Outside: three cells a, b, c in the ring between the cone and the cylinder wall, all wide open to persuasion. a is on the new version, b and c on the old. Two things will happen, once each: a persuades b, and b persuades c. Rule: a persuaded cell takes its persuader's version.

Before: a new, b old, c old. If a speaks to b first and then b to c, the new version travels a to b to c, and all three end on it. If b speaks to c first, b is still on the old version, so c hears the old version; then a reaches b. Same two events, same cells, nobody moved, and c ends on the new version in one order and the old one in the other. Lengthen the chain to n + 1 cells and n such relay events, and the same n events give at least n different endings depending only on their order. And if only cell 0 starts differently, the ascending order carries that difference into every one of the n + 1 cells.

Inside: a factspace record that only accumulates. This is the agent's reading of his turn-7 question, a question and not a statement (`TRANSCRIPT.md` line 535: "is it that they just occupy the same inner cone cells so to speak, that those cells don't move but they update with new content?"), and of factspace only moving forward. Add the same facts in any order and the record is the same; it only grows; adding again changes nothing; and if two records start differently, the same additions never carry the difference anywhere else.

What changes the shape of the outcome is not the rule's simplicity but who reads whom and when. Two events commute whenever neither writes where the other reads or writes (`applyEv_comm`; a sufficient condition only, the converse is not shown). The inside's additions read no cell at all.

## Results

Proved in Lean 4.34.0 with Mathlib. "Adopt" is the `AdoptsPersuader` choice of `PersuasionCoupling`; "newer" takes the newer of the two versions. Both are the agent's, labelled.

| Measure (candidate) | Outside (cells inside the cylinder, simple rule) | Inside (accumulating record) | Lean names | Contrast? |
|---|---|---|---|---|
| Link to the gated law | Every schedule of single persuasion events is realized on cells inside the cylinder (product gate, all fully persuadable). The `PersuasionLaw` is the construction `schedP` (its type); `schedule_realized` states cylinder membership, the final held versions (`applyAll`) and the start. Under adopt the law is `AdoptsPersuader`; under newer, `take` is a free field, so the law holds only trivially and no named choice is proved. Conversely, any adopt law's moment that carries one event is exactly that event | — | `schedSF`, `schedP`, `reaches_sched`, `schedP_adopts`, `schedule_realized`, `single_event_moment` | — |
| (a) Order-dependence | Same events, other order, other outcome: two cells persuading each other (adopt; the statement gives cell a only); a three-cell relay with no two-way pair (adopt and newer); the adopt relay realized as two gated runs inside the cylinder | Any order of the same additions gives the same record (by construction: a join) | `two_cell_order_dependent`, `chain_order_dependent`, `newer_chain_order_dependent`, `outside_order_dependent_realized`; `accum_perm` | Yes, between reading cells and not reading |
| (a) Where order comes from | Events commute when neither writes where the other reads or writes (sufficient only). Under newer, two cells alone are order-free; the relay is what makes order matter. Newer is a join per cell and never moves a version backward, yet is order-dependent: what matters is reading each other | — | `applyEv_comm`, `newer_pair_comm`, `applyAll_newer_ge` | — |
| (b) Outcomes of one multiset of events, over its orders | A chain of n relay events has at least n distinct outcomes (lower bound; exact count not computed) | Exactly one (by construction) | `chain_spread`, `orderM_perm`, `orderM_outcome`, `outside_outcomes_ge`; `inside_outcomes_eq`, `inside_outcomes_encard`; together `T4_order_contrast` | Yes: at least n against one |
| (c) Spread of a one-cell difference | In the ascending order of the chain, starts differing only at cell 0 give outcomes that differ at all n + 1 cells and agree beyond; in other orders the difference need not spread | Same additions: the records differ only where they started differently; one extra addition changes the record only by what it adds (by construction) | `outside_spread`, `outside_spread_card`; `inside_no_spread`, `inside_one_addition`; together `T4_spread_contrast` | Yes, for that order; units differ (cells outside, facts inside), so not one measure applied twice |
| (d) Order, inside | — | Monotone (`accumVersions_mono`, `prefix_le_accum`, `le_accum`, `mem_le_accum`), confluent (`accum_perm`), idempotent (`accum_idem`); tie to `StaleFactspace`: monotone version contents plus `cur_mono` give a current record that never loses a fact (`current_facts_mono`) | as listed | — |
| (b') Configurations reachable from one start, over all schedules | At least 2^n from one start on n + 1 cells (a source addressing n cells) | At least 2^n records from the empty one with n facts, one fact at a time | `star_reachable_encard`; `inside_reachable_encard` | **No**: two equal lower bounds |
| (e) Diversity: distinct versions held at once | Under adopt, never grows (the set of held versions at a later moment lies in that at an earlier one) | No inside diversity measure defined | `held_versions_never_grow`, `held_versions_encard_antitone` | **No inside comparator defined**; on the outside, by this measure the simple rule simplifies |

## Which candidate measures worked, and which gave nothing

- **Worked, with a provable contrast:** order-dependence (a), number of outcomes of one fixed set of events over its orders (b), spread of a one-cell difference in the ascending order (c). Each is a statement about history: where cells read each other, the outcome depends on the order and on small differences in the start; where updates read nothing, it does not. The inside's half of each contrast holds by construction (the inside is a join); the outside's half is the substantive part.
- **Worked as a description of the inside:** (d) monotone, confluent, idempotent, no spread, all by construction.
- **Gave nothing as a contrast:** counting reachable configurations over all schedules (b'). The outside reaches at least 2^n configurations and the inside at least 2^n records; the comparison is between two equal lower bounds. The brief's suggestion "the inside having one current version per moment" does not rescue it: the outside also has one configuration per moment.
- **Gave the opposite on the outside, no comparison:** diversity of held versions (e). Under adopt, cell-to-cell persuasion only removes versions from circulation (this is `no_new_version` again). Whatever complexity the outside has under these rules, it is not a growing variety of versions. No inside diversity measure is defined.

## What is the agent's (choices that shape the results)

- Every measure. The reading of the inside as a record that only accumulates (join in a semilattice; union for sets of facts), from his turn-7 question. This choice is what makes every inside result hold. Facts are an arbitrary type; what a fact is, is not said.
- The two combining rules (adopt, newer); the event calculus (one event per moment, `applyEv`); the realization (all cells fully persuadable, reach 1 for the scheduled event, factspace held at a fixed version K bounding the start versions, all cells standing at one place `basePlace 0` inside the cylinder: places play no part, since persuasion moves no place).
- The witnesses: three cells with a on version 1; a chain on cells labelled by naturals with cell 0 on version 1; a star of one source and n cells.

## What is not established

- That any of these is the complexity he meant. "Inevitable" is not proved: the results show that some orders and some starts give divergent outcomes under these rules, not that every run does.
- Any chaos, exponential divergence, sensitivity to arbitrarily small differences, computational irreducibility or undecidability. None is claimed. The spread is a copying of one difference along a chain, in one order, and is bounded by the chain's length. Every count is a lower bound; no exact count or upper bound is computed.
- That the contrast is between outside and inside as such. It is between reading other cells and not reading them (`newer_chain_order_dependent`).
- That the outside's rules are the right rules, or that the inside is an accumulating record. Under adopt-current (`PersuasionCoupling.AdoptsCurrent`) nothing here is checked.
- Anything about motion, places, the persuadability step, L2 activation, L3, V, the State Law, H1, or drawings (none used; the tent and drawn volumes are not touched).
- How the inside reaches the outside (the open link of `RESULTS.md`) is untouched: here the two sides are set side by side, not joined.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.OutsideComplexity
lake env lean check/OutsideComplexityAxioms.lean
grep -n "sorry\|admit\|native_decide\|^axiom" Obelisk/OutsideComplexity.lean   # expect no hits
```

Not done, by the brief's file restriction: no step was added to `theory/proofs/reproduce.sh` for this module.

## Build receipt

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b), Lake 5.0.0-src+293d5d0, pinned Mathlib (`v4.34.0`, from the lakefile); no cache fetch, no update.
- Repository HEAD at build: `ce12dcf22607995785521c5a3f7d67e3da3df00d` (working tree has uncommitted changes by other sessions; the module and check file are new and uncommitted; no git writes made).
- Rebuilt after the review edits (docstrings and header only). `lake build Obelisk.OutsideComplexity`: exit 0, "Build completed successfully (8953 jobs)", the module itself built in 53 s. 43 warnings in the log, all from replayed upstream modules (`Interior.lean` 29, `Cells.lean` 9, `CircleSegment.lean` 5); **0 warnings or errors in `OutsideComplexity.lean`**.
- `lake env lean check/OutsideComplexityAxioms.lean`: exit 0. 141 `#print axioms` lines, one for every constant the module declares (listed from the module's own constant table, including Lean-generated ones; the table was regenerated after the edits and is unchanged): 40 depend on `[propext, Classical.choice, Quot.sound]`, 26 on `[propext, Quot.sound]`, 25 on `[propext]`, 3 on `[Quot.sound]`, 47 on no axioms; none on `sorryAx` or any other axiom. 7 warnings in the check run, each that a `#print axioms` names an auto-generated auxiliary declaration (`schedP._proof_1..4`, `schedSF._proof_1..3`), kept for complete coverage.
- No `sorry`, `admit`, `native_decide` or `axiom` declaration in either file. The concrete witnesses are closed by `decide` (kernel evaluation).
- SHA-256: `OutsideComplexity.lean` `626fdc0e75b58a8bf898f73c3fe20e68bef8361b76b05bb79a48c55a725ffbd1`; `check/OutsideComplexityAxioms.lean` `303d816ab4765febb7d637d3429215a488ce168beddf7d8805f881f89385017c` (unchanged); build log `e1d0ce4eced9dadfa7eb581addc0552c7a5435ea4997b476d0d6a11bd65226ee`; axiom log `8179e7baf515c84c2db465e8ab24e9351421691de1ede6f6f191d6066086e6cc` (identical to the pre-review run) (logs kept in the session scratchpad, not in the repository, by the brief's file restriction).
