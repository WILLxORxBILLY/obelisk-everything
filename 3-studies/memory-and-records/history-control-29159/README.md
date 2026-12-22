# One bit, three contracts and two closed systems

[Interactive comparison](index.html) · [Raw samples](samples.json) · [Run receipts](verified.json) · [Source](run.py) · [Lean](Control.lean) · [Proof log](Control.log)

## What is supplied

The [old contract](../concord-29159/Policy.obl) assigns ab, bc, ac, ab to 00, 01, 10, 11. A sends (x,y) to (x,x+y) and B to (x+y,y). All sums of bits below are XOR. Only the controller is charged for tracking the profile from its two initial input bits. The comparison with external turns supplies each selector s once, A=0 and B=1. Unit is a supplied constant. Boolean multiplication costs one change, XOR costs one other. Wires can fan out. Report b=1 or a=0 before the first turn and after each transition.

## Three concrete implementations

1. [Replay](Replay5.obl) initializes the old code (u,v)=(x+xy,xy). The memory rows are 00,10,01. It emits b=1+u+v. The next state is (v+s(u+v), u+s(1+v)). It retains a final reusable code. The graph exposes b0=1+x and computes its own internal u+v on each update. The raw generated graph uses 1+2L changes and 2+6L XORs, including redundant calculations. The [previous implementation](../history-replay-29159/README.md) reused more XOR wires at 3+5L XORs.
2. [Terminal](Terminal5.obl) preserves all old actions. Adding the two update equations gives b'=b+s(1+u). At the final tick compute only this expression. For L positive this costs 1+2(L−1)+1=2L products. The generated raw graph has 6L−2 XORs for L positive (initial XOR, initialization XOR, six per full step and two at the end). At L=0 emit 1+x directly. This is a finite-horizon interface. The next state is no longer among the promised outputs.
3. [Profile](Profile5.obl) stores the world itself and updates it to (x+sy, y+x+sx). The choice b=1+x is permitted on all four worlds. For L turns this costs 2L products and 1+4L XORs. It remains reusable. Its state has four reachable codes instead of three, with two bits in both cases. It changes the earlier choice only at 00. In particular this is a partition, a special case of a cover. If strictly overlapping three-state memory and reusable original semantics are both mandatory this is outside that stricter class.

These are upper bounds from actual graphs. Neither shortcut proves optimality under all encodings. The proof of [profileStepSafe and lastRead](Control.lean) checks the two algebraic claims for arbitrary histories and arbitrary codes respectively. The generated circuits are independently tested against table execution. Trace arrays in the explorer show reference world and memory alongside action streams. Intermediate memory displayed for Replay comes from the reference. Terminal has no promised terminal memory.

## Bounded seed and growing memory

The source starts at (n,k)=(0,0). At k>0 emit A and decrement k. Otherwise emit B and set both values to n+1. No new selector, random bit or time index is supplied. Immediately after each B the source reaches the next diagonal (n,n). The first B observed there is at offset n. Thus two distinct diagonals are distinguished by the earlier first B. The [standalone proof](../seed-return-29159/Oscillator.lean) checks reachability and pairwise future separation. [Lean exit](Seed.log).

For the first N diagonal states, exact autonomous prediction needs N distinct memory values, hence at least ceil(log2 N) fixed-width bits. The prefix through the first N blocks has triangular length. A finite autonomous deterministic machine with a fixed number of states eventually repeats a state and therefore its entire future. Its output must be eventually periodic. A bounded description can specify growing storage. A fixed bound on total state prevents this example.

## Stronger consequence for the original permission question

Start the four-profile world at 01. Index B events by j starting at 0. Immediately before B the profile cycles through 01,10,10,11. Indeed after B there are j+1 copies of A, and A swaps 10 and 11 while fixing 01. Iterating four blocks therefore returns the stated profile and parity of the next block length. This is a proof by induction on groups of four blocks.

The four successive stretches of worlds just after B and through the next pre-B world are

| j modulo 4 | First profile | Remaining action of A |
|---|---|---|
|0|11|alternates 11 and 10|
|1|10|alternates 10 and 11|
|2|10|alternates 10 and 11|
|3|01|stays 01|

Each type occurs in arbitrarily long stretches. Suppose a legal output is eventually periodic with period d. A long 01 stretch forces every residue of that period to use b or c. In the binary protocol this forces b throughout the tail, impossible at 10. Even if c is allowed there is a contradiction. For odd d every residue sees both 10 and 11 within a sufficiently long alternating stretch. For even d compare blocks 4r and 4r+1. Their starts differ by 4r+2 ticks, even, and their first profiles are opposite. Consequently every residue sees both profiles across these arbitrarily long blocks. Each residue must choose from bc ∩ ac ∩ ab, which is empty.

Hence no finite deterministic autonomous machine alone produces a forever-legal output for this run. This is a written proof. It concerns the closed system. The supplied-selector controller still needs only two persistent bits. The extra distinctions reside in the source. The seed specifies the gap-growth rule. The pairing alone does not force that rule.

## Matched control and full accounting

Both experiments start with 3 bits per counter and 2 controller bits. Each cell computes a ripple decrement of k with borrow-out s, increments n by s and multiplexes the reloaded k against its decremented value. At current width w this exact netlist uses w products for borrow, w for increment including overflow and w for selection, with 5w XORs. [Example cell](Seed3part0.obl). Overflow either appends one high bit to each register or is discarded. The wrap control uses the same carry wires but drops them. Keeping the two high bits is an allocation and two writes. The controller adds two products and four XORs per tick including the current action. The plot charges 256 pre-turn outputs and updates. A separate final output would add one XOR.

|256 ticks|AND|XOR|Persistent bits initially → finally|New bits|Current register bits read, then rewritten per bank total|
|---|---:|---:|---:|---:|---:|
|Keep carry|3836|6564|8 → 12|4|2728|
|Drop carry|2816|4864|8 → 8|0|2048|

The last column totals 2w+2 per tick, counting one read and one replacement per old register bit. New high bits are additional writes. There are 256 output writes. There are no selector inputs from outside the combined system. In a literal straight-line evaluation allocating one temporary per Boolean gate requires at most 8w+6 temporary bits per tick, then they can be released. Wires, program text, host memory allocation latency, and the independent checker have no declared conversion to Boolean gates. The Python runner expands the width at overflow. It does not supply a free external tick counter to the recurrence. For T ticks width is O(log(T+2)) and the charged ripple work is O(T log(T+2)) bit operations. No universal time lower bound follows.

[Raw checks](verified.json) include 18 decision programs and ten generator batches. Cells at widths 1 through 5 exhaust every pair 0≤k≤n<2^w. Equivalent repeated graphs for different batches use the same gates. The 256-tick visualization uses reference trajectories verified tickwise against the serialized Core graphs by a separate evaluator. Core itself replays the finite batches twice with digest checks. The Lean theorem concerns the mathematical infinite source, not dynamic allocation or the visualization.

## How the other work bears on this

* [Original language](../concord-29159/Lexicon.md). The study uses model, case, read, other, change, prove and force to implement and test exact Boolean identities. Unit realizes bit. Port, compare and turn give the underlying world. Branch is expanded. Covers, perp, cancel, derive, reuse, compile, reversible, build and encode express different questions concerning this setup. No implicit primitive for allocation exists. The remaining words are not invoked as evidence.
* [Rule 8744](../concord-29078/Threads.md). A nine-step recurrence can have ever more deletion-essential past contacts. Its repeated intact future requires only its phase. The new example instead separates the future continuation at every diagonal state.
* [Gravity compass](../minimum-recovery/gravity/README.md) and [wrapped clock](../participation-trace/physical-clock/README.md). With specified calibration, four velocities give angular rank at most 17, five reach 19 out of 20, and a relative volume reading supplies the missing direction. A new observation can split a hidden fibre. The number of binary output letters does not count continuous parameters.
* [Light](../Obelisk-light-and-cell/light-inquiry/INQUIRY.md) and [backreaction](../observatory-20261219/reconstruction/derivations/horizon/counterreading.md). Here turns are source to controller only. The output cannot act back on the source, which has no optical, energy or gravitational law.
* [Fusion](../boundary-20261219-1910/Board.md) retains the intermediate charge in σ × σ = 1 ⊕ ψ. Our turn permutations are invertible. Their action readout merges profiles. Loss at observation alone establishes no noninvertible fusion law.
* [Indivisible stochastic records](../memory-session-weave/Parent.md#L10490). For initial 10 and 11, the binary profile readout gives a on both. One B produces 10 and 01, hence a and b. There is no common stochastic postprocessor of the identical first visible distributions that gives both later distributions. This is a two-preparation channel test. It does not claim a physical quantum dynamics.
* Under the fixed seed and a fixed tick the one-bit report has Shannon entropy zero. A fair lottery over the preceding two preparations has zero initial visible entropy, then one bit after B. The preparation supplied that uncertainty. The growing deterministic stream requires unboundedly many predictive states without new random input.

Run python3.12 -B run.py and python3.12 -B exhibit.py in this folder for the checks and explorer. The proof files use Lean 4.36.0 with -j1 -DwarningAsError=true.
