# The cost of identifying an Obelisk state

[Interactive example](index.html) · [Full adaptive proof](Experiments.md) · [Static cost proof](Cost.md) · [Same states, different access](SameState.obl) · [Verification](#verification)

**How many targets must a successful investigation risk losing?** For a fixed menu of the existing total operations, there is a precise answer. Count the independent comparison bits that can matter to a future, then subtract the number that can be read by reversible turns alone. Call the difference **d**. When at least one state can give a positive answer, d is the minimum worst-case number of initially identical targets erased while identifying the original state. One continuing target suffices exactly when d ≤ 1.

This gives a conditional requirement for selection. If the task is to identify the state, there are situations in which a procedure must use a production capable of erasing a candidate. In the worst case it must expose d independent distinctions this way. No schedule, command to start, priority among qualifying actors or way to duplicate an unknown target is inferred.

## A concrete separation

[SameState.obl](SameState.obl) has four ports. The positive edges are a–b, a–c and c–d. Write p, q, r for the comparisons of the unknown input with a, b, c. All eight triples occur. Only p is observed. Compare these two menus on all 16 input profiles.

| Offered calls | Exact F22 record | Classes | Best number of records in one run | Starting targets needed to identify every class |
|---|---|---:|---:|---:|
| Production by b and c | (p,q,r) | 8 | 6 | 2 |
| The same plus turns by b and c | (p,q,r) | 8 | 8 | 1 |

With production alone, apply b twice then c twice. The first pair of calls reports q. A hit flips p and then restores it. A miss gives two zeros. Even when p starts at one, the second answer settles which occurred. A hit restores the entire input, so the next two calls report r. A miss loses r. The record is equivalent to (p,q,q·r). There are three possibilities per value of p. No choice of the first production can do better, because its two missing candidates at fixed p become identical. Restarting from a supplied equal input recovers the other comparison.

With turns, the first application changes p by q and the second restores the input even on a miss. The other pair does the same for r. **The two formulations agree on every pair of inputs about F22 equality. They disagree about whether one actual run can recover it.**

## The formulation

Use the binary comparison of [F2](../active-existence/sources/spec/F2.md) and its [bilinear extension](../active-existence/sources/spec/F8.md). The table is symmetric with silent diagonal. The algebra also handles the vacuous table. Linear combinations are XOR. Ranks below are ranks of the comparison functions ρₐ(x) = B(a,x), so dependent or duplicate names add no spurious dimension. Degenerate coordinate tables are allowed.

Supply fixed reusable turn actors A, production actors G and probe profiles H. Sets may overlap. The target alone changes. With z = B(a,x), the total dictionary operations are

    turn(a,x)       Tₐ(x) = x ⊕ z a
    produce(a,x)    Fₐ(x) = z (x ⊕ a)

Both add the actor on a hit. A turn preserves the target on a miss. A total production returns zero on a miss. Zero stays zero. The [turn](../active-existence/sources/spec/F18.md) is an involution. The production convention is the existing [total dictionary calculation](../access/README.md#1-the-question-and-its-assumptions). A missed call here need not count as a positive occurrence in a [retained trace](../active-existence/sources/spec/F20.md).

The only observed answers are all ρₕ with h in H, initially and after each call. A continuation is any finite word in the given menu, including the empty word. [F21](../active-existence/sources/spec/F21.md) and [F22](../active-existence/sources/spec/F22.md) identify targets with identical answers after every common continuation. This is the comparison made by native compile on a closed case list. Counts, optimal costs and global capacities below concern **all possible starting profiles**. A reachable subset may give different numbers. The equality test itself applies pairwise.

[Formulation F12](../active-existence/sources/spec/F12.md) distinguishes permitted calls, supplied readings, required results and cost. The static encoding problem has access to the original linear readings. The experiment has only its designated probes. Any extra equal starts count as externally supplied resources. These are questions about the same dictionary. No actor, grammar rule, observation bit or forced occurrence was added to it.

## Three ranks replace the search through futures

Use edges B(a,b) = 1 between the named profiles. Start at the stated roots, then visit only the permitted actors in each row. A visited vertex contributes its comparison function. Take the linear span **after** the traversal. Linear dependence is never a license to call an unoffered actor.

| Space | Roots | Actors to traverse | Rank |
|---|---|---|---:|
| C, accessible by turns | H | A | c |
| L, able to light a probe | H | A ∪ G | b |
| M, all potentially relevant readings | H ∪ G | A ∪ G | b + k |

These spaces are nested. Choose basis coordinates (u,v) for M with the first c readings spanning C and the first b, written u, spanning L. The remaining k bits are v. Write d = b + k − c. All assignments to independent rows occur on the full carrier.

**Reduction.** Two targets have identical observable futures if and only if both have u = 0, or they agree on (u,v). Equivalently the exact record is

    R(x) = (u, [u ≠ 0] v).

Here [u ≠ 0] denotes the Boolean indicator in the mathematical formula. In .obl it is computed by a shared OR, using other and change. The zeros in the masked result describe a single class. The original profiles in that class may be nonzero.

### Proof

1. **A positive probe is attainable exactly when u is nonzero.** Start from any positive reading on a path to a probe. If the preceding vertex is already positive, continue there. Otherwise applying the current positive actor flips that preceding reading to one. Repeat toward a probe. Conversely, if every L reading vanishes, any actor that could flip one belongs to L and misses. Calls outside L cannot light it, and erasure leaves it dark. This proves the first equivalence in [Visibility.lean](Visibility.lean), live_iff.

2. **Every production bit can be tested on a live input.** Self-silence gives Fₐ(Fₐ(x)) = B(a,x) x. For a word w and probe h witnessing a one, prefix w with this double production. The answer now equals B(a,x). If two inputs have equal futures, the same original w witnesses a one on both, so their production readings agree. This is an existence proof about common continuations. It asks no observer to know the input.

3. **Every remaining marked comparison follows.** The empty continuation gives H. After any offered turn, equal futures stay equal and liveness persists because the turn can be undone. The identity

       ρᵣ(Tₐ x) ⊕ ρᵣ(x) = B(r,a) ρₐ(x)

   propagates agreement from a known row r to an adjacent turn actor a. Every production actor was already covered in step 2. Induction along the marked paths proves necessity.

4. **Nothing else is needed.** For a marked row, a turn can change it only via another marked reading. A production's own bit is marked, so matching targets both disappear or both receive the same addition. Thus agreement on M survives every common step. All targets dark on L have the all-zero future. Together these prove the equivalence, formalized as Visibility.reduction.

5. **Reversible access is exact.** Probe readings pulled back through turn words span C. Their span contains H and is closed under every offered turn. The identity above propagates it along every turn edge. Conversely the span of the visited rows is turn-stable by the same identity. A basis can be measured on one target by applying each word, reading its probe and reversing the word. With roots H ∪ G the identical argument gives M, since every production actor is a root. This observation supplies actual tests for the rank difference d.

The proof combines the earlier [production](../access/Visible.lean) and [turn](../accessibility/AccessibleFutures.lean) studies. [compile_state.py](compile_state.py) constructs coordinates and distinguishing tests by visiting rows and eliminating linearly dependent ones. It enumerates neither the carrier nor the continuation language.

## What is forced

If two inputs agree on L and some common word ultimately separates them, that word must contain a production outside the lit vertices that hits one and misses the other. Until the first unequal production response, turns preserve agreement on L and equal production responses do likewise. A miss on the ultimately positive side is impossible. The other side becomes zero forever. [FirstLoss.lean](FirstLoss.lean) proves this, including the factorization of the separating word. A unique available production outside L therefore becomes compulsory for that task.

More generally, when b > 0, [the experiment theorem](Experiments.md) gives exact worst-case requirements for complete identification.

* At least d independent production tests are necessary along each successful identification path with a fixed nonzero C reading vector. On some input at least d distinct supplied targets must be erased. Both bounds on worst-case erasures and required starting targets are attainable.
* One continuing target suffices if and only if d ≤ 1. Counting the original, the minimum number of identical supplied starts is max(1,d).
* For r ≥ 1 starts, put P(j,r) = Σᵢ₌₀…min(j,r) binomial(j,i). The largest number of different complete observation records on the full carrier is

      2^c P(d,r) − P(k, max(0, r − (b−c))) + 1.

* On a specified nonzero u, the 2^k possible F22 classes give at most P(k,r) records. This is attainable. With one continuing target that is k+1, however long the experiment runs.

[experiment.py](experiment.py) constructs the tests using just the original labels and decisions from probe answers. It does not assume a hit indicator is returned. If no probe can ever light, there is one class and no action or erasure is required.

## State count and static cost

There are N = 1 + (2^b − 1) 2^k classes. When N > 1, divide N−1 by two repeatedly until it is odd. The number of divisions is k and the odd remainder is 2^b − 1. For instance, 11 is impossible because the odd remainder is 5. Every b ≥ 1 and k ≥ 0 can occur. Choose b+k independent mutually silent ports, each with its own dual port in the dictionary. Supply the first b as probes and the others as productions, with no dual offered as an actor. If b = 0, N = 1 and N cannot determine k.

The minimum width of an exact binary record for N > 1 is b+k. The minimum number of paid [F11](sources/F11.md) change nodes for **any exact encoding** is zero if k = 0 or b = 0, and b+k−1 otherwise. See the [lower bound, construction and scope](Cost.md). In particular, when b,k > 0, the exact gate cost plus one equals the reversible rank plus the minimum worst-case erasures.

The count determines the gate cost and the capacity at fixed live u. The reversible rank c supplies the additional information needed across the whole carrier. The eight-state example above shows why this qualification matters.

## What stays open

The [decision ledger](../active-existence/sources/PREMISE-LEDGER.md) and F12 specify which distinctions are required for a given task. The results here derive necessities **inside a successful identification**. They leave open why any expression should have to identify its own state, why a particular menu must be available, and why another call must occur. No theorem here equates a supplied family of fresh starts with a capability of a lone active expression. The proofs do not cover dynamically generated menus, positive-only accumulation, arbitrary nonlinear probes or a view that includes the full internal target.

## Verification

[Commands and exits](evidence/commands.log) · [Replay log](evidence/verification.log) · [Source and certificate hashes](evidence/results.json) · [Manifest](MANIFEST.sha256)

| Native program | Passed judgments | Evaluator output | Generated source checked by Lean |
|---|---:|---|---|
| [IslandsMix](IslandsMix.obl) | 15 | [JSON](evidence/IslandsMix.json) | [Lean](evidence/IslandsMix.lean) |
| [OneCopy](OneCopy.obl) | 11 | [JSON](evidence/OneCopy.json) | [Lean](evidence/OneCopy.lean) |
| [SameState](SameState.obl) | 11 | [JSON](evidence/SameState.json) | [Lean](evidence/SameState.lean) |

All 37 judgments passed and 37 individually reversed controls failed at exactly their own positions. The isolated evaluator uses the collection's obelisk-core stand-in. All three raw certify calls exited 2 on the missing StandardComplexity module. [verify.py](verify.py) removes exactly its unused import from the emitted files and checks the results in Lean 4.36.0. Both sources and the original errors are in evidence. No theorem text was changed.

Lean reported dependencies for 64 generated declarations and 63 supplemental theorems, with no proof placeholders or added axioms. The supplemental proof covers the mixed equality reduction, necessary loss for a separating word, the abstract circuit lower and upper bounds, the affine branching bound, the exceptional-subspace recurrence and selected native instances. The basis reductions, application of those recurrences to arbitrary experiments, and construction attaining the full capacity are mathematical proofs in the linked notes. There is no claim of an end-to-end Lean proof of the global formula.

* [Partition audit](audit.py) and [results](evidence/audit.json) compare with explicit state refinement on 84,750 systems and 2,682,456 input signatures through four actors. The separate probe and all independent initial bits in this audit are specified directly.
* [Compiler audit](check_compiler.py) and [results](evidence/compiler.json) check 4,232 exhaustive small systems and 1,500 seeded samples on actual profile spaces, including multiple probes and dependent readings. They check 12,335 fibres with an initially positive probe and 1,542 restoring programs.
* [One-run search](run_audit.py) and [results](evidence/run_audit.json) exhaust the finite survivor graphs for one, two and three hidden planes, giving 3, 5 and 7 records on 4, 16 and 64 alternatives.
* [Adaptive experiment audit](check_experiment.py) and [results](evidence/experiment.json) execute the proposed policy for 125,360 inputs across 6,487 budget checks in 5,336 systems. The checks include equivalent-input agreement, attained scores and worst-case erasures for full recovery. This tests attainability. The bound on all policies comes from the proof.
* [Browser tests](test_page.py) and [results](evidence/page.log) check all ordered profile pairs under the four menus at widths 360 and 1120, shortest words, tape multiplicities, the two capacity columns and controls.

### Replay

This local supplement is under new/visibility in WILLxORxBILLY/obelisk-everything at research commit a633699f71fa0ee615bd8b0d62ae6daad56552aa, based on 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. It builds on the preceding local studies. The archive retains the 780 files from Obelisk-Accessibility.zip unchanged. That ZIP has SHA-256 4bbe65944600ee579a549512c1689b943e70ad3640dddf000560dfd5995b1fdf.

The copy of F11 here is from 1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md at the research commit, last change 0b49eb63260b413613f7b46c55c70ae35fd457d9, Git blob 4ed0838560b0cbbf335cad2f0320a1cc0f27ef6b. Its SHA-256 is 3d68d4c61b6f2b211082a6af404a409f05c8811e14c114bac323628635714409. The [earlier source receipts](../active-existence/sources/receipts.json) cover the preceding specification copies.

Follow the [earlier replay](../accessibility/README.md#replay) through the accessibility study. Use the actual prior build directories if they differ from the paths below. The new build directory must be fresh. Use Python 3.12, Lean 4.36.0 on PATH, and Playwright with Chromium for the browser check. From visibility/ run

```sh
set -eo pipefail
sha256sum -c MANIFEST.sha256
base=/workspace/scratch/obelisk
python -B verify.py "$base/boundary/replay" "$base/visibility/fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified" "$base/five/final" "$base/accessibility/checked"
diff evidence/results.json "$base/visibility/fresh/evidence/results.json"
tmp=$(mktemp -d)
cp audit.py run_audit.py "$tmp/"
python -B "$tmp/audit.py"
python -B "$tmp/run_audit.py"
diff evidence/audit.json "$tmp/evidence/audit.json"
diff evidence/run_audit.json "$tmp/evidence/run_audit.json"
python -B check_compiler.py | diff - evidence/compiler.json
python -B check_experiment.py | diff - evidence/experiment.json
python -B test_page.py | diff - evidence/page.log
```
