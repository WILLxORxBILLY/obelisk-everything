# Return under load

[Offline laboratory](Return.html) · [Replay archive](Paid-Return.zip) · [Source pins](SOURCES.md) · [Audit](AUDIT.md) · [Handoff](HANDOFF.md)

A short repair path does not tell an autonomous receiver which contact to make. Under a fixed menu and a unique shortest-choice requirement, that missing selection has an exact price. Once the receiver pays for it, its signal budget changes.

| Result | Scope | Proof |
|---|---|---|
| 77 arms with six extra tests, 74 with seven. Eight shared linear taps. | All nonzero byte faults, one resident, home 6, one exceptional actuator. Formula for every even dimension ≥6. | [Selector](Selector.md) |
| 18–51 paid operations per service. Exact survival inequality under spaced outages and background loss. | Six protected references, alternating phases, guarded repair and acknowledged attempts. | [Service](Service.md) |
| Two permanent references still suffice and are necessary with 100 ppm work loss and no outages. | Entropy49 apparatus, known phase, trial bound 447. | [Transfer](Transfer.md) |
| Four progress labels on a silent gate, two on a high success. Exact hidden-history size. | Next instruction at arbitrary cuts versus terminal meter. | [Service](Service.md#sharp-price-of-a-silent-cut) |

All claims concern admitted executions. A stopped world remains possible. The acknowledgment path and protected real storage have not been derived from grade comparisons.

![Interactive laboratory preview](Lab.png)

## Reproduce

Download and extract the ZIP. Open paid-return/Return.html locally, or run the commands below from the extracted paid-return folder. The ZIP contains the Rust native engine source, Swift Core source, pinned inputs, generated fixtures, proofs, figures and scripts. Use Python 3.12, Rust 1.90 with Cargo and the locked dependencies available, Swift 6.0.3 and Lean 4.15 on PATH. Set SWIFTC if needed. Use ordinary Python with assertions enabled.

```sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
```

The build runs in a fresh temporary directory. The intentional reversed native judgments print mismatch notices. The driver checks the exit code, signed expectations, source hash and deterministic bytes. It compares generated data, Lean logs, path proofs and the self-contained laboratory. [Recorded clean replay](Replay.txt). Optional visual tests use Playwright for Python and system Chromium via ui_test.py. The PNG is a browser screenshot and can be regenerated separately. In the repository, python3 bundle.py rebuilds the archive and SHA256SUMS covers it as well. The algorithm files did not change after the clean extracted replay.

### Checkpoints

[534f99a](https://github.com/WILLxORxBILLY/obelisk-everything/commit/534f99acbd5eeb35505fcb6269e3139b982a9a57) publishes the selector proof and both banks. [797c889](https://github.com/WILLxORxBILLY/obelisk-everything/commit/797c88993e5a81014530d0a685e0f00587c1e5c5) publishes the coupled service and Lean proofs. The release adds silent-cut bounds, permanent-stock transfer, controls, lab and reproducibility package.
