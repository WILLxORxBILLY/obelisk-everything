# What can one charge recover?

[One charge and the qubit](OneCharge.md) starts with a binary measurement and affine preparations. [The original seven modules](forcing/README.md) start with a signed charge model. This package extends the argument in both directions and identifies a remaining ambiguity even with complete state information.

## The operational result

Under a specified mixing law and reversible control, **three probabilities of otherness suffice** to identify a qubit as the quotient seen by all words in these controls. One example has disagreement probabilities \(1/6,1/2,2/3\) after one, two and three repetitions. The proof recovers dimension from a Gram matrix of returns. It then forces the full rotation group in the closure of the controls and derives the Bloch ball. An exact rank test matters even when the first two probabilities are known perfectly.

The [derivation](OneCharge.md) gives the hypotheses, interval version, reconstruction formula, counterexamples and distinction between rotations and their signed lifts. [Returns.lean](Returns.lean) verifies the interval and pole-count arithmetic specified there. The geometric proof is on paper. [geometry.py](geometry.py) and [geometry.log](geometry.log) check the concrete examples over exact number fields. The return values in the example describe a constructed model. They have not been measured in an experiment or derived for a particular Obelisk control.

## A finite theorem inside the four-row model

[Closure.lean](Closure.lean) removes the separate no-preference axiom and the assumed second signed exchange from the finite argument. It uses a different hypothesis from the one-charge derivation.

Take any one of the four canonical signed multiplication tables for the fixed commutator pairing. Write \(Y\) for the label \(XZ\). The signed group product and the calibrated Hermitian label assignment are distinct operations. Let \(F,G\) preserve multiplication on that same table. Arbitrary endomorphisms are allowed. Suppose
\[
 FZ=\pm Y,\qquad F^2Z=-Z,\qquad
 GZ\text{ distinguishes the two }X\text{ eigenpreparations}.
\]

1. The last condition is equivalent to \(GZ=\pm X\). Under the first two tests, that distinction is **necessary and sufficient** for the three charge responses at \(Z,FZ,GZ\) to separate all complex two-by-two matrices, with traces included. Failure leaves the two \(X\) eigenpreparations indistinguishable. See `separates_iff`, `sharp` and `missing`.
2. Write \(q(A)=1\) if the square of the lift of \(A\) is central minus, and zero otherwise. If \(q(Z)=0\), preserving multiplication gives \(q(Y)=q(X)=0\), contradicting \(q(Y)=q(X)\oplus q(Z)\oplus1\). If \(q(Z)=1\), then \(q(Y)=1\) since \(F\) takes \(FZ\) back to \(-Z\) and cannot take an involution to order four. Hence \(q(X)=1\). This is the quaternion row. No preference follows. The first two tests alone still admit the row \((1,0)\).
3. In this row \(F\) fixes signed \(X\), and the second signed exchange is the positive word
   \[
     H=(G\circ F\circ G)^3\circ G^2.
   \]
   It fixes signed \(Z\), sends \(X\) to \(\pm Y\), and has \(H^2X=-X\). Composition acts on observables, rightmost first. The proof classifies the eight possible \(G\)'s and both \(F\)'s and checks this word for every choice. The original three readings at \(Z,FZ,H(FZ)\) are therefore complete. See `row`, `compile` and `recovered`.

The word builds a particular exchange. Measuring the missing response directly needs only \(GZ\). With no echo requirement a cyclic permutation of the three positive axes already exposes all three readings while generating no quarter turn. Thus completeness alone would be too weak.

### A calibration using the original witness

The repository crossing \(B\) maps the known \(+Y\) witness to \(+Z\). On the mixture of those references with weights \(2/3,1/3\), multiply the mean by three. The score is
\[
 S(u)=2\langle u\rangle_{+Y}+\langle u\rangle_{+Z}.
\]

| Signed label | Score |
|---|---|
| \(\pm1\) | \(\pm3\) |
| \(\pm Y\) | \(\pm2\) |
| \(\pm Z\) | \(\pm1\) |
| \(\pm X\) | \(0\) |

Thus \(|S(FZ)|=2,\ S(F^2Z)=-1,\ S(GZ)=0\) certify all three hypotheses. See `crossed_reference`, `score_table` and `from_scores`. This uses a calibrated \(B\) or a known \(+Z\) reference, a promise that the measurement belongs to the signed family, and exact means. A general unknown instrument can also give zero.

### Calibration ambiguity and length

[verify.py](verify.py) enumerates the images of the three generators and checks all 64 products for each candidate, independently of the Lean classification. It finds 16 admissible pairs. Each generates all 24 automorphisms. None of the 2,047 positive words of length below eleven, including the empty word, always implements the second signed exchange. Six words of length eleven work. With the gate pair known, the shortest lengths are two, three and five for four, eight and four pairs respectively. These minimality counts are computational results. See [output](verify.log).

After certification the two scores at \(FZ\) and \(G(FZ)\) divide those 16 pairs into eight pairs of mirror images. Let \(J\) reverse only the sign of the \(X\) axis. The two models \((F,G)\) and \((JFJ,JGJ)\) have the same scores for every word, since the intermediate reflections cancel, \(JZ=Z\), and \(S\circ J=S\). The enumeration checks both membership and the exact fibers. Reversing the unknown state's \(X\) coordinate as well leaves all its word readings unchanged. A signed \(X\) reference distinguishes the models. This is a change of calibration. There is no claim that \(J\) itself is a physical channel. With one fixed calibration the tomography proof is unaffected.

## What even complete tomography misses

[Transport.lean](Transport.lean) applies the same recovery criterion to a different target. Allow complex two-port transports \(U\) with \(|\det U|=1\). The full family of calibrated state readings on every input recovers the action \(A\mapsto UAU^\dagger\). The transport \(U/\det U\) has exactly that action and inverts the determinant. Already \(\operatorname{diag}(i,1)\) and \(\operatorname{diag}(1,-i)\) give opposite signed imaginary determinants. Both examples are unitary. General determinant-normalized maps need not preserve trace.

The alternating pair obeys \(UJU^{\mathsf T}=(\det U)J\) for the antisymmetric tensor \(J\). Suppose coherent reference comparisons of its amplitudes \(d_i=\det U_i\) supply
\[
 a_i=\Re d_i,\qquad b_{ij}=\Re(d_i\overline{d_j}).
\]
Then \(b_{ij}-a_i a_j=\Im d_i\,\Im d_j\). A nonzero imaginary component determines every other component once its sign is chosen. If all are real there is no ambiguity. Equality of records is **exactly** equality of the determinant families up to simultaneous conjugation. One signed nonreal reference removes it. The reversal is physically realized within the stated class of matrices, even when all one-system tests are retained. See `relative_only`, `anchored`, `physical_ambiguity` and `fixed_phase_family`. Determinants alone do not separate \(U\) from \(-U\). The comparison experiment is an additional input. No electromagnetic or gravitational dynamics follow.

## Where forcing applies

The [original construction](forcing/Cohen.lean) turns a collision into a projection onto finite partial binary assignments by allowing independent copies. At each new copy one may choose the equal pair or the colliding pair without changing its record. The Lean theorem `missing_is_cohen` meets any supplied countable family of dense sets and avoids any countable old list, starting at any condition. This is the aspect of [Cohen's construction](https://www.pnas.org/doi/pdf/10.1073/pnas.50.6.1143) used here. The new surjectivity theorems supply the hypotheses for this projection. A shared reversal across one entire family is only one choice. Generic binary patterns require independent copies of whole families, or a new proof that the required extensions remain possible.

## Replay

The included `forcing/` is the unmodified seven-module distribution. The additional modules are `Closure`, `Transport` and `Returns`. Use the already built Obelisk v6 checkout at `ceac0e4a57cbd69af78431688a9c2bbad9e34909` and its Lean 4.36.0 toolchain. Run from this directory.

```sh
shasum -a 256 -c SHA256SUMS
./check.sh /path/to/obelisk-v6
python3 -B verify.py
python3 -B geometry.py
```

The finite audit uses the Python standard library. The geometric examples used SymPy 1.14.0. [Lean log](check.log) records all ten modules checked with warnings as errors and the printed theorem dependencies. [Earlier replay](replay-seven.log) covers the original seven. The checkout supplies the imported Obelisk and Mathlib dependencies.
