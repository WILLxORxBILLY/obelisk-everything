# Non-Abelian Fusion and Global Descent

[All-length braid argument](BRAIDS.md) · [Shared charges and joint preparation](DESCENT.md) · [Signed reference](REFERENCE.md) · [Claim ledger](SOURCES.md) · [Exact checks](replay.log) · [Offline explorer](atlas.html) · [Vector plate](plate.pdf) · [Reproducible ZIP](fusion.zip)

## For Master

**Use index 6 for three columns in the fixed-total-vacuum, label-consistent cable model**, citing v6 plus [Kachon Ng's Hexagon preprint, v1](https://hexagonmath.org/2612.12609v1), Theorem 1.1. A zero would give the exact forbidden entangler. This settles the v6 alternative using an external geometric theorem. It completes the same formula $L F_L/F_{L-1}$ for every $L≥2$ in that model. Keep the unrestricted **six active labels** separate from braiding **nine constituents**. A four-letter constituent example already breaks the required inclusion at two columns.

* **Leakage.** For any signed six-strand word, the single product input h with outer pair charges τ,τ detects whether the whole code leaks, using Ng's lifted divisor. For k letters at positions 2,3,4, nonzero probe leakage squared is at least $5^d/\sinh^2(k\operatorname{arsinh}\sqrt φ)$, with d the integral amplitude valuation. The bound itself is algebraic. The column reflection leaks exactly $4p(1-p)$ in squared worst-case norm, with $p=|v^*Be|^2$. Fixed precision and exact zero remain distinct.
* **Joint descent.** In the active Fibonacci three-column sector the weakest channel condition for three charge effects is one common effect T bounded below by 0 and $S-2I$, above by each $S-2X_i$, where $S=\sum X_i$. The example using two actual F-related projectors passes every pair, every scalar input test and even unrestricted eight-slot compatibility. Its exact five-slot visibility limit is the smaller positive root of $(c-1)r^2+(1+3c)r-2=0$, $c=1/φ$, approximately **0.782742**. The minimal pure dilation environment at this limit has dimension two, or six if the output must be diagonal. These are different output contracts.
* **Memory.** Matched braids populate all five slots. Five classical labels suffice for column permutations. For arbitrary inputs the sharp column and row tests together generate a full five-dimensional matrix block. The native two-bit record collides on 110 and 111. One extra comparison restores all allowed label futures. No native Fibonacci gate or supplied coherent reader follows.
* **Transport.** The scalar grading and exact single-qubit braid obstructions exclude a literal Q8 replacement. A separate signed factor works with its own coherence. Center, private commutation, tuple support, multiplicity, preparation and retained history are separate tests. The Petersen and $SU(2)_4$ controls remain in force. The sharp tree construction assumes all local charge isometries. It gives no physical compiler.

## Replay

Open atlas.html offline. For a minimal checkout fetch the branch using Git over HTTPS.

```sh
git clone --depth 1 --no-checkout --filter=blob:none --single-branch \
  --branch research/nonabelian-fusion-d92abba-6b38 \
  https://github.com/WILLxORxBILLY/obelisk-everything.git fusion
cd fusion
git sparse-checkout set --no-cone '/new/nonabelian-fusion/' \
  '/1-obl-language/*/fundamental-9d56c052/rust/' \
  '/1-obl-language/*/fundamental-9d56c052/certs/dictionary.receipt.json' \
  '/obl-20261223/obl/obelisk-core-stand-in/' '/provenance/git-identity-preflight.sh' '/AGENTS.md'
git checkout
cd new/nonabelian-fusion
python3 bundle.py /path/to/fusion.zip
```

The ZIP includes the selected unchanged interpreter sources and stand-in. From its unpacked root run `sha256sum -c SHA256SUMS` then `cd new/nonabelian-fusion`. Historical document links resolve in the repository. Run the same checks from either layout.

```sh
sh replay.sh > /path/to/fresh.log
cmp /path/to/fresh.log replay.log
```

Use a real writable path. Tested with Linux x86-64, Python 3.12.14, SymPy 1.14.0, NumPy 2.3.5, Matplotlib 3.10.8, Playwright 1.62.0 with Chromium at /usr/bin/chromium, Rust/Cargo 1.101.0 (locked crates), Lean 4.36.0. Byte comparison of graphics depends on the rendering stack. The script prints its scratch directory on stderr. No private v6 checkout is needed for the new checks. Run `python3 replay.py` for standard-library arithmetic alone. Use Python without -O. The standalone component file has eight Lean proofs without sorry or custom axioms. No whole-paper formalization.

## Remaining precise question

For nine τ strands with exact endpoint transport of all upper-pair projections, characterize the induced five-space action in the fully active sector. If it lies in the projective six-strand image, Theorem A applies. Endpoint transport gives the residue agreement proved here. It does not by this argument give image membership. An independent way forward would exclude the all-τ coefficient zero in that larger stabilizer directly. No substitution of an arbitrary unitary is licensed.

This directory is isolated research. The first two pushed increments were 5527d2c and 20cded8. No merge, changes to historical sources or assertion of sibling ingestion.
