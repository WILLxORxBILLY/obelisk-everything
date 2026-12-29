# Can a positive distinction stay fixed indefinitely?

**Yes, even through arbitrarily many positive acts. A positive result cannot stay fixed by being used to produce itself in one step.** This gives an exact distinction between the order in which acts occur and the dependencies between their results. Along a dependency inside the two hidden profiles, the partner must exchange and the other operand has a unique comparison row. In the order of the trace, every finite pattern of changes and repetitions can occur.

[Interactive example](index.html) · [Repeated vs continued](RetainOrUse.obl) · [Four-dimensional test](RequiredActor.obl) · [Recovering choices](Relative.obl) · [Proofs and verification](#verification)

## Start with a performed positive act

The two roles u and v have profiles a and b in one assignment, b and a in the other. B(a,b) = 1. The role names are retained, while the absolute names a and b are unavailable as fixed probes. The following is the first assignment written in the existing profile language.

```text
model RetainOrUse {
  port [a,b]
  compare = [[0,1],[1,0]]
}
p = produce(a,b)
qa = produce(p,a)
qb = produce(p,b)
```

Consider these three ordered positive acts in the existing [retained construction model](../active-existence/sources/WhatIsCounted.lean) with [dictionary meanings](../active-existence/Bridge.lean). Every input remains present. The last result has the same profile as u. The construction names distinguish u from its copy.

| Enacted operands | Result row | If u = a | If u = b |
|---|---|---|---|
| (u,v) | p | a+b | a+b |
| (p,u) | v | b | a |
| (p,v) | u | a | b |

Now compare the following extensions of this very same prefix.

| Extension | Positive acts added | Newest partner row | Local F22 class | Exact future permissions |
|---|---:|---|---|---|
| End the supplied trace | 0 | u | 01 | Unchanged |
| Repeat (p,v) | 1 | u | 01 | Unchanged |
| Replay (p,u) | 1 | v | 01 | Unchanged |
| Use (p,latest result) | 1 | v | 01 | New name available |

The last two acts use operands of equal meaning and different construction names. On the last line, a literal input is the result just produced by (p,v). The example page shows repetition and actual nesting. Ending appends no symbol. Its controls supply user choices.

The [first native test](RetainOrUse.obl) checks the profile calculations. Both applications of p are positive. Each fresh application to the *current partner* changes that partner. Repeating a retained act uses its original input again. Native `compile` gives one class for the p-reading under `turn(p)` and `produce(p)`, and two for an external a-reading. The [Lean witness](Words.lean) checks positive trace legality, exact future permissions and the connection to the generated profiles. Merely assigning `qa` in a source file does not prove that a trace was enacted.

## Which statements rely on which assumptions?

* [F2](../active-existence/sources/spec/F2.md), [F8](../active-existence/sources/spec/F8.md) and [F18](../active-existence/sources/spec/F18.md) give the symmetric, alternating binary comparison B on profiles and the existing turn. Profile equality throughout means identical comparison rows. On B(m,x) = 1 the native production and turn both give x + m. A silent production and a silent turn can differ.
* [F13](../active-existence/sources/spec/F13.md), [F20](../active-existence/sources/spec/F20.md) and [F21–22](../active-existence/sources/spec/F22.md) distinguish derivation, finite enacted trace, and state relative to observable futures. Indefinite fixation here means a single consistent family of extensions of arbitrary finite length. No infinite trace object, clock or idle event is added. The fixed example works at every prefix. A double turn only returns to its starting profile after a change.
* The [premise ledger](../active-existence/sources/PREMISE-LEDGER.md) records witnessed positivity, retention and present-state selection, and separates those from session hypotheses. The example grants an actual initial positive comparison. It uses the existing positive retained-item formulation as a countermodel to a universal obligation to move. In that formulation a positive pair of present names is ready. An act adds a trace occurrence, and a repeated ordered construction has the same structural name. New occurrence IDs, consumption and mandatory freshness would change the permission record. Nothing here installs this formulation as the unique law of Obelisk.
* The local class is the one from the [identity study](../identity/README.md). The ordered slots are self and partner. The fixed turn Tₚ is callable on any supplied profile, and there may be fixed marks H. Common terms can reuse the slots, apply `other`, `produce`, `turn`, Tₚ and comparisons, and replace both slots by common terms. No absolute orientation is supplied. The [table theorem](../identity/Self.lean) reduces all future tests to the mutual bit and both slots' readings by p and H. For the plane example the displayed 01 records B(p,p) and B(p,partner), with mutual bit 1. The identity of p is determined among all positive ordered pairs. Either absolute parent, if supplied separately, breaks this plane ambiguity.
* [Exact future permissions](../active-existence/Past.lean) compare which suffixes of retained named acts remain admissible. A reader seeing the full F20 trace can always detect a new occurrence. A reader seeing the latest role relative to a retained reference can detect a swap. These observations are different. The claims about constant state specify the observation each time.

## 1. Exact characterization of fixed output

Let an act on r and s be positive and have result q = r + s. Then

    B(r,q) = B(r,r) XOR B(r,s) = 1
    B(s,q) = B(s,r) XOR B(s,s) = 1
    B(q,q) = 0.

Neither input can have the output row. Suppose every act in a suffix emits the same row q. No item produced in the suffix can supply either input to any act in that suffix. By retention all required operands were present before it began.

**Conversely**, any finite word of acts ready at the start that produce q is such a suffix. Retention keeps the inputs available after each act. This is an if and only if for the actual retained model, with no bound on word length and no assumption of unique item names per row.

[Block.lean](Block.lean) proves the equivalence, arbitrary repetition from just one ready act, and the stronger permission test. Exact permission equality with the starting history holds precisely when every act used was already in that history. Thus a fixed output can continue indefinitely by replay. With finitely many starting names it can use only finitely many distinct constructions. It can still add unlimited F20 occurrences.

## 2. What a positive dependency forces

Suppose that the first slot p is identified and the second admits two different rows x and y. The [previous bound](../identity/Limit.lean) proves B(x,y) = 1 and excludes any third compatible row. Write z = x + y. On either current partner t the following are equivalent.

1. Acting by m is positive and replacing t by the product preserves this local class.
2. The row of m equals z.

Indeed B(t,t+m) = 1, so t+m must be the other row. Cancellation gives m = x+y. Conversely z hits both partners and exchanges them. [Moving.lean](Moving.lean) checks the equivalence for a single production and any supplied word of positive turns at **every prefix**. The final row equals the starting row exactly for even length. In a one-sided replacement starting at (p,t), a positive change of the first slot would lose identification. A forward crossing (Tₚt,p) also changes the ordered class. These statements are conditional on which operation is being tested.

The exact actor can differ from p. In [RequiredActor.obl](RequiredActor.obl) the only independent positive pairs are a,b and c,d. Put p = a+b, x = b+d, y = b+c+d, and H = {b,c}. The two candidates have readings (1,0,1) against (p,b,c). Both p and c compare positively with both candidates. Acting by p changes the b-reading to 1. Acting by c preserves all readings and exchanges x and y. [Four.lean](Four.lean) proves identification, ambiguity and the actor criterion for all profiles. The native table includes all 16 actors.

## 3. The limit on growth while identity survives

Take a retained positive history h and a suffix in which **all** emitted rows are in {x,y}. The pair is a pair of rows, not two privileged item names. If a newly available item feeds a later act, the other input has row z and was available before the entire suffix. It could not have been created inside it because z differs from both x and y. The later result has the opposite partner row. Either order of the two inputs works.

Consequences of [Branches.lean](Branches.lean) and [Depth.lean](Depth.lean) include the following.

* A new construction inside this suffix has at most one input newly available in the suffix. A result may have many later uses. Two new items cannot join to produce another partner inside the pair.
* Every chain of dependencies among the new items alternates. Unrelated or repeated acts can intervene in the enacted order. For any finite list of initially available names, the proof constructs a finite upper bound on the number of distinct names attainable without a dependency chain of a given length. Thus unboundedly many distinct construction names require arbitrarily long alternating chains.
* Suppose an item of one partner row is already present. **Arbitrarily deep retained constructions with outputs confined to these two rows exist if and only if an item with row z is present at the start.** If z is present, repeatedly nest the previous result with that item. Each use adds at least one level. If the old maximum construction depth is d, a result deeper than d+1 needs a newly available parent, so the preceding argument forces an old z. This depth criterion also works with infinitely many depth-zero seeds.

This is a theorem about what positive retained acts can build. A profile expressible by a sum in the local query language need not already have a retained name. An extra construction outside the two rows would fall outside the suffix hypothesis.

## 4. What the expression can know about selection

After the three-act prefix, call the old acts (p,v) and (p,u) choices 0 and 1 respectively. These bits are indices of possible words in the proof. No source of bits or scheduling rule is added. The prefix ends with choice 0. Both actions are already permitted and have already occurred.

[Words.lean](Words.lean) proves that **every finite word in these two choices** is admissible and leaves the exact permission set unchanged at every prefix. The local class stays 01. Moreover, in the two swapped assignments every retained item is the value of a common term. All comparisons between such names agree across the assignments, and all words have matching permission answers. This includes future tests using the output of a past act.

There is still meaningful information in changes. With access to two consecutive retained outputs, let cᵢ be their comparison. If rᵢ is the choice index and r₀ = 0, then

    cᵢ = rᵢ₋₁ XOR rᵢ
    rᵢ = c₁ XOR ... XOR cᵢ.

Thus every relative change pattern occurs, and, within this two-act menu, it recovers exactly the role choices. Both absolute assignments still fit. An endpoint alone reports at most the parity of the changes relative to the start. Reading previous outputs requires their retention and access. The single displayed class 01 by itself cannot tell whether the last act was replayed.

[Relative.obl](Relative.obl) checks 16 cases with two assignments and three choices. Its external audit uses XOR of a-readings. [RelativePath.lean](RelativePath.lean) verifies that these differences are exactly the direct comparisons of the corresponding outputs, then proves both directions for arbitrary finite lengths. With more than two named acts, aliases and traces with different derivations can yield the same relative word.

## 5. Execution and selection

**Execution.** The positive witness supplies a past event. No premise requires a further one, and even arbitrarily many further positive occurrences do not force new depth. A mandated dependency on the current result would force an exchange if the class survives. No such mandate was used.

**Selection.** On a positive dependency within the class, the other input's row and the next partner row are forced. Different names can represent that actor, and a choice of schedule or order is additional information. If a deterministic selector reads only a fixed state and chooses an old act that keeps that state, every further invocation from it chooses the same act. [Block.lock](Block.lean) instantiates the earlier [selector proof](../access/Trap.lean) for exact permissions. A selector that reads only this invariant cannot first repeat and later switch or announce a halt. Invoking it again remains an independent question. The family of all possible words above is not a claim that one such selector produces them all.

The [F12 formulation](../active-existence/sources/spec/F12.md), [D6 amendment](../active-existence/sources/spec/D6.md) and [D7 register](../active-existence/sources/spec/D7.md) leave those decisions open. The remaining logical gap is a link from having a product to being required to use that product. Merely observing that it can participate, or that another positive act occurred somewhere, does not provide that link.

## Verification

[Commands and exit codes](evidence/commands.log) · [Final run](evidence/verification.log) · [Hashes](evidence/results.json) · [Independent audit](evidence/audit.json) · [Offline page test](evidence/page.log)

| Native source | Judgments | Evidence |
|---|---:|---|
| [RetainOrUse](RetainOrUse.obl) | 18 | [Run](evidence/RetainOrUse.json) · [Certificate](evidence/RetainOrUse.lean) |
| [RequiredActor](RequiredActor.obl) | 18 | [Run](evidence/RequiredActor.json) · [Certificate](evidence/RequiredActor.lean) |
| [Relative](Relative.obl) | 14 | [Run](evidence/Relative.json) · [Certificate](evidence/Relative.lean) |

All 50 native judgments passed. Each individually reversed control failed exactly at its own index. Lean 4.36.0 checked 45 new proof reports, 71 generated certificate reports and 68 rebuilt prior reports. No proof placeholders or added axioms. Dependencies were subsets of propext, Classical.choice and Quot.sound. The raw certify commands exited 2 because StandardComplexity was unavailable. Each checked certificate differs by exactly the removal of that unused import. Raw and adjusted sources and errors are in evidence/. The isolated evaluator uses the collection's obelisk-core stand-in. This work checks the stated dictionary and proofs. The compiler and missing dependencies have no new certification here.

The [independent audit](audit.py) examines 1,932 contexts with positive starting pairs and all spans of the fixed readings in dimensions two and four. In the 486 ambiguous cases with identification, it tests all 15,408 actor and partner combinations. It also checks 16,384 inventories in one four-dimensional geometry and all 8,191 binary histories through length 12 in both assignments. The [page test](test_page.py) checks both worlds on each of 127 button histories through length six at widths 360 and 1120.

### Replay

The archive contains the preceding identity package unchanged. Local supplement to shared-boundary research commit a633699f71fa0ee615bd8b0d62ae6daad56552aa on base 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. See the [prior replay](../identity/README.md#replay) for upstream prerequisites and pinned sources. Use Python 3.12 and Lean 4.36.0 on PATH. Run the [verifier](verify.py) from fixation/ with fresh output. It checks earlier proof source bytes and rebuilds the required identity modules. Two earlier modules were both named Residual. The verifier keeps the earlier active-existence certificate on the path and builds the order proof as LedgerOrder with its sole dependent import adjusted in a scratch copy of Self. No prior sources are overwritten. The final command uses Playwright with Chromium.

```sh
sha256sum -c MANIFEST.sha256
base=/workspace/scratch/obelisk
python -B verify.py "$base/boundary/replay" "$base/fixation/checked" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/order/release" "$base/turn/verified" "$base/orientation/verified"
python -B audit.py | diff - evidence/audit.json
python -B test_page.py | diff - evidence/page.log
```
