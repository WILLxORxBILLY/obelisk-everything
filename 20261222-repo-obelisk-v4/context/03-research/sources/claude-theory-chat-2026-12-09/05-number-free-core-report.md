<!-- Source capture. Claude's report that ObeliskCore_NumberFree.lean compiles (105 theorem declarations), as pasted by the owner into Antigravity conversation b7f4605b (step 432, 2026-12-09T09:44:32Z). The chat itself is a claude.ai conversation with no repository; this paste is the only copy on this machine. Verbatim below the line, including the owner's own words before or after the pasted text. -->

---

ObeliskCore_NumberFree.lean compiles clean in Lean 4.36.0, core only: 105 theorems, no errors, no warnings. An audit over every declaration found no sorry and no Classical.choice; the only axiom in use is propext. Nat appears only in the last section, as a readout.

Every block now stands on the one cell. I name the theorem for each claim.

1. The cell
Rig laws. Merge and product are associative and commutative, and the product distributes over merge (add_assoc, mul_assoc, mul_add, and the rest).
Units. The invertible elements are exactly "is" and "is not" (invertible_iff). Each is its own inverse (pure_self_inverse).
The way back. The mirror undoes itself, with no group brought in from outside (mirror_mirror).
The absorber. "Both" absorbs every non-zero element and has no inverse (both_absorbs, both_not_invertible).
Forget sizes. For any sizes where a sum is zero only when both parts are zero, and a product is zero only when one factor is zero, the map onto the cell keeps sum, product, zero, unit and mirror, and is onto (supp_add, supp_mul, supp_consts, supp_swap, supp_onto).
2. Cuts, units, diagrams
A cut read through an order. Two levels give a cell; exchanging them is the mirror; equal levels read "both"; levels that cannot be compared read "neither" (rails_swap, rails_diag, rails_neither_iff).
Two stay two. Wiring two units gives a diagram with those two units and a state that is the pair of their states (two_stay_two). A rewrite never creates, deletes or merges a unit (Rewrite.atoms_eq).
Certificates are not empty. The same unit is certified at one state and has no certificate at the opposite state (latch_certified, latch_not_certified). Certificates compose (certified_seq, certified_par).
Two parallel paths. Two pure paths merge to a unit exactly when they agree, and to "both" exactly when they differ (compare_agree_iff, compare_conflict_iff).
Common-mode blindness. A flip shared by both paths changes neither verdict (shared_flip_blind). A flip on one side only gives "both" (one_sided_flip_is_tension).
3. Tension, ledger, motion
Tension to ledger. A mismatch arrives exactly when the two paths differ, and a constraint exactly when they agree (probe_conflict_iff, probe_agree_iff). The ledger cannot see a shared flip (probe_blind_to_shared_flip).
No loophole. An obligation born from "both" never becomes a constraint (tension_never_becomes_constraint, mismatch_buys_nothing).
Motion. If the cut reading only rises, then:
tension persists (tension_persists);
a loop cannot change the reading (circulate_keeps_cut);
the reading changes at most twice along a run, with no number in the statement (cut_changes_at_most_twice).
What is a choice or a hypothesis, not a result
birth is a definition I chose. "Neither" delivers nothing, a unit delivers a constraint, "both" delivers a mismatch. So "tension is mismatch" holds by that definition. It is not derived.
gate, latch and below are my constructions.
"The reading only rises" is a hypothesis (Monotone).
The ledger terminates for a finite ledger only (finite_ledger_wellFounded).
The sizes map is proved for the abstract structure. Two models are checked: two sizes, and whole numbers. A general ordered ring is not proved here. The link to v6's real-number plane is not compiled.
Not in the file

The interchange law, Iso, a potential on a graph, the cone and the apex order.
