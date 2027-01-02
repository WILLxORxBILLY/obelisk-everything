# Protected Quantum Codes and Realization

[Construction and physical contract](REALIZATION.md) · [Theorems and bounds](FRONTIER.md) · [Offline explorer](atlas.html) · [Claim ledger](SOURCES.md) · [Verification](replay.log) · [Release ZIP](protected-realization.zip)

The deliverable lives exclusively under `new/protected-realization` on `research/protected-quantum-realization-d92abba`. Base d92abba. No changes to main, consolidation, native language, imports or historical work.

## What another lane can use

* Ordinary pulses transport **both** a 480-case controller and a 512-position signed reference in 74 binary wires, plus four data wires. Width is optimal when all specified readouts and ordinary updates are affine. The original eight generate the chart. [First plate](support.svg) shows the support separation and exact gate counts for the 120 actors.
* K costs exactly **19 Toffolis** for the two label updates at minimum affine width. Controlled data adds two in the displayed implementation. The full construction uses real gates. Master can consume explicit programs without identifying the two sign rules. The optional 61,440-position service takes 51 more affine wires under the 135-readout contract. It is not a free classical read of a pure state.
* At level one the ordinary service uses **546 carriers**, plus one trusted serial meter for recovery. A single-location fault in the five-loop traversal can reach 35 blocks. It remains correctable with the specified column wiring. At higher levels per-block length is 7^ℓ and distance 3^ℓ. Errors in the recovery hardware, magic-state factories or initial chart loading are outside the guarantee. The bare-meter counterexample is a reason to pursue a verified noisy extractor.
* The historical length-15 CSS witness has minimum check weight 7. The least degree at that weight is 5, rising to 28 when every CNOT lift must return the generating set. [Second plate](resources.svg) compares the tasks. Theorem 3 gives a necessary cut-rank condition on a putative high-exponent family. No unconditional improvement of [7/8,1] is asserted.

## Reproduce

The ZIP includes the proof, interactive HTML, vector and raster plates, the exact logical gate lists, independent checks, historical source manifest and generated native inputs. Open atlas.html locally. SHA256SUMS covers every other file in the ZIP. The historical reader sources stay in their original repository. Use an empty directory for each build and output. The following sparse checkout also works for a fresh remote review.

```sh
git clone --depth=1 --single-branch --filter=blob:none --no-checkout \
  --branch research/protected-quantum-realization-d92abba \
  https://github.com/WILLxORxBILLY/obelisk-everything.git obelisk-protection
cd obelisk-protection
git sparse-checkout set --no-cone '/new/protected-realization/' \
  '/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/' \
  '/obl-20261223/obl/obelisk-core-stand-in/'
git read-tree -mu HEAD
cd new/protected-realization
scratch=$(mktemp -d)
sh build-reader.sh "$scratch/build"
sh replay.sh "$scratch/out" "$scratch/build/reader/target/release/obelisk-lang" > "$scratch/run.log" 2>&1
cat "$scratch/run.log"
python -B package.py "$scratch/out" "$scratch/release.zip"
cmp protected-realization.zip "$scratch/release.zip"
```

The tested tools were CPython 3.12.14 with assertions, NumPy 2.3.5, Matplotlib 3.10.8, Playwright for Python with /usr/bin/chromium, Lean 4.36.0 (Std only), Rust/Cargo 1.89.0 and locked Cargo dependencies. The reader build changes a path in a scratch copy of Cargo.toml to the documented stand-in. No compiler receipts are presented as Lean theorems. The invalid native controls intentionally print three rejection messages. Each has exit 2, each positive run exits 0. The verification script exits 0 only after all checks. The browser tests feed the standalone HTML to Chromium without remote resources. A different plot renderer or Python compression library can affect artifact bytes.

For the archived B03c census, check out the additional path recorded for B03c_check.py in inputs.tsv. Its separate audited run was `python -B 4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/B03c_check.py` from the repository root, exit 0. The new orbit and degree computation needs no archived Python imports.

### Circuit format

gates.json is indexed by decimal actor or K. All lists are chronological, control first. ctrl uses 0–36, ref uses 37–73. For ordinary commands data has its own local wires 0–3. On K the field body acts on local data, with local 4 bound to the controller flag at global 16 and local 5 a clean work wire. Run ctrl then ref then data or body. Reverse the order of all elementary gates for the exact inverse. The K label circuit detaches and restores its temporary XOR before any consumer reads the marker. The optional orbit.json lists independent sign masks, the origin bitmap and circuits on their own 51 wires. Inverse programs are free to describe but cost the same gates to execute.
