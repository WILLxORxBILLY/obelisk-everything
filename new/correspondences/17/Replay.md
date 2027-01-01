# Reproduce Correspondences 17

Extract the ZIP and enter Obelisk-17. Run the standard-library replay with Python 3.11 or later and assertions on.

```sh
python3 -I replay.py
```

The manifest covers every payload file except itself. The script checks four SVGs and the embedded atlas data, replays both source orbits and the finite proofs, solves the reorientation systems, regenerates the native source families and verifies their individual hashes. It reports omitted external checks. To rerun all repository and interpreter controls, export absolute paths before the same command.

| Variable | Dependency |
|---|---|
| REPO | Clone containing all 95 commit/path and blob pins. Shallow clones may need additional peer history |
| LEAN | Lean 4.24.0 with Std. Runs Lift.lean with trust zero and warnings fatal and checks kernel.txt |
| OBELISK | Pinned interpreter. Build with Cargo 1.90 and locked dependencies via `bash native-build.sh /absolute/fresh/build /absolute/clone`. Use the printed B path. This uses the d92abba4 Rust tree and the repository stand-in core |

Run `python3 browser.py` with Playwright and Chromium on PATH for the interaction sweep and SVG byte comparison. Browser serialization can be version dependent. Open atlas.html locally without a network connection. On small screens scroll within a plate for detailed labels. The repository also contains the [earlier CAD exhibit](../11/exhibit). Sibling links and the release folder live outside the portable archive.

### Decode your own data

`python3 -I decode.py table.json` accepts an array of eight 512-character binary strings, address first. Each bit says how the observed response differs from the canonical left advance on the **same signed input**. For section inputs at phase i the canonical output exponent is sign[i] XOR sign[(i+1) mod 512] in atlas.json. Reject incorrect grade responses before decoding. The command reconstructs and checks a solution at every slot. A nonzero twist means precompose the returned actor realization with the character whose bit zero reads the coefficient of actor 1, and whose other bits read address coefficients. Only a zero twist is installed. Coordinates are supplied in this decoder mode. The paired-return proof separately decides the classification without calibrated input signs.

### Verification boundary

* audit.py proves finite rank, sign, delay, orthogonality and synthesis assertions with binary integers. decode.py tests 16 syntheses, 16 late mismatches and a timing fault. receiver.py checks the full paired design, its rank and matched seven-call countermodels. The universal algebra and minimality arguments are written proofs. Lift.lean checks nine supporting Boolean, recurrence and arithmetic lemmas, not the complete classification.
* native.py emits 43 programs with 3,828 history returns. receiver.py emits 41 with 3,832 paired returns. The first batch of each shape is included. Others regenerate exactly using programs.txt and responses.txt. Host checks all guards and verifies the native comparison table can be shared within each batch. Native code evaluates the restricted guard chain and every full 530-site signed product. A planted flipped operand, masked and revealed classifications, and reversed judgments are controls. The paired countermodels are classified by Python. The native batches use canonical pairs and a local flipped operand.
* echo.py calculates all 1,054 candidate turns on the host. The interpreter limits comparison models to 64 ports. Echo.obl uses a five-port table for the final guards and executes the effective signed paths on 527 sites, including a dual twist control. Four.obl takes host-generated query outputs for all 16 twists and evaluates the 128 returns on 530 sites. The host verifies positivity and compares all native residual masks and phases. Receipt source digests bind executions to the generated programs. Native interpreter success is not physical authentication.
