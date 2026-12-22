# Referee check: `Formation`, `Participation`, multi-cut complexity, Plücker additivity

17 December. Read-only. All four studies were copied to scratch and hashed. No `lean` or `lake` process was run (another check was running); Lean was audited as source text against the recorded receipts, and only single-threaded Python was run. Four independent readers took one study each.

## Verdict

No fatal error in any of the four. Every finite claim was reproduced independently. The main reservations are scope:

- in `Formation`, the 16-element carrier is fixed by the type;
- in `Participation`, "four is sharp" holds only from start B, and "1 vs 22" is not a minimal pair;
- in multi-cut complexity, the lemma is standard technique, the ceiling 4n/3 is loose, and neither family beats the cited 3n/2 bound;
- in the Plücker study, the Lean is abstract and the result concerns one specific period.

## 1. `topological-twist/Formation` (v7 worktree, commit `6341228d`)

**(a) Reversibility and 16-state reachability from three arbitrary maps: matches Lean, with stated caveats.**

- `RawWrites.Tests` assumes three arbitrary functions on `X = Fin 4 × Fin 4`, with no invertibility, group action or reachability assumed.
- But the carrier has 16 elements by type, so "all 16 reached" means "the reachable set is X".
- The visible first record is assumed to update by XOR with 1, 2, 3 (invertible by hypothesis; the note says so).
- Conclusions:
  - `returns` (some word returns Tx to x);
  - `no_three` (no 3-cycle);
  - `cancel` (injective on reachable states);
  - `all_slots` (every state reachable);
  - `covers` (bijection on all of X);
  - `exact_boundary` (converse, both directions).
- Exhaustive search by the reader confirms it. Every automaton satisfying the tests on reachable states, with a V₄ visible layer and fibres of at most 4: 51,293,918 nodes searched, 22 solutions, all with 16 states and all maps bijective. No counterexample. The hand argument (a left inverse makes the reachable monoid a group; order 12 is excluded) agrees with `no_three`.

**(b) The quiet-bypass characterization: correct, in both directions and against every non-regular machine.**

- `FormationResult.selection`: for a specified state y and mixed write i, "no quiet substitute of length ≤ 6, and a reading exists" holds if and only if the machine is regular marked Q₈ × C₂ and the bulk matches `twist` ("C76" is a name, not a Lean object).
- Independently, the rival markings (Q₁₆, M₁₆, C₄ ⋊ C₄, six each) all have quiet diameter exactly 6 and longest quiet substitute exactly 6, so 6 is the sharp threshold.
- The regular case has two quiet classes of 8, quiet diameter 4, and no quiet substitute for any of its 24 mixed writes.
- `PureRoutes.bypass` proves only the upper bound 6; the reader found it attained.

**Gaps and minor points**

- The order tests carry real weight. Three further solutions satisfy the tests but fail `OtherOrders`; none is regular. The note scopes this correctly.
- The C76 half of `selection` comes from imported theorems (`to_bulk`, `bulk_iff`, `Blind`, `Decorates`) that were not audited.
- "32 in either asymmetric case" suggests two rival cases; there are three rival groups.
- The ≤ 6 cross-class bound in `once_enough` is loose; the actual maximum is 3.

**Audit.** No forbidden tactics in the whole study folder; `decide +kernel` only on small finite statements. `verify.txt` covers all nine modules with warnings as errors and standard axioms only; it records no date or source hashes. `formation.py` reproduces its recorded output.

## 2. `odd-routing/Participation`

**The 4-encounter characterization holds, with a scope point.**

- `shortIff` holds for every machine in the class with `Reuse`, at every start: legal words of length ≤ 4 give parity if and only if the machine is regular marked Q₈ × C₂. Its hard direction rests on the imported v7 `classification`, kernel-checked, not re-derived here.
- `sharp`: from start B, the rival C₄ ⋊ C₄ passes every test of length ≤ 3 (exhaustive `decide`: 8 words, 64 pairs).
- From starts A and C the rival already fails at length 3 (reader's brute force over all 16 starts). So "four" is sharp only from start B, which the note states.
- A 4-encounter separator exists but is not stated in Lean. One explicit separator: B,C,B against B,C,A,C (same endpoint, opposite parity).

**The t = 1 versus t = 22 result is narrower than "registers at 22".**

- Proved: the histories after rounds 1 and 20 (1 and 22 transfers) coincide with opposite transfer parity, and the next round separates them.
- No minimality is claimed. An earlier collision exists (rounds 0 and 12: 0 and 13 transfers), and the history period is 28.
- "Causal participation without immediate registration" is the separate one-round delay (`intervene`, `delay`), proved from the visible coordinate alone.

**Minor**

- `choices` proves reachability only (the "exactly" direction is trivial).
- Two true remarks have no theorem: the live registers differ immediately; the live pair carries parity.
- The skip trial's history is a hand-written definition (it agrees with the dynamics).
- The link from overlap dynamics to legal words is informal, as the note says.

**Audit.** No forbidden tactics. `decide +kernel` on at most 81 cases. `participation.log` shows all three files compiled with warnings as errors at about 08:58, after the last source edit, standard axioms only.

## 3. `multi-cut-complexity`

**The model is multiplicative complexity** (AND gates counted; XOR, NOT, constants free), not full-basis circuit size.

- **Gate-elimination lemma, C(g(y) ⊕ [x = 1ᵗ]·h(y)) ≥ C(g) + t − 1 for h ≠ 0: correct.** The proof re-derives, and h ≠ 0 is used where stated. The reader computed exact complexity for all 2¹⁶ functions on 4 variables and tested every t, g and h ≠ 0; on 5 variables, t = 2, 3, 4 exhaustively and t = 1 on a large sample. No violation; equality for h = 1.
  - It is an instance of standard substitution-based gate elimination for multiplicative complexity (Schnorr 1988; Boyar, Peralta and Pochuev; Boyar and Find). The reader judges it about 60% likely to be folklore, without a specific citation.
- **§3 ceiling 4n/3: true but loose.** The single product x₀·(x₀ ⊕ … ⊕ xₙ₋₁) has crossing rank 1 on every cut, forcing total weight ≤ 2, so the ceiling is ⌊n/2⌋. The exact linear-programming maximum is 2.000 for n = 3 to 6, so these charges cannot reach even the trivial degree bound n − 1. The no-go is stronger than stated.
- **§4 Boolean counterexample: correct and not overclaimed.** Verified by direct algebraic-normal-form computation for four parameter pairs. The note says only that Lemmas E.4 and K.2 do not transfer under x² = x; both remain valid in their original setting.
- **Context missing from the headline.** The note's own source, Braulov et al. (arXiv 2612.22834, an unrefereed preprint), proves 3n/2 − O(log n) for an explicit function. Both of the note's families are below it (n + Ω(√log n) and 5n/4 − O(log n)), and that preprint reports n + Ω(√log n) earlier by another method. The note makes no priority claim; its headline should say neither family improves the known bound.
- **Minor.** "Quadratic polar rank divided by two" is a valid leaf only when the residual function is quadratic.
- **Scripts.** All six replay byte-identically, using the folder's pre-installed solver; both hash files pass. Exact on finite instances; the asymptotic claims rest on the hand proofs.

## 4. `cut-recovery/signed/plucker/additive`

Over the two-element field on the 55 edges of K₁₁:

- 27 is the dimension of one specific period P.
- 28 is dim D, where D = P⊥.
- 285 is dim R₃, the free space on words modulo all three-word relations.
- "Separated": for each of the 109,278 pairs of rank-3 sections, some quadratic on R₃ vanishes on every word but has nonzero polar value on the pair.
- The four-word relations cut R₃ to exactly D.

This is a statement about one P, not a general implication between additivity notions.

**Independently recomputed, all matching:**

| Quantity | Value |
|---|---|
| rank P, rank P + F, dim D | 27, 33, 28 |
| distinct words, their span | 3,284, 28 |
| dim R₃ | 285 |
| quadratic rank | 2,815 |
| rank-3 sections, pairs separated | 468, all 109,278 (64 new quadratics) |
| four-word relation rank | 257 (all relations) |
| balanced quadratic rank | 406 |
| Klein quadric: points, planes, lines off it | 35, 30, 56 |

**The lift criterion (S₁ + S₂) ∩ S₃ ≠ ∅ is correct in both directions.** Brute force agrees exactly on 5,000 random instances, 600 planted instances, and all 13,616 subsets of up to three of the 30 planes. The 56 are the lines of PG(5,2) entirely off the Klein quadric; the 5 are the elliptic quadric in each such line's polar 3-space; every plane meets each 5-cap exactly once.

**Gaps**

- "The period itself cannot support an exceptional menu" rests on a premise imported from earlier work (the three-bit normal form), not re-checked. "Four-word additivity eliminates it" is loose; that step uses only the linear map on D.
- The Lean file is abstract. Every hypothesis with geometric content is a parameter never discharged, and no count, rank, geometry or the lift criterion is in Lean. The note says the ranks and incidences are Python-only.
- `criterion.py` checks reference instances only; the reader's comparison covers the rest.

**Audit.** No forbidden tactics or options; `decide` on at most 256 Boolean cases. `replay.log`: Lean 4.36.0, standard axioms. Scripts are exact over the two-element field and reproduce `replay.log` and `period.txt`.

## Limits

- No Lean was compiled in this pass; kernel status is taken from the receipts. `Participation`'s receipt postdates its sources; `Formation`'s receipt has no date or hashes but is newer than every source file.
- Imported theorems were not re-derived: v7 `classification`, `to_bulk`, `bulk_iff`, `Blind`, `Decorates`, the earlier three-bit normal form. That the registered `twist` is C76 was taken on the repository's naming.
- Exhaustive checks are on small cases; asymptotic and general statements rest on hand proofs.
