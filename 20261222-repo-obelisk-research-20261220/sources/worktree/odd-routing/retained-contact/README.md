# Keeping the first answer while making the next distinction

**The sharp unavoidable loss in the second answer is zero** under the tested mixed writes. A retained first answer can be the only participant keeping its field active. The full state of that participant can stay fixed during every later contact. Even if a second site only reports activity or vacancy, the remaining relationships are recoverable.

[Explore the 63 contacts and all 36 arrangements](Retained.html) · [Lean audit](Probe.log) · [Native results](results.log) · [Six fixed readings](feedback.log)

## An internal answer with no bypass at the handoff

Use three sites on the left and two on the right. A write reads a label on each field and sends their mixed command to a third site. Sending toggles its visible value by XOR. Each fixed command has fourth power identity on the complete register, which permits an inverse by three forward repetitions. The signal v encodes two bits x and y as x+2y. Labels A, B and C mean 1, 2 and 3.

[Carry](Carry.lean) starts the left side at (v,B,0), the right at (B,C). The first right site starts with three pushes of B from blank. Apply the earlier 29-contact circuit with B to the second right site. This leaves the first answer C for x=0 or A for x=1. Its **entire state** is a function of x alone. Use that answer as the partner for a five-write transfer of B, retiring the original partner back to its exact blank state. The first answer is now the sole active participant on the right. Every productive next write must read it. No switch of physical sites occurs. The permutation in [Relay](Relay.lean) just translates wiring indices.

Use the same 29-contact circuit with the retained answer as partner and the vacated site as destination. The signal, scratch and flag are restored. Only the two right sites report the answers.

| x | y | Retained label after 34 and 63 | Other right label after 34 | Other right label after 63 |
|---|---|---|---|---|
| 0 | 0 | C | 0 | 0 |
| 1 | 0 | A | 0 | 0 |
| 0 | 1 | C | 0 | C |
| 1 | 1 | A | 0 | A |

The second site's final activity is y. It can be uncomputed to repeat the experiment with the first answer unchanged. The first answer alone merges 0 with 2 and 1 with 3. Any extra report must separate both pairs to recover v. One bit, the second activity, suffices. [Minimum](Minimum.lean) proves the collision, exact repair and scores via Obelisk.recovery_iff_constant_on_fibres and the actual 63 writes. Direct retrieval of the original pair also reveals parity. Using the prior parity-hidden mixture instead, both readings attain 3/4 on each input, with the same complete-state distribution in the two parity classes. This matches the separate scores. The random preparation is supplied.

## Why keeping the record does not consume the ability to read

[Capacity](Capacity.lean) proves a live right field stays live under every legal word. If a write changes anything, its right source was active and stays untouched by that write. Thus after any legal history from a live right field, if only the record can be active, it is active. A completely vacant right field would freeze the board.

For any active label a, T(v)=F(v,a) is a linear involution over the two-bit XOR group. With right partner a, signal v, unknown scratch s and output d, write from s to d, from v to s, then again from s to d. Undo the change to s with three more contacts. The output is now

    d XOR T(s) XOR T(s XOR T(v)) = d XOR v.

All borrowed sites, including the unknown scratch, return exactly. The destination equation describes its visible value. The full destination can be restored by reversing the word. The identity needs no knowledge of a or s.

[Profile](Profile.lean) also allows any fixed prior word to scramble the whole board. Read both right labels, then three successive changes of the second right label, each using a different left source and the same active right partner. Consecutive differences reveal T of each left label, hence every left label. Three readings suffice and are necessary for 64 possible left triples with fixed right labels. The scan can be reversed in full. Because fixed words induce reversible visible maps, recovery from this transcript is equivalent to recovery from the original visible board for **every target**. The named-label theorem assumes the transcript is available to a decoder.

## Removing label names

At the checkpoint, the second right site is visibly blank. Observe only whether that site is active at the end of each test. Undo each test before starting another. Hold the retained site fixed. Up to renaming A, B and C there are 36 possible relationships among the three left sites and the active right record. To count them, call the record A. Swapping B and C pairs all 64 left triples except the eight using only 0 and A. Hence 8+56/2=36. Five binary readings have at most 32 transcripts. [Cost](Cost.lean) proves this lower bound on 36 witnesses directly against the fibre criterion.

| Permitted right sources | Choice of tests | Worst-case binary reports |
|---|---|---|
| Retained site only | Fixed | 9 |
| Retained site only | Adapt to earlier answers | 6 |
| Retained site and reporting site | Fixed | 6 |

In the first two cases use [Activity](Activity.lean) and [Boolean](Boolean.lean). Three tests ask whether each left site is outside {0,a}. For those outside, compare against the first such site to learn which of the two other labels each has. For the rest, test activity. This uses at most six reports. The fixed alternative tests all three outside indicators, all three activities and all three pairwise inequalities. The same method gives a written generalization to n ≥ 2 left sites. There are (4^n+2^n)/2 arrangements, strictly above 2^(2n−1), and 2n adaptive binary reports suffice. The Lean treatment is for n=3.

**Why eight fixed tests fail with a single right source.** In coordinates where a=1, T swaps 2 and 3. Every visible value in a fixed word with that sole right source is a sum of the three inputs with coefficients drawn from 0, I, T and I+T. This follows by induction since T is linear and T²=I. The pointer starts at zero. Thus even allowing all 64 coefficient triples gives only 35 distinct nonconstant activity tests. [Exhaustive search](search.py) checks every one of the 23,535,820 eight-element subsets against all 630 pairs of arrangements. [A second search](optimal.py) branches on an uncovered pair using the same truth tables. The criterion is [menuCriterion](Cost.lean). The exhaustive lower bound for nine is computational. The two Obelisk engines separately check the explicit nine-test menu. They do not certify the unrestricted search by themselves.

**Why six fixed tests succeed with internal feedback.** A right site written earlier can itself become a source. The resulting command F(u,d) depends on the changing pointer d. The single-source linear argument no longer applies. [Feedback](Feedback.lean) uses the three outside tests followed by three fixed words of lengths 12, 9 and 9. Their exact wires are in [feedback.json](feedback.json). Including the first three tests there are 42 forward contacts and 126 undo contacts. The same six probes work on every input with no branching. Each returns its loans via the inverse, leaving the retained register unchanged even during the test. The Lean decoder recovers all nine relationships from the six bits. The binary costs count observations, not writes. There is no claim of minimum write count.

## Scope and reproduction

The construction supplies sites, a preparation, access to the listed wires and an execution schedule. It does not derive autonomous scheduling. The six-read result concerns an observable transcript. Keeping the six answers in further physical registers is outside that cost. The 63-write construction instead holds both answers directly on the original board. Neither result asserts that arbitrary hidden coordinates are observable, that all implementations permit the same wires, or that genuine quantum observables are jointly measurable. A claimed universal positive penalty from retention alone is refuted by one legal zero-loss implementation.

Run `sh verify.sh` here using the adjacent study caches and Lean 4.36.0. [Results](results.log) include the 64-state device, 16,384 full two-stage executions, 49,152 six-contact transfers and the full visible transition table. [Binary tests](binary.log) and [feedback tests](feedback.log) cover all 192 initial visible boards with a live record and a vacant reporting site. [Proof generator](build_proof.py) produces Feedback.lean from the saved wires. The optional [discovery script](synth.py) and [simplification](shrink.py) are separate from verification. All study files are local, outside the frozen proof registry.
