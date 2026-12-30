# The .obl words as my evaluator runs them (for Billy to rule on)

Agent-written, Dec 28. This is item 2 of `NEXT.md`. It states, word by word, what `checks/obl_eval2.py` does with each .obl word, and marks each rule against `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` (the dictionary below). Nothing here is a rule unless Billy says so. It is a list of choices, so that each one can be kept, changed or dropped.

The evaluator reads the collection's .obl files as text. It runs nothing from the collection. Its result: **38,066 judgments across 15 words; 38,065 hold; one does not, and that one is a deliberate negative control** (`ALGORITHM.md` 1.18).

## How each rule is marked

- **Same**: the evaluator follows the dictionary's rule as written.
- **Narrower**: the evaluator checks less than the dictionary's rule says. A pass is weaker than the dictionary's claim.
- **Reading**: the dictionary is silent, so I chose. This is the place to rule.
- **Other form**: the files use the word with a different signature from the dictionary's row. I followed the files.

## The values

- **Cases.** A `case` list fixes the order 0, 1, …, N−1. The dictionary: "Fixes canonical index order" (row 04). **Same.** Every least collision, decoder and class number uses this order.
- **Columns.** A column is one bit (or integer) per case. Records are tuples of columns.
- **Profiles.** In a model with ports, an expression is a vector of coefficients over the ports. It is observed through its comparison profile Mx, not through its coefficients. So two profiles that differ by a member of ker M count as the same case. **Same** as the Blueprint (`ALGORITHM.md` 1.18 records how I found this from a failing judgment).
- **Registers.** A register is a list of profiles, used by `braid`.
- **Lines and ring ports.** A port can carry a ring vector (u, v). Two ports coincide when uv′ − vu′ = 0.
- **Signed words.** i^p X^x Z^z over cells, as in row 05 below.
- **A record with several columns, named by a number.** In `force`, the number names a class in first-appearance order. The dictionary's rule: "Every `Covers` decoder orders attained keys by first appearance" (section 1, item 5). **Same.**

## The building words

- **`other`, `change`** (rows 09, 10): XOR and AND, case by case. "Pointwise disagreement" and "Nonlinear crossing". **Same.** `change` is the paid step.
- **`bit`, `read`** (rows 06, 07): a constant, and one column of the snapshot. **Same.**
- **`branch`** (row 11): built as `other(no, change(read(r), other(yes, no)))`, the dictionary's own formula. **Same.**
- **`compare`** (row 08): "Evaluates symmetric irreflexive" D on atoms and B(s,t) = m(s)ᵀ D m(t) on profiles. **Same** for profiles. Two choices are mine:
  - **Reading:** `compare(u, register)` reads the register's first slot. The files call that slot `first`.
  - **Reading:** `compare` of two registers compares their first slots. This is used 147 times. Every judgment that depends on it holds, including stated class counts.
- **`turn`** (row 12): "Endogenous transvection", T_a(x) = x + B(a,x)·a. **Other form:** the dictionary row has two arguments, turn(a, x). The files use `turn(X)` as a transform on a case list; I apply T_X to each case. If the result is not in the case list, I look for a case with the same observed profile. If there is none, the move is a refusal.
- **`produce`** (row 14): "Jacobi-unique positive production", F(x,y) = B(x,y)·(x + y). **Other form**, as for `turn`: `produce(X)` sends each case x to B(x,X)·(x + X). **Price:** 1, by Billy's ruling of Dec 30; the dictionary says 0 (`ALGORITHM.md`, contradiction 18 and 1.19 row 80). The evaluator does not use prices, so no judgment changes.
- **`braid`** (row 13): "Effect-preserving passage", R(a,x) = (T_a(x), a). **Other form:** the files apply it to a register at a named position. I replace the pair at positions (k, k+1) by (T_a(x), a). This reproduces the file's own example, [a,a,b] ↦ [c,c,b].
- **`word`, `enact`** (rows 05, 18): the word parser "confluently into" (x, z, p), with product phase p + q + 2⟨z,u⟩ mod 4; the inverse, the dual (z, x, p + 2⟨x,z⟩) and the sign. **Same.** Lean proves these rules form a group on any number of cells, with the inverse and the dual as used here (`ALGORITHM.md` 1.19 row 65). A word like `XZZI` is four cells. I first read it as one cell; the files showed the error.
- **`line`** (row 03): it "rejects 1-end idle collapse". **Same:** `line(p, q)` with coinciding ports is refused.

## The judgment words

Each is used under `prove` or `refute`. A `prove` passes when the rule holds; a `refute` passes when it fails.

1. **`covers`** (row 19; 31,215 judgments): every two cases with equal record have equal target. The dictionary "emits first-appearance decoder or least collision". **Same.** 31,214 hold. The one that does not is `reject.obl`, which is `Fibre.obl` with one judgment flipped on purpose.
2. **`force`** (row 20; 5,715): scan the fibre of the named record value, in case order, "into the 4-valued Force Lattice with least witnesses": infeasible, 0, 1 or free. **Same.** The record value is named by its class number when the record has several columns (see the values above).
3. **`derive`** (row 24; 299): it "synthesizes folded" formulas when `covers` holds. **Same in outcome.** It proves exactly when `covers` holds. For Boolean records I also build the formula: the XOR of one AND-term per record value that gives target 1, from `read`, `other` and `change`. I check that it reproduces the target on every case (233 built and checked). My formula is not the dictionary's folded `normBranch` form, and it is not cheap. **Reading:** the files never state the formula, so I check only that one exists.
4. **`compile`** (row 17; 70): "Deterministic partition refinement to first-appearance minimal Nerode machine". **Same.** I refine from the view under the transforms until the class count stops changing. A refusal is its own successor. The stated number is the class count.
5. **`reuse`** (row 25; 91): "Tests refusal-aware continuation congruence". **Same:** for each transform a, equal records stay equal after a, and a refusal is a distinct answer.
6. **`reversible`** (row 26; 45): "Verifies two-sided congruence". **Same:** `covers(W, view)`, and for each transform, equal records before exactly when equal after.
7. **`perp`** (row 22; 41): it "Enumerates hidden twin pairs". **Narrower:** the files use `prove perp(S)` to mean that S leaves no twin pair, so I check only that the twin-pair list is empty. I do not form the bidual S^⊥⊥.
8. **`cancel`** (row 23; 117): the dictionary row "Enumerates even-weight subsets" of one argument, `cancel(W)`. **Other form:** the files use `cancel(W, S)` with a named subset. I check that S is nonempty and even, and that every column of W sums to zero on S. I do not apply the row's extra filter on B_S per crossing. **Reading:** I took the two-argument form to mean that S is one of the subsets the row would list.
9. **`build`** (row 27; 212): "Shared affine-bank recursion". **Same in meaning** (row 61 of `ALGORITHM.md` 1.19 now proves this recursion's theory in Lean). **Narrower in practice:** my search has a step budget. A judgment that runs past it is skipped, not passed. None of the 212 hit the budget. **Is k the least?** Of the 84 `prove build` judgments with k > 0, 83 state the least k: the same search with k − 1 fails (`checks/obl_tightness.py`). The one exception is `3-studies/exchange-and-witnesses/reciprocity-01a290db/obl/Seam.obl`, which proves both k = 1 and k = 0 and explains why in a comment: "The AND reduces to 1 XOR left XOR right." So the files use `build` with k as an upper bound, and my reading agrees.
10. **`encode`** (row 28; 29): the row computes J_w "with free final decoder". **Reading:** the files write `encode(V, f, w, k)`, and I read `prove` to mean that some panel of exactly w readings, built with at most k products, covers f, that is J_w ≤ k. I do not check that k is the least such number. A `refute` then means J_w > k. Every judgment holds under this reading. **Is k the least?** Of the 13 `prove encode` judgments with k > 0, all 13 state the least k: with k − 1 the search fails. So the files are also consistent with the exact reading, J_w = k. The two readings differ only if a file proves `encode` with a k larger than needed; none does.
11. **`switch`** (row 21; 13): "3-CNF switch". **Same:** it proves exactly when the clauses are unsatisfiable. I decide satisfiability by trying every assignment.
12. **`witness`** (row 15; 111): ω = tr(C·[A,B]) with the line matrices of ring ports. It proves when ω = 0, which the row describes as C "attaches to shared port" q. **Same.** Lean proves the identity sq[C,N] = ω² (`ALGORITHM.md` 1.19 row L2).
13. **`compose`** (row 16; 98): "Eliminates shared port" q. **Same:** it proves when the middle ports coincide and the outer ends differ. As a transform on a list of lines, a failed composition is a refusal.
14. **`decide`** (row 29; 6): the row is a "Uniform deterministic Turing/circuit decision". **Narrower:** I run the listed machine on each listed test input and compare with the listed answer. That checks the finite certificate only, not the uniform bound. **Reading:** an end of input is symbol 3.
15. **`perp_inf`** (row 30; 4 checked, 1 skipped): "Asymptotic eventual blindness". **Narrower:** I check equal answers on the listed pairs from the stated threshold on. That is the listed pairs only, not the limit. The skipped judgment states something about all lengths with no finite content.

## Words the evaluator does not use

`model`, `port` and `case` only set up the bank. `prove` and `refute` (rows 31, 32) are read as the verdict wanted. The dictionary also asks them to emit and check a Lean certificate with a SHA-256 receipt; the evaluator does not. The retired storage words stay out: "No storage primitives" (section 4).

## What to rule on

These are the choices where the dictionary is silent or where I followed the files' form:

1. `compare` against a register reads the first slot, and two registers compare at their first slots.
2. `turn`, `produce` and `braid` as one-argument transforms on a case list. A result outside the list is matched by its observed profile, or else it is a refusal.
3. `cancel(W, S)` checks only evenness and zero column sums, not the B_S filter.
4. `perp(S)` proves only that S leaves no twin pair.
5. `encode(V, f, w, k)` proves J_w ≤ k, not J_w = k. (Every `prove encode` with k > 0 in the collection states the least k, so both readings pass the same files.)
6. `derive` checks that a formula exists; it does not reproduce the folded `normBranch` form.
7. `decide` and `perp_inf` check the listed finite pairs only.
8. `prove` and `refute` produce no Lean certificate here.
9. `compare`'s price of 0 (row 08) read as: with one side fixed as the anchor, reading the other side uses no `change`. With both sides varying, the bilinear form needs products of the two sides' bits, so the price can hold only in this reading. `ALGORITHM.md` 1.19 row 74 derives the comparison law from it (added Dec 29).

If any of these readings is wrong, every judgment that uses it should be rerun under the right rule. `checks/obl_eval2.py` counts each word separately, so the effect of a change is easy to see.
