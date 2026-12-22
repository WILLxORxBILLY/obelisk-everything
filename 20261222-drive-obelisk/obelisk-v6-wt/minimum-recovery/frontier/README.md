# Obelisk | When otherness composes

[Six-page proof note](output/pdf/Obelisk-Thresholds.pdf) · [Lean output](check.log) · [Finite spectra](verify.log) · [Sharp examples](second.log) · [Partner counts](kernel.log)

## The Sign-Free Threshold Theorem

Start with a finite symmetric zero-diagonal binary comparison table. Each distinct pair of rows must disagree at half the probes. This is exactly the previous signed margin of two after removing both endpoints. It is an assumption in this direction.

At an edge $a,b$ compare its disagreement pattern with each candidate row $i$. Let $c_i$ be matches minus mismatches divided by the number of probes. Write $L=\sum_i |c_i|$.

* Every pair of objects has a unique representing row exactly when every edge has $L<2$.
* Equivalently, on each edge fewer than four $c_i$ may be nonzero. There is then exactly one, equal to $+1$.
* The test uses absolute values or a count of ties. The positive orientation and the silent row are derived. If applied to just **one** pair without prior silence, the test allows a negated row too.
* The existence of any positive comparison alone cannot force these conditions. The two-point edge already lacks a silent row. Even under pair balance and silence, the 36-point example in [the preceding work](../balance/README.md) has no representative for any distinct active pair.

This is a sharp characterization. The threshold is equivalent to closure under these hypotheses. It does not give an independent metaphysical or dynamical reason for nature to obey it.

## The Four-Witness Theorem

At $L=2$ in a table with silence, the unique real expansion of the sign product has exactly three $+1/2$ terms and one $-1/2$ term. After correcting signs exactly one term dissents per probe, each on a quarter of the probes. Equivalently, the three positive rows alone recover the product by majority. Their XOR equals the negative row because the four corrected answers have product $-1$ at each probe.

In the twisted example the **row identifiers** are decimal indices. In particular 4 and 39 refer to whole response rows. XORing the two indices does not perform the required composition. In sign coordinates the exact reconstruction is

$$h_4 h_{39}=\tfrac12(-h_1+h_2+h_{33}+h_{34}).$$

This is an expansion in an orthogonal basis. The coefficients are not probabilities. The equality groups probes by which signed row disagrees with the product. Representing these four classes by tetrahedron vertices is exact in the affine hyperplane containing the four one-hot vectors. The small dots in the illustration enumerate probes within each class.

## The One-Eighth Theorem

Choose any reference. A partner is a row whose difference with that reference, after identifying a word with its complement, can be added to every row without leaving the set. This can be checked entirely by counting nonzero four-way correlations. The reference counts as its own partner. More than one eighth of the table as partners of one reference forces all triples to have unique representatives up to complementation. Exactly one eighth can fail.

In a table with a silent row we may take it as the reference and remove the complement ambiguity. The sharpness example switches the two blocks 3 and 5, giving exactly eight universal rows on 64 points. The twisted example is a different table with exactly two universal rows. The large switched cases use multiplicities of pairs of second words. The success fraction approaches one, although exact closure continues to fail at every finite size.

## The Low Spectrum Theorem

Pages 5 and 6 give the full classification through $L=5/2$ and the least sizes for the three nontrivial levels in the presence of silence. The 16-point uniqueness argument needed for the first minimum is in the **First Failure Theorem** in [the earlier note](../balance/README.md). The $7/3$ witnesses have opposite signs on the coefficient of magnitude $2/3$. Both $5/2$ magnitude patterns are realized by separate 64-point tables.

## Proof and replay map

| Module | Checked conclusion |
|---|---|
| [Gap](Gap.lean) | Orthonormal expansion after scaling, the exact first gap and single-line case |
| [Orientation](Orientation.lean) | Forced silence and parity orientation, the global threshold and unique binary composition |
| [Boundary](Boundary.lean) | Four-term minimum, half magnitudes, one negative term under silence |
| [Dissent](Dissent.lean) | Minimal width iff $L=2$ off a signed row, one dissent per probe, equal quarters |
| [Anchor](Anchor.lean) | Same triangle record iff a switch, binary closure at one origin iff ternary closure at every origin |
| [Orthogonal](Orthogonal.lean) | Rebased balance and the absolute four-row threshold |
| [Partners](Partners.lean) | Exact local partner test and unique ternary recovery |
| [Previous modules](../balance/) | Spread, Cube, Fourier and Criterion |

The one-eighth counting argument, the vanishing failure family and the gap classification beyond 2 have written proofs. They are not claimed as Lean theorems. The Python tests check selected realizations and enumerated families. No exhaustiveness across all balanced tables is claimed. The theorem names are labels for the project.

**Rebuild.** Run **bash check.sh /path/to/obelisk-v6** from this folder with Lean 4.36.0, a built Mathlib package in that checkout and Python 3.9 or later. The checkout used Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. In the original workspace the path can be omitted. The command compiles the 11 modules in a fresh directory and compares all three finite audits with the archived outputs. The Python checks need no external packages. [verify.py](verify.py) covers 62,052 unordered pair instances across ten labeled tables. [kernel.py](kernel.py) counts the switched family, and [second.py](second.py) constructs the higher thresholds. Run **python3 paper.py** with ReportLab installed to regenerate the PDF. Set **DEJAVU_DIR** to a directory of DejaVu TrueType fonts if the local default is unavailable.
