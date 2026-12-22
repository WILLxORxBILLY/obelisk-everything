# How much of a contact must be observable?

[Interactive eight-row experiment](Explore.html) · [Proof of the threshold](Theorem.md) · [Unbounded ambiguity and adaptive cost](Amplification.md) · [Joint Lean file](Probe.lean) · [Replay](replay.log)

**The original contact and return operations do not force the Clifford rank to become identifiable.** The obstruction persists even if we reveal every participant's degree, the full rows of every sender, receiver and lower witness, every changed edge and the entire unique-contact predecessor structure. It survives any fixed bound on how many rows may be observed jointly, provided the system can grow. This concerns the binary commutation rank and the minimum modes of Pauli realizations. It does not infer a physical Hilbert-space dimension from hardware.

## I. What is forced

For a selection of rows, count vertices adjacent to every selected participant. Order \(k\) makes these integer counts available for every selection of up to \(k\) rows. The data are equivalent to incidence histograms on those rows. Individual neighbor identities inside the bins remain hidden. This is an **additional sensor**, separate from the original contact law.

On \(n\) vertices the order-\(k\) counts always determine alternating binary rank when
\[
             2n<3\cdot 2^k .
\]
Each Boolean sum of rows has known weight modulo \(2^k\). Three distinct sums collapsed to one by an observationally equivalent matrix would need three pairwise distances of at least \(2^k\), with only \(2n\) total disagreements available. Thus the two span sizes differ by at most a factor two. Both sizes are powers of four. They must coincide.

Unlike a generic exhaustive upper bound, this gives an **exact answer on infinitely many size intervals**. Write \(N_t=5\cdot 2^{t-1}+5t+24\). For all \(t\ge7\), the least sufficient order for graphs of at most \(N\) participants is \(t+1\) when \(N_t\le N<3\cdot2^t\). The same order is sharp for every individual size in the interval by [extending group Z](interval.log). Between this interval and the next, the upper and lower bounds differ by one. See [the proof](Theorem.md).

| Participants | Required order | Ranks in the lower example | Minimum modes |
|---|---:|---:|---:|
| 379–383 | 8 | 42 and 44 | 21 and 22 |
| 704–767 | 9 | 46 and 48 | 23 and 24 |
| 1,349–1,535 | 10 | 50 and 52 | 25 and 26 |

## II. What stays hidden

The [previous pair](../carry-descent/Separation.md) was resolved by reading a witness degree. It was replayed first. In the new family even the complete degree vector agrees. We also match every core word in a common seven-mode factor across the two realizations, under the supplied signed orientation. The [signed replay](words.log) checks both local helix implementations using the exact label construction.

![A 379-participant collision](Threshold.png)

The example contains 379 participants. Number the rows starting at zero. Choose rows \(12,140,141,142,143,144,145,146\) at phase zero. The common counts are 92 and 91. The excess comes from vertex 282. Delete any one row and the counts match. In fact **every** set of at most seven rows agrees at every phase. The proof constructs a neighbor permutation for each allowed selection. The eight-row difference across the full histogram is exactly one signed parity pattern, \(H_A(z)-H_B(z)=(-1)^{|z|}\). Any missing bit cancels it.

This makes the difference between two notions of agreement explicit. Each allowed selection has a matching of the candidates. A single common matching for every selection would preserve binary rank. The local matchings cannot all be that same matching.

![The 8 by 8 seed blocks and their shared integer Gram matrix](Blocks.png)

Even the smaller pair agrees on the complete integer matrix of pair overlaps and hence on all even walk counts, including arbitrarily long even walks. All added participants in these constructions change a link to the receiver. There is no disconnected subsystem.

## III. Minimum repair

For the specified pair, one additional binary answer at order eight suffices after all order-seven observations. If the phase is unknown, use the status of link 0–12, already exposed in the receiver row, to calibrate the count. The initial 92 versus 91 becomes 93 versus 92 when X is linked. If a named hidden edge can be inspected directly, the edge 12–282 itself separates the examples without any high-order counting. The threshold concerns aggregate observation.

A second construction embeds \(m\) independent rank switches at any fixed order \(t\ge2\). The same observed history can hide a gap of \(m\) modes. A joint encoder needs \(\lceil\log_2(m+1)\rceil\) binary bits to report the mode count. A policy restricted to individual common counts or individual edges needs exactly \(m\) queries, even with adaptive choice. [Proof](Amplification.md) · [Core request](core.in.json) · [Core result](core.out.json) · [Local recovery](local.json) · [Language certificate](Joint.obl)

## IV. Next irreducible reduction

The [recovered F22 formulation](../carry-descent/README.md) makes a state depend on its observable futures. Here that quotient identifies histories in different rank sectors. In both constructions every admissible observation of bounded order can rename unobserved neighbors to match the two systems. Exposing the common identity of a single named neighbor across comparisons can destroy this freedom.

The next question is precise. **Can an allowed interaction bind the same candidate to several comparisons and subsequently reveal that binding without adding a named-edge read?** In this model a repeated anonymous histogram cannot do it. Even if the counts are pooled by complete degree history, the permutations preserve those histories. If the next rule allows a retained individual identity, the cost of that operation must be counted. This is also where the physical question about coherent access would need an independent premise or experiment.

For the aggregate problem the remaining finite extremal question is the smallest live rank collision at order \(t\). Its participant count is at least \(3\cdot2^{t-1}\) by the universal bound and at most \(5\cdot2^{t-1}+5t+24\) for \(t\ge4\). Closing that interval would locate the outstanding one-order thresholds.

## What was checked

Run `python3.12 -B replay.py --lean` in this directory. Add `--recertify` to regenerate the compiler certificate. No Lake builds. [Pinned inputs](inputs.sha256) include the previous manifest, both signed-Pauli scripts, native engines and compiled language inputs. [Local hashes](SHA256SUMS) exclude scratch.

* [Moment.lean](Moment.lean) proves the arbitrary finite XOR congruence, agreement of all weights below the simpler size bound, the sharper fibre estimate and equality under the power-of-four span hypotheses. [Concrete.lean](Concrete.lean) checks row-basis expressions in both directions and distinct unit pivots for the two 379-row matrices, two small cross-blocks and both quotient matrices, plus the finite separating counts. [Joint.lean](Joint.lean) is compiler-generated. [Probe.lean](Probe.lean) composes all three with 28 [axiom printouts](lean.log). The alternating plane argument, all-size lower constructions and general connection to graph dynamics are written proofs with exact computational checks. They are not presented as a full kernel formalization.
* [lift.py](lift.py) checks the small matrices directly, and every selection through orders two and three on all eight phases of the corresponding full systems. [verify.py](verify.py) checks compressed coordinate permutations covering all admissible sets, phase transitions, inverse closure, degree and rank conditions for the larger cases. [Case 7](case7.json) includes bit-packed graph rows, symplectic pivot decompositions, states and exact separator. [Case 4](case4.json) is a smaller instance. The large cases use the permutation proof in place of enumerating every seven-element subset.
* [native.py](native.py) checks the native results against a pinned rerun and the frozen engine, plus the independent local recovery output. [words.py](words.py) constructs the common signed realization. The [explorer test](check-explorer.js) checks the embedded arithmetic for all 256 subsets in every phase and the control handlers with a DOM stub. The SVGs were rendered locally for inspection. The browser interface itself was not exercised. Historical search files in `discovery` are outside the replay.
