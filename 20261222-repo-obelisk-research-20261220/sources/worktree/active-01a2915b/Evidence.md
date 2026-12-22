# Proof audit and replay record

**Claim reviewed.** The named comparison, crossing and continuation rules plus the aligned shared port compel active return on every workspace input. **Verdict — refuted.** The one-state flip already emits 1 without restoration. The two-turn realization is the smallest example that also succeeds actively on one start. This is a self-review of the files in [the revision list](revision.sha256). No independent referee or experimental apparatus is involved.

[Proof](Proof.md) · [Signed extension](Signed.md) · [Interactive 3D](index.html) · [Preview](preview.png) · [Run log](check.log)

## Dependency and obligations

The [frozen primitive specification](../../obelisk-v7/core/Obelisk/Primitives.lean) fixes the admissible boundary geometry. The [author F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md) selects equality. [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) and [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) supply the pairing, reversible turns and factor preservation. [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) supply the future test and quotient. The [aligned source](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/RECOUPLING.md) and [preceding study](../complete-01a2915b/Proof.md) supply the experimental identification. The [mixed-port study](../reference-01a2915b/Boundary.md) fixes the comparison table. The [actual square](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) and [central word](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean) act on identified binary records. Their automatic enactment is not claimed.

| Obligation | Status and evidence |
|---|---|
| Realize the two-turn counterexample | [Star](Star.obl) computes its input plane, [Turns](Turns.obl) checks both directions, and [Return](Return.obl) exposes the collision. [Kernel certificates](Star.cert.json) and [cross-check](audit.py) cover the finite judgments and computed columns. The language operation covers tests recovery. Equality of actual numeric columns is checked separately. |
| Arbitrary shared bijection, bare XOR | [Probe.lean](Probe.lean) proves the forced pair, universal obstruction, failure of recovery using the imported fibre criterion, and the attaining decoder. |
| Allow moving records and one future probe | The same file proves the local bit law, source condition, continuation chain and injective orbit. [Lean output](proof/lean.log) lists all ten new results and three imported theorems. Only propext, Classical.choice and Quot.sound occur. |
| Sharp count, classification and finite support | Written deductions in [sections 2–5](Proof.md), checked by [enumeration](native/scan.py) and [balance checks](native/balance.py). Local constraints are kernel checked. No claim that Lean formalizes the global enumeration formula. |
| Rule out alternate explanations | [Routing controls](native/routing.py) give long delay, a genuinely infinite exception and the [16 middle-gate replacements](native/distinct.json) among 576 ordered pairs with both starts active and restored. Infinite verification is by the formulas. The bounded check from −10,000 to 10,000 is a sanity check. |
| Add histories only as an explicit additional assumption | [Written field proof](Signed.md) uses ordinary inversion, two distinct blank conventions and finite block dimension. [Additional block tests](native/blocks.log) include noncommuting factors. These are algebraic tests without a positivity or measurement postulate. |

## Computation provenance

[Mathbox contract](contract.json) · [Validated manifest](computations/scan01/manifest.json) · [stdout](computations/scan01/stdout.txt) · [results](computations/scan01/table.json). The run status is completed. The manifest covers the deterministic Python scan only. Its result is finite supporting evidence. The independent code paths in the same self-review check both explicit round trips and the structural formulas.

- [Scan](native/scan.py) traverses the permutation group exactly via permutations of the 2d distinct integer images. The inverse uses an image lookup. It checks the normal form gate by gate, cardinalities against factorials, and F19 conjugation and braid on all 64 triples of the charge plane. It separately performs prime-field inversion and sums over intermediate labels. Finite field checks use modular arithmetic throughout. [Block generation](native/blocks.py) checks predicted families, without claiming an exhaustive search through all 4 by 4 matrices outside the binary field.
- [Route counts](native/routes.log) cover 155,714 transport cases for d=1,2,3, summing (2d)! times (d!)³. Each of the three reachable input pairs of the router is assigned an independent permutation. The fourth pair 01 cannot occur. Some permutations differ only on unused rows. These are parameter counts, not counts of distinct observed behaviors. [Balance](native/balance.log) checks the stronger count on this family and 41,066 bare gates. Enumeration and written proof share the declared port order.
- [Core and Local](native/core.py) check the [lost bit](native/pair.receipt.json), [next-response memory](native/delay8.receipt.json), and exact repair costs on all 746 bare gates through d=3. Distinguishing signed local imbalance given y takes both forward and inverse replies in the menu of six observed triples, with [minimum two](native/imbalance.receipt.json). This is a different target from decoding the start at the final cut. The [force graph control](native/fold0.receipt.json) and [contrary](native/fold1.receipt.json) check the reduced Boolean incompatibility after identifying the failing companion. They do not discover the universal theorem.
- The [checked launcher](native/launch.py) runs the frozen Core twice per request, repeating with the returned expected SHA-256. The audit compares the entire returned results. [21 checked requests](native/core.log) include the additional imbalance request in its [separate log](native/balance.log). The single 720-step request hit an [array limit](proof/array-limit.log), resolved by 12 batches of 60. The [d=16 probe request](proof/probe-limit.log) also exceeded a native limit. Core and Local delay checks are reported only at 2, 4 and 8. The Python path check covers 2 through 16. The [replay list](proof/replays) contains 427 checked predecessor requests from the [selected route](replay.py). The [canon and rival queries](canon.sh) are targeted, not a full review of every Codex session.
- [UI tests](test.cjs) rebuild the inverses independently in JavaScript and check every displayed path and aggregate emission and exact-failure count. They exercise 2,640 paired views across 54 settings. The desktop preview was rendered and inspected. Spacing in the two rotatable plots encodes discrete labels or composition order. The tables remain exact when projected lines overlap.
- nDot queries for fusion defect, recoupling and braid yielded no matching source. No external physics claim or literature-priority claim enters the proof.

## Reproduction

Run from this folder on the shared machine. The first command rechecks the existing bounded-run manifest, reruns its scan and compares the table byte for byte, then verifies all new computational tests. Full mode also regenerates the guide queries, predecessor receipts, Lean checks and three dictionary certificates. The third command produces a new Mathbox record in an unused subdirectory. The last renders the preview with a temporary Chrome profile and mock keychain.

~~~sh
bash verify.sh
bash verify.sh full
bash experiment.sh scan02
bash inspect.sh
~~~

[Verification script](verify.sh) · [Compiler invocation](proof.sh) · [Protocol](../SIDE_STUDY_PROTOCOL.md). No Lake builds. The frozen packages are read-only.

## Remaining obligation

The decisive comparison is whether the actual boundary admits the same reciprocal at both locations, a closed initial population, and the blank response used here. Under those conditions one can falsify the finite definite-label model by observing more emissions than weak failures. An excess does not by itself establish a specific replacement law. To infer the signed family one still needs addition on a common complete output and the specified return experiments. The proof does not supply a physical realization of that addition.
