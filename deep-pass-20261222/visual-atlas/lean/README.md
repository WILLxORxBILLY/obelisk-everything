# Lean proofs

Agent-written. Proofs in Lean 4.15.0 with Mathlib v4.15.0 for statements of [RESULTS.md](../RESULTS.md) and [GAUSSIAN.md](../GAUSSIAN.md). No gap (`sorry`), no axiom of its own, no native computation. Every theorem rests on the three standard axioms of Lean at most. `LEAN.log` has the checksum of each file and the axioms of each theorem.

Lean checks that a proof is right. It does not check that a formal statement says what the words say. Please read the statements.

| Statement | Theorem | File |
|---|---|---|
| Theorem 1 | `every_run_can_go_on` | `Acts.lean` |
| Theorem 2 | `same_values_other_bearers` | `Signs.lean` |
| Theorem 3 | `disjoint_contacts`, `opposite_act_alike`, `one_bit_open` | `Signs.lean` |
| Lemma 1, Lemma 2 | `lemma_one`, `lemma_two` | `Ratio.lean` |
| Lemma 3 (a) | `told_apart_mixing`, `nonzero_mixing` | `Apart.lean`, `Main.lean` |
| Theorem 5, convergence | `rounds_become_equal`, `told_apart_become_equal`, `nonzero_become_equal` | `Main.lean`, `Apart.lean` |
| Theorem 5, three meanings | `three_meanings_swing` | `Swing.lean` |
| Proposition 8 | `scalar_exchange`, `alike_iff_scalar` | `Signs.lean` |
| Proposition 10, the squares | `third_square`, `one_or_three` | `Signs.lean` |
| Proposition 11 | `half_twist` | `Signs.lean` |
| Theorem 12 | `start_must_fit`, `order_exists`, `at_most_two`, `reverse_lawful`, `same_product`, `ring_sign` | `Ring.lean` |
| Proposition 13, O2 and O3 | `same_meaning`, `opposite_values` | `Acts.lean` |

Not in Lean: Theorems 4, 6 and 7, Proposition 9, Lemma 3 (b), and of Theorem 5 the rate and the converse for families other than three meanings.

The second paper, [GAUSSIAN.md](../GAUSSIAN.md), all in `Gaussian.lean`:

| Statement | Theorem |
|---|---|
| Theorem 2, formula (1), from the first formula of Theorem 1 | `ratio_formula` |
| Theorem 2, inequalities (2) and (3) | `sym_dominates`, `det_of_dominated` |
| Theorem 2, the bound | `one_party_mixed` |
| Theorem 2, equality: YᵀY is a projection and W is 0 on its range | `one_party_mixed_zero` |
| Theorem 3 (a), for the polynomials | `tetrahedron_low`, `tetrahedron_zero`, `tetrahedron_high`, `tetrahedron_top` |
| Theorem 4 (c), for one common eigenvector | `gap_identity`, `gap_bounds` |

Not in Lean: fermionic states, Theorem 1, the blocks of a state that is built from pairs, Theorem 3 (b), and Theorem 4 (a) and (b).

## How the words are written in Lean
- A comparison is the structure `Comparison V`: a map `V → V → ZMod 2` that is additive in the first argument, symmetric and zero on the diagonal, on an abelian group in which every element is its own opposite.
- `count C M b t` is the number of things of each meaning after `t` complete rounds. It is defined by the recursion of Theorem 5: the start, and one thing for each ordered pair of other things that was there before the round.
- `Mixing C M`: every two members that are other lie in four members that are pairwise other.
- That only real numbers commute with all marks is a hypothesis of `one_bit_open` and `alike_iff_scalar`. It holds in the algebras of the page.

## Run it
```
cd lean && lake exe cache get && lake build
```
or, with a checkout of Mathlib v4.15.0 that has its compiled files:
```
ATLAS_MATHLIB=/path/to/mathlib4 python3 tools/lean_check.py     # about a minute; writes LEAN.log
```
