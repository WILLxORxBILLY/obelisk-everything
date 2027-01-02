# Report 26 · Verification ledger

[Numbered report](REPORT.md) · [Full bank](atlas/index.html) · [Probe shifts](atlas/shifts.html) · [Static plates](atlas/README.md) · [Manifest](SHA256SUMS) · [Previous checkpoint](../price25/README.md)

The unrestricted interval remains 4,453–4,454. The outputs on a common future, the two-axis lower-bound problem and decoding a particular probe arrangement are three different tasks.

| Computation or proof | Evidence | Limit |
|---|---|---|
| Original governing test, clauses, readings, force and reuse | [Previous replay](previous.log) including [Report 24 sources](../bank24/pins.json), original solver, native words and Report 25 | [The exact prior reduction](../price25/EXACT.md) is a finite algorithm. The huge general search has not been exhausted for ten sites. |
| 4,454 upper and a false 4,453 solution | [Native sources and reversal](native/README.md), [full symbolic audit](native/symbolic.json) | 256 calibration rows, 257 in the reversal. Full-domain proof by squarefree polynomial identities. |
| Inhabited slice and rank | [Seven Lean declarations](formal/README.md) with [log](formal/Five.log) | [Application and saturation proof](saturated/README.md) written. The extra tail result has explicit mask hypotheses. |
| Four indicators | [Proof](corners/README.md), [two Lean declarations](corners/Corner.log), [screen](corners/check.log) | Lean checks the combinatorial contradiction. The assignment of masks and the passage from actual gates use written mathematics. |
| Mixed projection | [Differences](zero/README.md), [determinant](zero/MIXED.md), [one-block theorem](zero/CAP.md), [controls](zero/check.log) | Written proof. The finite checks validate identities and both zero and nonzero residues. |
| Two encodings, 14 bits each | [Proof](probes/README.md), [native 14 products](probes/probes.json), [native 18 products](probes/rigid.json) | Different layouts. The stronger eight-product lower bound concerns the latter. All 2,544 and 3,196 distinct words respectively. |
| Derivative lower bound | [Five Lean declarations](probes/Shift.lean), [log](probes/Shift.log) | General shared-product theorem over the reconstructed original `Can`. Witnesses on the actual words by written proof and enumeration. |
| Interactive atlas | [Bank and omissions](atlas/render.log), [shift witnesses](atlas/shift.log) | Five plates and six viewport widths. The second chart concerns only the two axes. |

Four new native programs have 17 affirmative or negative judgments in total. Each has a failed opposite control with unchanged evidence. The 14 new Lean declarations carry dependency reports. No new axiom is used. The original [Protected.lean](../../Protected.lean) remains a reconstruction, with [source history](../../PROVENANCE.md).

## Replay

From here, or `study/after/fives26` after extracting the bundle, run `bash replay.sh`. Use [Report 25's setup](../price25/README.md#run) including [the external historical Git objects and native toolchain](../bank24/README.md#run). Set the absolute paths `REPO` for the source repository with the historical pins and `340595953`, `BIN` for the built Rust CLI, `SWIFTC` for Swift 6.0.3 and `M` for built mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Use Lean 4.36.0 commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` on PATH, Bash, Git, coreutils, Python 3.12, Python Playwright and Chromium 156.0.8078.79 at `/usr/bin/chromium`. Exact renderer bytes depend on fonts and version. Upstream history and toolchains are external inputs. The explorers need no server or account.

Replay checks both manifests, compares regenerated files and judgments, compiles the new Lean statements, checks symbolic equivalence and reruns the previous regression. The prior report runs checks concurrently, so the comparison of its status lines ignores order and retains multiplicities. Individual subfolder scripts run their own named controls. The current report adds no rule to the language and makes no inference about physical execution from offline replay.
