# Does forming [a,b] perform the two comparisons?

[Interactive experiment](index.html) · [Four native programs](#native-programs) · [Evaluator traces](diagnostics/README.md) · [Verification](#verification) · [Source receipts](sources/receipts.json)

**Formation fixes both answers.** Each is exactly the original comparison bit. The implementation can even write both answers into a profile in one operation. The strongest conclusion about the history depends on what was formed. A retained product witnesses its original act. At the first formation of that exact product, both productive interactions with its parents are still unperformed. The two answers supply no preference between them.

## Three readings of formation

1. [F3](sources/F3.md), [F4](../active-existence/sources/spec/F4.md) and [F11](sources/F11.md) define a query by giving its replies. In the language used here the mathematical bracket is `other(a,b)`. Literal `[a,b]` constructs a list or tuple. Used as one comparison argument it exposes its head. As a case list it supplies two alternatives.
2. [F13](../active-existence/sources/spec/F13.md) records how a construction was justified. A bracket step, a reading and a permitted interaction are separately named justifications. Recording the bracket preserves the ordered parents. A program that also writes two explicit readings specifies their order itself.
3. [F20](../active-existence/sources/spec/F20.md) records enacted interactions. To give the proposed inference every advantage, grant the [adopted positive witness](../active-existence/sources/PREMISE-LEDGER.md#L28) and let this very pair be the witnessed act. For claims about retained products use the existing [WhatIsCounted model](../active-existence/sources/WhatIsCounted.lean) with the [positive comparison predicate](../active-existence/Bridge.lean). Start items are supplied. A present ordered pair with positive comparison may act. Its constructed name remains available. Repeating that exact pair reuses its name. The model gives admissible finite prefixes. It prescribes no next choice or stopping time.

The third reading is a test in an existing formulation. No step below makes it a new primitive. Nothing requires that all constructions in the first reading have the history of the third.

## What the formation itself determines

Write p = a ⊕ b and d = B(a,b). By [F2](../active-existence/sources/spec/F2.md) and [F8](../active-existence/sources/spec/F8.md),

    B(p,a) = B(a,a) ⊕ B(b,a) = 0 ⊕ d = d
    B(p,b) = B(a,b) ⊕ B(b,b) = d ⊕ 0 = d.

Each endpoint singles out the contribution of the opposite parent when d = 1. The designated probe is doing real work here. Nothing in the two equations designates the first probe. If d = 0 the two answers vanish even though p may compare positively elsewhere. The gated product `produce(a,b)` is p for d = 1 and zero for d = 0. It gives the same two endpoint answers in both cases.

This is exact in the [F15](../active-existence/sources/spec/F15.md) sense. Over varying pairs, d recovers the pair (d,d), and either coordinate recovers d. A constant record fails if both values of d occur. Conditioned on the original positive witness there is no additional bit to obtain from either endpoint. This argument concerns the two values and says nothing about whether someone read them.

The whole table works the same way. Let D be the old table and w the xor of the two parent indicator vectors. Append the known construction as one new row and column. In block form over the binary field,

    D' = [ D     D w ]
         [ wᵀ D   0  ].

The old block recovers D and D recovers every new entry given the parent indices. This requires no independence or nondegeneracy. It does require knowing which construction was used. The table alone need not recover its derivation. [Answers.lean](Answers.lean) proves the extension, recoverability, endpoint and return identities for arbitrary finite profile dimension.

## What the implementation actually does

The runner receives the comparison table at setup. Its [profile construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L534) materializes answers at original ports. See also the tuple head at lines 552–560, primitive dispatch at 1260–1269 and 1434–1447, and the two evaluation passes at 3698–3705. The repository's [stand-in core](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/obl-20261223/obl/obelisk-core-stand-in/src/lib.rs#L24) builds a row by XOR of basis rows. Both files are included under shared-boundary/inputs in the ZIP.

| Named inputs already evaluated | Scalar pairings per evaluation | What is returned |
|---|---:|---|
| [other(a,b)](diagnostics/evidence/Other.log) | 0 | On the positive plane the row contains 1 at a and 1 at b |
| [produce(a,b)](diagnostics/evidence/Produce.log) | 1 | Gate on the original pair, then the same profile |
| [other(u,v)](diagnostics/evidence/Generated.log) | 0 | Row over a,b,c,d, with no slots named u or v |
| Explicit compare(p,u) and compare(p,v) | 2 total | A separate 1 on each call |

In [Generated.obl](diagnostics/Generated.obl), u = a ⊕ c and v = b ⊕ c on two independent positive planes (a,b) and (c,d). The result uses the a,b basis rows and has profile (1,1,0,0). Its parents have no individual coordinates in that output table. Their two answers are still determined. This rules out an explanation based solely on eagerly filling one slot per parent. The [triangle control](diagnostics/Triangle.obl) also illustrates the effect of equivalent presentations.

The [per-declaration counts](diagnostics/evidence/per_pass.tsv) distinguish a call into the scalar pairing routine from materializing a whole vector. Zero scalar calls does not mean zero computation or no access to previously supplied comparison data. All eight instrumented programs had identical stdout to the unmodified executable. The tracing patch only logs in a scratch copy. A Rust function call count cannot define what counts as an enacted interaction in Obelisk.

## The shortest test with an actual witness

Let e = (a,b) be a positive act, let p be its exact made item and take h = [e]. Its two possible further acts are

    L = (p,a)        produce(p,a) = (a ⊕ b) ⊕ a = b
    R = (p,b)        produce(p,b) = (a ⊕ b) ⊕ b = a.

The right sides are equalities of meaning. The names [p,a] and [p,b] retain their own constructions. In h, p is present and L and R are positive and ready. Neither is in h. More generally, at the end of the first occurrence of e, neither L nor R could have occurred. Each would have required p to be present before its own first formation. [Suffix.fresh](Suffix.lean) and [Choices.first](Choices.lean) prove this for arbitrary allowed prefixes. [Links.same_witness](Links.lean) connects it to the actual comparison table in Selecting.obl.

Every finite suffix consisting of L and R is allowed, including the empty suffix, repetitions and both orders. There is no assertion that all runs terminate or that these are the only available actions. All such suffixes preserve the set of meanings. For [F22](../active-existence/sources/spec/F22.md) the continuation alphabet matters.

* With exact construction names and observable permissions, the four subsets ∅, {L}, {R}, {L,R} give exactly four classes among these suffixes. The presence of the fresh name [p,a] can be tested by asking whether it may interact with a, since its meaning is b. The corresponding test for [p,b] uses b. Order and repeated occurrences of an already retained name add no further permission here.
* With the [projected permission domain](../active-existence/Projection.lean), ask which words of ordered pairs of meanings admit a realization. All four classes agree for every finite word. A count of copies, a log of past events or an exact item label is outside this observation.

See [Suffix.exact](Suffix.lean) and the previous [permission theorem](../active-existence/Past.lean). Mere agreement on observable futures cannot certify which optional checks were performed.

## Could every formation already include productive follow-ups?

Test this as an implication. For a nonempty finite history with m distinct ordered productive acts, each (u,v) supplies two further positive pairs ([u,v],u) and ([u,v],v). They differ because positive parents cannot be equal. Different acts have different ordered made names, so the resulting 2m pairs are all distinct. The first act used only start items, so at most m − 1 of those pairs have been performed. Therefore

    unperformed, available parent pairs ≥ 2m − (m − 1) = m + 1.

The bound is attained by starting at one root and repeatedly taking one unused child. More strongly, some performed act has **both** children unperformed. Choose a performed act whose first operand has maximal construction depth. Both children have a strictly deeper first operand. [Frontier.lean](Frontier.lean) proves both results, allowing repetitions and arbitrary starting items.

Even demanding one completed productive follow-up per formation cannot be satisfied by a nonempty finite history. A demand for eventual completion would require an unbounded run and a further requirement on which opportunities get taken. The proof gives no such demand. It applies only if a follow-up is itself a productive act that makes an item. Reading a bit without producing an item has no such regress.

For k presently unperformed parent pairs, every subset can be performed while preserving all projected continuations. Two such extensions agree on exact permission futures precisely when the subsets coincide. [Choices.lean](Choices.lean) proves existence and the equivalence for arbitrary Boolean masks. Counting subsets gives at least 2ᵏ ≥ 2^(m+1) reachable exact classes over one projected future. This is an elementary counting consequence of the Lean results.

## Exactly what can select a parent?

Take a positive pair. Reading p at a and b gives (1,1). Reading a at those same alternatives gives (0,1). The first record fails F15 for the second. Any function of the first would have to send 1 to both 0 and 1. With a marked parent or the original ordered syntax the distinction is available, but there is no instruction to prefer the first or the second. Conditional on choosing one, its mate is forced as the returned meaning.

On those alternatives both `turn(p)` and `produce(p)` exchange a and b. Every word in those operations leaves the p-reading equal. With a fixed probe p and a common [total turn](../active-existence/sources/spec/F18.md) by r, the criterion is exact. Over the binary field,

    Tᵣ(x) = x ⊕ B(r,x) r
    B(p,Tᵣ(a)) ⊕ B(p,Tᵣ(b))
      = B(p,a) ⊕ B(p,b) ⊕ (B(r,a) ⊕ B(r,b)) B(p,r)
      = B(r,p)²
      = B(r,p)
      = B(r,a) ⊕ B(r,b).

One turn allows p to distinguish the alternatives exactly when r hits just one parent. For any fixed menu of total turns, p agrees on both alternatives after every finite word iff every offered actor is silent against p. If they are all silent, each turn preserves p's reading. Otherwise a single turn suffices. In any successful common sequence there must be a step whose actor hits just one of the two then-current alternatives. If every step gives equal hits, the two inputs change by the same vector each time and their difference remains p. These are [Answers.one, menu and required](Answers.lean). The criterion concerns a fixed probe and the same word on each alternative. It does not assume that a silent turn counts as a productive interaction. If only positive interactions common to both alternatives qualify, none of those sequences can separate them this way.

## Where the question remains open

[D6, O6.1](../active-existence/sources/spec/D6.md#L33) asks whether applying a query and recording the outcome constitutes an interaction. [F22, O22.1](../active-existence/sources/spec/F22.md) asks about necessary enactment. Counting every stored component as an enacted comparison would require identifying a row entry with a recorded application. Even under that interpretation, the order of two stored entries would not by itself establish two ordered productive acts. The generated-parent example lacks such entries altogether.

[The earlier discussion](sources/CHAIN.md) considers a law whose entire information is its record of readings. [LookIsFire](sources/LookIsFire.lean) proves uniformity on the empty record under invariance by surjections and gives a memory example that refuses further readings. A fresh empty record for every enlarged collection is an extra condition. [NoQueryTells](sources/NoQueryTells.lean) shows how the three meanings can persist under different later behavior. Neither imported proof supplies a schedule here. [D7](../active-existence/sources/spec/D7.md) separates execution and autonomous selection. The open issue is what existing premise, if any, could require any further act or single out a particular first operand. No priority, automatic registration, loss, fairness or obligation to keep running is used in this study.

## Native programs

| File | Judgments | Checks |
|---|---:|---|
| [Operands.obl](Operands.obl) | 23 | Bracket versus tuple, endpoint answers, varying probes, silent pair and gated product |
| [Fibres.obl](Fibres.obl) | 14 | Minimal sufficient observation for varying d, including a changing second parent |
| [Selecting.obl](Selecting.obl) | 20 | One versus two observable classes, common actions, returned meanings and a marked parent |
| [Compound.obl](Compound.obl) | 17 | Generated parents, all four actor hit patterns and the exact one-turn test |

In [Selecting.obl](Selecting.obl) these lines use the original dictionary.

```text
case parents = [a,b]
read target = compare(a,parents)
read self = compare(p,parents)
prove force(self,1,target,"free")
prove compile(parents,self,[turn(p),produce(p)],1)
prove compile(parents,target,[turn(p),produce(p)],2)
```

Here "free" means both target values occur within the indicated observation. The compiled class count concerns behavior under the supplied operations and readout. It makes no choice. [Links.lean](Links.lean) independently checks the two emitted literal tuple columns from the head operation, the changing probe from the actual pairings, the generated profiles, both compiled records and the concrete allowed history. Histories and the universal statements are proved in Lean over the earlier model. The native language gains no new operation for asking whether an event happened.

## Verification

The [new receipts](sources/receipts.json) pin material from a633699f71fa0ee615bd8b0d62ae6daad56552aa. The [active-existence receipts](../active-existence/sources/receipts.json) pin the retained model from bc753bae508a06e98b40684446f6cbc84b9d126f and the register. The [shared-boundary replay](../shared-boundary/REPLAY.md) supplies the pinned language build from 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The ZIP includes the two earlier directories and their inputs.

* The [verifier](verify.py) matched 79 prior judgments and accepted all 74 new judgments. Reversing each new verdict in isolation failed at precisely that index. [Commands](evidence/commands.log) · [Digests](evidence/results.json) · [Log](evidence/verification.log)
* The original obelisk-core is unavailable in this build. The repository supplies a stand-in. Each raw certify command returned 2 for the missing StandardComplexity module. Only its unused import was removed. Raw and checked sources, stderr and dependency reports are preserved in evidence. Lean 4.36.0 checked all four adjusted certificates and the five supplementary files. The 89 certificate and 38 supplementary reports use only subsets of propext, Quot.sound and Classical.choice. None reported sorryAx. Both earlier framework checks were also replayed unchanged under Lean 4.15.0. This verifies specific proofs and outputs, without claiming whole-compiler correctness.
* The [independent audit](audit.py) checked the endpoint identities for 16,128 ordered pairs and the turn identity for 258,048 triples across all 63 nonzero symmetric silent-diagonal tables on four named generators. It examined 33,615 two-seed histories through length five and all subsets of outstanding parent acts for nonempty histories through length three. [Finite counts](evidence/audit.json)
* The [evaluator audit](diagnostics/README.md) covers 28 declarations per pass across eight programs. The [interactive example](index.html) was [tested offline](evidence/page.log) at 375 and 1150 pixels.

### Replay

From the unzipped formation directory, use Python 3.12, Rust and Cargo 1.90.0 with the locked crates cached, Lean 4.36.0 on PATH and the indicated second Lean 4.15.0 binary. Substitute fresh output paths consistently. The first two commands build prior dependencies and can be skipped if those exact outputs exist. The optional last command needs Playwright and Chromium.

```sh
sha256sum -c MANIFEST.sha256
(cd ../shared-boundary && python verify.py /workspace/scratch/obelisk/boundary/replay)
(cd ../active-existence && python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/active-existence/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean)
python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/formation/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean /workspace/scratch/obelisk/active-existence/release
(cd diagnostics && python -B inspect_calls.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/formation/diagnostics/extended)
python -B audit.py
python -B test_page.py
```
