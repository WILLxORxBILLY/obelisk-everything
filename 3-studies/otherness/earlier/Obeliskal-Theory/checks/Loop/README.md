# When three pairwise transitions fit on one carrier

Page 36 fixes the bases of three code spaces so that two consecutive overlap matrices are positive scalar multiples of the identity. In this gauge the entire loop appears in the third overlap. These proofs start with exactly that matrix and quantify over every finite coordinate type $n$ and every complex matrix $H$ with $HH^\dagger=I$. Let $r=|n|$, $0<a<1$, $b,c>0$. This includes the manuscript's $a=\sqrt{p_{12}}$, $b=\sqrt{p_{23}}$, $c=\sqrt{p_{31}}$ with probabilities strictly between zero and one. Define

$$
G=\begin{pmatrix}I&aI&cH^\dagger\\aI&I&bI\\ cH&bI&I\end{pmatrix},
\qquad q=\frac{a^2+b^2+c^2-1}{2abc},
\qquad R=\frac{H+H^\dagger}{2}-qI.
$$

**Exact result.** $G$ is positive semidefinite if and only if $R$ is. Its rank, even without positivity, is $2r+\operatorname{rank}R$. In the positive case this is the least number of rows of a complex matrix $W$ with $W^\dagger W=G$. Equivalently, these columns can be placed on a common finite-dimensional Hilbert space of that dimension, and no smaller carrier realizes their inner products.

## Map of the proof

- [Phase.lean](Phase.lean) eliminates the first copy of $I$. The remaining diagonal blocks are $(1-a^2)I$ and $(1-c^2)I$, and the off-diagonal block is $bI-acH^\dagger$. The second pivot is positive definite. The remaining Schur complement $S$ satisfies $(1-a^2)S=2abcR$. The theorem `positive_iff` uses Mathlib's `PosSemidef` predicates.
- [Rank.lean](Rank.lean) proves that the range of a diagonal block matrix is linearly equivalent to the product of its component ranges. Block triangular factors with unit determinant preserve rank. The result `rank_formula` follows by applying both pivots and cancelling positive scalar multiples.
- [Carrier.lean](Carrier.lean) defines `Carries G k` by a single rectangular factor with $k$ rows. The theorem `least_factor` first produces a square factor, then uses an orthonormal basis of the span of its columns to attain exactly the rank. The lower bound uses equality of the ranks of $W$ and $W^\dagger W$. The theorem `shared_carrier` uses the matrix order and `minimum_carrier` proves the least value. The lemma `split_factor` extracts the three blocks of orthonormal columns and the three upper-triangular overlaps.

The proofs begin after the frame changes. The choice of basis, experimental interpretation of the transition rates, and conversion of the fair-case scale into eigenphase angles are separate steps in the manuscript. All scalars and matrices are exact.

## Reproduction

Run with Lean 4.36.0, Python 3 and a local checkout with its pinned Mathlib dependencies already built. The replay reads the dependency tree and builds these modules in a new temporary directory. It uses one worker, warnings as errors and an axiom report for each theorem. [audit.py](audit.py) rejects missing declarations and any dependency outside propositional extensionality, classical choice and quotient soundness.

```sh
shasum -a 256 -c SHA256SUMS
bash replay.sh /Users/will/Developer/obelisk-v6
```

See the [recorded replay](replay.log) for the source revision and theorem reports.
