# 01 · Remove both laws and reopen every history

## 1. What is forced

[Algorithm §4.1 steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5916a44cee81ec9ebc35de7abfbc3126b5c01e90/algorithm-20261223/ALGORITHM.md#L1283-L1329) · [Original F12, F18, F20–22](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) · [Origin 63](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d633ebf511e558ceb3456b98b2a187777e59236d/new/relational-origin/REPORT-63.md) · [Origin 74](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d633ebf511e558ceb3456b98b2a187777e59236d/new/relational-origin/REPORT-74.md)

**There is an exact converse from a single actual grade to compulsory prior acts.** Use the [original form](../Atlas/src/contract.json), start 128 and original actors A,B,C,D,E = 36,96,67,99,100. Reopen all words including the empty word. Drop W, joint updates, energy, the entire gate, the nine-step grammar, quotas, goal, ordering and timing. A hit means an actual grade-changing turn, including E whenever hot. A stationary issuance is a different question.

For every endpoint x of any finite history under those five turns, define u as the four comparisons of x against E XOR i for i=A through D. The start u is 5, with A low. On this orbit the five-bit vector of odd hit counts, low bit A, is exactly

    odd(x) = (u XOR 5) XOR (31 if Q(u)=0 else 0)
    Q(u)   = sum of bits XOR sum of unordered pair products, over F₂.

Each one **forces** the corresponding actor to have changed the grade at least once. The zeros can **all** be avoided simultaneously. The minimum number of changes equals the weight of this mask. There is no length limit, no timing assumption, no second register and no assumed path of least cost.

| Actual grade | Mandatory changes on every path | Shortest witness |
|---|---|---|
| 128 | none | empty |
| 192 | A, E | AE |
| 131 | A, C, E | AEC |
| 228 | A, B, C, D | ABCD |
| 227 | A, B, C, E | ABCE |
| 224 | A, C, D, E | ADCE |

**Proof.** The paid comparison matrix squares to identity. Its dual anchors are E XOR i. A paid hit flips exactly its coefficient, E flips all four. The polar of Q is this matrix. Thus paid turns preserve Q and a productive E toggles it. The formula follows by induction. [Lean](Bare.lean) checks every reduced step and inducts over arbitrary paths. [Native turns](data/Bare.obl) evaluate 15 representative words and all 75 one-letter extensions against the original eight-coordinate form. The [search](bare.py) first saturates the joint graph of grade and odd counts, without assuming uniqueness. Only 15 distinct pairs survive. Deleting each letter in turn gives the same mandatory sets. [Shortest witnesses and deletion closures](data/orbit.json) give simultaneous attainability. Inserting a productive double at a reachable site and undoing the access path shows that optional actors can also occur.

## 2. What is supplied

F12 cases are possible continuations of the same prepared state. S includes the full present grade and can include the entire hypothetical response function to every future query. T asks whether anything will actually be issued. All named turns are permitted. No law asserts that any is selected. The interpreter [constructs tables](../Atlas/src/engine/w/fundamental/rust/src/engine.rs#L710-L788) and [evaluates a turn](../Atlas/src/engine/w/fundamental/rust/src/engine.rs#L1341-L1352). Running the interpreter already presupposes an invocation.

**Stopped extension theorem.** Take a model of the original record and every one of its denoted operations. Leave every hypothetical word, view, transition, recursive continuation query and all their equalities intact. Choose the distinguished realized suffix to be empty. Alternatively choose A from 128, then stop. The primitive reducts are identical. The realized changes differ. Thus no function of that entire reduct forces a first change. At any proper prefix the same argument applies. If an observer includes the answer in its input, or requires progress as a condition of being a realization, this pair has been excluded by hand. This addresses the strong reading of [F22 O22.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md#L15-L17).

[Stop.obl](data/Stop.obl) tests 105 concrete extensions. Even a second endpoint can miss a productive round trip AA. [Erased.obl](data/Erased.obl) compares all eight readings for ABCD versus ABCDE. Both have grade 228. The E in the old task was stationary. The present theorem does **not** certify it.

The retrospective conclusion needs an authentic endpoint, known preparation and the five-actor alphabet. Drop the alphabet restriction and every different nonzero endpoint can be attained without any of the five actors. Pick z comparing positively with both endpoints x,y, then use x XOR z and z XOR y. There are 64 choices of z by nondegeneracy, at most ten forbidden. [254 explicit bypasses](data/orbit.json). No physical provenance follows from a grade in isolation.

## 3. Minimum repair

There are 15 distinct masks, so at least four fixed binary readings are needed for the whole answer. [Core](data/odd.core.json) finds four original probes. From the four dual reads, two changes suffice to recover all five bits using the [two-product factorization](../boundary/SHADOW.md). [Price.obl](data/Price.obl) rejects one product for E alone. On 15 nonzero inputs a different extension to zero would have degree four. The original quadratic has polar rank four, above the two available with one product.

## 4. Next irreducible reduction

Replace the original linear dependence A XOR B XOR C XOR D XOR E = 0 by an arbitrary complete family. Determine exactly when parity, compulsory occurrence and the minimum hit count survive the loss of the hidden coordinate. Then test whether the original stationary E can ever be retained with only one live grade while preserving logical observations.
