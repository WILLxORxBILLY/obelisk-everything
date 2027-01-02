# Positive contacts can regenerate their own firing record

[Interactive experiment](Explore.html) · [Construction and proof](Proof.md) · [Finite transition theorem](Finite.md) · [32 executable words](Words.md) · [Replay](replay.py) · [Checksums](SHA256SUMS)

**Yes, under the supplied unique-contact law.** In a finite connected graph the same positive contact that first changes the data writes a flag. A later positive contact needs the flag to determine which sender can act. Two more contact pairs finish restoring the initial configuration. No outside record, sender schedule or reset enters the dynamics. The initial topology and one route bit are supplied.

![Direct versus expanded exchange and exact distance](Cycle.png)

## I. What the law forces for these preparations

A 235-vertex graph has two disjoint 48-contact orbits. At every step exactly one ordered pair can act. The starting graphs differ only on the edge R to the common receiver D. Both enact a swap at each of four phases of the [original eleven-participant clock](../organization-from-contact/Theorem.md). The original clock is an induced subgraph. Its original participant acts with the original witness in every block. At phase 11, direct exchange holds the equal data fixed while expanded exchange moves the data twice and returns them to 11.

After 42 contacts the entire distinction is on a single relationship, D–F. Both prior route and parity links are blank. In one graph the next enabled sender uses F itself as its sole lower-degree witness. In the other, a different sender uses K3. At 44 only D–Q differs. At 46 only D–R differs. At 48 both full graphs are exactly back at their own initial states. Lean proves return at \(48n\), the same cut at \(48n+42\), and recovery from that cut for arbitrary natural \(n\).

![Witness and intervention record](Transfer.png)

## II. What remains distinguishable under which observation

The data endpoints, all-positive contact count, and even the complete instantaneous graph minus F at 42 fail to recover the original route. The two histories can be distinguished if the changing senders are visible. Replacement of F by its complement at 42 lands exactly on the other orbit. The six following contacts regenerate the opposite preparation. The 32 control trials show that the next route computes parity of all four consumed records. Original graph data, substituted records and postprocessed observations are distinct in the receipts.

The signed distinction also matters. [A shared 163-site Pauli realization](Signed.obl) gives exactly the single-site receiver differences \(+X_F,+X_Q,+X_R\), then an exact signed return for each route. Keeping all generator labels independent instead leaves an invisible radical displacement after one lap. The proof gives both calculations.

![Graph and signed recurrence](SignedReturn.png)

## III. What must be supplied

At the cut one bit is necessary and sufficient on the two natural cases. An accessible binary difference is indispensable if a deterministic continuation must distinguish the alternatives. Retaining F achieves that bound. The graph uses many auxiliary vertices to implement the operation. The one-bit result concerns information at the cut and establishes no minimum size for a graph or circuit. The rule includes commitment to take the unique admissible contact. Nothing in the construction selects two different histories from identical complete inputs. It gives no physical phase-access theorem.

## IV. The next reduction

Every finite deterministic update table admits a four-contact realization with table-dependent wiring. See the [general proof and resource counts](Finite.md). Both many-to-one and persistent dynamics are therefore possible. A sharper problem is **formation of the wiring**. Given a fixed initial family, such as connected edited rings under the same law, can a reachable recurrent class exhibit the same single-link switch and restore all auxiliaries? Specify which initial changes are allowed, measure their cost, and require a common induced clock. A truth table compiled into the initial graph would not answer that question.

## Evidence and reproduction

| Evidence | Exact scope |
|---|---|
| [Probe.lean](Probe.lean) · [134 axiom reports](probe.log) | Imports Obelisk. Checks the reduced static row and lower-degree masks against every reachable changing row, with the unique sender, witness and successor. Proves recurrence, firing, erasure obstruction, recovery and both switches. |
| [Logic.lean](Logic.lean) · [four reports](logic.log) | Boolean firing identities, parity feedback, guard arithmetic and iteration given a simulation. |
| [Machine](machine.py) · [Independent audit](audit.py) · [Results](audit.log) | Full graph equivalence to the reduced masks, connectivity, literal menu, clock, original Fusion outputs. Mask extraction and the singleton bit trick have independent finite checks. The graph-to-mask translation is outside the Lean kernel. |
| [Endogenous.obl](Endogenous.obl) · [Compiler](compile.py) · [Receipt](compile.log) | Interpreter computes selection and writes on both initial cases with 538 judgments. There are 42,991 written `change` calls and 35,668 `other` calls including zero formation and diagnostics. These are source counts, not minima. |
| [Graph turns](turns) · [Intervention](Intervention.obl) · [Runs](language.log) | Native three-argument `turn` on 20 overlapping slices, 48 updates each. Each slice includes D and all 40 actual senders of that route. Every mutable edge appears. Omitted cross-slice edges are static. Selection is checked on the full graph separately. The 11 intervention judgments evaluate the controlled table. |
| [Signed words](Signed.obl) · [Check](signed.py) · [Receipt](signed.log) | Actual `word` and `enact` results checked externally, including signs and all static and dynamic commutation data. No emitted Lean certificate is assumed. |
| [Dictionary](dict.json) · [All words](Words.md) · [Resource definitions](../organization-from-contact/Complexity.md) | The interpreter's 32 words with signatures, deterministic rules, cost fields and executed examples. The five distribution examples exercise additional vocabulary independently of the dynamics. |
| [Native job](core.json) · [Receipt](native.log) · [Prior cases](prior.log) | Core and local recovery, frozen replay of the matching pinned job, and replay of nine upstream programs. |
| [Interactive source](viewer.in) · [Viewer test](viewer.log) | Recomputes states from adjacency with the one-receiver reduction. All states and intervention choices checked in Node. Each static figure also has a vector version in [Cycle](Cycle.svg), [Transfer](Transfer.svg) and [SignedReturn](SignedReturn.svg). |

Run in this folder on the prepared workspace with Python 3.12, Node, the pinned local binaries and Lean 4.36.0. Default replay regenerates the mathematical outputs, SVG and viewer locally, checks interpreter and solver receipts and calls each Lean file separately. The quick option skips fresh Lean and the new native recovery jobs. To regenerate the optional PNG previews use `osascript -l JavaScript preview.js` on macOS. PNGs are presentation copies. The manifest includes the saved images, source files, slices and receipts, excluding scratch and the manifest itself.

```sh
python3.12 -B replay.py
shasum -a 256 -c SHA256SUMS
```

[Full replay log](replay.log) · [External pins](Inputs.sha256) · [Prior session concordance](../organization-from-contact/Concordance.md). No Lake build is run.

