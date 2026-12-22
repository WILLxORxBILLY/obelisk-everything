# When must a contribution become a source?

[Step through both answers](Exchange.html) · [Necessity](Necessity.lean) · [Vacancies alone](Vacancy.lean) · [The rule](Router.lean) · [Repeated operation](Repeat.lean) · [Native checks](native-new.log)

The participant that received the contribution has to be able to act back on the history that produced it. That conclusion holds in the uncalibrated four-site experiment below. A static rule can make the comparison run indefinitely, with the same vacancy answer every time. The rule needs more information than vacancy locations.

## The observations and the question

Start at any comparable board from [the earlier study](../provenance/README.md). On the first field U holds the original history and A holds the contribution. V and B are on the other field. U and A have the same visible label. All three original contacts remain available. The upper-case direction is the production direction. Lower case exchanges the two roles on the receiving field.

| Contact | Production | Exchanged |
|---|---|---|
| D | A receives from U,V | d writes U from A,V |
| F | B receives from V,U | f writes V from B,U |
| C | A receives from U,B | c writes U from A,B |

The previous normal form is (u, ±u, v, b), where b is the ordered formation from v,u. All 96 active source pairs in Q₈ × C₂, both formation orders and both stationary write orders are admitted. No reference tells the observer whether the orders agree. The earlier cut theorem says that with B,V held fixed, replacing U by A can be a movement of the division exactly when A equals U. We call the minus case extension. This is a statement about the net product. It cannot tell whether an earlier change was later cancelled.

## Why exchange is forced

[Exchange.required](Necessity.lean) allows the exact production schedule, the previous forward record, and the entire future tree of D,F,C,f requests. All six permission flags are visible at every step, including d and c. Two possible boards after D,F,C are (9,9,10,7) and (9,13,10,3). One preserves the product and the other changes it. Their visible labels and permissions agree after every finite continuation in the restricted set. The proof couples both evolutions by changing the quaternion sign at A and B for odd visible labels. The [independent enumeration](sink.py) reaches 56 paired states from the initial vacancies.

Thus on these indistinguishable cases a successful strategy must actually let A contribute to U through d or c. Even reversing V and B fails on its own. Either d or c suffices with an additional permission reading, and four repetitions restore the tested register. With the relative order supplied in advance, the earlier forward probe alone suffices. No universal claim about all two-field systems follows.

## Why the vacancy is insufficient

[Exchange.noClock](Vacancy.lean) considers every deterministic map from the four current vacancy flags to one of the six requests. A blocked request leaves the board unchanged. There is no state variable for the previous request or its result. Even an outside reader watching all vacancy patterns and all success or refusal answers forever sees identical responses on the two witnesses, for every such rule. The proof checks a finite transition table and extends it by induction to arbitrary time. Starting full, only the full mask and the V-vacant mask are reachable under these rules. The first four steps and a repeating block of four suffice. The proof also gives a one-bit distinguishing refinement. Choosing a fallback after seeing an unavailable write already uses additional information.

## A clock-free construction

Allow only D,F,C and c. At each step use the four current permissions in that order, whether A is vacant, and whether U and B have equal visible labels. The [fourteen encountered input rows](selection.json) select one write. U belongs to all three contacts. The construction supplies access to their current readings and a fixed decision rule. It does not prove that independently acting contacts can assemble those readings or that raw eligibility alone selects the next write.

The rule has no access to the answer, the signs, the order conventions, a counter, a previous reading, or a scheduled list of writes. The strings below are traces **after** applying it.

| Product effect | Orders | Resulting writes until full return | First field vacancy |
|---|---|---|---|
| Redistribution | Agree | cFccFc | U |
| Redistribution | Disagree | ccDccD | U |
| Extension | Agree | cFCFDc twice | A |
| Extension | Disagree | ccDCFFCD twice | A |

For extension the first half changes the sign of U and changes the reference board accordingly. Stopping when visible labels recur could miss that sign. The full cycle restores every history. A separate vacancy at B can occur during the operation. The readout uses only U and A. The current rule has no automatic halt.

[Trace0](Trace0.lean), [Trace1](Trace1.lean), [Trace2](Trace2.lean) and [Trace3](Trace3.lean) check the finite segments against the actual write operation. [Walk](Walk.lean), [Half](Half.lean), [Repeat](Repeat.lean) and [ReturnOrder](ReturnOrder.lean) prove the general return, legality, eventual correct vacancy and absence of the wrong vacancy at every step. The exact enumeration checks 768 starts. It also checks that each reached state has only one predecessor within the union of the relevant cycles for its law.

## How much order is determined?

[The search](solve.py) branches on the legal moves the first time a reading occurs. It reuses the assigned move on every later visit, including in the other test cases. It discards runs that repeat a state other than their start, return without a report, or expose the wrong first-field vacancy. There is no depth cutoff. Equal readings across the four tests must use the same decision. Counts identify policies by decisions on reached readings. Arbitrary off-trajectory entries do not count as additional solutions.

The small search uses u=9, v=10, the native stationary law, both formation orders and both signs. Any universal policy must solve this subset. With the six specified observations and four allowed writes, only one reachable policy survives across both possible assignments of answers to U and A. It works on every other active pair too. Each input is necessary within this menu. [Rows](Rows.lean) gives a collision and matching single-bit repair for deleting each column of the attained table. This counts offered observations, not stored bits or an unrestricted minimum information cost.

[The broader search](expanded.json) admits all six actions, all six permissions, four vacancy flags and all pairwise visible-label equalities. On the same four representative tests it finds 576 policies per output assignment. Of these 450 start with d and 126 with c per assignment. Every universal solution of this broader kind must therefore start by exchanging A and U, because all comparable starts share the same initial observations. The four-case counts are not a claim that every one of those policies passes the 768-case check. The search counts and uniqueness are computational results, separate from the kernel proofs of necessity and the working cycles.

## Verification

Run `sh replay.sh` from here, or add `--controls` to replay the earlier fixtures as well. The [native](selection-receipt.json) and [local](selection-local.json) Obelisk decoders check the finite repair problems. The [driver](certify.py) tests every cycle and both searches. [Basis](Basis.lean) extracts the prior definitions into a separate namespace to limit import cost. [The extraction check](basis.py) compares them with the source definitions and uses the v7 quaternion operation and recovery theorem directly. The necessity proof imports the earlier work. Each new lower bound and exact repair is applied through Obelisk.recovery_iff_constant_on_fibres.

The viewer uses [saved exact traces](traces.json) and the six observations to look up each action. Navigation is separate from the action rule. Its controls were checked in a DOM stub.

### Checking on a machine with a busy shared cache

The [full necessity proof](Necessity.lean) compiled against the earlier study. The machine stopped the combined Obelisk registry import during the axiom audit. The default replay instead uses [a compact proof](Compact.lean) on comparable inputs in the already proved normal form. It checks the same coupling, collision and repair with the same contact definitions. [CompactProbe](CompactProbe.lean) lists the statements covered in this smaller build. The full registry probe is available via `sh replay.sh --registry`. All Lean runs use Lean 4.36.0 with `lean -j1 -DwarningAsError=true`. This is a side study. No live registry or predecessor file was modified.

The [compact audit](compact-proof.log) passed on 27 statements including the guarded recovery theorem. Dependencies are limited to propext, Classical.choice and Quot.sound. The standalone [viewer check](verify-view.cjs) tests all eight displayed traces and 192 pairs of viewer states.
