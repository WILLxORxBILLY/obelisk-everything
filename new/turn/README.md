# When does the geometry force the turn?

[Interactive comparison](index.html) · [Derive it in .obl](Derived.obl) · [Selector theorem](Actor.lean) · [Classification](Classification.lean) · [Verification](#verification)

**A fixed actor and target admit exactly one nonidentity update preserving every comparison in the binary profile fragment. It is the turn.** With general access to other profiles the answer changes. Even when every changed target must be reachable in one positive move, the geometry allows a three-cycle. None of these conditions invokes a program.

## What is being preserved?

In the [F2](../active-existence/sources/spec/F2.md), [F4](../active-existence/sources/spec/F4.md) and [F8](../active-existence/sources/spec/F8.md) model write x+y for XOR and B for the symmetric bilinear comparison with silent diagonal. Work on all generated binary profiles. Equality of meanings means identical comparison rows. The Lean proofs work with finite input tables, including degenerate ones. Conclusions about meanings apply after identifying coordinates with identical rows. They need no choice of extra profiles to make a table nondegenerate.

| Question about U | Mathematical test | Consequence |
|---|---|---|
| Can the input be recovered from the output? | Equal output rows imply equal input rows | [F15](../active-existence/sources/spec/F15.md) permits reversible relabelings that change the comparison table. |
| Are all readings preserved against probes kept in place? | B(r,Ux) = B(r,x) for every r,x | U is the identity on comparison profiles. |
| Does the entire geometry move together? | B(Ux,Uy) = B(x,y) for every x,y | U is an invertible linear isometry on the comparison quotient. |

For example, x ↦ x+a undoes itself. With B(a,b)=1, the original zero and b compare silently, but their images a and b+a compare positively. A turn preserves every jointly transformed pair, while a frozen probe r detects a difference precisely when B(a,x)B(r,a)=1. [PlaneMap.obl](PlaneMap.obl) checks all three distinctions.

For joint preservation, comparing images against each other reflects every distinction between inputs. On a finite table every row then has a preimage. One proof follows the orbit of a supposedly missed row. Any repetition could be pulled back until the initial row has a predecessor. Hence agreement against all transformed probes implies row equality. Bilinearity gives B(Uz,U(x+y)) = B(Uz,Ux+Uy) for every z, so U is additive on rows. These are the [Geometry.lean](Geometry.lean) results. In particular inverse existence and [neutrality](sources/F6.md) follow without assuming either one.

## 1. Derive the turn in the executable profile language

Fix a visible actor a, meaning B(a,b)=1 for some b. Vary the target x. Study all finite expressions whose profile leaves are those two arguments and whose profile constructors are `other`, `produce` and optionally `turn`, including arbitrary nesting and repeated use. This is an explicit fragment. It supplies no third named profile. The dictionary also has other types. In particular [F9](../active-existence/sources/spec/F9.md) `change` acts on readings or formulas, and tuple, signed-word, history and machine judgments have their own interfaces. There is no implicit conversion of arbitrary results of those types into fresh profile directions here.

Write d = B(a,x). Every term reduces to

    Uₐ(x) = α(d)a + β(d)x.

This follows by induction. The two leaves have coefficient pairs (1,0) and (0,1). XOR adds pairs. Comparing two subterms (i,j) and (k,l) gives d(il+jk). Therefore both the production gate and the turn gate depend only on d. This normal form follows from the syntax. The proof assumes no general principle that all possible Obelisk laws must be local.

There are 4 choices for the coefficient pair on each of the two values of d, thus 16 behaviors. Every table is realizable with just `other` and `produce`. With Fᵣ(x) = B(r,x)(r+x), bilinearity and self-silence imply

    Fᵣ(Fᵣ(x)) = B(r,x)x.

This supplies the masked leaves d·a and d·x. XOR with the original leaves supplies their complements. Testing 0,a,b,a+b distinguishes the tables. [Grammar.normal, complete and distinct](Grammar.lean) establish these claims for arbitrary finite binary comparison tables with a visible actor.

To preserve recoverability, β must be 1 on each side. Otherwise x and x+a collapse together there. They were distinguishable by b. The four remaining maps are all involutions, since adding a leaves d unchanged.

| α(0) | α(1) | Result | Recovers input | Preserves full B |
|---:|---:|---|---|---|
| 0 | 0 | x | Yes | Yes |
| 0 | 1 | x + da | Yes | Yes |
| 1 | 0 | x + (1+d)a | Yes | No |
| 1 | 1 | x + a | Yes | No |

The last two send zero to a. Their failure already shows on the pair 0,b. Thus every comparison survives precisely for identity and the turn. Once a genuine change is given, the turn is forced. The same syntax has the same coefficient table across actors.

In particular, the turn can be built **without using turn as a constructor**. The concrete line for the target b is

```text
mb = other(b,produce(b,produce(b,a)))
```

The inner two calls produce d·a. The outer XOR adds this to the retained original b. [Derived.obl](Derived.obl) constructs the map on all 16 inputs of two independent planes and checks all 256 ordered comparisons. [LinksTurn.code and derived](LinksTurn.lean) identify the actual emitted case list with the expression and prove equality to the native turn. The construction reuses its named input. A sequence of productions on a single overwriting target that has lost the original is a different experiment, analyzed in the [previous study](../access/README.md). Nor is this a derivation using XOR alone. It uses the existing gated product.

## 2. When no restriction on syntax is needed

Suppose we already know what a positive interaction by a produces for **every** target with B(a,x)=1. The prescribed output is x+a. Even a completely arbitrary update satisfying that prescription has only one extension preserving the full table. Each silent z is a sum of two positive probes b and b+z. The positive outputs permute the positive half. The comparisons with those outputs therefore determine the entire output row, even for a silent target. The unique extension is the turn.

[Extension.completion](Extension.lean) needs just the comparisons involving at least one such positive input. [Extension.test_iff](Extension.lean) proves the exact version for an arbitrary set R of tested inputs. Agreement with the turn on R determines the whole isometry iff every active direction compares positively with some member of R. In the comparison quotient this says the tests span the space. For necessity, if c is active and silent against all tests, first turning by c and then by a gives a different isometry agreeing on every test.

A concrete warning comes from [ExtraPlane.obl](ExtraPlane.obl). Use positive pairs (a,b) and (c,d) with silent cross-pairings. The map H = T_c after T_a fixes a, sends b to a+b and agrees with T_a on the entire original plane. Yet H(d)=c+d. It preserves every comparison. Moreover H(b+d)=a+b+c+d is a genuine change silent against its old target. The original formation alone does not determine such an unrestricted extension.

## 3. If the actor itself can be selected

Suppose each target may stay unchanged or be sent to the result of one positive encounter with some available actor. This tests a specified operational possibility, without assuming any obligation to act. There is an exact reformulation with no actor or scheduler in the condition.

    x changes to y in one positive encounter
    iff B(x,y)=1 and the actor has the row of x+y.

Indeed y=x+r on a positive hit. Conversely r=x+y hits x and produces y. Thus the resulting map must satisfy B(x,Ux)=1 whenever Ux differs from x, if only such moves are used. Define the displacement d(x)=x+Ux. The unique actor of any changed target is its displacement. On fixed targets, the output alone does not distinguish doing nothing from a silent turn.

### Classification with all actors available

Assume joint geometry preservation. Set q(x)=B(x,Ux). Linearity and preservation imply

    B(d(x),d(y)) = q(x+y) + q(x) + q(y).

Under the one-positive-move condition, q(x) is 1 exactly when d(x) is nonzero as a comparison row. Thus any two distinct nonzero displacements compare positively. The displacement image is linear. It has dimension at most two. Otherwise three independent displacements u,v,w would give B(u+v,w)=1+1=0 although u+v and w are distinct and nonzero.

| Displacement dimension | Possible update | Moved fraction | Order |
|---:|---|---:|---:|
| 0 | Identity | 0 | 1 |
| 1 | A single turn by the nonzero displacement | 1/2 | 2 |
| 2 | Either orientation of a three-cycle on a positive plane, fixing its orthogonal complement | 3/4 | 3 |

The fixed space is exactly the orthogonal complement of the displacement image. Indeed B(d(x),z)=B(Ux,d(z)) and U is onto. With two independent displacements u,v their pairing is 1. Their plane is nondegenerate, and the restriction of U permutes its three nonzero members with none fixed. The two orders are T_v after T_u and T_u after T_v. [Classification.classify](Classification.lean) proves the alternatives directly using rows. [Selection.menu](Selection.lean) checks necessity and sufficiency against arbitrary offered actors.

For a menu with k distinct active actor profiles and t complete positive triangles {u,v,u+v}, the number of different feasible geometry-preserving output maps is

    1 + k + 2t.

This counts maps. Many programs can have the same map. Each turn needs its own actor. Each oriented cycle needs all three actor profiles as possible one-step displacements. The menu count permits unchanged outputs. It does not add a new idle symbol to the language.

### Why the third case matters

In [Cycles.obl](Cycles.obl), p=a+b and C(x)=turn(b,turn(a,x)). On the original plane,

| Input | Result C(x) | Unique actor for the same result in one positive move |
|---|---|---|
| a | p | b |
| b | a | p |
| p | b | a |

This is a permutation a → p → b → a. The opposite orientation also works. Both preserve the full table. The source checks their two orders, compares them on every active input, and realizes the same outputs with a selected actor and one positive production. A word of two fixed turns and a single turn by a target-dependent actor can have identical outputs and different histories.

[Consequences.lean](Consequences.lean) also shows that a nontrivial self-inverse update with the one-positive-move condition must be a single turn. Invertibility alone permits the order-three cycles. Requiring every active target to change positively would leave just the two orientations on one plane. In higher comparison rank even a cycle fixes active targets outside its plane. No universal duty to move is assumed here.

## 4. What can one witnessed interaction settle?

Take B(a,b)=1 and p=a+b. Suppose a common update U preserves B, fixes the actor a, sends b to p and every changed target has a positive comparison with its result. Then **U = Tₐ on the whole geometry**, even if the updating actor was allowed to vary by target.

The observed displacement of b is a. Because a is fixed, every displacement is silent against a. By the preceding proof two different nonzero displacements would need to compare positively. Thus a is the only possible nonzero displacement. A target x changes exactly when B(a,x)=1. [Extension.one_event](Extension.lean) checks this argument without assuming a particular selection formula.

The conditional matters. The original positive comparison does not by itself specify a single update on every counterfactual target. Nor does seeing p tell which parent stayed in the actor role. Both Tₐ(b) and Tᵦ(a) give p. The maps Tₐ and Tᵦ disagree and both preserve every joint comparison.

In the existing two-input grammar, the actor may itself be computed by a nested expression s(a,x). [Actor.actor_choice](Actor.lean) proves a sharper conclusion. If x ↦ T_{s(a,x)}(x) preserves B everywhere for one visible a and makes one positive move, then for every positive input pair, that same expression must select the supplied actor. On a silent input it must remain silent against x. The selected output map is the turn. Silent actors that have the same effect need not have the same name.

If the only supplied profile is x, there is no positive actor obtainable in that grammar. All terms using x in both slots compare silently to x. Even for an arbitrary selector there is a separate obstruction **if** it must respect all geometry symmetries fixing x. The symmetry Tₓ fixes x, preserves B, and moves every actor positive to x. Such a selector cannot distinguish a positive actor from its partner. This last symmetry requirement is explicitly conditional. The [premise ledger](../active-existence/sources/PREMISE-LEDGER.md#L28) does not adopt a general no-priority premise.

## 5. What does this prove about execution?

Every finite word of turns, including the empty word, preserves the entire jointly transformed table. The turn twice restores each input. From any given prefix, even after an actual positive formation, ending there and appending two turns can have the same endpoint profile and all the same future profile readings. If the fixed actor is positive to that target, both turns in this round trip are positive. [Consequences.every_word and cancellation](Consequences.lean) check these statements.

The [F20](../active-existence/sources/spec/F20.md) trace still distinguishes an enacted pair of turns from no added action. A [retained construction](../active-existence/sources/WhatIsCounted.lean) or an [F22](../active-existence/sources/spec/F22.md) view observing exact permissions might also distinguish them. We have not identified those records with a bare comparison profile.

If the target is required to reach a *different* specified profile via one positive move, the two endpoints determine the only possible actor. If the entire geometry must be preserved, one positive decision constrains the decisions on other possible inputs, as proved above. These claims impose no requirement to visit those inputs. Fixing an update function does not specify a future event, its time, which eligible pair to visit first, or how many times to invoke it. [F12](../active-existence/sources/spec/F12.md), [F18](../active-existence/sources/spec/F18.md), [D6](../active-existence/sources/spec/D6.md) and [D7](../active-existence/sources/spec/D7.md) keep those roles separate.

## 6. What was already known?

The earlier collection contains several results with different hypotheses. The study preserves their [source and commit receipts](sources/receipts.json).

* [Boundary.rigidity](sources/Boundary.lean) starts from x or x+a with a freely varying decision. [UpdateForm.identity_or_turn](sources/UpdateForm.lean) and [PairLaw.turn_from_grammar](sources/PairLaw.lean) treat coefficient laws and the requirements of recoverability and zero preservation. PairLaw's positive-witness result says one fixed pair-only Boolean law accepting a positive input accepts every positive input. Using such a law and actually invoking it on all pairs are additional questions.
* [Classify.turn_classification](sources/Classify.lean) assumes no new witness and survival of positive comparisons. [NaturalTurn.classification](sources/Rigidity.lean) uses symmetry under every involutive isometry fixing the actor. [The selection argument](sources/Selection.lean) tests whether symmetries can single out an actor.
* Here the binary expression normal form is derived for the profile constructors themselves. The positive-side extension and one-event tests apply to arbitrary updates under their stated hypotheses. The three-case classification and menu equivalence distinguish variation of the selected actor from a fixed actor. These proofs use the existing profile functions imported from the pinned native certificate environment.

## Verification

| Native program | Judgments | Main check |
|---|---:|---|
| [Derived.obl](Derived.obl) | 28 | Build the turn without calling turn, check every ordered pairing and the alternate switch |
| [PlaneMap.obl](PlaneMap.obl) | 23 | Compare translation, fixed probes, turn and gated production |
| [ExtraPlane.obl](ExtraPlane.obl) | 26 | Global isometry indistinguishable on the first plane, with a silent move elsewhere |
| [Cycles.obl](Cycles.obl) | 26 | Both three-cycle orientations, their inverses, and one positive selected actor per active input |

[Verifier](verify.py) · [Commands and exit codes](evidence/commands.log) · [Hashes and results](evidence/results.json) · [Complete run](evidence/verification.log) · [Native-to-Lean links](LinksTurn.lean)

All 103 native judgments passed. Reversing each verdict individually failed at exactly that index. All 75 previous access judgments matched. The isolated language build uses the repository stand-in for the unavailable original obelisk-core. All four raw certify commands returned 2 for the unavailable StandardComplexity module. Lean 4.36.0 checked each generated certificate after removing only that unused import. Both versions and the logs are retained in evidence. The four legacy core proofs Boundary, PairLaw, Rigidity and UpdateForm were checked unchanged on Lean 4.15.0. The Mathlib sources Classify and Selection are included for comparison and were not recompiled. The 13 legacy, 178 certificate and 64 supplementary dependency reports contained no sorryAx and used only subsets of propext, Quot.sound and Classical.choice. This verifies the stated proofs and programs, without certifying the entire compiler.

The [independent Python census](audit.py) enumerates possible images of the basis and tests all ordered table entries for each reconstructed map. The [counts](evidence/audit.json) for two independent planes are below. All 32,776 active-actor menus at ranks two and four matched the formula. The [offline page checks](evidence/page.log) exercised six transformations and inspected every pair on mobile and desktop layouts.

| Condition in rank four | Maps preserving B |
|---|---:|
| No other restriction | 720 |
| Fix a | 48 |
| Send b to a+b | 48 |
| Both previous conditions | 6 |
| Both and every changed target moves positively | 1 |
| Agree with the positive product wherever a hits | 1 |
| Fix every target silent against a | 2 |
| Every changed target moves positively, with no fixed actor specified | 56 = 1 + 15 + 40 |

The ZIP carries the unmodified earlier access, formation, active-existence and shared-boundary packages, with their manifests and the [47 pinned build inputs](../shared-boundary/inputs.sha256). The source base is 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. New lineage references use a633699f71fa0ee615bd8b0d62ae6daad56552aa. The retained-history context is documented in the [earlier receipts](../active-existence/sources/receipts.json).

### Replay

Use Python 3.12, Rust and Cargo 1.90.0 with locked crates available, Lean 4.36.0 on PATH and the second Lean 4.15.0 binary shown below. From the unpacked turn directory use fresh output paths consistently. The first four builds can be reused when those exact outputs already exist. The last command needs Playwright and Chromium. The verification, census and offline tests completed with exit 0.

```sh
sha256sum -c MANIFEST.sha256
(cd ../shared-boundary && python verify.py /workspace/scratch/obelisk/boundary/replay)
(cd ../active-existence && python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/active-existence/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean)
(cd ../formation && python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/formation/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean /workspace/scratch/obelisk/active-existence/release)
(cd ../access && python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/access/release /workspace/scratch/obelisk/formation/release /workspace/scratch/obelisk/active-existence/release)
python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/turn/verified /workspace/scratch/obelisk/access/release /workspace/scratch/obelisk/formation/release /workspace/scratch/obelisk/active-existence/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean
python -B audit.py
python -B test_page.py
```
