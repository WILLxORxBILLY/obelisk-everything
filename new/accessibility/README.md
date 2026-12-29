# Which expressions can act?

**Accessibility partly emerges.** Given starting items, the comparison geometry fixes exactly which profiles can be reached by positive productions. It also determines which changes can be reproduced with the starting turns and which contacts every explanation of a particular changed reading must contain. A trace must still supply evidence of what has actually been produced. A rule admitting an operation, an obligation to act and a choice of the next operation are different claims.

[Interactive examples](index.html) · [Consequences for the preceding study](#4-the-three-contacts-survive-inside-the-composite) · [Verification and replay](#verification)

## 1. Start with what is given

[F1](../active-existence/sources/spec/F1.md) calls U the collection of available items. This is the first input to the question. [F2](../active-existence/sources/spec/F2.md) makes comparison reciprocal and self-silent, with a positive witness. The [decision ledger](../active-existence/sources/PREMISE-LEDGER.md) gives that witness the force of a performed comparison. Reading I gives a performed construction its own item even when its meaning is old. Neither premise says every conceivable interaction has happened.

Use S for the starting profiles in a calculation. One can take every original port. In tests with a smaller set the restriction is stated explicitly. We distinguish the following questions.

| Meaning of access | Test | Where the information comes from |
|---|---|---|
| Can I form the comparison question? | A finite expression built by other from the supplied probes | [F4](../active-existence/sources/spec/F4.md) and [F8](../active-existence/sources/spec/F8.md) |
| Can I reproduce the answer? | One sequence of starting turns sends every y to a result whose comparison with the original y answers that question | Archived [TraceReading](../active-existence/sources/TraceReading.lean), with this particular observation |
| Can I reproduce the actor? | One fixed sequence of starting turns has exactly the same output as its turn on **every** target | The archived definition TraceReading.Avail |
| Can I build the profile through positive contacts? | Every internal production in its finite construction compares positively | A check on candidate derivations in this study |
| Is the item present now? | It is a starting name or its producing act is in the supplied history | The existing [retained-item model](../active-existence/sources/WhatIsCounted.lean) |
| Is this action admitted now? | It satisfies the formulation's permission test | [F12](../active-existence/sources/spec/F12.md) |
| Is it performed next? | The ordered trace records it, or a selection mechanism determines it | [D6](../active-existence/sources/spec/D6.md) and [F20](../active-existence/sources/spec/F20.md) |

The distinction between a question and a positive production matters. In the dictionary, other(a,b) is XOR for any two inputs. On a positive pair produce(a,b) equals that sum. On a silent pair produce returns zero. A silent turn leaves its target intact. These are three existing operations. The study adds no operation to the [D7](../active-existence/sources/spec/D7.md) grammar and assumes no schedule.

## 2. What follows from positive contact alone

Let B be comparison, + be XOR of profiles, and T be the [F18](../active-existence/sources/spec/F18.md) turn. Then

    T_a(x) = x + B(a,x) a.

Write C(S) for the answers to a question about finite expressions. Which profiles are either starting profiles or the values of trees whose leaves belong to S and whose every join is positive? This is the least set containing S closed under positive sums. The definition classifies expressions. It never directs a process to make them.

### An exact criterion

[Availability.lean](Availability.lean) proves both characterizations for arbitrary symmetric, silent-diagonal finite dictionaries. They use the actual dictionary profile coordinates, with no independence prerequisite.

    z ∈ C(S)
      iff some supplied a reaches z by a word of supplied turns
      iff z ∈ S or (Avail(S,z) and some supplied a compares positively with z).

Here Avail is the exact earlier definition, specialized to these profiles. The direction from a positive tree to a single word valid on every target follows by induction. For a positive join, [F19](../active-existence/sources/spec/F19.md) gives

    T_(a+b) = T_a T_b T_a.

Replace each child turn by its own existing word. This is an equality of transformations. Performing the word remains a separate matter.

A word applied to a supplied item either leaves each intermediate profile alone or forms a positive sum. Conversely, to reach a positive join, first reach one child from a supplied leaf, then use the other child's word. This proves the first equivalence.

For the second, a positive join hits each of its two parents. Bilinearity carries at least one such positive comparison down to an original leaf. Conversely, if z hits a supplied a and a supplied word implements T_z, perform that word on a in the calculation, then apply a.

    a → a+z → z.

This closes the converse. When S includes all original probes, every nonzero comparison meaning has a positive original witness. For those meanings **uniform turn implementation and positive construction coincide**. In a degenerate dictionary distinguish exact profile equality from equality of all comparison readings.

The contact qualification matters for a restricted S. Take three pairwise silent, independent profiles a,b,c with three dual probes available as targets. Offer only a,b,c,a+b,a+c,b+c as actors. All six are mutually silent. Nothing new can be positively produced. Nevertheless their six turns implement the turn by a+b+c. Each coordinate's net coefficient equals the XOR of its three contributing comparisons, which is B(a+b+c,y). The [audit](audit.py) checks all 64 targets. This is a restricted example, with the dual probes outside S.

### What actual positive births change

Use only the earlier model in which an act on present, positively comparing items leaves its result present and retains the parents. For any legal finite history h write Sₕ for all presently held profiles. [Inventory.lean](Inventory.lean) proves

    S ⊆ Sₕ ⊆ C(S)
    C(Sₕ) = C(S)
    z ∈ C(S) iff some legal continuation of h has an item of profile z.

The last statement is existential and includes the empty continuation. For the forward direction construct a witness tree and use its actual ancestor list from the earlier [Past](../active-existence/Past.lean) proof. Since the items are retained, this list remains feasible after h. The reverse direction reads a legal construction back into a positive tree. No assumption of eventual saturation is needed.

A new item can now be named directly. It can shorten the number of later calls and change the answer to a question about past acts. The set of profiles obtainable in principle stays fixed. For each new positive product both of its parents remain present, and each is a positive partner for the product. Their rows differ because they hit one another. Thus even if the next interaction must involve this new item, the existing positive-pair test alone permits two different partners.

The result does not identify whole histories. [F13](../active-existence/sources/spec/F13.md) still distinguishes construction traces. Permissions that depend on a name, cost or prior occurrence require separate checks.

## 3. Accessibility through the expression's own readings

Fix one probe r and compare two starting targets x and y by the answers after every common word of turns from S. This is the turn-and-probe instance of [F21](../active-existence/sources/spec/F21.md) and [F22](../active-existence/sources/spec/F22.md).

[AccessibleFutures.lean](AccessibleFutures.lean) proves the exact test. The two targets are distinguishable iff either

* the initial answers differ, or
* some z in C(S) hits **both** x+y and r.

The proof uses linearity of turns. A difference between answers is a one bit on x+y. If that bit starts at zero and can flip, the compression result below gives one positive construction that can flip it. Conversely the actor can be expanded into a common sequence on both targets by the uniform implementation theorem.

Offering **all** positive products as extra turn arguments leaves this observable equivalence unchanged. Every additional word can be replaced by one common starting word for all targets. If the products actually retained form an intermediate menu Sₕ, the same conclusion holds. This concerns indistinguishability by unrestricted finite turn continuations. It does not equate the number of calls, the answers at intermediate positions, or a trace recording which inputs were available at each position.

### A query can reach further if separately made an actor

[Islands.obl](Islands.obl) takes all four original ports. The only positive edges are a–b and c–d. The initial probe is a. The two targets c and d both answer zero. The only new positive products, up to profile equality, are a+b and c+d. All turns built from those two groups stay within their respective planes.

    q = other(b,d)
    case start = [c,d]
    case nextCase = [turn(q,c),turn(q,d)]

The q expression is already defined. The sequence b,d reproduces its answer by comparing the original target with its result. Yet applying q as a turn sends c to b+c+d and leaves d as d. The probe a now reads 1 and 0. The native compile checks over all 16 profiles give the following.

| Offered turns | Number of distinct observable futures |
|---|---:|
| a,b,c,d | 4 |
| a,b,c,d plus both positive products | 4 |
| a,b,c,d plus q | 16 |

The comparison table, probe, and carrier stayed fixed. Admitting the turn by the silent sum q supplies genuinely different operational access.

### This separation persists in a connected table

In [Clique.obl](Clique.obl) every pair of distinct original ports compares positively. The sum z of all four hits **every** original port. It can be queried. It still cannot be built by positive joins or implemented as a turn by the original actors.

The obstruction is a computed bit. For four binary coordinates define

    Q(v) = XOR of the four bits XOR all six pairwise products.

It satisfies Q(u+v) = Q(u) XOR Q(v) XOR B(u,v). All singleton inputs have Q=1. A positive join of two profiles of value 1 again has value 1. But Q(z)=0. [Connected.lean](Connected.lean) checks the identity for this actual dictionary and proves the invariant by induction over trees of **any** depth, including repetitions. This bit is a witness derived using other and change. It is never imposed as a permission rule.

## 4. The three contacts survive inside the composite

The [preceding study](../five/README.md) identified the order c,d,g as necessary for changing probe r from p when the supplied actors were c,d,g,t. It also showed that a single turn by z=c+d+g could make the same change. That left the status of z unresolved.

[ChainAccess.obl](ChainAccess.obl) uses the very same table. Both positive constructions below succeed.

    dg = produce(d,g)
    cd = produce(c,d)
    z = other(c,other(d,g))
    left = produce(cd,g)
    right = produce(c,dg)

[AccessCases.lean](AccessCases.lean) proves that all three values coincide. The word c,d,g,d,c implements the turn by z on **every** target. At p only the first three turns in that word hit. More strongly, **every** positive tree built from c,d,g,t that can change the r reading at p must contain c,d and g in its leaves and have at least three leaf occurrences. The two trees attain this bound. This is a necessity in the construction's ingredients. It does not say that using an already available z takes three more calls, or that the order of constructing the tree has to equal the order of applying its leaves.

### A general equality of minimum counts

Starting at x, let success mean that the r reading flips. For every nonnegative k the following statements are equivalent.

1. A word of at most k starting turns succeeds.
2. A positive construction with at most k leaf occurrences has a value z that hits x and r.

[Compression.lean](Compression.lean) proves both directions. If the first hit already flips the reading, that actor alone suffices. Otherwise apply induction to the remaining word. Its successful composite either already hits the initial x, or was turned on by the first hit. In the latter case the first actor and the composite hit one another. Their positive sum hits the original x and r. The resulting leaves form an ordered subsequence of the original positive occurrences. This argument preserves the requested flip. It need not preserve an arbitrary full endpoint.

Conversely, expand a successful tree into a positive call for each leaf occurrence as in section 5. Thus the two minima agree, including impossibility. The theorem called required proves that any prescribed set of actors has to contribute a hit in every successful starting word iff it has to contribute a leaf in every successful positive construction. This is how the preceding study's forced contacts survive compression.

These are counts of calls and leaf occurrences in a finite construction. They do not price shared subexpressions or count paid change nodes. No minimization instruction has been installed.

## 5. When the expression determines its own next contact

Consider a positive join z=u+v acting positively on x.

    B(u,v) = 1
    B(z,x) = B(u,x) XOR B(v,x) = 1.

Exactly one child hits x. Suppose it is u. Then

    B(v,x+u) = B(v,x) XOR B(v,u) = 0 XOR 1 = 1.

So the positive two-call order is u followed by v, and the result is x+u+v. The opposite first child would be silent. This uses no priority comparison.

[Expansion.lean](Expansion.lean) proves the recursive result. For a specified positive tree, consider all orders in which each child subtree occupies one contiguous block, either child first, each leaf occurrence used once. **A wholly positive expansion exists exactly when the root hits the supplied target. When it exists the order of leaf profiles is unique and its output equals the root turn.** The proof checks both orders at every split. The block condition describes a question about factorizing the given tree. No primitive requires execution that way.

[OrderAccess.obl](OrderAccess.obl) demonstrates the boundary.

| Supplied positive tree | Unique positive expansion respecting that tree | First result read by e |
|---|---|---:|
| (c+g)+d | d,c,g | 0 |
| (d+g)+c | c,d,g | 1 |

Both trees have the same profile. Both start on x, end on x+c+d+g and flip r. The fixed e probe distinguishes c and d. The native covers judgment fails for inferring the first contact from the root and end profiles, and passes when given the intermediate profile. This is [F15](../active-existence/sources/spec/F15.md) applied directly to the two records.

A fixed present-only selector cannot select two different first contacts from the same record. If the tree is part of the available present and the requested task is the positive expansion above, the comparison bits force the order. If only the profile is present, these examples show exactly the information lost. They are separate specified derivations, with no nondeterminism ascribed to a single program.

## 6. Consequences for execution and selection

* **Actuality.** The adopted F2 witness already supplies one positive occurrence. A specific newly present retained item certifies its necessary ancestors. Merely belonging to the set of potential products certifies a possible construction.
* **Accessibility.** Positive construction and reproducible turns have exact tests. Positive production can grant immediate access to a new name while conserving eventual profile access. A general XOR expression can go beyond that set if admitted as an actor.
* **A1.** The comparison geometry gives a complete account of what can be composed from a supplied collection in the calculations above. It provides no mandate to call a turn merely because its transformation exists. The F12 permission to invoke a particular query as an actor is a further question.
* **A2.** A specified positive factorization can determine its own next child. A specified changed reading can force participation. No general duty to achieve that change or to choose that factorization follows. Even requiring the latest retained product to act again leaves two positive parents.
* **Remaining question.** Does a particular performed interaction supply an operational requirement that makes its own derivation a necessary input to the next interaction? F13 allows those records to differ. The distinction has observable consequences here. The calculations impose no obligation to preserve it or consult it.

## Verification

[Commands and exits](evidence/commands.log) · [Replay results](evidence/verification.log) · [Hashes](evidence/results.json) · [Independent enumeration](evidence/audit.json) · [Offline page tests](evidence/page.log) · [Manifest](MANIFEST.sha256)

| Program | Judgments | Native result | Checked generated source |
|---|---:|---|---|
| [Islands](Islands.obl) | 12 | [JSON](evidence/Islands.json) | [Lean](evidence/Islands.lean) |
| [Clique](Clique.obl) | 7 | [JSON](evidence/Clique.json) | [Lean](evidence/Clique.lean) |
| [ChainAccess](ChainAccess.obl) | 13 | [JSON](evidence/ChainAccess.json) | [Lean](evidence/ChainAccess.lean) |
| [OrderAccess](OrderAccess.obl) | 15 | [JSON](evidence/OrderAccess.json) | [Lean](evidence/OrderAccess.lean) |

All 47 native judgments passed. Each of 47 individually inverted controls failed exactly at its own position. Lean 4.36.0 checked the 50 new supplemental theorems, five dependency reports on the port of the earlier TraceReading module and 82 generated certificate reports. No proof placeholders, new axioms or native_decide were used. Reported dependencies are subsets of propext, Classical.choice and Quot.sound.

The original [TraceReading source](../active-existence/sources/TraceReading.lean) is unchanged in the preceding archive. The [working copy](TraceReading.lean) has version compatibility changes to membership syntax, a case split and the name of a conditional equality lemma. The [diff](evidence/TraceReading.diff) is retained and the verifier checks the changes against the original source hash. The existing isolated .obl evaluator uses the collection's obelisk-core stand-in. All four raw certify calls exited 2 on the unavailable StandardComplexity module. The verifier removes exactly its unused import from each generated file. Both versions, original errors and successful proof logs are retained.

The [independent audit](audit.py) checks 1,098 tables with choices of starting inputs, 16,932 endpoint sets, and 266,376 reachability and minimum-size comparisons through four starting positions, including all initial and terminal comparison masks. It checks the chain program on 256 targets and the restricted silent example on all 64 targets. The [offline browser test](test_page.py) checks 876 transitions and both expansions at each of two widths.

### Replay

This is a local supplement to research commit a633699f71fa0ee615bd8b0d62ae6daad56552aa based on 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The archive carries all earlier files from Obelisk-Five.zip unchanged. That ZIP has SHA-256 ab32da4531292e990c00e41e719272d8ba54f9f67a77c2c30c6e19bd234b4228.

Follow the [previous replay instructions](../five/README.md#replay) through the five study. Below, replace the final argument with its actual build directory if it differs. Use a fresh output directory, Python 3.12, and Lean 4.36.0 on PATH. The last command uses Playwright and Chromium. From accessibility/ run

```sh
sha256sum -c MANIFEST.sha256
base=/workspace/scratch/obelisk
python -B verify.py "$base/boundary/replay" "$base/accessibility/fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified" "$base/five/final"
python -B audit.py | diff - evidence/audit.json
python -B test_page.py | diff - evidence/page.log
```
