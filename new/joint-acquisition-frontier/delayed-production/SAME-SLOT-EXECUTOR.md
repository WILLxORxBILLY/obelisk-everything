# Same-slot geometric reversible computation — no detached output merge, phase read or Boolean payload gate
**January 1, 2027 — exact shortest NOT/CNOT/Toffoli and a contact-balanced encoded gate library.**

[Original synchronized hexagon](COHERENT-HEXAGON.md) · [Product language](GEOMETRIC-LOGIC.md) · [Previous exclusive compiler](EXCLUSIVE-COMPILER.md) · [Independent exact verifier](same-slot-verify.js)

The prior compiler used a source-blind unique-output merge. Here is a different and more direct construction which removes that merge and any explicit phase read, condition selector or separate Boolean arithmetic. Its remaining operative premise is sharply localized.

## 1. Same-slot commit contract
Let Z_j be one of the six exact regenerated geometric/native cells (j mod 6). Original G has output Z_(p−1) exactly when p−j=2 mod6, else refusal. Suppose an already occupied **left/target role** attempts the contact with an unchanged right actor. On positive legal output, commit that value into the same target role; on refusal leave the role unchanged. A sequence of right-actor addresses is fixed beforehand, independent of data; no branching on a guard, no detached candidate outputs, no change of right operand during an attempt.

The resulting total map on a target phase is
  T_j(p) = p−1 if p−j=2 mod6, otherwise p.
This is NOT a new algebraic primitive. On the native grade leg it is the F18 positive turn/identity-on-miss behavior for the actual joint admissible guard; on the real leg it requires that the legal product occupy the existing slot and refusal make no write. The real product alone does not force this transaction, issuance of a schedule or physical observation. In particular a hit can coalesce two possible phases on the full six-phase domain, so these individual attempts are not globally reversible maps. See exact F18 grade rule and real guard distinction in COHERENT-HEXAGON.

Encode each data bit as phase 0 or3. Right actors can be one of six unchanged stock phases or an unchanged input control role X or Y. A gate is a fixed word of actor roles, not a table choosing which actor to invoke from the current data.

## 2. Exact gates, with shortest fixed-word lengths

The following words implement NOT, CNOT and Toffoli on encoded inputs, with controls unchanged. Numerals denote fixed stock actors; letters denote the actual control roles without reading their bits.

* NOT: `1 0 4 3 2 5` (6 attempts).
* CNOT: `1 0 4 5 X 2 1 0 3 4 5 X 2 1 0 4 3 2 5` (19 attempts).
* Toffoli: `1 0 4 3 2 1 5 4 3 2 X Y 5 0 1 4 3 2 X Y 1 5 0 4 3 2 5` (27 attempts).

Each updates a single occupied target. In every control setting and at every intermediate attempt, the two possible target starting inputs never coalesce. At finish they are (0,3) (identity) except in the active control case (3,0) (flip). NOT flips unconditionally. Repeating each whole word undoes its encoded logical effect, not necessarily the environmental or physical history. No extra payload Boolean AND/XOR, scratch register, branch or output merge is used.

**Why the lengths are exact:** for k unchanged binary controls, a deterministic word acts on one ordered pair of target phases for each of 2^k possible control settings. A pair must remain unequal, since once merged it can never be split by a later fixed deterministic continuation with unchanged controls. There are 30 ordered distinct phase pairs. Thus the directed automaton has exactly 30^(2^k) candidate states; from each, try the same six stock addresses and k actual control addresses. Reject any transition coalescing a pair. The initial state has (0,3) for every control setting; the target differs by swapping exactly the all-one setting. Breadth-first traversal in the actual generated comparison graph yields minimum attempts.

The independent exact checker encodes ordered pairs and products of pair states by integers, generating all successors directly from G. It reaches NOT at 6 (15 discovered states), CNOT at 19 (484 discovered of 900 candidates), Toffoli at 27 (110,240 discovered of 810,000 candidates). These are exact lower and upper bounds in this declared one-target, fixed-word, frozen-control grammar. They do not exclude shorter words with other writable roles, different controls, adaptive scheduling or extra ancillas. The result is a direct algorithmic minimum-repair/force construction over the actual finite geometry, not a waveform or physical experiment.

The number of actual positive contacts in these words is:
| Gate | inactive setting | active setting | fixed attempts |
|---|---:|---:|---:|
| NOT | — | 3 | 6 |
| CNOT | 6 | 9 | 19 |
| Toffoli | 12 | 9 | 27 |

Within each control setting the hit count is identical for both target inputs. It is not identical across controls.

## 3. Exact unavoidable role-resolved occurrence leak

In every such same-slot schedule the target phase is initial phase minus its total positive-hit count, modulo six. To preserve an encoded phase the hit count must equal 0 mod6; to flip it must equal 3 mod6. Thus **the target's own hit count mod6 determines the logical flip predicate**, irrespective of fixed attempt count, secret target value, chronological delay, additional stock actor choices or implementation using many fixed steps. No one-target construction in this grammar can make its own hit count independent of whether it flips. The stronger full attempt hit/refusal trace also cannot agree across two cases requiring different target phases from the same initial phase.

Logical reversibility on encoded inputs may therefore coexist with an occurrence record in the environment. It is not quantum coherence or thermodynamic reversibility. This boundary is mathematical and exact, not a claim that an actual physical device is being observed.

## 4. New balanced-contact dual-rail reversible library
A natural repair is to encode each logical target by two complementary retained phases A=3b, B=3(1−b), with both roles independently writable and the same stable transaction. The pair is a single logical code with two actual occupied slots, not two classical output alternatives to merge. Logical flip changes both phases. The role-resolved leak persists but one can equalize the *total* number of actual positive contacts across every input, using only fixed words and original actors.

### Encoded NOT
Apply the 6-attempt NOT to A, then B. Both flip and preserve complement; exactly 6 total hits in 12 attempts regardless of data.

### Encoded CNOT
Apply the 19-attempt CNOT(X) to A. Apply 27-attempt Toffoli(X,X) to B, using the same real input role X in both actor positions. Both targets flip iff X=1. A incurs 6+3x hits, B 12−3x, hence exactly **18 total hits in 46 attempts** for all data/control combinations. X is unchanged. The positive and negative hit variation cancel precisely at the aggregate level.

### Encoded Toffoli
Let f=xy. Apply Toffoli(X,Y) to A. To B, apply the same controlled Toffoli under each of the three complementary control predicates (10,00,01) in that order, realized by the following fixed Gray-code sequence of 6-attempt NOT gates on the actual controls:
  NOT(Y); W(B; X,Y);
  NOT(X); W(B; X,Y);
  NOT(Y); W(B; X,Y);
  NOT(X).
This temporarily changes control phases and exactly restores both. Exactly one complementary predicate holds iff f=0. Finally apply NOT to B. Thus B flips iff f=1, exactly as A does. The controls' four NOTs make 12 positive contacts independent of original control bits. A contributes 12−3f; B contributes 3·12−3(1−f)+3=36+3f. Exact aggregate **60 positive contacts in 138 attempts** for every encoded input/control tuple. All actor schedules are fixed; if controls themselves are dual-rail encoded only selected rails are temporarily toggled and restored, the counterpart rails remain untouched. The final code is complementary again.

These are constructive upper bounds on balanced aggregate cost, not globally shortest encoded recipes. They directly provide fixed schedules for a universal classical reversible gate library under program-scheduled same-slot transactions, with the total actual-contact count per gate independent of data. They need not hide the per-role costs or temporal pattern: independent verification finds 2,4,8 distinct attempt-hit traces respectively for NOT, encoded CNOT and encoded Toffoli (in exhaustive input checks). The unchanged semantics of a right actor, temporary control writing and restoration, and the absence of uncharged observations remain explicit. The total count can be one resource measure; it cannot certify physical coherence, secrecy or erasure.

## 5. Why this is a direct advance over the previous interface hypothesis

With the same exact charge/exterior six-cell model, we now have a choice of two constructive logical implementations:
- original partial products, exclusive availability read and source-blind merge produce a linear-size ordinary Boolean circuit;
- fixed same-slot transactions on actual existing phases realize reversible gates in place, with exact finite attempt minima, no Boolean control or detached merge; complementary roles even permit balanced aggregate contact counts.

This narrows the frontier from “find a physical logical executor” to “derive/provide a stable occupied-slot hit commit with right-role preservation and no write on refusal, then determine what actual contact history remains observable and costly.” It also gives a strong counterexample to sloppy equivalences between fixed issued instruction, fixed number of actual interactions, and coherent evolution. The governing mathematics is the native guard and real strict-cell legality, not a presumed conventional hardware gate. It remains conditional on actual coupling of the native and real legs; no new native execution, autonomous scheduling, physically stable carrier or quantum implementation is certified. Read the earlier theorem's precise assumptions and the original December21 distinction between physical operations and their representations.

## Verification
Run `node same-slot-verify.js`. Independent exact finite search and exhaustive truth-table/actual-hit simulation. All 8 encoded Toffoli cases, 4 CNOT cases, 2 NOT cases, all intermediate pair separations and all 24 encoded balanced gate cases checked; exact minimum BFS counts recovered. The source includes the raw generated words, role-based replay and per-role leak controls. No native interpreter or Lean execution claimed. 
Closest known context: logical reversibility as distinguished from physical erasure, [Bennett 1973](https://www.cs.princeton.edu/courses/archive/fall06/cos576/papers/bennett73.html); Toffoli universality is classical. The new result is the exact geometric feedback realization and invariant actual-contact boundary in this precise Obelisk model, not invention of these classical gates.
