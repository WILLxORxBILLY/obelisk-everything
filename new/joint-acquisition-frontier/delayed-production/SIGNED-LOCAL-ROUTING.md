# Coherent signed local routing: exact gate lengths and charge obstruction

January 1/2, 2027. Supplement to the [whole-board synthesis](../WHOLE-BOARD-CONVERGENCE-20270102.md). Independently checked finite mathematical model, not a native or physical execution.

## Scope and statement

Start with the six-phase guard of [same-slot executor](SAME-SLOT-EXECUTOR.md). The target phase p changes to p−1 mod 6 iff p−j=2 mod 6 (j is the scheduled actor phase), otherwise it stays unchanged. Inputs are phases 0 and 3; unchanged control actors X,Y and six unchanged stock actors are available. A fixed schedule is independent of inputs. Require each local step, on target plus unchanged scheduled actor alone, to admit a reversible extension **on the occupied code paths**. Do not supply an occurrence record, other input access, or writable scratch.

**Theorem 1.** Minimal fixed-word lengths under this contract are NOT 6, CNOT 20, Toffoli 36. The same minima are achieved if all six stock steps must use the single fixed family of signed quarter rotations R_j on the orthonormal phase basis, taking |j+2> to |j+1>, |j+1> to −|j+2>, and fixing the other four basis vectors. Controls act block-diagonally according to their current phase and are unchanged. The 36-step word gives an exact coherent logical Toffoli in this stipulated real orthogonal representation.

This strengthens the classical shortest-word result (6,19,27) without treating the additional representation as a derived native operation.

## Exact obstruction and construction

The 27-step classical Toffoli is:
```
1 0 4 3 2 1 5 4 3 2 X Y 5 0 1 4 3 2 X Y 1 5 0 4 3 2 5
```
At attempt 12 the actor is Y=0. For starting target 0 and X=0 versus X=1, the current target phases are respectively 1 and 2. The same local actor must map both to phase 1. Those orthogonal local inputs cannot be mapped to the same unchanged actor and same target by an isometry with no other output. The full three-register states are distinct; the failure is at the declared local interface. The exact replay detects three collision steps (12,20,21).

```mermaid
flowchart LR
    A["Target 1; Y=0"] -->|miss| C["Target 1; Y=0"]
    B["Target 2; Y=0"] -->|hit| C
    D["Target j+2"] -->|R_j| E["Target j+1"]
    F["Target j+1"] -->|R_j| G["− Target j+2"]
```

Instead use:
```
1 4 3 2 X 5 0 1 4 X 5 Y 2 3 4 5 0 1 X 2 1 Y 2 3 4 5 0 1 X 2 1 4 3 2 Y 5
```
The reverse leg j+1 is **never occupied** at the moment of a scheduled R_j on any of the eight input codewords. Every forward path therefore agrees exactly, with positive sign, with the native-sized hit/refusal rows. The endpoint phase pairs are (0,3) for (X,Y)=00,10,01 and (3,0) for 11. By linearity, arbitrary superpositions of the logical codewords are mapped as Toffoli with no relative sign. The word can be iterated on the code. The positive contact totals remain 12,12,12,9, independent of target bit; the construction does not make actual occurrence indistinguishable to an observer.

For k controls, store the ordered two current target phases for each of 2^k control assignments. Try every one of the 6+k scheduled actors. Group occupied phases by the actual actor phase j. The required local hit/miss map is injective on that live support iff the two merging legs j+1 and j+2 do not both occur. This is necessary for an isometry and sufficient for extension to a permutation of the six basis states. The stronger fixed R_j test excludes occupancy of j+1 altogether. Breadth-first search with either test yields the stated exact minima. The independent checker searches until the target is dequeued, so discovered counts include some states enqueued at the next depth, not just the frontier at first discovery.

| controls | min any local permutation extension | min fixed signed rotation | discovered relaxed | discovered strict |
|---|---:|---:|---:|---:|
| 0 | 6 | 6 | 17 | 17 |
| 1 | 20 | 20 | 522 | 522 |
| 2 | 36 | 36 | 99,337 | 71,678 |

Replay: [signed-local-replay.js](signed-local-replay.js) checks the old and new words independently, all code inputs, all intermediate phases, exact collision positions, all six finite minimum searches. The CNOT word returned by the search is `1 0 4 5 X 2 1 0 3 4 5 X 2 1 0 3 4 5 X 2`.

## Theorem 2: no nontrivial locally conserved additive charge for the full supplied quarter-rotation library

This is stronger than an obstruction for diagonal phase charges. Let Q be **any Hermitian target observable**, not assumed diagonal. If every R_j commutes with Q, then Q is scalar.

Proof: R_j^2 changes sign on exactly the coordinate plane spanned by |j+1>,|j+2>, and is identity on its complement. The six squares commute. Their joint eigenspaces are precisely the six single coordinate lines: each phase is incident to exactly two distinct consecutive edges of the six-cycle, and no other phase has the same pair. A Q commuting with all R_j commutes with every square, hence is diagonal in these lines. Commuting with R_j then forces the two adjacent diagonal entries equal. The graph is connected, so all six entries are equal. QED.

In particular, if a physical implementation conserves an additive total charge Q_target + Q_actor, the actor returns unchanged for every target input in each globally defined stock rotation, and there is no compensating auxiliary degree of freedom, the induced target operator must preserve Q_target. The theorem then requires that charge to be degenerate throughout the six-phase carrier. This remains true even if charge was initially proposed in a different basis. A five-edge path on six vertices suffices by the same argument, since incidence signatures remain distinct and the path is connected. The conclusion does **not** constrain arbitrary relational/nonadditive charge, conservation only on the logical input subspace, or implementations that exchange charge with another carrier. Any such proposal needs an explicit law and resource entry.

On the weaker live-path-only contract a diagonal target charge still must be constant if the actors do not exchange charge and every successful edge conserves that additive quantity: a 12-hit branch traverses all six edges twice.

## Theorem 3: externally readable occurrence remains a coherence obstruction

Suppose a proposed physical implementation outputs the correct logical basis vector for each input, but also produces normalized environment states |e_0>,|e_1> for two different control settings. For the equal superposition of those logical inputs, the reduced output differs from ideal coherent output by a Hermitian two-by-two matrix with zero diagonal and off-diagonal (⟨e_1|e_0⟩−1)/2. Its trace distance from the ideal is |1−⟨e_1|e_0⟩|/2. If the physical recorder perfectly distinguishes the two occurrence counts (12 versus 9), the environment states are orthogonal, and the error is exactly 1/2 on this input. A fixed schedule or identical visible output cannot remove that information for free. A no-record ideal rotation can avoid generating it, but the physical occurrence semantics must justify that assumption.

## Master-composition acceptance test

The result connects [same-slot classical execution](SAME-SLOT-EXECUTOR.md), [signed comparison algebra](../GENERAL-COMPARISON-GAUSS-SIGN-20270102.md), source-bound actual occurrence, and the [sharp compositional memory law](../COMPOSITIONAL-QUANTUM-MEMORY-20270101.md). It does not independently derive an inner product, six-dimensional carrier, orthogonality of phase basis states, fixed stock actors, charge-degenerate encoding, or coherent native contact.

On this matched fixture, the next question is whether an admitted signed native operation can produce R_j while preserving the intended Obelisk charge law and retaining the causal distinctions genuinely required by the actual interface. If not, determine the additional operation or compensating degree of freedom exactly. Test the full linear map, not merely the eight basis rows; compare physical records and any restoration costs. Semantic, native, physical, and asymptotic claims remain separate. The master session can use this as a finite, exact acceptance test without discontinuing its wider historical composition work.

Credit: initial signed route and local-collision search supplied by independent research; this report independently replays those results and gives the full-observable charge commutant and environment-distance arguments. No claim of priority over general reversible synthesis or standard finite-dimensional isometries.
