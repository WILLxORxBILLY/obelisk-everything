# What can recursive otherness see?

[Four-page proof](Recursion.pdf) · [Editable source](Recursion.tex) · [Lean log](check.txt) · [Finite checks](audit.txt)

I used the [existing recursive rule](../../minimum-recovery/recursive-otherness/Terms.lean). Keep the probe fixed and ask whether two answers differ. An expression may itself serve as a probe. Recursion on those readings gives relative agreement in the completed space of questions. A physical or algebraic rule for composing the original histories needs an additional hypothesis. Here a history means a point of the earlier signed model.

For a live comparison L the derived question [x,y] is silent against p exactly when L(x,p) and L(y,p) agree. The distinct question about histories asks whether the displacement from x to y is silent against p. Reversal is available in the signed model, so asking about s joined to t is equivalent to asking about displacement from −s to t. Static silence gives s and −s identical responses. Even full access to every static recursive reading leaves that displacement question undecided.

## Proof index

| Result | Scope and verification |
|---|---|
| The Unrepresented Question Theorem | [Separation](Separation.lean) proves the relative formula, the three-probe obstruction for [s,t], and failure of a decoder using the complete static table. The input data and the changing probe are supplied by [continuation](../continuation/README.md). |
| The Two Probe Theorem | [Separation](Separation.lean) proves one recursive probe always has a match and exhibits two with no common match. The lower bound of three for ordinary probes is written on page 2. |
| The Finite Exception Theorem | [Atomic](Atomic.lean) proves each ordinary silence comparison on fixed finite words is constant or selects a singleton. [Range](Range.lean) proves the exact finite or cofinite classification of recursive observations. [OneJoin](OneJoin.lean) proves the upper construction using just the joined endpoint and named reference points. |
| The Reply Cost Theorem | Written decision-tree proof on page 4. [Audit](audit.py) verifies small instances by enumerating all possible splits through ten candidates. |

The query language after permitting joins is explicitly defined by Word and Recursive.Term. An ordinary test observes silence between evaluated words. Recursive replies may compare the readings at both arguments. The finite-exception claim does not cover direct coordinate access, quantification over an infinite family of terms, or new primitive observations. The tests of named reference points assume those points are already available. With only letters as input, the calibration theorem in Atomic.lean instead constructs a different word for each ordinary test.

All integer k are included in the formal range theorem. Its restriction to even k retains the original four-charge fusion. The finite example uses k = −2, 0, 2, 4, 6, 8, 10, 12. Its three bits encode the position in this list. They have different meanings from the bits read on a,b,s in the obstruction. The proof gives no canonical choice of a history law and makes no assumption that continuation is physically available.

## Replay

Use an existing built v6 checkout with the toolchain and revision in the first two lines of check.txt. These commands run from this directory. The replay builds 37 local modules into a fresh temporary directory, with warnings treated as errors. Mathlib and the built v6 environment remain external. The audit uses Python 3 with the standard library.

```sh
./check.sh "$HOME/Developer/obelisk-v6"
python3 -B audit.py
tectonic Recursion.tex
```

The archive includes the local Lean dependencies and numerical scripts. Run `shasum -a 256 -c forcing/recursive-probe/SHA256SUMS` from its extracted root.
