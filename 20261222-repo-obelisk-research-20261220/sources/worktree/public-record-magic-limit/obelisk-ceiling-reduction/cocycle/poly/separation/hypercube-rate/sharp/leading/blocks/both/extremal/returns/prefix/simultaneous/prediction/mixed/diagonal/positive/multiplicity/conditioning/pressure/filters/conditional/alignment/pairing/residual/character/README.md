# Removing the common signing from the residual return problem

[Proof and quantitative bounds](Proof.md) · [Lean statements](Probe.lean) · [Interactive calculator](explore.html) · [Vector plot](overview.svg) · [Native and integer checks](result.txt)

**The new result is a sharp threshold for replacing the signed optimization by one graph coefficient.** At the original length a single histogram loses an exponential factor. At any diverging multiple of that length the best all-even histogram has the correct rate. The unrestricted squared constant is still unknown.

![One histogram and the common signing](overview.png)

## How the local studies enter

I used the supplied [open-probs ledger](/Users/will/open-probs/AUDIT_REPORT.md) as an index and read selected mathematical material. This is a transfer of methods into a separate problem. I did not re-audit the other packages or use their status labels as proof.

* [Character-weighted projectors](/Users/will/open-probs/character-weighted-projector-identity-under-twisted-gauging/EXTENSIONS.md) motivated projection onto a single sector. Here the group is simply the independent binary edge signs. The trivial character enforces even multiplicity on **each edge**. The crucial extra estimate is the explicit cost of keeping only this sector after increasing the moment length.
* [Quadratic Boolean transfers, phase 13](/Users/will/open-probs/quadratic-easy-coefficients-conjecture/OBELISK_PHASE13.md) separates deterministic continuation records from linear representations. Here the respective sizes are exactly 2^N and 2^(N−1). The transition appending an edge flips one bit and multiplies by the sign of the number of higher-index conflicting occupied letters.
* [Carbon-Helix signed lifts](/Users/will/open-probs/carbon-helix-60-2-12-residual-paulis/POST.md) prompted a test of what survives a quotient. Here even the signed Pauli endpoint loses the difference between a square and backtracking. Conversely a parity record alone misses a negative commutator.
* [Finite variational representations](/Users/will/open-probs/equality-probabilistic-variational-representation-finite-alpha/POST.md) motivated optimizing the coefficient radii over a convex set of response weights. The proof in §4 uses a direct logarithmic supporting inequality. It assumes no channel duality or tensorization result from that study.

The exact starting assumptions are the [Pauli realization](../Rate.md), its [weighted rotation bound](../Pruning.md) and the product witness. The [older ten-edge negative coefficient](../../../../../../../../../../../../../../../Paths.md) is reproduced independently. The sign projection only needs positivity of the full even trace at each real signing.

## Verification and scope

Run `bash verify.sh` here. The script uses the local binaries, Python with NumPy, Node and macOS sips. [Setup](setup.sh) runs the read-only canon and closed queries, then replays the previous exact, cycle and path fixtures locally. [The single-file check](check.sh) uses Lean 4.36.0 with one job, warnings as errors and output here. The [audit](audit.txt) checks all 22 new statements and two inherited declarations, with standard axioms only. No Lake build is used.

The kernel checks the character involution and projection, coefficient selection, finite log-price inequalities, top-coordinate estimate and exponential product, order comparison, supporting inequality and response equivalence using Obelisk recovery. The spectral realization, torus integration, combinatorial counts, concrete reachability proof and derivation of uniform asymptotics are written arguments in [Proof.md](Proof.md). This is a partial formalization of the theorem.

[Exact checks](verify.py) compare the signed parity walk against direct integer matrix powers for all 32 supplied signing representatives at lengths 24, 48, 96, 192 and 384. They also enumerate all even types through length ten and explicitly reach all 4,096 continuation classes at dimension three and multiplier two. [Core replay](native/split-replay.out.json), [local recovery](native/profiles.out.json), [analysis](native/analysis.out.json) and [reference probabilities](native/ref.out.json) are separate tests. The reference test supplies prepared plus and minus states after the independent operator multiplication. A bare global phase has no observable density-matrix effect. [Visual checks](visual.txt) test 700 parameter settings with a simulated DOM. Panel 01 omits the finite correction by taking the bounds at large dimension for each fixed multiplier. The calculator includes that correction.

## 1. What the record forced

For N = Mr, q = 2N, let B denote the best scaled norm, and Cₚ the largest positive all-even coefficient of the normalized scaled trace at degree pq, raised to 1/(pq). Then ln(B/Cₚ) has order ln(1+p)/p uniformly for large odd r. The upper bound uses character averaging and counting. The lower bound uses the limited mass any eigenvector can place on the largest absolute cosines under independent phases. It holds for every histogram.

## 2. What it did NOT force

At p = 1, a fixed positive fraction of the optimum requires at least exp[(ln(4)/204800 − o(1))q] histogram terms with their original unit-modulus signing weights. The statement allows cancellation. It gives no lower bound on implementations that evaluate many coefficients implicitly. For the projected continuation target the words 0055 and 0134 both give +I but have different masks. The words 0055 and 0505 have the same mask but give opposite products. The edge IDs are in [the exact data](exact.json).

## 3. Exact minimum repair

Record the parity mask and one sorting sign. The mask uses N−1 free bits at a fixed length. The complete response to arbitrary reversed half-words requires exactly N bits. The smaller three-row native example needs two binary probes. For extraction of one coefficient at relative rate 1+o(1), the necessary and sufficient repair is any p tending to infinity. There is no least diverging function.

## 4. Next foundational reduction

Take p = ceil(ln r). For every even multiplicity assignment summing to 2pN, count its distinct orders with +1 or −1 according to the parity of inversions along conflict edges. Prove the maximum positive difference is at most (N/√(er))^(2pN) exp(o(pN)), or exhibit a sequence with a strictly larger limiting scaled root. It suffices to consider multiplicities covering at least (exp(−2)−o(1))N labels, with the explicit finite cutoff in §4. The remaining quantity is cancellation among orders of **one** multiset. There is no signing variable left.
