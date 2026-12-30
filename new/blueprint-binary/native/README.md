# Native replay · two letters, one receipt bit

From the parent study directory, with the pinned December evaluator, run

```sh
python3 -B native/check.py /path/to/obelisk-lang
/path/to/obelisk-lang run native/Shift.obl
```

[Feedback](Feedback.obl), [Shift](Shift.obl), [Undo](Undo.obl) and [Sync](Sync.obl) use the existing language. The input labels, occurrence laws and menus are supplied data. The [checker](check.py) independently calculates the expected columns, judgment witnesses, collisions, digests and symbol counts, then composes the actual evaluated wires. The 104 rows have 44 judgments including 13 expected refutations. The general arguments below concern the specified controller, independently of the finite native checks.

## 1. An exponential family with an exact shift implementation

Take labels 0 through m, with m ≥ 1. Letter 0 sends every state to 0. Letter 1 sends s to min(s+1,m). Both letters are legal everywhere. The inverse is allowed to know the supplied letter. There are two receipt values. All states are distinct live labels and any may initialize.

For capacities c the reset fibre requires Σ cᵢ ≤ 2c₀. The advance fibres require cᵢ₋₁ ≤ 2cᵢ for 1 ≤ i < m, with cₘ₋₁ + cₘ ≤ 2cₘ for the last fibre. The sum of left sides is exactly twice the total capacity, which equals the sum of right sides. Every inequality is tight, so cₘ = cₘ₋₁ and the earlier values double on moving backwards. The least positive integer solution has cₘ = 1, cᵢ = 2^(m−1−i) for i < m, and total 2^m. Radix one fails already on the reset fibre. This is an exponential cost in copies, with exactly m bits of live rank. A single digit per step remains a separate external cost.

Number the copies globally in ascending label and local copy order, with zero-based rank k. A rank's label counts initial ones in its m-bit word, stopping at m if all bits are one. The remaining suffix after the first zero is its copy index. The assigned intervals for m = 3 are

| Label | Global ranks | Local copies |
|---|---|---:|
| 0 | 000, 001, 010, 011 | 4 |
| 1 | 100, 101 | 2 |
| 2 | 110 | 1 |
| 3 | 111 | 1 |

On letter A take the new m-bit word to be A followed by the old high m−1 bits. Save the low bit D. Prepending zero forces label 0. Prepending one increases the run of initial ones up to the cap m. Thus the update is exactly

    k' = A·2^(m−1) + floor(k/2)
    D  = k mod 2.

Within each letter and destination this is the ascending interval packing. For advance, the two last singleton source intervals share the same destination, using D to distinguish them. Every (k',D) occurs exactly once across both letters. Undo checks that the top bit of k' is A and reconstructs k by appending D to the remaining bits. Here the destination itself identifies the letter, so the original input word can be recovered while popping the digits. That saving is specific to disjoint letter images. Without D, two old codes collapse even at a fixed letter and destination.

The native four-label forward circuit takes the old label (H,L), copy (C1,C0), and A. It computes rank B2 B1 B0, shifted rank N2 N1 N0, receipt D and the two flip commands on the public label. The inverse considers all 32 proposals for the letter, new rank and digit. Exactly 16 are valid. Rejected rows carry padded zeros and cannot authorize an inverse. The checker reaches all eight copies after three moves from the four initial labels at local copy zero. It reverses every word of length zero through eight from all eight starting ranks, 4,088 paths in total, recovering both the old rank and input word.

## 2. Partial synchronization through the same held actor

[Sync](Sync.obl) uses actual two-port turns. Let the held actor encode U, and let two sites begin at (0,E). The legal paired controls (P,Q) are 00, 10 and 11. The remaining proposal 01 is marked disabled and presented inertly to keep a rectangular test table. It contributes no paths. A control 1 toggles its site by U. The program restores both sites with the same actors, then tests a further turn on the left by U.

For the joint pulse 11, L = U and R = E XOR U. With fair U, the two possible E preparations give the same separate marginals. Their joint supports are disjoint. Keeping L = 1 forces R = 1 for E = 0 and R = 0 for E = 1. Equivalently a separator must preserve the pairing, or enough information to reconstruct it. Here the one-bit statistic L XOR R recovers E on 11, and two preparations with different E show that a constant statistic fails for this distinction. A later pulse after restoration additionally requires access to U. Knowing E alone after undo cannot answer that test. The two calls have different information requirements.

The supplied joint ledger also tests a mixture with one occurrence per (U,E), weights 3 on E = 0 and w on E = 1, before any normalization. On keeping L = 1, the counts for R = (0,1) are (1,1) and masses are (w,3). At w = 0, the conditional probability of R = 1 is one, yet both outcomes remain in support. Their count parities are (1,1) and Force is both. As a separate control the checker excludes the zero-weight occurrence at preparation. That changes Force to one and the count parities to (0,1). No mass-only rule performs this exclusion in the main ledger.

## 3. A binary circuit from the reduction

[Feedback](Feedback.obl) executes the two-layer divisor-three feedback network from [04A](../HARDNESS.md), before connecting its three free outputs. The two disjoint components W = 0 and W = 1 use three and four unit inputs respectively. W is part of the visible label. Inputs remain the two values of A. The root sends one wire to each leaf. The first leaf feeds back one of its two outputs. Denote the root capacity by a, either leaf lower bound by b, and the number of unit wires by T. The minimum satisfies $2a\ge T+b$ and $2b\ge a$. Thus $3b\ge T$, attained here at $(a,b)=(2,1),(3,2)$. Connecting the three remaining wires would charge $3b=3,6$ per layer. This is the residue jump at T = 3.

The [generator](feedback.py) supplies all 40 legal source-copy and letter combinations of these two circuits. Node numbers are 0 for the root, 1 for the first leaf, 2 for the second and 4 onward for the unit wires. Each layer B emits on actual input A with outgoing slot B XOR A. The output layer is A. The native program computes destination Y Z, copy N1 N0 and digit D. Omitting D loses a distinction even given the letter. [Rust](../tests/binary.rs) independently constructs the graphs with contiguous IDs, computes their least allocations and compares every interval forward and backward. The general reduction is proved in 04A.
