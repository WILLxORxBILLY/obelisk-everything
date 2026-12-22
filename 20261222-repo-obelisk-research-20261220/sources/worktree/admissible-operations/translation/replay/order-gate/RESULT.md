# When can the order be forgotten?

[Interactive replay](order.html) · [Lean](Probe.lean) · [Kernel log](check.log) · [Checked native digests](verify.log)

The original conditional gate has no autonomous next command on the stated record. Three different commands meet at exactly the same physical state. There is a separate positive result. A symmetric rule using only comparisons can make every maximal run end in one graph up to renaming. The choice of that rule is additional physics.

## Inputs and scope

Use the [preceding study](../exclusion/RESULT.md). Positions 0 through 7 initially carry independent binary masks 1,2,4,8,16,32,64,128. The alternating comparison has rows 102,121,193,130,34,211,167,108, low bit first. An enabled i→j adds mask i to j by XOR. A silent command consumes an attempt and changes nothing. All eight remain active. We grant this operation, its guard, positions, and these preparations. A complete arrangement is a perfect matching of positive comparisons.

A follows 1→3 and 2→6. B, C and D separately follow A by 2→0, 2→7 and 1→4. The original exact target changes only A by 3→5 and leaves B intact. For tests on C and D the desired output is also identity. An unlabeled target permits an independent graph isomorphism in each case. Names still matter to any later named command. Matching counts alone never define success.

|Input|Before|Original|Replacement|Twin rule|
|---|---:|---:|---:|---:|
|A|14|0|0|0|
|B|20|20|20|20|
|C|20|2|20|20|
|D|16|2|2|16|

## What actually determines the next step?

Write P = 6→0, Q = 0→5, R = 0→3, S = 3→5. Among 180 distinct orderings, exactly **PQPRSR**, **RPQSPR** and **RPQPSR** work. The latter two interchange disjoint P and S. The full set of permutations produces 16 labeled frame pairs and 15 graph pairs up to isomorphism. On A the original word actually fires Q R S R. On B it fires P P R R. Deleting the silent attempts still leaves the same exact B frame before P, before R and before stopping. The contact of a legal move persists and permits its own inverse. A newly opened contact cannot explain all six attempts.

**Exact control cost via Obelisk.recovery_iff_constant_on_fibres.** Rows are the two inputs at phases 0 through 6 inclusive. Record the entire ordered eight-mask frame. Target the next attempted command including halt. The three B rows at 0, 3 and 6 force three distinct extra values in one fibre. Mark phases with 0,1,0,1,0,1,2. The joint record recovers even the phase, hence the command, the next mark and every future command under tick, with halt absorbing. This attains three values, or two fixed-width binary bits. See noOrder, threeRequired, threeSuffice and the [explicit controller](clock-controller.json). The decoder and advancing the mark, including through silent attempts, are supplied.

**Recompile instead of retaining the old word.** Across all 56 directed commands, 92 shortest programs implement the exact A/B map. Every one uses four positions. None has every actual successor newly opened on either input. The radius-two ball from the starting pair and radius-three ball from the target pair are disjoint. Each guarded move is its own inverse. Hence length five or less is impossible. Joining simple three-step paths in the middle enumerates all shortest words. See [search](study.py), [bound](audit.py), [results](summary.log) and [programs](shortest.json).

Of those 92, 46 also restore C and six have largest frame multiplicity two across A/B/C. One is

    0→5    7→3    7→5    0→5    3→5    7→3

Let x,y,a,b denote 0,7,3,5. All six mutual comparisons except h = xy are positive. The first two disjoint moves commute. Then y sees b+x exactly for k = 1 XOR h. After the conditional addition of y the next x→b is enabled since kh = 0. This restores b to b+k y. Now a+y sees b+k y exactly for k. Adding a+y conditionally leaves b+k a. Finally y restores a. This is a controlled write with no intermediate decoding given the program. D and A induce the same four-position comparisons, so it cannot be a general test for exclusion.

**Optimal replacement via Obelisk.recovery_iff_constant_on_fibres.** On any nonempty fixed attempted program returning B exactly, first command and halt collide at B. The replacement needs only the marks 0,1,0,1,0,1,1 across all three inputs. The phase is constant on the refined fibres. Thus one bit is optimal across such programs with the whole current frame available. See returnCost, bitSuffices and [the 21-row decoder](bit-controller.json). This lower bound concerns attempted execution. A state-dependent operation that recognizes B immediately and never starts there uses different assumptions.

## Direction, structure and future use

[All 11,520 cases](directions.json) cover each of the 180 orderings with independent reversals of its six occurrences. Three achieve the exact pair. The only further successes up to isomorphism reverse S alone in each of those same orders. For the original program on A the outputs are

    1  2  4  10  16  42  68  128
    1  2  4  42  16  33  68  128

The permutation (1 2)(3 5)(4 7) identifies their final comparison graphs. The second result differs from directly applying 5→3 to A. Issue the same named S again and the first has 17 contacts while the second has 12. A transported command under the isomorphism would preserve equivalence. The kernel checks this example in structural. By Obelisk.recovery_iff_constant_on_fibres, futureMinimum gives necessity and sufficiency of a distinguishing bit on these two outputs. The orientation itself suffices.

**All finite fixed programs with free directions.** Even if supplied a list of unordered pairs of arbitrary finite length, independent directions cannot guarantee both unlabeled targets. Here is the finite certificate for the induction in silentOnly.

1. Let B′ be B after 2→7. Let D₀ and D₁ be B and B′ after 7→2, respectively. These symbols are separate from test input D. B and B′ are isomorphic, as are D₀ and D₁. The two classes differ. Take their union as the region.
2. Outside this region at least one direction stays outside for every pair. To verify, start from one representative of each inside class, undo each legal directed move and try the opposite direction at its predecessor. Whenever this other output is inside, the predecessor is inside too. Silent moves are identities. Equivariance covers every labeling. [Certificate](trap.json) and [checker](trap.py) use exact canonical forms, minimizing over permutations within invariant color classes.
3. At B, B′, D₀ and D₁ the only positive pair with both outcomes inside is 2–7. On B or B′ this forks into one good state and one detour. Induct on suffix length. A winning suffix from a good state must be entirely silent there and cannot simultaneously win from either detour. This holds at length zero. A first active command must be 2–7, contradicting the two conclusions for the remaining suffix. If the first command is silent, a detour cannot use it to escape because 2–7 is active at both good states. The induction follows.
4. Every active pair of A is active on B. A list silent on B therefore leaves A intact. Its 17 contacts cannot give the target's 12.

This theorem allows arbitrary finite length and arbitrary pairs among eight. It assumes the same fixed list for both inputs and every sequence of orientation choices, including adversarial ones. It does not cover feedback, correlations between direction choices, fairness or probabilistic eventual success.

**How much does the graph forget?** Starting from A and B close under the allowed commands. Observe the graph up to isomorphism now and after every finite named continuation including the empty word. Repeatedly split by the tuple of current class and successor classes until stable. Each split supplies a distinguishing word by induction, and equality in the stable partition preserves every future readout.

|Allowed future commands|Reachable frames|Unlabeled now|Stable classes|Largest number of stable classes per current graph|Extra bits|
|---|---:|---:|---:|---:|---:|
|P,Q,R,S|30|21|27|2|1|
|Also reverse S|76|21|34|2|1|
|Both directions of all four|10,488|84|1,734|48|6|

Apply Obelisk.recovery_iff_constant_on_fibres to this future target. Every distinct stable class inside a current fibre must have a different mark. Number the stable classes locally in each fibre starting at zero. The observed graph and mark recover the class. The quotient action table updates it, hence all future observations. This proves the exact conditional costs, with no constraint on the mark beyond its alphabet. See futureTable and largeLower for the generic implication. The concrete partitions are independently computed in [audit.py](audit.py) and [expanded.py](expanded.py). The largest case refines through 84, 1728 and 1734 classes. The native finite decoder checks the worst 96-row fibre with 48 targets and six binary probes. The entire 10,488-frame calculation runs in Python.

## A rule with an order-independent result

For a fixed k ≥ 1, permit a positive pair when the two participants agree on every outside comparison and share k distinct neighbors that are pairwise silent. Either orientation is allowed. This guard is a relational proposal. It requires comparing outside relations and a pattern of witnesses. The original positive-contact guard does not impose it.

**Convergence proof.** Acting on such adjacent twins makes the target a leaf attached only to the actor. At least k edges disappear, so every maximal execution is finite. Equal closed neighborhoods partition vertices into classes. Within one class all permutations preserve the graph, so any two ordered choices in it give isomorphic successors. Choices from different classes are disjoint. After one move the other pair remains twins because both lose the same link to the new leaf if they were adjacent to it. If their silent witness set used the new leaf, substitute its former twin, the actor. It could not already belong to that independent set. All needed relations are preserved. The remaining move therefore still qualifies. The two disjoint writes commute exactly. This proves a strong diamond on isomorphism classes, and strip and uniqueEnd prove the implication to unique terminal structure in Lean.

For 2m participants take k = m. After the exchange every complete matching would have to pair the leaf to the actor. The m silent witnesses have only m−2 remaining possible partners, an impossibility. On A the only eligible edge is 3–5 with witnesses 0,4,6,7. Both outputs are terminal. B, C and D have no eligible edge. The kernel checks these four inputs and both terminal tests in pattern. No selection of the ordered pair is needed to predict the unlabeled result. An actual move still requires initiation.

**Limits.** On all 32,768 six-vertex graphs k = 3 acts on 710 with a matching. The more permissive k = 1 still converges but has no general matching guarantee. Of 4,980 resolving undirected contacts in the positive even family, 2,340 have twin endpoints, another 180 give isomorphic successors, and 2,460 give nonisomorphic successors with different degree lists. See [census](orientation6.json) and [convergence tests](twins.json). The conditional rewrite cannot replace a universal exclusion detector. The next concrete issue is whether the permitted guard can be realized by the original exchanges while allowing the order to vary.

## Evidence and reproduction

The prior native comparison replay matched its saved gate and receipt. The prior kernel log is [here](old-check.log). The changed question allows arbitrary orders and future commands. The v7 controlled-exchange library uses different supplied registers. No v6 or v7 build was used.

* [Kernel](check.log) covers 18 new theorems including the abstract induction and diamond lemma. The concrete all-length region certificate, combinatorial diamond argument, graph enumerations and search bounds are separate.
* [Native verification](verify.log) rechecks the pinned 549,248-byte core and ten expected-digest requests. The comparison covers all 255 nonzero masks. The local charges tool finds rank six and two radical directions. The 698-gate Boolean circuit checks all eight output masks across 360 cases. The force calculation encodes three mutually different binary marks. The full unsimplified fold reached the [work limit](phase-limit.log). Fixing the first mark to zero by color symmetry leaves two positive units and one negative disjunction. SAT, force graph and phase fold agree. The two-visit control is feasible. For force and fold the relevant output is the forced pair, not zero total graph colorings.
* Native finite and apply plus local core_compile and memory check the decoder tables. The signed word test illustrates the central sign for one positive pair. The operator and quantum replay represents the two possible updates of one outsider's two comparison bits as permutation matrices. Alternating three times either way gives the same swap. Dynamics finds the unordered two-bit readout fails under each named orientation and closes under their supplied equal mixture. This diagnostic adds no physical randomness or claim about quantum evolution. Unrelated native domains were excluded.
* To reproduce in this directory run the following. The local suite and native core stay read-only. The browser test uses the local Chromium and Playwright paths in test-local.sh.

```sh
python3 -B study.py
python3 -B audit.py
python3 -B trap.py
python3 -B expanded.py
python3 -B twins.py
python3 -B engine.py
python3 -B channels.py
bash check.sh
python3 -B verify.py
python3 -B build.py
bash test-local.sh
```
