# Verification ledger

At the top of the extracted replay run

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-issuer38
python3 -Bu replay.py --browser
~~~

The last two commands also work from the Git root. The script rebuilds the December 21 interpreter and original Swift Core bridge in temporary directories. It needs Python 3.12, Rust/Cargo 1.90, the locked crate cache or network, Bash, GNU tools, Swift 6.0.3 and Lean 4.36. Playwright and Chromium are used for `--browser`. Set `CHROMIUM` for a nonstandard executable. Without the flag the generated page is still compared byte for byte. The source archive includes the historical inputs, no private toolchain or executable. To skip the historical baseline and both builds provide `--exe /path/to/obelisk-lang --finite /path/to/finite`.

| Route | Verified scope |
|---|---|
| [Cold build](logs/cold.log) | Historical archive transcript including 77 original programs and 289 judgments. Hash checks on D1–D7, F1–F22, [pinned inputs](pins.sha256) and the earlier compiler. Parallel tasks can finish in different orders. |
| [Discovery](discover.py) and [carrier search](orbit.py) | [Log](logs/discover.log). 90 original Core bridge requests with [inputs and responses](evidence/core.json). 21 successful native programs. All 113 judgments individually reversed and required to fail exactly at the selected index. Program hashes, returned-value hashes and mutant hashes in [native evidence](evidence/native.json). |
| [Engine audit](engine/check.py) | Six native programs with four judgment-free probes, 16 single inversions and eight rejected programs. [Exact output](engine/check.log). |
| [Static address](symmetry/check.py) | Another 23 bridge requests, two native programs, 16 inversions and an independent degree and query audit. [Exact output](symmetry/check.log). |
| [Rust](rust/law.rs) | [Exact log](logs/rust.log). Recompute on the ambient eight-bit form. Both banks, both uniform initial signs, 877 wirings, every granted head and four signed phases, including silent alternatives, live recomputation, compact carry, inverse and illicit mirroring. Launch sign variation elsewhere cannot affect grade-dependent choice. |
| [Local](lean/Local.lean), [Path](lean/Path.lean), [Closure](lean/Closure.lean), [Orbit](lean/Orbit.lean) | 34 axiom inspections. The first two concern locality and the pre-split path. Closure checks all local coefficient cases, unique enabling, both absorbing outcomes under their stated shapes. Orbit checks the span obstruction, cyclic marking and conditional turn identities. The abstract algebraic hypotheses and initial wiring are explicit. No theorem identifies a physical reference. |
| [Browser](atlas/check.py) | Both banks and all layouts, 64,898 checks plus UI controls at three viewport widths. The viewer independently evaluates the terms in JavaScript. The report reader and plate PDF are delivery copies. |

The main `Sweep` sources use all 877 name-to-slot bindings per bank. `Short` uses the seven canonical first-outsider cases. Rust compares the linear implementation at every wiring. `Orbit` contains a full local panel and two five-scan native traces with reversal per bank. [E](native/OrbitE.obl) and [U](native/OrbitU.obl) have identical observed hit panels in their two deployments. The optional signed lift is in Rust. Native `turn/2` is profile algebra with explicitly threaded versions. The only statements about named Graph operands concern the separate interpreter audit.

The proofs are written deductions and scoped Lean components. The enumeration does not decide physical occurrence. Imported papers may contain links to adjacent studies outside this minimal dependency set. No check requires following a web link.
