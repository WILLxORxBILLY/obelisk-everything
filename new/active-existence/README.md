# Does an active expression witness a performed interaction?

[Interactive comparison](index.html) · [Native programs](#native-checks) · [Reproduction](#reproduction) · [Source receipts](sources/receipts.json)

**A present constructed item witnesses its making when its exact origin is retained. An active comparison profile alone does not.** In the retained model even one future permission can reveal a past act. Preserving all those permissions permits exactly the old acts. Forgetting the construction names can make the required choice impossible to infer, even from the entire remaining behavior.

## What is given?

[The register](sources/spec/F1.md) allows supplied items. [D1](sources/spec/D1.md) gives queries an argument. [F2](sources/spec/F2.md) supplies a silent diagonal, symmetry and a positive witness. The [decision ledger](sources/PREMISE-LEDGER.md#L28) records the stronger reading that a positive comparison has been performed, trace items can have old meanings and selection reads the present. Granting that witness excludes an entirely eventless world. It still leaves open whether a particular active expression arose in that event, and whether a further act must occur. Both one-step histories used below grant the witness.

[F13](sources/spec/F13.md) distinguishes pure construction from an admitted interaction in a derivation. [F20](sources/spec/F20.md) records enacted interactions. Running a compiler certainly evaluates expressions. The mathematical issue is which acts in the modeled history follow from the result of that evaluation. Neither the order of a case list nor the two evaluated alternatives of a proof constitutes such a schedule. [D6](sources/spec/D6.md), [D7](sources/spec/D7.md) and [F12](sources/spec/F12.md) place admission and selection in the formulation. No new law is adopted here. Each conclusion below states which existing interface is under test.

### Even within a query there is a limited kind of selection

Fix a probe and an F4 expression tree. At a positive `other` node exactly one child answers 1. Descend that child. There is exactly one occurrence of a leaf reached along an entirely positive path. Other positive leaves may lie below a zero-valued subtree. For example `other(other(a,a),a)` on a positive probe has three positive occurrences and one all-positive path. A positive `change` requires both children. In the wider formula grammar a positive answer without a supplied true constant requires some positive input. These are dependencies in a value at a specified argument. They give no evaluation order or further call. [Reading.lean](Reading.lean) checks the native Term and Formula definitions.

## Activity and possible origins

Use [F8](sources/spec/F8.md) binary profiles, and call p active if some u satisfies B(p,u) = 1. This is the nonzero comparison row. An unobservable mask in a degenerate presentation counts as silent. The argument concerns binary profiles. For a two-ended line the native test is distinct ends. They are different types.

For any p,u,v in the full generated comparison space,

    B(u,v) = 1 and produce(u,v) = p
         iff B(p,u) = 1 and v = turn(p,u).

Indeed p = u ⊕ v, B(p,u) = 1 and Tₚ(u) = u ⊕ p = v. Conversely take any positive u against p and let v = u ⊕ p. Then B(u,v) = 1 and the product is p. This also proves that the turn of p exchanges the two members of every possible positive parent pair. A named first factor forces its mate. The output alone may leave many pairs.

At finite comparison rank r, a nonzero linear functional is 1 on half the 2ʳ comparison profiles. Translation by p pairs these alternatives without a fixed point. Hence there are 2ʳ⁻¹ ordered or 2ʳ⁻² unordered positive factorizations. This count uses distinct profiles after quotienting, with all generated profiles available. [Activity.lean](Activity.lean) proves the factor and turn equivalences. The count is a mathematical consequence, checked separately by [audit.py](audit.py) for four generators.

### A stronger obstruction than ambiguous origins

Take a,b,c,d with only B(a,b) and B(c,d) positive up to reversal. Put x = other(a,c). The operands are silent to one another, yet B(x,b) = B(x,d) = 1. This x has four unordered positive decompositions in the full space. Write ab for a ⊕ b, and likewise for the other sums.

| u | Tₓ(u) |
|---|---|
| b | abc |
| ab | bc |
| d | acd |
| ad | cd |

If we begin with the four supplied seeds and only use positive production, we can obtain exactly a,b,ab,c,d,cd. Within each plane the third member is the sum of the other two. Every cross-plane comparison is silent. Even if silent productions and total turns are included, adding zero closes the set. The existing query `change(compare(b,…),compare(d,…))` reads 0 on that entire set and 1 on x. [Separation.lean](Separation.lean) checks all 49 pairs and lifts closure to arbitrary finite constructions and words by induction. Pure `other` remains available in the language. This is a test of what positive interactions alone can make.

Yet for every y,

    B(y,T_c(T_a(y))) = B(a,y) ⊕ B(c,y) = B(x,y).

The cross term vanishes because B(a,c) = 0. The two turns compute the answer of x even when x cannot arise as a produced item from that seed set. [TraceReading.lean](sources/TraceReading.lean#L118) already proves a general F4 representation using this view. Its own closure hypothesis for enactment is explicit. The new test isolates the difference between reading the query and producing the item.

In the line example, `line(a,c)`, composition through b, and composition through d all give the same ordered AC line. No endpoint test identifies the route. The supplied binary comparison D(a,c) is separately zero. Line activity does not entail binary positivity of those two labels. The native `witness` judges geometry, and `enact` operates on signed words. Neither is a predicate that an arbitrary expression has already occurred in a history.

## How much of F22 is realizable from profiles?

Fix an active r. In this test start at r, read B(r,−) and offer [F18](sources/spec/F18.md) turns by all generated profiles. The menu includes silent applications. The short preparations below use only positive steps. This choice of interface is explicit.

For a turn by a taking x to y positively, B(x,y) = 1 and a = x ⊕ y. Conversely those two conditions suffice. Thus specifying both ends forces the one-step actor when that step exists. Any two active profiles have a common positive neighbor z. Take a witness for each. If neither works for both, their sum works. Hence x → z → y is possible in two positive calls.

Write R(h) for the endpoint from r. A turn is self-adjoint with respect to B. Moving the turns of any suffix across B in reverse order gives

    Q_h(t) = B(r,R(ht)) = B(R(h),R(reverse(t))).

Every active probe has a preparation of length at most two, so reversing its preparation probes that profile. Silent probes agree everywhere. Consequently two histories have the same F22 future exactly when their endpoints have equal comparison rows. This is a fixed-view realization of the active F4 comparison queries with a shared encoding of probes. It does not settle autonomous enactment of arbitrary F9 formulas. [Activity.realize and equivalent](Activity.lean#L93).

A state distinguished from the known start proves at least one positive turn occurred along an actual supplied turn history. [Endpoints.lean](Endpoints.lean) also proves that with positive histories of unrestricted length the possible first actors are exactly the positive neighbors of the start. Possible last actors are exactly the positive neighbors of the end. Any such first or last step can be joined to the other end using the two-step construction.

For B(x,a) = 1 let b = x ⊕ a. The words [a,a] and [a,x,b] return x to itself with all turns positive. Concatenation realizes every length at least two. Zero is the empty suffix. One positive turn cannot fix x. These cycles can be appended after an already witnessed prefix. They hide even the parity of extra calls. [Proof](Activity.lean#L127).

## When a present expression certifies an event

The [existing retained construction model](sources/WhatIsCounted.lean#L6) distinguishes supplied items from ordered constructions. Its `present` predicate means that a start item was supplied, or that the ordered act making a composite occurred in the history. This is an explicit definition in that model. Merely writing a pure F4 term does not meet it. Repeated acts can share one construction name.

For any fixed pair permission predicate in this model, consider a constructible item i. An act occurs in **every** allowed history presenting i exactly when it is one of the internal nodes of i, read as an ordered pair of subitems. Each parent's presence is required earlier than its use. Conversely, recursively building both operands and performing their pair gives one history containing only the required acts. This proof witness installs no evaluation order. [Past.past_iff](Past.lean#L44) proves both directions. Requiring constructibility avoids a vacuous universal.

### A future permission that reveals the past

Specialize to the previously studied positive-pair formulation. Both operands must be present. Every positive ordered pair of present items is available. The operands stay, and a construction has the meaning given by native `produce`. The names of both items are visible in a permission test. Write [u,v] here for the exact made item.

    (u,v) occurred in h  iff  (u,[u,v]) is now permitted.

The forward direction uses retention and B(u,u ⊕ v) = B(u,u) ⊕ B(u,v) = 1. The reverse direction uses presence of the named second operand. No test needs to be enacted to establish this equivalence.

Let A(h) be the set of distinct ordered acts in h. Take the permission-aware F22 interface, with a constant reading or a view determined by the set of present items. If A(h) differs, the one-step test above distinguishes a differing act. If A(h) agrees then exactly the same items are present. Appending a common legal act preserves that agreement. By induction the domains of all future words and their readings agree. Therefore

    [h] = [k]  iff  A(h) = A(k).
    [ht] = [h] for a legal t  iff  every act of t already occurred in h.

[Past.lean](Past.lean) proves the domain result even for any fixed pair predicate satisfying the stated return condition. [Bridge.lean](Bridge.lean) discharges it for the positive test with dictionary profiles. The converse about views is immediate from agreement of present items after every common word. A view displaying event counts or ordered history would change the interface.

Every old act remains ready. Every nonempty finite history also has a fresh act available. Take an earlier pair whose right member has maximum construction depth. The test using its new item as right member is ready and has greater depth. If current identity must be preserved, the eligible acts are exactly the distinct old ones. With a single earlier act, only its repetition qualifies. At the empty prefix there is no such nonempty choice. A fresh construction always changes this identity. No premise here requires the prefix to be extended.

### Two incompatible choices with identical profile futures

Take h = [(a,b)] and k = [(b,a)]. Both satisfy the adopted witness. Each has three meanings a,b,p. Their ordered construction names differ.

| What is required | After h | After k |
|---|---|---|
| Preserve exact construction permissions with one more act | Only (a,b) | Only (b,a) |
| Preserve just the set of meanings and its projected future permissions | Both orders work | Both orders work |
| Extend the trace without any preservation requirement | Every positive pair of present items is eligible | Every positive pair of present items is eligible |

[Projection.simulate](Projection.lean#L31) projects the same permitted continuations onto ordered pairs of profile values. From equal sets of present meanings every legal suffix on one side can be matched on the other with the same projected labels and the same sets of meanings along the way. This follows by matching both operands at each step. Thus even an observer with access to **all** those future tests sees the same information. [Choice.no_selector](Choice.lean#L45) proves no function of any record identifying these two histories can choose an ordered pair of profiles preserving exact construction permissions for both. This is the F15 obstruction to the proposed selection. It persists even if one suitable realization of the chosen label would suffice.

The distinction depends on retained names, availability of every positive pair and visibility of permission. F22 itself is relative to that interface. Whether an active expression must carry exactly those names, whether an evaluation creates an item, and what invokes a further permissible act are not settled by these equivalences.

## Native checks

| Program | Checked judgments | What to inspect |
|---|---:|---|
| [Origins.obl](Origins.obl) | 18 | Direct and composed AC, silent operands, equal active outputs |
| [Parents.obl](Parents.obl) | 23 | Eight ordered positive parents, matched complements, a reverse probe |
| [Residual.obl](Residual.obl) | 14 | One common reading, two positive returns, optional zero case |
| [Retained.obl](Retained.obl) | 16 | Ordered actors, identical outputs and differing next results |
| [Separate.obl](Separate.obl) | 8 | Closed seven-element domain, nonlinear separator and the two-turn reading |

The .obl sources compute permitted algebraic examples and preservation judgments. The universal history quantifiers belong to the Lean arguments. The inputs use the existing actions and introduce no selector. The interactive page shows two different experiments. Undo and reset are controls outside the modeled histories.

## Reproduction

The ZIP includes the earlier [shared-boundary replay](../shared-boundary/REPLAY.md) with its 47 pinned inputs and repository stand-in for obelisk-core. The new [source receipts](sources/receipts.json) include source commits, Git blobs and SHA-256 checksums. The retained model comes from the locally available framework branch at bc753bae508a06e98b40684446f6cbc84b9d126f. The remaining register, ledger and TraceReading sources come from a633699f71fa0ee615bd8b0d62ae6daad56552aa.

Use Python 3.12, Cargo and Rust 1.90.0, Lean 4.36.0 on PATH and a second Lean 4.15.0 executable as the final argument. Use fresh output paths for both stages. The earlier stage was already built here. The final optional test uses Python Playwright with Chromium, loading the HTML offline in memory. The working commands from the active-existence directory are

```sh
(cd ../shared-boundary && python verify.py /workspace/scratch/obelisk/boundary/replay)
python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/active-existence/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean
python -B audit.py
python -B test_page.py
```

All 100 previous judgments matched. All 79 new judgments passed. Reversing each individually failed exactly at the changed judgment. The isolated raw certify commands returned 2 for the unavailable StandardComplexity module. As in the earlier replay, only that unused import was removed before Lean checked the five certificates. Both versions are retained. The 114 certificate and 63 supplemental dependency reports contained no sorryAx. The verifier admits only propext, Quot.sound and Classical.choice as logical dependencies in the reports.

Both earlier framework files and Past were checked with Lean 4.15.0 using the original source bytes. A [compatibility copy](evidence/WhatIsCounted.436.lean) for the 4.36.0 bridge removes two obsolete applications of explicit arguments to List.mem_cons_self and one unused simp argument. The verifier performs and checks this conversion. No source in the archived repository, dictionary, evaluator or language was modified.

The [independent finite audit](evidence/audit.json) enumerates all 63 nonzero symmetric silent-diagonal tables on four named generators, 1,008 raw masks and 840 active starts. On the retained two-seed example it checks all 33,615 allowed histories of lengths zero to five. There are 5,390 sets of exact ready pairs and two sets of meanings, one before any action and one after at least one action. These are finite cross-checks. The proofs about arbitrary histories do not rely on these bounds.

[Verifier](verify.py) · [Commands and statuses](evidence/commands.log) · [Results](evidence/results.json) · [Check log](evidence/verification.log) · [Audit](audit.py) · [UI test](evidence/page.log)
