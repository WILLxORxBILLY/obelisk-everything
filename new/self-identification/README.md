# Does an active expression have to identify its own F22 state?

[Try the four possible births](index.html) · [Native example](Being.obl) · [General proof](Proof.md) · [Selection theorem](PositiveDecision.lean) · [Checks](#verification)

**No additional act of self-identification follows from existence.** A complete deterministic present already fixes what an expression would do on every allowed continuation. That is the sense in which it carries its F22 state. A record of comparisons it has actually made can leave that state ambiguous, even when it was positively produced and continues interacting positively while preserving exactly the same F22 class.

The strongest result here concerns selection. Suppose a choice procedure uses only its comparison evidence, and must terminate using only positive contacts on every possible input. Give it the entire history of actor labels and every comparison it can form internally from its original target, its initial marks and the actors it actually encountered. **It can identify the original F22 class on every input exactly when the initial evidence already suffices.** This holds even if individual contacts may change the class. [Proof and precise scope](Proof.md#4-what-selection-can-and-cannot-supply).

## 1. What the primitives require

[F1](../active-existence/sources/spec/F1.md) permits an item specified by its relationships. In the binary calculation an active profile x has some y with B(x,y) = 1, following [F2](../active-existence/sources/spec/F2.md) and [F8](../active-existence/sources/spec/F8.md). A native line has two distinct ends. Both notions are examined below. The [decision ledger](../active-existence/sources/PREMISE-LEDGER.md#L28) records a performed positive witness, new trace items with possibly old meanings, and selection from the present. Those commitments are retained.

The author material on [launch, private context and self-testing](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/obl-20261223/OBL.md#L432-L451) describes an instantiated expression with its own capabilities. It supplies no requirement to reconstruct every counterfactual response to exist. A private context may contain more than an exposed signal. A recognized session, an ordered construction trace and a class under a chosen future comparison are separate objects.

For a specified interface, let Qₓ(w) be the observation after continuation w. Then

    F22 equality       x ∼ y    iff    Qₓ(w) = Qᵧ(w) for all w.
    F15 identification by R     iff    R(x) = R(y) implies x ∼ y.

For partial calls the domains must also agree. These are [F21](../active-existence/sources/spec/F21.md), [F22](../active-existence/sources/spec/F22.md) and [F15](../active-existence/sources/spec/F15.md). A complete implementation state that determines outputs, permissions and updates meets this implication by induction. No call is needed to establish the implication. A decoder executed by the expression is a further task. See [SelfRecord.carrier](SelfRecord.lean), the [earlier deterministic formulation](../shared-boundary/PortSource.lean) and the [permission-aware version](../f22-stopping/Continuations.lean).

[F20](../active-existence/sources/spec/F20.md) distinguishes a continuation being available from one being enacted. If an actual birth has already occurred, the empty **suffix** makes no claim that the birth never happened. It leaves the future menu intact. No assumption of a permanent stop, clock or mandatory repetition is needed.

## 2. Four different states with the same history of positive comparisons

[Being.obl](Being.obl) has only two positive port pairs, a–b and c–d. All cross-pair entries vanish. The offered operations are production by a, c or d. Probe a is the only emitted bit. Use + for XOR. The construction is literal .obl.

```text
u = other(b,c)
v = other(b,d)
w = other(u,d)
p = produce(a,b)
q = produce(a,u)
r = produce(a,v)
s = produce(a,w)
```

In each alternative the production is a hit. Write x for its result. The two experiment columns below begin separately at the birth so that they describe different continuations of the same present.

| Birth | Profile | a now | a after producing by c | a after producing by d | Native F22 class |
|---|---|---:|---:|---:|---:|
| p | a+b | 1 | 0 | 0 | 1 |
| q | a+b+c | 1 | 0 | 1 | 2 |
| r | a+b+d | 1 | 1 | 0 | 3 |
| s | a+b+c+d | 1 | 1 | 1 | 4 |

A ninth case, zero, and the four profiles before the births complete a closed domain. The compiler gives five classes with labels 0,1,2,3,4,1,2,3,4 in source order. B(q,r) = 1. Thus even the two alternatives q,r compare positively to each other.

* **Existence and identity.** Every subsequent production by a is a hit. It toggles x and x+a. It changes the profile and preserves all three comparisons with a,c,d. The F22 class is unchanged at each step. The histories can have any finite length.
* **Self-testing.** The birth actor, its other operand and the result form the same positive three-element table in all four cases. Every past target is one of the two alternating values. The table of all these objects, with roles and order retained, is identical. [Internal comparison closure](SelfRecord.lean) proves that nesting other, turn, produce and comparison with these ingredients cannot reveal the missing difference. Processing equal bits with change cannot separate them either.
* **Complete counterfactual behavior.** Production by c or d leaves the a reading at one on a hit and erases the target on a miss. The two possible future answers therefore distinguish every row. The program checks that the tuple of original a,c,d readings and the compiled class cover each other. The a-only record fails that test.
* **One continuing target.** The first test by c or d sends two alternatives to zero together. They have the same preceding observations, same failed comparison and identical future thereafter. No adaptive continuation from the resulting target can recover the original class on all four alternatives. On a hit by c or d the other coordinate flips, changing the class. Thus only a can be used while preserving the same class step by step. This uses the existing total production on a miss. No positive birth is attributed to a miss.

The names p,q,r,s and the full input syntax are evidence for the outside check. If granted as identifying tags to the expression, they can distinguish alternatives. Likewise a direct comparison with each of c and d suffices immediately. Offering a production using a fixed label and exposing that label as a direct comparison input are distinct choices under [F12](../active-existence/sources/spec/F12.md). The conclusion concerns the evidence stated for each test. The hidden profiles are never removed from the complete private state.

Removing c and d from the menu would also change F22. The same native file checks that with only production by a the number of classes drops to two across the closed list, including zero. Keeping the future question fixed is essential.

## 3. Two controls and the native active line

**A contact that succeeds can be informative.** [OneHit.obl](OneHit.obl) offers productions by a and c. There are three classes. For an input with a reading one, an actual positive c production settles the missing c bit while preserving the class. On another compatible input it would miss and erase the target. A record certifying a positive hit supplies information. Choosing c with a guarantee of positivity on every such input would already require resolving the ambiguity. This is the distinction between a particular witnessed history and a uniformly successful policy.

**Loss is unnecessary for the counterexample.** [NoLoss.obl](NoLoss.obl) has turns only. The active inputs b+d and a+b+d compare positively to each other. Repeated turns by c are positive and preserve each of their different classes. The probe a stays at one. A turn by b separates them at that probe. Both turns are reversible. The distinguishing turn misses one alternative, leaving it intact.

**The native line has the same logical gap.** [DirectionGap.obl](DirectionGap.obl) takes four ports and all twelve ordered lines. AB and BA are active, including when obtained by successful compositions AC with CB and BC with CA. Every single-port incidence reading agrees between them, even if all four are supplied. AB admits BC and BD. BA admits AC and AD. The permitted next factors are disjoint. Thus the whole incidence tuple fails reuse, while the ordered endpoints determine the future. This uses the dictionary's permission-aware reuse judgment. There is no attempt to treat partial compose as a total profile call. Each line has two possible next factors, and existence alone chooses neither. The [line proof](../f22-stopping/Ports.lean) shows why the tip matters.

## 4. Exact limits on what a positive history can reveal

Use the earlier [fixed-menu reduction](../visibility/README.md#three-ranks-replace-the-search-through-futures). M is the span of comparisons relevant to the future. H supplies the observed probes. S is the span of H and the actors in a specified positive history. The starting profile can vary over the full generated space. Call a target live if some allowed continuation gives a positive probe. This is stronger than having some positive comparison somewhere in the dictionary.

For a live target, the complete internal comparison record of that history identifies the F22 state **if and only if M is contained in S**. A positive step by a preserves that same F22 class **if and only if B(r,a) vanishes for every r in M**.

Together these conditions sharply limit learning while keeping the class. Write R for the radical M ∩ M⊥. Even an arbitrarily long sequence of positive steps preserving the class can fill only the part of M in span(H) + R. If that span is smaller than M, successful identification from those contacts is impossible. In Being, M has dimension three, R is the a direction and two bits stay unresolved. All four possibilities remain.

[Proof.md](Proof.md) gives the exact count including dark alternatives, a test for which actors can ever participate under this constraint, and the positive selection theorem. These are conditional properties of the ordinary calls. No rule chooses the sequence, orders the actors by priority or permits copies of the target.

## 5. Consequence for execution and selection

1. An instantiated expression has a definite response behavior once its formulation is fixed. A complete private state already supports that behavior.
2. An actual positive occurrence can certify its actors and outputs. A named derivation can give still more information. The witness does not command another occurrence.
3. A choice based only on an ambiguous record must be the same in every alternative with that record. In a task requiring different next calls, this can make success impossible. The requirement itself does not follow from activity.
4. Even if full identification is explicitly required, an all-positive comparison procedure cannot uniformly obtain a missing distinction from its own agreed evidence. A successful strategy would need information already present elsewhere, a possible nonpositive result, or a different supplied interface.

The [previous erasure bound](../visibility/Experiments.md) continues to apply when full identification through total dictionary calls is the chosen task. Existence does not impose that task. The remaining open issue is what particular information and obligations an actual formulation supplies to the selector. The calculations establish no universal A1 or A2.

## Verification

[Commands](evidence/commands.log) · [Replay summary](evidence/verification.log) · [Source hashes](evidence/results.json) · [Independent audit](evidence/audit.json) · [Page tests](evidence/page.log) · [Manifest](MANIFEST.sha256)

| Source | Passed | Native output | Checked generated source |
|---|---:|---|---|
| [Being](Being.obl) | 22 | [JSON](evidence/Being.json) | [Lean](evidence/Being.lean) |
| [NoLoss](NoLoss.obl) | 15 | [JSON](evidence/NoLoss.json) | [Lean](evidence/NoLoss.lean) |
| [OneHit](OneHit.obl) | 11 | [JSON](evidence/OneHit.json) | [Lean](evidence/OneHit.lean) |
| [DirectionGap](DirectionGap.obl) | 14 | [JSON](evidence/DirectionGap.json) | [Lean](evidence/DirectionGap.lean) |

All 62 native judgments passed. Reversing each judgment alone produced 62 failures at exactly the expected positions. The collection's isolated evaluator uses an obelisk-core stand-in. All four raw certify calls exited 2 because StandardComplexity is unavailable. [verify.py](verify.py) removes exactly its unused import and checks the resulting generated files with Lean 4.36.0. The raw sources, errors, checked versions and successful logs are retained. No theorem text changed.

There are 87 generated dependency reports and 30 supplemental theorems, with dependencies limited to subsets of propext, Classical.choice and Quot.sound. The supplemental proofs cover internal term equality and identification in annihilator form, positive histories, preservation and hidden displacements, the uniform selection equivalence, and [links to generated examples](NativeSelf.lean). The dimension formulas and the construction visiting all accessible actors are proved in [the mathematical note](Proof.md). No claim of an end-to-end formalization of the entire note is made.

The [independent audit](audit.py) used explicit transition refinement on 4,232 exhaustive unit-mask systems through three ports, 800 seeded systems and the four-port example. The total was 67,072 profile instances across 5,033 systems including degenerate and vacuous controls. It checked 37,789 live inputs, 71,682 positive actor cases and the reachable histories and rank predictions. There were 172 live inputs in the seeded sample for which a particular returning history could supply the missing information. The [offline browser test](test_page.py) checked 1,096 words at both 360 and 1120 pixels, including 128 consecutive positive productions.

### Replay

Local supplement under new/self-identification in WILLxORxBILLY/obelisk-everything at research commit a633699f71fa0ee615bd8b0d62ae6daad56552aa, descended from 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The archive includes the 838 files of Obelisk-Visibility.zip unchanged. That archive has SHA-256 10db1f772ef1e32387aeaab6299274b5ca58119162bda063dae50232054884c9. The 47 files under f22-stopping/ come unchanged from Obelisk-F22-Stopping.zip, SHA-256 6b9640c6fc469b282ab5aefb40368dc27089f756d42f325b3db2c390e38df6bb. See the [earlier source receipts](../active-existence/sources/receipts.json) and [visibility study](../visibility/README.md#replay) for provenance and the prior builds.

From self-identification/ with Python 3.12, Lean 4.36.0 on PATH, and the earlier isolated build directories available, run the following. Substitute the actual prior build paths where necessary. The new build directory must be fresh. The page check uses Playwright and Chromium.

```sh
set -eo pipefail
sha256sum -c MANIFEST.sha256
base=/workspace/scratch/obelisk
python -B verify.py "$base/boundary/replay" "$base/self-identification/fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified" "$base/five/final" "$base/accessibility/checked" "$base/visibility/verified"
diff evidence/results.json "$base/self-identification/fresh/evidence/results.json"
python -B audit.py | diff - evidence/audit.json
python -B test_page.py | diff - evidence/page.log
```
