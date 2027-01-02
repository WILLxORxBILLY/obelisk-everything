# Vacuum, Thermodynamics and Continuum · VIII
## A single comparison

[Animated atlas](atlas.html) · [Plate](residue.svg) · [Joint theorem](JOINT.md) · [Sibling handoff](HANDOFF.md) · [Sources](SOURCES.md) · [Reproducible archive](residue.zip)

**A program built entirely from unsigned Obelisk operations can generate the signed exchange law.** One binary observation of its intermediate changes, under a specified timing rule, can also force full historical retention and make every shortest frame substitution computable. No signed input word, special repeated input or independent comparison trajectory appears in this construction.

![Pin choices, sharp clock period and word collision](residue.svg)

### Begin with a question about the bank

Can the current grade be produced by the eight original J8 ports and successful positive productions? The native interpreter closes the panel at 120 grades. Its membership function has a minimum program with four binary products. [Gates](GATES.md) proves that every four-product minimum in the constant-free XOR/product model reduces to independent linear input pairs. It allows shared and nested circuits.

Refresh one input to every product, then the other. Compare each product's old and new values after the first refresh. Retain the XOR of these changes over a word. Two opposite orders now differ by precisely the original F8 comparison. That distinction survives every common suffix. The ordinary grade plus this parity takes 512 states. When the output uses only the four products, all shortest word substitutions for frame turns follow. The original grade involution has a fourth-order lift.

There is an exact countermodel at the same gate count. If both phases count equally their changes telescope. Even with the correct exchange form, a free linear bypass can alter the square law. The theorem isolates which outcome and compiler choices matter.

### Can a single answer retain the entire history?

Use the same attributed bit, with a fixed clock measuring the age of each event from the stop. Three exceptional settings change the order of refresh at selected gates. Two equivalent four-product implementations supply the settings. At any stop there is just one answer. The allowed future continuations are ordinary appends.

| Task at 18 updates | Minimum clock period in this family |
|---|---:|
| Retain the signed result of frame words alone | 1 |
| Identify all 207,251,920,759 accepted returns from 85 to 85 | 52 |
| Identify those returns and retain the sign for every frame word | **53** |

In the joint case **every frame spelling is recoverable**. At period 52 the two words `761616161616161616` and `616161616161616167` have the same grade, opposite baseline signs and identical responses under all ordinary suffixes of the exhibited program. With period 53 only phase 35 separates this pair. The [native program](data/Terminal.obl) computes all 210 responses after removing the common suffix contribution.

For unlimited lengths a single deterministic schedule with exceptions at powers of two suffices. Every eventually periodic timing sequence loses histories at some horizon. A streaming implementation for a finite period can maintain phase accumulators without accessing an old tape. See [Joint](JOINT.md) and [Clock](CLOCK.md).

### Counting and verification

A [finite certificate](cert.json) with 3,112 sets, checked independently for 24,896 transition conditions and 40,320 edge assignments, proves a statement for **all even lengths**. Pairs of legal returns realize every three-bit difference sequence of zero total XOR. Consequently any fixed linear encoding of those edge labels needs $3(m-1)$ bits. [Price](PRICE.md) derives a finite-size estimate for the excess over unrestricted encoding.

The original D6 amendment and F12 leave actual execution, the view and the clock unspecified. The weakest conditions proved here are exact within the given circuit and timing families. This is a conditional mechanism. No universal hardware update, vacuum, spectral scale or physical time law has been derived.

### Reproduce

From the extracted ZIP root run

```sh
sha256sum --quiet -c MANIFEST.sha256
cd residue
bash check.sh ../inputs ../check-out > ../run.txt
cmp Replay.txt ../run.txt
python3 test_atlas.py > ../visual.txt
cmp Atlas-check.txt ../visual.txt
python3 bundle.py ../inputs ../check-out/residue.zip
```

Compare the archive digest with [ZIP.sha256](ZIP.sha256) in the checkout. All eight studies and the staged interpreter inputs are included at their relative locations. Nested archives and their external digests are omitted. In the repository use the [prior staging instructions](../stage.sh) or the staged input tree in the delivery. The atlas is offline.

Tested with Linux, Bash, GNU coreutils, Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, Rust/Cargo 1.85.1, Lean 4.19.0 Std, Playwright 1.62.0 and Chromium on PATH. Rust requires cached locked crates or registry access. Versions and fonts affect graphic bytes. All eleven native programs ran twice. Only the expected negative test exited 2 at judgment index 1. Eight Lean components checked without holes. The general results are written proofs with finite computer assistance where specified. [Replay](Replay.txt) · [Browser checks](Atlas-check.txt) · [Claim ledger](SOURCES.md)
