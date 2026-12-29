# Can an expression force its missing operation into existence?

**A required operation can be uniquely determined, expressible by a native turn, and still unreachable by any actual history.** The [seven-state example](Witness.md) keeps changing visibly forever, protects the relevant experiment, and defeats even an adaptive attempt to learn the missing bit while restoring the starting row.

[Native turn](Missing.obl) · [Lean impossibility proof](Barrier.lean) · [Checks](Witness.py) · [Output](replay.log) · [Log](../LOG.md)

**[A positive construction](Profile.md)** The entire minimum extension can be programmed on the old response coordinates. Even the new states need no new suffix columns to distinguish them. [Lean square identity](Square.lean) · [Native program](Program.obl).

**[Can positive interactions generate the missing actor?](Actors.md)** A turn and a shift suffice in the seven-state example. In a larger family even unrestricted repetitions and products require exactly k extra admissions of XOR results as actors. [Lean](Grades.lean) · [Checks](Actors.py).

**[When the effect itself becomes inevitable](Local.md)** A single positive pair with the prescribed difference is equivalent to a uniform preparation and local implementation by old words. Conditional on indefinite genuine change, the effect can even become unavoidable. Two systems of minimum size have identical named comparison tables and opposite outcomes. [Lean proof](Local.lean) · [Checks](Local.py).

## What is being tested

Take the actual histories of a finite expression. With the [reciprocal comparison](../invariant/Reciprocal.md) their distinct future rows form a monoid S. The identity 1 is the empty history, λ the display, Qₓ(t)=λ(xt), and a product means taking one history after another. Assume silent self-comparison and a positive answer. We do not assume a word for every formal sum.

[The earlier theorem](../sparse/Boundary.md) determines particular multiplicative bits χ needed to test reachability by the original reversible operations. Each required bit has just one possible implementing row Q₁+χ. It would change Qₓ to Qₓ+χ(x)χ and undo itself on repetition. The question here is what actually supplies that row.

The source explicitly asks the strong question in [F22, O22.1](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md). [F4](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md) recursively generates queries. [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) compares those queries. [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) specifies a reversible profile transformation and explicitly leaves occurrence open. [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) and [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) start with admitted actions. These are materially different domains in the example.

## An obstruction for global execution

Any procedure whose state-changing steps are admitted words ends, on each terminating branch, at the result of appending one word. This follows by concatenating exactly the actions taken on that branch. It applies even to controllers that can remember prior answers, compute arbitrarily complicated queries, choose commands conditionally or expand programs into subprograms. In particular on the input 1 every possible endpoint belongs to S. Conversely every element of S has an implementing word.

Thus an operation of the indicated form can be implemented globally by these means **iff Q₁+χ already occurs**. For sufficiency, if s has this row, cyclicity gives

    Qₓₛ(t) = Qₛ(tx) = λ(tx)+χ(t)χ(x).

For necessity, even the single input 1 requires precisely the missing row. This also excludes convergence to it in the finite system. If an implementation may change the state domain or create new elementary commands, its ability to do so is part of the question and must be derived separately.

The seven-state example gives a stronger obstruction. Even the **answer** cannot be extracted with exact restoration from one unknown state using the original display and actions. This avoids reasoning solely from the definition of an absent command. In that example χ=Qₜ+Qₑ, so the native expression `turn(other(t,e),a)` with a representing 1 computes the missing profile. The [native table](Missing.obl) checks both that expression and its exclusion from the actual rows.

## Replay

From this directory run `sh replay.sh` with Lean 4.36.0, Python 3.12 and B built per [the original replay](../REPLAY.md). The evaluator uses the consolidated stand-in for the unavailable original v8 dependency. Every native verdict is reversed individually and required to fail alone. [Recorded output](replay.log) includes Lean dependencies.

[Barrier.lean](Barrier.lean) proves an invariant for arbitrary finite decision trees and the seven-state impossibility, missing row and visible alternation. Any deterministic, always-terminating procedure on the finite promised inputs can be unrolled to such a tree, cutting off unused branches. [Witness.py](Witness.py) reconstructs both multiplication tables and the native comparison matrix. The minimum-size argument is a written proof.

[Square.lean](Square.lean) proves the square identity and preservation of multiplicative bits on arbitrary words. [Profile.py](Profile.py) checks the program arrays, exhausts all nonconstant multiplicative bits jointly on 8,000 indexed quotient tables from [the previous enumeration](../sparse/Verify.py), then explicitly tries two larger examples. It checks the closure of the original response coordinates under the shifts and added toggles. The program synthesis and sharp cost argument are written proofs.

[Grades.lean](Grades.lean) checks the support bound for any finite derivation under the stated generation rules. [Local.lean](Local.lean) checks the forced and avoiding trajectories on the same named comparison table. [Local.py](Local.py) tests the uniform preparation and cycle criteria on the earlier finite families after eliminating duplicate indexed tables. Counts of tests concern these tables, without any assumption about a distribution. The exact turn orbit, least-size proofs, general local criterion and realization of the support bound are written proofs.
