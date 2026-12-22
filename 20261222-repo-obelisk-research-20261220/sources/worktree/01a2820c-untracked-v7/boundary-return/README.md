# What activates the exchange?

**Two endings that look the same in the static record become different when someone must close a return. The return question can itself force the loss of local distinguishability.**

[Play the experiment](index.html) · [Change the allowed error](index.html#survival) · [Choose the intervals](index.html#builder) · [Reproduce the checks](Checks.md)

## The smallest experiment

Take the two native setpoints at depths A=1/4 and B=3/4. The point p=(3/4,θ,3/4) belongs to the exterior. The other lift q=(1/4,θ,1/4) is interior. Both name the same two boundary marks. Their ordered pairs are A→B and B→A. Only the latter can continue from B and finish back at A. The geometry has fixed the response to a call for a return. The idle extension and the returning extension agree on the entire static model. Consequently that model alone cannot determine that the call happens. One oriented read after a known strict input separates the two policies.

There is a second way exchange becomes unavoidable. Ask a physical apparatus to record the **sign** of that return on arbitrary quantum states. A classical report has to be available, and we allow the apparatus to keep any additional quantum memory. Every exact implementation gives identical retained states for the original orientation and its reverse. Whichever implementation best preserves the original side in the worst case, it can do no better than a fair choice between the two. The best possible worst-case change probability at allowed answer error ε≤1/2 is

    1/2 − √(ε(1−ε)).

Thus a demand for even slightly better than guessing enforces disturbance somewhere. This is a law of the specified recording experiment. A coherent procedure that keeps the question open need never make that classical report.

## Deriving the local loss, before probabilities

The earlier [side-exchange proof](../side-exchange/Records.md) assumed a specific loss of local predictive information. Here two different experiments derive it.

In the first, take a signed list of possible sections of the two fields. Pair the list with a copy of itself. Inside the selected interval use consecutive return, outside it compare like roles. Count equal marks positively and opposite marks negatively. Ask only **whether the contributions cancel**. Use a minimum number of unsigned linear totals made before learning which interval will be requested. No factorization into local readers is assumed.

For three marks F=(2,0,0,0) and G=(1,−2,−2,−1) are the two inputs in the movie. Their entries give signed multiplicities at sections 00,01,10,11. The four signed sums use the rows ++++, +−+−, ++−− and +−−+. The biased version first doubles entries 00 and 11.

| Input | Biased magnitudes | Return 12 | Return 23 | Return 13 | Balanced magnitudes |
|---|---|---:|---:|---:|---|
| F | 4,4,4,4 | 0 | 0 | 0 | 2,2,2,2 |
| G | 4,4,4,4 | 0 | 0 | 6 | 4,2,2,4 |

The biased reader works for the whole path on all inputs. Adding the third interval makes the two identical records inadequate. The general proof says something stronger. For a connected graph with an odd cycle **every** minimum reader must use the balanced sign directions, up to scaling and reordering. With total squared intensity already available, a connected path alone forces them, including one direction filled in by subtraction.

Every field with a definite sign for one gap then has equal squared magnitude on each pair of opposite orientations, even with the other sides fixed. When these amplitudes are given quantum probabilities, either incident comparison is 50–50. This recovers the alternating Ising path operators under the earlier end conventions. It also explains why the product of neighboring comparisons can survive.

The second experiment requires only one question about the whole section, with independent binary local detectors instead of a minimum number of unsigned totals. From just the ability to decide whether the mean return vanishes on arbitrary states, one can recover commuting exchanges inside the detector algebra. With single-sample probability recovery the actual detectors must be the sharp exchanges. A central apparatus distributing correlated output bits can imitate the same global result. Its individual effects need never activate.

## Results and where the assumptions enter

| Derivation | Hypotheses and result |
|---|---|
| [Incidence and cancellation](Return.md) | Ordered role matching and signed counts lead to a zero-test problem. Its raw minimum is one magnitude per section. An odd cycle recovers a positive quadratic form even though none was requested. |
| [Unnamed states](Unnamed.md) | Start with arbitrary reciprocal perfect matchings. A minimum reader exists exactly for commuting matchings. Connectedness then produces binary coordinates. Positive weights admit a precise common rescaling criterion in the connected odd case. |
| [Known total](Normalized.md) | With real fields of known total squared norm the minimum falls to the number of sections minus the multiplicity of one common sign profile. |
| [Actual occurrence and local reading](Activation.md) | One compulsory closure suffices to activate the classical connected cut model. Independent binary effects that can read a whole return must contain local exchanges. |
| [Recording and disturbance](Disturbance.md) | An arbitrary classical report of the sharp signs necessarily erases orientation within each orbit. With unequal answer errors the exact optimum reduces to one distribution on binary characters. |
| [Stability](Stability.md) | A uniform score error gives a quantitative bound on the distance from a balanced row. |
| [Evidence](Checks.md) | Native receipts, independent exact enumerations, a standalone Lean study and the literature comparisons. |

For n marks and c components, the dimension of a reachable orbit is d=2^(n−c) when represented by its basis states. Committing to every return sign classically erases log₂ d bits of the original uniform orientation. Deferring the choice between exact comparison and return questions costs log₂ d coherent qubits in the [earlier storage problem](../side-exchange/Acquisition.md). These are two consequences of one action on the boundary under different instructions to the observer.

The premise remains two fields and the boundary where they meet. The dualities emerge. The return convention, signed-list question, choice to record and quantum interpretation are stated separately so none silently becomes an extra primitive.
