# What can persist without being needed?

[Run both histories](Witness.html) · [Kernel audit](Probe.log) · [Exact calculations](sensors.log) · [Recovery costs](repairs.log)

An interaction can write a distinction even if every future response available at the boundary is independent of it. Reversibility can prevent the device from erasing that distinction. An implementation designer can omit it altogether. Those statements concern different operations.

## 1. A distinction written by the interaction itself

Use the [preceding calibrated mixed write and persistent models](../common/README.md). A distinct destination adds the result of a mixed contact by visible XOR. A, B and C are the three active commands. The letter names denote chronological execution. A mixed pair of unequal active sources can deliver any command, and the [source banks](../common/Boundary.lean) remain untouched. Assume these contacts can be selected. No ordering rule follows from the construction.

Let the foundation of the register be the existing 16-state quaternion model Q. Give the implementation a further internal coordinate modulo m, initially zero. Each crossing from visible blank to A increments it, each reverse crossing decrements it. No other edge changes it. The same local write updates both coordinates. The capacity, edge choice and transition rule are explicit model choices. There is no external log, clock or independent operation on the extra coordinate.

| Six contacts | Final Q | Extra coordinate for m = 2 |
|---|---|---|
| ABCCAB | Identity | 1 |
| CABCAB | Identity | 0 |

Both start at the exact same state and each uses every command twice. They can be distinguished during formation. The readout question begins afterward. Repeating these blocks gives m different results with the same Q record, common length 6(m−1), and exactly 2(m−1) occurrences of each letter. [Silent](Silent.lean) checks all m ≥ 1. From each of these blank positions one can execute the same word reaching a desired Q value. That word just translates the extra coordinate, so all m possibilities remain.

The register still passes fourth-power return, repeat and triangle persistence, order sensitivity, alternating-loop persistence and triangle-versus-repeat separation. Dropping the coordinate recovers Q and all these requirements. The full Q record is assumed accessible for the negative result, which is more information than the visible label alone.

[Readout](Readout.lean) proves the following claims.

* Every continuation word gives identical Q outputs. For a network of these registers, even adaptive selection of further mixed contacts from all current Q records produces the same exposed evolution. The proof covers finite branching protocols with no bound on their depth. The simulator works also when the protected register is a source. Idle input does nothing.
* Each write is injective. A protocol starting on equal exposed boards takes the same branch and cannot merge distinct full inputs. In particular it cannot reset the distinction while returning every other register exactly. This also explains why physically deleting data and designing a smaller model are different.
* A single supplementary readout distinguishing all m cases requires m possible values. The coordinate attains this bound. With binary answers that gives exactly b bits when m = 2^b. The [native calculations](repair-native.json) and [local suite](repair-local.json) confirm the offered binary minima from one to four bits.
* If an exact initial-state test is supplied, every reachable internal state of any such fourth-power machine can be distinguished. Undo a candidate preparation by reversing its letters and applying each three times. Only that candidate passes the test. Undo the probe to restore the register. The yes/no test is an added observation. Mere obligation to restore borrowed registers supplies no answer signal. The decoder uses the response profile of potentially many probes.

This establishes a means of storage in reversible models. It establishes neither material hardware nor the observability of a distinction behind a stipulated interface.

## 2. Removing every dispensable state still allows arbitrarily large machines

Here the required interface is the visible label together with the persistence inequalities. A compression means a function of the existing state, such that equal compressed states still give equal compressed states after each common command. It cannot reconstruct information from a separate history tape.

For k ≥ 0 take N = 2^(k+3) slots over each of the four visible labels and H = N/2. Write the usual visible result. Add the following amount to the slot modulo N.

| Edge | Increment |
|---|---:|
| Blank to active | 0 |
| Active to blank | H |
| A to B, B to C, C to A | 1 |
| Opposite active direction | H−1 |

A repeated command advances by H, and four copies return exactly. Reduction of the slot modulo four verifies the remaining inequalities. At blank the word ACBAA advances exactly one slot and returns visibly to blank. This makes all 4N states reachable. [Rings](Rings.lean) and [Cycle](Cycle.lean) give the construction and arithmetic.

Suppose two different blank slots at separation d could be identified. Running ACBAA repeatedly translates the identification to every starting position. Transitivity then identifies positions at every multiple of d. For a power of two N, some multiple of any nonzero d modulo N equals H. Thus AA would be indistinguishable from doing nothing. An active pair can be sent to blank by the same command, so it cannot be merged either.

[noMerger and historyBound](Irreducible.lean) prove this for **all** k, even when only AA persistence, visible labels and well-defined updates must survive. These implementations have 32, 64, 128, … states. The 16-state Q implementation satisfies the stronger requirements. A smallest realization and one that cannot be compressed further are different concepts.

## 3. Two valid simplifications can conflict

On the enlarged machine with m = 4, write the state as visible label, Q slot s, and hidden coordinate d. Keep the visible label in both designs.

* The 16-state design retains s.
* The 32-state design retains s XOR floor(d/2) and d mod 2.

Each design has well-defined reversible updates and satisfies all persistence tests. For an intermediate history w that returns Q to identity and puts d at 2, the first design equates w with the empty history. The second equates w with AA. Any record derivable from both equates AA with empty. This violates repeat persistence. [Conflict](Conflict.lean) proves that no common further reduction satisfying the tests exists. The native witness uses ABCCAB twice. Lean follows it with CABCAB, which leaves this endpoint unchanged.

If a full Q readout is independently required, the second design is excluded. With a fixed observed output and specified transitions, equality of all future responses gives a unique observational quotient. Requiring a list of inequalities alone leaves this latitude.

## Verification

Run `sh verify.sh` in this folder, or `sh verify.sh --controls` to include earlier fixtures. Earlier files copied here support those controls. The six new Lean modules use [the preceding study](../common/README.md) and the read-only v7 cache. Lean 4.36.0, one job and warnings as errors. Both [direct](Direct.log) and [full registry](Probe.log) audits checked 52 declarations including three prior results. The only dependencies are the permitted standard axioms. No live registry edits.

[The exact script](sensors.py) exhausts reachable states, words in the persistence tests and pairs of states sharing a visible label at total sizes 32, 64 and 128. For each proposed pair it closes equalities under all three commands. In the cyclic family it suffices to check AA. For the enlarged Q family it checks all persistence tests. This is a count of allowable initial pairs, not a count of entire quotient machines. Both Obelisk engines [compute](sensors-core.json) [future partitions](sensors-local.json) for the visible, exact-blank and Q sensors. The [interactive example](Witness.html) was checked in Node against all 96 transitions of the two-value example, both probe choices and six continuations. No browser screenshot was taken.
