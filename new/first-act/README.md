# What can start without a driver?

**All one-register and pair readings can be exactly uniform, yet the joint state can carry any output.** The exact cost of a pure 16-dimensional output is four bits of global entropy deficit. With the complete joint state uniform too, the derived response stays uniform. A physical beginning still requires an occurrence condition.

[Offline laboratory](Lab.html) · [Reproducible archive](Obelisk-First-Act.zip) · [Checksums](SHA256SUMS) · [Source audit and handoff](SOURCES.md)

![First act laboratory](Preview.png)

| Question | Result |
|---|---|
| [Does a silent completion remain possible?](BOUNDARY.md) | A first act is forced only on a nonempty fibre with no silent completion. Even finite independent copies cannot implement arbitrary pure-state motion. |
| [Can a single state supply a direction?](ORDER.md) | Degree four is the first possible equivariant skew response. All 4,320 native rays are fixed under any deterministic equivariant pure successor. |
| [Does it survive erasure of the record?](PANEL.md) | In the counted five-axis representation every nonzero ten-case question has a nonzero candidate. Four questions suffice against arbitrary positive rational reweighting and five against real reweighting. Both are sharp in the stated model. |
| [Can the coupling itself be derived?](ZERO.md) | Eight two-endpoint and slope calibrations uniquely determine a three-register response in the real isometry model. The calibration demands, access to the registers and execution remain premises. |


The [previous circuit](../physical-bridge/README.md) is removed. No incident wave, installed K, clock, tap or feedback path enters the new calculation.

**A single native signed ray cannot launch itself by any deterministic rule respecting all native relabellings and preserving purity.** Even a discontinuous rule must return exactly that ray. On a different state space, the counted five-axis lift of a case table, the algorithm finds an intrinsic candidate for motion with a sharp nonzero lower bound. The two statements refer to different inputs. Neither imposes a temporal evolution law.

## Which zero?

* No positive otherness anywhere contradicts F2. The one-end expression in [Collapse](data/Collapse.obl) fails the native NoIdleState check. This makes collapse infeasible as a line.
* A valid two-end line with an **empty enacted trace** satisfies a different proposition. In [Bare](data/Bare.obl) both completions have the same positive comparison. The hypothetical occurrence bit is free. On the unattained zero comparison fibre it is infeasible. The two completions are countermodels to inference from static facts, not engine-generated histories.
* At zero unnormalized amplitude all linear signed words preserve zero. A normalized covariance cannot be formed there. The symmetric background I/16 is a valid normalized covariance and admits no intrinsic skew direction under the signed symmetries. A zero sum of axes, zero input, collapsed line and empty trace are not interchangeable.

The [native derivation and proofs](ORDER.md) explain the symmetry assumptions. The original eight actors are used as generators. They do not have privileged physical names in the covariance test. Keeping a distinguished actuator, chart, past record or ordering can reduce the symmetry and changes the conclusion.

## Verification and replay

From first-act/ in the repository or extracted distribution run

```sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
python3 ui_test.py
```

The [clean replay](Replay.txt) rebuilds the historical Rust executable and Swift Core, then runs the case, sign, graph, orbit, panel, calibration and marginal tests. Keep assertions enabled. Use Rust 1.90 with the locked Cargo dependencies available, Swift 6.0.3, Python 3.12 with NumPy 2.3.5 and SymPy 1.14, and Lean 4.15. The optional last command checks the interactive controls with Playwright and Chromium at 1280 and 390 pixels. Lab.html runs without a server or dependencies.

The [Lean file](Start.lean) checks ten auxiliary results, including exact bit reversibility, the paired-sign obstruction, integer versions of the saturation and calibration arithmetic, symmetry and the silent-history implication. [Kernel log](Start.log) lists only propext and Quot.sound or no axioms. It does not formalize the full matrix proofs. Those use the written derivations and exact finite certificates. The negative native judgments are inverted as controls, the collapsed line is required to fail, and the discovery Ask files intentionally contain both truth values. Native code does not claim to execute physical events.

The three-register realization uses a 4,096-entry basis permutation on twelve binary address bits, keeping four and discarding eight. One implementation takes three XORs per coordinate with disposable temporary storage (compute u+v, u+w, then (u+v)+w). An in-place reversible implementation can use four XOR updates per bit, v←v+u, w←w+u, u←u+v, u←u+w. These price the address transformation only. Physical synthesis, coherent input preparation, copying unknown states, the cost of discarded correlations, and confidence intervals for calibration measurements are not free. The 1,048,576-image certificate uses signed monomial columns rather than materializing dense 4096-square maps. The panel lower bounds cover every three- and four-bit support by finite symmetry reduction. They do not imply a general fast procedure.
