# 01 · What must a local operation replace to keep working?

## 1. What is forced

Use [the original protocol, steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5916a44cee81ec9ebc35de7abfbc3126b5c01e90/algorithm-20261223/ALGORITHM.md#L1283-L1329). F12 cases are a valid stored symbol plus an unknown coordinate error, and a requested next symbol. S consists of the installed comparisons. T is a *set* of acceptable new grades. Allow one committed F18 turn of the same resident, including on refresh. Require actual change and recovery of the requested symbol after another adversarial error. Count storage representatives separately from comparisons, combinational work and committed turns.

**Exact F18 criterion.** Let Cᵢ be the nonempty set of clean representatives for symbol i. Write Rᵢ for the union of their binary Hamming balls of radius t. Read every symbol without ambiguity and serve any target j in one productive turn iff

1. The Rᵢ are pairwise disjoint.
2. Every z in their union has some y in Cⱼ with B(z,y)=1 for every requested j.

Necessity of 1 is the F15 collision. For 2 a productive turn y=Tᵤz has u=z XOR y, so B(z,y)=1 is necessary and sufficient. Every witness returns to a clean representative. Hence the same two tests hold again with arbitrary subsequent faults within budget. The proof works under any resolution of competing witnesses. No ever-growing log, counter or fresh initialization is required.

**Original eight coordinates.** A four-symbol alphabet with one-error correction, including arbitrary refresh, has the following minimum three representatives per symbol.

| Symbol | Clean grades |
|---|---|
| 0 | 10, 11, 138 |
| 1 | 36, 37, 164 |
| 2 | 80, 81, 208 |
| 3 | 126, 127, 254 |

[Search](cell.py) finds 96 designs in the specified family of two disjoint guard supports and four separated bases. [Core](data/decoder.core.json) needs seven of the eight installed taps for this particular design. All 88 noisy grades and 352 target requests are in the [cover](data/cells.json). [Decode.obl](data/Decode.obl) derives both bits from original comparisons. [Restore0.obl](data/Restore0.obl) and its three companions evaluate all candidate native turns and test the chosen outputs by all eight taps. [Lean](Cell.lean) checks disjointness and *every* enabled witness on this code, including all errors, in the original form.

## 2. What is supplied

The construction supplies the clean code, a fault metric on the original coordinates and availability of current comparisons and grade synthesis. At most t coordinate errors per resident may accumulate from its last successful write until its next write. Every read in the interval must see a member of that symbol's ball. The sensing circuit, local decision, profile synthesis and committed write are reliable. A wrong gate or unbounded corruption of an idle site is outside this theorem. The native fixtures compute alternative candidates as expressions. One committed update does not mean one primitive operation for the entire circuit. The logical request still needs an origin.

## 3. Minimum repair

**All-size lower bound.** If t coordinate faults must be tolerated, each requested output requires at least t+1 representatives. Indeed map z to its vector of comparisons against all representatives of the requested symbol. This linear map has rank r. Pick r coordinate columns spanning its image. Any current clean syndrome can be cancelled using at most r bit flips, making every candidate silent. Thus r>t.

If the output must also refresh itself productively, at least **t+2** representatives are necessary. Suppose there are only t+1. Rank must equal t+1. In the selected basis the syndrome of every clean representative must have weight t+1, otherwise one can cancel it. All these syndromes are therefore identical. Self-silence forces the common syndrome to vanish coordinate by coordinate. Contradiction. The original finite census independently rejects all 32,385 distinct nonzero pairs.

**Sharpness in variable dimension.** Take t+1 mutually silent directions kᵢ whose comparison rows have disjoint coordinate supports. Choose bases cⱼ comparing positively with all of them, and use cⱼ and cⱼ XOR kᵢ as the t+2 representatives. At most t faulty coordinates cannot extinguish all guard readings. Thus either cⱼ or one translated representative is hot. For arbitrarily many symbols use t+1 disjoint alternating coordinate pairs for guards, choose the sum of the partners for the common base part, and take a separate orthogonal data block with a binary code of distance ≥2t+1 (repetition suffices, pad to even dimension). In the original form k₁=1 and k₂=128 already have disjoint comparison supports. Two copies of a three-bit odd-parity word on those supports have distance four between symbols.

## 4. Next irreducible reduction

A changing phase could eliminate the demand for a same-symbol refresh. Can the weaker lower bound then be attained inside this very form, with the local phase and payload themselves generating all further requests? The [stopped extension](../primitive/BARE.md) still applies to every conditional update.
