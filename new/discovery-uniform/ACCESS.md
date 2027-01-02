# Seven readings and a charged choice

[Native turn](access/Turn.obl) · [Query solver](acquire.py) · [Arithmetic search](primes.py) · [Adaptive lower bound](adaptive.py) · [Rounds](rounds.py) · [Lean](Charge.lean)

The demand here is **exact identification of a promised live state**, before any particular future request. No request bits are included. Aggregate single-bit acquisition and record width are different resources. The same 231 states have the following exact worst-case acquisition prices.

| Binary observation contract | Queries | Reason |
|---|---:|---|
| Equality with one nominated state | 230 | Each no removes at most one state |
| Individual raw pins, fixed or adaptive | 10 | Exact decision recursion below |
| Fixed parity panel | 9 | No safe two-plane, 104 safe nonzero vectors |
| Adaptive parity probes | 8 | Cardinality lower bound and explicit two-round realization |

For raw pins the recurrence on each nonsingleton set is min over splitting pins of one plus the larger child optimum. For total external path length replace one by set size and max by sum. [11691 subproblems](access/access.json) give worst 10 and separately optimal uniform mean 1849/231. Every fixed pin is necessary. This generalizes the question in [v6 joint ports](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/OPEN.md) to the non-cube controller support.

## The actual turn

Ask the seven fixed parities from [One](ONE.md). If reading 5 (zero based, mask 516) vanishes, ask mask 3. Otherwise ask mask 6. Every twin now separates. This is an alternative eighth output, not the one used to time the register implementation. Of 128 linear control masks and 7² ordered pairs of nonzero terminal functionals on this first kernel, only (32,3,6) succeeds with our chosen representatives and zero constant. Changes by earlier readings within the terminal probes are immaterial on twins.

In the two-port alternating frame take independent charges p,q with comparison one. Put x = parity 516, t = parity 3, u = parity 6. Prepare actor xp and resident tp + (t+u)q. The comparison is x(t+u). Turning the resident by the actor and reading against q returns t+x(t+u). A second turn restores the input. [The Rust program](access/Turn.obl) executes these actual profile terms on all states and checks force, covers and the two failed controls (omission and double turn). [Lean](Charge.log) checks the identities without axioms. This is a reversible *local* step. If both terminal inputs are prepared one has already accessed both. One may instead query just the chosen parity with a data-controlled instrument. That requires the adaptive access contract. Neither scheduling nor preparation is inferred from the four profiles. The native fixture explicitly loads the cases and probe terms. It does not treat an external emission as free.

## A measured arithmetic interface with exact price thresholds

Fix data primes (3,5,11,13,19,29,37,43,53,59) in that order. They are the first ten odd primes inert for sqrt(2). Use the [parent's two-prime construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/24b23023f5055b763a38edb96ee47d721947e4c5/new/joint-acquisition-frontier/NATIVE-ARITHMETIC-PARITY-20270102.md) and [v6 C96](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/THEORY.md). For a desired parity m both distinct component primes q,r must be 1 mod 8 and have exactly the prescribed Legendre signs on the data primes. Fold their setpoint ratios into Q=qr. On d equal to the product of the selected data primes, reciprocity makes (d/q) and (d/r) the sign of that parity. Local factors at the data primes are +1 since the two signatures agree, at 2 and infinity they are also +1. The parent's rational local-global theorem identifies norm compatibility with even parity. We use that theorem conditionally. We check both signs and the exact rational folds for the nine final probes without using a field oracle. Requiring equal prescribed signatures is part of this template. We do not optimize over arbitrary ratios or reassignment of data primes.

**The least possible largest component prime** has three different values even with exactly the same eight-query budget.

| Probe control | Peak | Available nonzero masks | Certificate |
|---|---:|---:|---|
| Arbitrary adaptive choice, already sufficient in three rounds | 7753 | 13 | [tree](access/adaptive.json), [three batches](access/rounds.json) |
| At most two batches, arbitrary response-based routing | 7793 | 14 | [two batches](access/rounds.json) |
| Seven simultaneous probes, one affine binary selector choosing between two installed terminal probes | 8513 | 15 | [nine installed pairs](access/panel.json) |

One batch of eight is impossible at every peak. The optimal unrestricted adaptive tree at 7753 has 461 nodes and external path length 1823. This equals the minimum even for arbitrary yes/no observations, since a minimum uniform prefix tree has leaves differing in depth by at most one by a deepest-pair exchange. Here 25 have depth seven and 206 depth eight. A separate [menu search](access/menus.json) finds seven nine-mask menus permitting eight adaptive queries at 7753. No eight-mask menu works, since even asking all eight would fail. The saved adaptive tree need not use the smallest menu.

**Lower certificates.** A mask is available precisely at its second prime. Enumerate every eligible prime through the witness bound by ordinary trial division, independently of the larger sieve used for synthesis. Every smaller budget yields a subset of a tested menu. Starting with eight masks, exhaust possible next queries using the decision recurrence with capacity rejection when a child exceeds the remaining binary leaf count. Twelve masks through 7369 fail. With finite round budget enumerate all unordered batches, recurse on each nonempty response cell with remaining depth and one fewer round. Every first-batch size at 7753 fails for two rounds. The independent two-round test in adaptive.py agrees. Every successful rounds.py policy is re-evaluated key by key.

For the final row, seven first readings must be independent or the leaf count is at most 128. Every coset must have ≤2 keys. Thus its kernel is among the 1024 checked three-spaces. For each kernel greedily span its annihilator by available masks in increasing price. This succeeds iff a basis exists at that threshold. A control parity is any linear combination of the basis, with its constant absorbed by swapping the last probes. A terminal probe matters only through its restriction to the kernel. For each of seven nonzero restrictions retain the cheapest representative. For each paired fibre, a terminal restriction that vanishes on its difference forces selection of the other. Intersect these required control values for every ordered pair. [Exhaustion](access/panel.json) leaves one kernel and one ordered pair of restrictions at 8513, none through 8512. It does not establish uniqueness of concrete labels or bases.

**Charges.** The nine-probe installation uses 18 distinct component primes, nine folds, nine masks and a seven-bit selector. Eight invoked compatibility tests require access to the hidden state under matching preparation. The largest Q of the exhibited panel is 59047561. The data product fits 43 bits. If data are supplied as the rational representative d, an ordinary machine can evaluate the tests by modular exponentiation with O(log q) modular multiplies per component after reduction. With the pins supplied, direct XOR is simpler. Synthesis uses a 1048577-byte sieve plus Python objects, a separate primality audit, all kernels and finite policy search. No physical advantage, quantum advantage or asymptotic improvement follows. Run acquire.py, primes.py, adaptive.py and rounds.py with OUT=access after encode.py. The [receipts](ledger/) include the exploratory decision recursions. CPython 3.12.14 and Lean 4.15.0, exit 0.
