# Does the derivation of [x,q] force the two turns?

[Proof](Proof.md) · [Obelisk algorithm record](Run.md) · [Verification](#verification) · [Preceding result](../enactment/README.md)

**No. F13 preserves the construction that took place.** A bracket records its operands and its rule. It supplies neither a target nor the instruction to act on one. If the program already contains two ordered turn calls, preserving that derivation keeps them in order. Replacing them requires the separate justification specified by F14.

There is a sharp positive result. For the comparison-preserving representations defined below, the demand that **the map itself retain just one bit of the derivation** can force the whole two-parent transformation. F13 does not impose that demand.

## 1. What is forced

Fix distinct nonzero comparison profiles x and q. Let z = x + q, where + is XOR. Study candidate maps U on **all** profiles w with these three properties.

1. U preserves every pairwise comparison.
2. Comparing w to U(w) gives B(z,w) for every w.
3. The profile values used to build U(w) come from x, q, w using `other`, `turn`, `produce` and zero. The proof even allows arbitrary choices between values in their span.

Define A = T_z and C = T_q T_x, with x acting first. [The positive plane](PositivePlane.lean) and [the silent case](../enactment/TwoChoices.lean) exhaust the possibilities up to comparison profiles.

| Parent comparison | Possible maps | If the map alone must reveal the parent comparison over all pairs |
|---|---|---|
| Positive | A | A |
| Silent | A or C | C |

The last column is [an if and only if theorem](OneBit.lean#L86). One expression in the existing language realizes the column.

```obl
turn(produce(q,produce(x,q)),turn(q,turn(x,w)))
```

The last actor is zero on silent pairs and x on positive pairs. On a positive pair F19 gives the three-turn identity T_x T_q T_x = T_z. The displayed expression computes a map. It does not make its written calls mandatory.

There is also a [silent-only result](UniformRecipe.lean#L120). Use one fixed expression with those three inputs and no extra labels or history. If its map distinguishes **any two** silent decompositions of the same sum, it equals C on **every** independent silent pair meeting the three conditions. This requires no positive decomposition in the tested family.

## 2. What is supplied

The [common prefix](evidence/dispatch/Prefix.obl.txt) had four positive productions and ended at `z = other(x,q)`. The [single turn](evidence/dispatch/Single.obl.txt), [two turns](evidence/dispatch/Parents.obl.txt), [reverse order](evidence/dispatch/Reverse.obl.txt) and [reconstruction using z](evidence/dispatch/UseBracket.obl.txt) all retain that exact prefix. It can also end there. All six tested programs, including [a computation of C with zero turn calls](evidence/dispatch/SameAction.obl.txt), agree on the evaluator events through formation.

In [Retain.obl](Retain.obl) only a–b and c–d compare positively. The prefix produces x = a, q = a+c, z = c. On d the three alternatives have these readings.

| Continuation after formation | Target | Compared with d | Compared with retained b |
|---|---|---:|---:|
| Leave d available | d | 0 | 0 |
| Apply A | c+d | 1 | 0 |
| Apply C | a+c+d | 1 | 1 |

These are distinct continuations of one construction. They agree on every earlier instruction. There is no ambiguity about what a specified program does. F22 supplies an update for each admitted continuation. It does not pick one. Neither the comparison bit as a required outcome nor the map as sole record follows from trace identity.

## 3. Minimum repair

For an already performed silent C and any target w hitting z, the original parents are recoverable without a selector.

```obl
hit = other(w,result)
miss = other(z,hit)
```

The result is exactly `produce(hit,w)`. The two roles here are determined by the target. Their original written order is lost. Even the complete map cannot recover the whole construction history.

The local observation problem is different. With just x, q, w and the result, **no comparison constructed from these profiles distinguishes A from C**. For a collection of retained targets, the obstruction disappears exactly when their two columns of parent readings have rank two. One additional independent row suffices when one nonzero row is present. [Observation.lean](Observation.lean#L59) gives the exact test. [Panel.obl](Panel.obl) computes four observable future classes on eight local profiles, increasing to eight with the retained b reading.

## 4. Next irreducible reduction

There are three distinct questions for a particular formulation. Does its record consist solely of the map? Does its required outcome distinguish the relevant decompositions? Does it admit and initiate any operation on a target? The first two decide when the positive results apply. The last requires an actual transition premise. The same checked prefix already witnesses why preserving its previous steps cannot provide that premise. On a target that hits z, choosing C fixes the matching product. It leaves open who supplies that target and whether the calculation runs.

## Verification

| Source | Judgments | Runner | Lean |
|---|---:|---|---|
| [Retain](Retain.obl) | 13 | [JSON](evidence/Retain.json) | [Checked file](evidence/Retain.lean) |
| [Records](Records.obl) | 15 | [JSON](evidence/Records.json) | [Checked file](evidence/Records.lean) |
| [Decode](Decode.obl) | 13 | [JSON](evidence/Decode.json) | [Checked file](evidence/Decode.lean) |
| [Panel](Panel.obl) | 12 | [JSON](evidence/Panel.json) | [Checked file](evidence/Panel.lean) |

Two fresh runs of [verify.py](verify.py) agreed on all 53 judgments, 53 isolated verdict reversals, generated proof sources and checked logs. The [repository evaluator](evidence/algorithm.log) also got 53 of 53 with zero skipped. The isolated runner uses the collection's obelisk-core stand-in. Its four stock certify calls per run exited 2 at the unavailable StandardComplexity module. Following the earlier scoped replay, the script removes exactly that one unused import. The raw emissions and errors are retained. Lean 4.36.0 accepted every checked file with warnings as errors. The 110 generated and 27 supplemental dependency reports use only subsets of propext, Classical.choice and Quot.sound. [NativeDeriv.lean](NativeDeriv.lean) links the general proof to the generated definitions.

[First summary](evidence/verification.log) · [second summary](evidence/second-replay.log) · [commands](evidence/commands.log) · [second commands](evidence/second-commands.log) · [hashes](evidence/results.json) · [source receipts](sources/receipts.json) · [replay instructions](Run.md#replay)

The [independent enumeration](audit.py) checks dimensions 2, 4 and 6. [Results](evidence/audit.json) include every assignment of A or C per silent unordered pair separately at each fixed sum. The [dispatch check](dispatch.py) compares exact stdout between the original and instrumented evaluator on each program, with [receipts](evidence/dispatch.json). The trace instrument observes dispatch in this runner only. No claim about hardware or private histories follows.
