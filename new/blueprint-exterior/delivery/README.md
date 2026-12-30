# Report 07 · Verified replay archive

[Download the ZIP](Obelisk-Exterior-07.zip) · [Report](../REPORT-07.md) · [Interactive atlas](../visual/index.html) · [Rebuild guide](../REPLAY.md)

This archive freezes **89 files** of the new study at `1dc197c9bcadaf5dc93a159288755fbfd708d427` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. It descends from Report 06 at `d7e352f8774f4d212946f99c1a329663e626f0de`. The subsequent release commit adds this directory, avoiding a self-referential ZIP. The archive has **13,098,236 bytes** and SHA-256 `1fa5e7666b6681057cc00a67dd90e82933eafdfac00203350a0811f4149ea22b`.

Run the following commands here in the Git checkout.

```sh
sha256sum -c SHA256SUMS
python3 -B check.py
```

[check.py](check.py) verifies the release digest, ZIP structure, 814 member hashes, study bytes, three source commits, 119 independently pinned historical inputs, 21 cross-read files and all sixteen prebound rank-four module hashes. After extraction read `START.md` and run `sha256sum -c SHA256SUMS` there. The self-contained study verifier is `new/blueprint-exterior/verify.py` inside the ZIP. It can regenerate the circuits from source. External toolchains and Cargo packages are required for a rebuild.

The [clean extraction log](extracted.log) uses a fresh Rust target and a separately rebuilt native evaluator. Its pinned source and program files agree with this archive. The [supplemental verifier](standalone.py) takes the original language executable as its one argument. It runs each of the 18 large programs directly from the ZIP without the circuit generator, stimulus generator or Rust pin adapter. It checks the literal input columns, lack of an actor input on pop, encoded output columns, all adjacent rank-four module transports, reverse actor values, the rank-six terminal round trip and the raw receipt digests. With a rebuilt evaluator run

```sh
python3 -B standalone.py /path/to/dec21-replay/target/release/obelisk-lang > /tmp/standalone-07.log
diff -u standalone.log /tmp/standalone-07.log
```

[Direct execution log](standalone.log) · [Native scope and certification caveat](../NATIVE.md) · [Geometric proof](../FACTOR.md) · [Shared ports](../PORTS.md)
