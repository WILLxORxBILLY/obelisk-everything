# A calculus for the double orthogonal complement

[Calculus.lean](Calculus.lean) · [Limit.lean](Limit.lean) · [Lean output](check.log)

Let S be a family of binary questions on the allowed realizations X. Write S ⊢ b when a finite expression built from the named answers and constants evaluates to b on every allowed realization. This is definability of a question. It does not assert that b is always true.

**For finite S, the following are equivalent.**

1. S ⊢ b.
2. b belongs to [S⟂⟂](../perp/README.md).
3. There is no pair of realizations agreeing on S and differing on b.

The equation S = S⟂⟂ describes a closed family. Completeness of the calculus says instead that the questions expressed by formulas on S are exactly S⟂⟂. This holds even when S omits many expressible questions.

## Where the connective comes from

Use ordinary binary otherness, XOR. Given x,y ∈ {0,1}, compare the mark x with the same mark after applying the conditional sign from [OneLaw.grade](../../one-law/Other.lean#L75). Keep only their otherness.

| x | y | original mark | signed mark | different |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 | 0 |
| 1 | 1 | 1 | −1 | 1 |

Thus [x ≠ (−1)ʸx] = x AND y. No ordering, norm, absolute sign detector or probability law is needed. Joint reversal of both marks preserves the answer. The comparison must retain relative sign. Reading only their magnitudes always returns equality. XOR with the named bit 1 gives negation.

More generally let x select a mark e(x), let y control a reversible action f, and compare the resulting mark with e(x). This implements AND exactly when f fixes e(0) and moves e(1). Injectivity makes e(0), e(1), f(e(1)) pairwise distinct. Three marks suffice by fixing one and exchanging the other two. This minimum applies to this controlled action and comparison scheme. The outputs remain binary. The three marks can be represented by composite records.

Without that operation, every expression in two inputs, constants and XOR has even parity across its four truth-table entries. AND has odd parity. Thus binary disagreement alone cannot supply the full calculus in this language.

## Why the proof works

Build a decision tree on the retained bits. At every leaf all realizations agree on the answer by double orthogonality. An unreachable leaf may receive any bit. Replace each branch with

    no XOR (q AND (yes XOR no)).

The result is a finite expression using only the specified comparisons. Conversely each expression agrees on indistinguishable realizations by induction. The proof establishes existence given the allowed realizations and target. It does not decide equivalence for arbitrary predicates on an unspecified X.

For arbitrary S a question is expressible exactly when some finite list drawn from S determines it. For an infinite binary stream, all coordinate readings together determine whether a 1 ever occurs. No finite expression in those readings can do so. It misses a spike beyond its final inspected coordinate. This limit concerns the finite formula language. An existential quantifier over positions changes the language.

## Physical scope

A calculus evaluates consequences of the inputs it is given. A pair with identical inputs and different required outputs still rules out a formula. The earlier [detector counterexample](../perp/Directions.lean) survives this extension. The operational assumption is access to the comparison between a mark and its conditionally transformed copy.

Run `bash check.sh /absolute/path/to/obelisk-v6` here with the built v6 checkout indicated in the log. The script rebuilds Cohen, Other, Perp, Calculus and Limit in a temporary directory with warnings treated as errors.
